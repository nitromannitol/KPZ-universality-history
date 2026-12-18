# Repulsión condicional en puentes de muchas líneas

**13 de diciembre de 2026.** Damos una cota para la probabilidad de una brecha pequeña en el centro de un paquete de puentes poissonianos condicionados al orden y a un piso. Permitimos un número de líneas creciente con el parámetro de precisión. Así se puede incluir la tercera línea en la muestra condicional cuando no sirve de piso lejano para las primeras dos.

## 1. Parámetros

Sean $P,A\ge1$ constantes fijas y $L$ suficientemente grande según ambas. Tomamos $2\le j\le L^3$, $\log U\ge L^{12}$ y dos vectores de enteros estrictamente decrecientes $x,y$ de longitud $j$. Para algún $\mu\in[1/2,2]$ suponemos
$$
 \begin{split}
  x_1-x_j,\ y_1-y_j,\ \max_i|y_i-x_i-2\mu U|
                                    &\le L^A\sqrt U,\\
   \min_{i<j}\min(x_i-x_{i+1},y_i-y_{i+1})
                                    &\ge \exp(-P L)\sqrt U.
 \end{split}                                                      \tag{1}
$$
Sean $Z_i$ puentes independientes de Poisson de $x_i$ a $y_i$ en tiempo $2U$. Cada uno da $y_i-x_i$ saltos unitarios positivos, de tiempos uniformes independientes. Se condicionan conjuntamente a orden estricto en todo el intervalo y a que $Z_j$ quede estrictamente encima de un piso determinista $f$ que en $[0,2U]$ cumple
$$
             f(v)\le x_j+(y_j-x_j)v/(2U)-L^6\sqrt U .
$$
Se entiende que es medible la condición, como para una trayectoria de saltos con límites laterales, y se admite la ausencia de piso. Denotamos la ley condicionada por $\mathbb P^*$. Para todo $1\le i<j$ y $l\ge1$ se tiene
$$
      \mathbb P^*\{Z_i(U)-Z_{i+1}(U)\le l\}
                     \le L^{C_A}(l/\sqrt U)^3+\exp(-L^9).         \tag{2}
$$
La aceptación antes de condicionar tiene probabilidad al menos $\exp(-L^8)$. La potencia de $L$ en (2) puede tomarse independiente de $P$.

## 2. Un cociente de determinantes

Para extremos enteros $p,q$ estrictamente decrecientes de longitud $j$, en un intervalo de longitud $T=U$ o $2U$, la probabilidad de orden estricto sin piso es
$$
      R(p,q)=
       \frac{\det[1/(q_b-p_a)!]_{a,b\le j}}
                           {\prod_{a\le j}1/(q_a-p_a)!}.          \tag{3}
$$
Suponemos $q_a\ge p_a$ e interpretamos los factoriales inversos de enteros negativos como cero. Basta aplicar el desarrollo por permutaciones a las probabilidades de transición sin condicionar los extremos. Las trayectorias que se encuentran se cancelan al intercambiar las colas de las dos primeras que se encuentran, con desempate fijo. Los saltos son unitarios y los tiempos distintos casi seguramente, así que sólo puede quedar la asignación ordenada. Las exponenciales y las potencias de $T$ se cancelan al dividir, lo que da (3).

Para $\alpha,\beta$ reales estrictamente decrecientes escribimos
$$
    D(\alpha,\beta)=\det[\exp(\alpha_a\beta_b)]_{a,b\le j},
       \qquad R_0(\alpha,\beta)
                      =e^{-\sum_a\alpha_a\beta_a}D(\alpha,\beta).
$$
En (3) fijamos $z$ real y ponemos
$$
              \alpha_a=(p_a-z)/\sqrt{\mu T},\qquad
              \beta_a=(q_a-z-\mu T)/\sqrt{\mu T}.
$$
Si sus módulos son $\le L^B$ para algún $B$ fijo, entonces para $L$ grande según $B$
$$
                  |R(p,q)-R_0(\alpha,\beta)|
                                           \le\exp(-L^{11}).     \tag{4}
$$
En efecto, para $v=q_b-p_a$ se tiene por Stirling
$$
    \log(1/v!)=c(\mu T)-(v-\mu T)\log(\mu T)
                    -\tfrac12(\beta_b-\alpha_a)^2
                                +O((1+L^{3B})/\sqrt U).
$$

Al tomar el cociente de cada producto con el diagonal, los dos primeros términos se cancelan y el exponente resultante sin el error es $\sum_a\alpha_a(\beta_{\pi(a)}-\beta_a)\le0$ por reordenación. Al sumar el error absoluto cuesta a lo sumo $C j! j (1+L^{3B})/\sqrt U$, lo que prueba (4). Aquí la hipótesis de escala permite trabajar con errores absolutos incluso antes de estimar la aceptación.

## 3. Integración positiva

Denotemos $\Delta(\alpha)=\prod_{a<b}(\alpha_a-\alpha_b)$. El cociente $D(\alpha,\beta)/\Delta(\alpha)$ es una integral positiva de funciones
$$
                           \exp\{\textstyle\sum_a\alpha_a w_a\},
                          \qquad \beta_j\le w_a\le\beta_1,
$$
con medida independiente de $\alpha$. Para verlo se extrae $\exp(\alpha_j\beta_b)$ de cada columna y se resta de cada columna anterior a la última la siguiente original. Al desarrollar por la última fila de ceros y un uno se obtiene
$$
 \frac{D(\alpha,\beta)}{\Delta(\alpha)}
    =\int_{\beta_1>v_1>\beta_2>\cdots>v_{j-1}>\beta_j}
            \exp\!\left(\alpha_j\left(\sum_b\beta_b-\sum_i v_i\right)\right)
        \frac{D(\alpha_{<j},v)}{\Delta(\alpha_{<j})}\,dv.           \tag{5}
$$
Se usó la integral de la derivada en cada columna, que aporta los factores $\alpha_a-\alpha_j$. La diferencia de sumas está entre $\beta_j$ y $\beta_1$. La fórmula se itera hasta una variable, cuando el cociente vale $\exp(\alpha_1\beta_1)$.

De aquí salen las dos cotas necesarias. Primero, si todos los módulos son $\le L^B$, y las brechas consecutivas en ambos vectores son $\ge \delta=\exp(-(P+1)L)$, entonces
$$
                          R_0(\alpha,\beta)\ge\exp(-L^{15/2}).     \tag{6}
$$

Para esta cota, en cada fila de integración de (5) se toma cada variable inmediatamente por debajo de la que ocupa su misma posición en la fila anterior, en un intervalo de longitud $\delta/(4j)$ desde esa variable hacia abajo. El intercalado se conserva porque el desplazamiento acumulado es a lo sumo $\delta/4$. Cada peso $w_a$ se aparta de $\beta_a$ en a lo sumo $Cj\delta$, así que el coste en el exponente después de dividir por $\exp(\sum\alpha_a\beta_a)$ es $\le C j^2 L^B\delta\le1$. El volumen es $(\delta/(4j))^{j(j-1)/2}$ y $\Delta(\alpha)\ge\delta^{j(j-1)/2}$. Esto prueba (6) para $j\le L^3$.

Segundo, si $\alpha'$ se obtiene sumando $b>0$ a las primeras $i$ entradas de $\alpha$ y dejando iguales las demás, la parte exponencial del cociente de las integrales se controla por (5). Se tiene
$$
   R_0(\alpha,\beta)
       \le \exp(2j b L^B)
              \frac{\alpha_i-\alpha_{i+1}}
                   {\alpha_i-\alpha_{i+1}+b}
                    R_0(\alpha',\beta)
                    \qquad(\|\beta\|_\infty\le L^B).             \tag{7}
$$
En efecto, las demás brechas del producto de Vandermonde no disminuyen, y tanto la integral como la normalización varían por factores entre $\exp(-j b L^B)$ y $\exp(j b L^B)$. Por simetría de $D$ y $R_0$ se admite el mismo cambio en el segundo argumento.

## 4. Orden y piso

Aplicamos (4) y (6) al intervalo completo con $z=x_1$, $T=2U$ y $B=A+2$. Por (1) se satisfacen las hipótesis. La probabilidad de orden es al menos $\tfrac12\exp(-L^{15/2})$.

Para un puente libre de $N$ saltos en un intervalo parametrizado por $[0,1]$, si $C(v)$ cuenta los saltos hasta $v$, entonces
$$
      \Pr\{\sup_{v\in[0,1]}|C(v)-Nv|\ge b\}
                             \le 4\exp(-c b^2/N)                 \tag{8}
$$
para $N\ge1$, $b>0$. En $[0,1/2]$ el proceso $(C(v)-Nv)/(1-v)$ es martingala, pues los tiempos restantes son condicionalmente uniformes en el intervalo restante. Las exponenciales de ambos signos multiplicados por $\theta>0$ son submartingalas positivas. Por la desigualdad maximal en una malla y la generatriz binomial en $1/2$, el costo de superar $b$ en módulo para la martingala es $\le2\exp(-\theta b+N\theta^2/2)$. Se optimiza y se pasa a mallas densas. Se trata la otra mitad por inversión, con límites laterales. Esto da (8).

Así, antes de condicionar, cruzar o tocar el piso con la última línea cuesta probabilidad $\le4\exp(-c L^{12})$ pues $y_j-x_j\asymp U$. Si $P_o$ denota la probabilidad de orden, la de orden y piso es $\ge P_o/2\ge\exp(-L^8)$.

## 5. Desplazar el bloque superior

Sea $B=A+10$ y $b_*=\lfloor\sqrt U\,L^{-B-6}\rfloor$. Sin orden ni piso, el vector central $v$ tiene masa $p(v)$ de binomiales independientes con tamaños $y_a-x_a$, parámetro $1/2$ y orígenes $x_a$. Restringimos al evento
$$
                       |v_a-(x_a+y_a)/2|\le L^6\sqrt U
                                       \quad(1\le a\le j),
$$
con pérdida de probabilidad $\le Cj\exp(-c L^{12})$ en esa ley libre. Para $v$ en dicha ventana y estricto, $p(v)R(x,v)R(v,y)$ es la masa con orden impuesto y sin normalizar, sin piso.

Si $l>b_*$ basta uno como cota en (2) aumentando la potencia. En caso contrario para cada vector de la ventana con $0<v_i-v_{i+1}\le l$, y cada entero $b_*\le b\le2b_*$, sumamos $b$ a las primeras $i$ entradas de $v$ y obtenemos $v'$. Este vector sigue siendo estricto y admisible para las dos mitades por (1). Tenemos $p(v)\le C p(v')$. En efecto, la razón de masas binomiales en un paso centrado en la ventana ampliada en $2b_*$ tiene logaritmo de módulo $O(L^6/\sqrt U)$ por el cociente de términos consecutivos. Se multiplican a lo sumo $2j b_*$ cocientes.

En las dos mitades usamos (4) con $B$ como aquí y orígenes espaciales $x_1,x_1+\mu U$, respectivamente. Todos los vectores reescalados tienen entradas de módulo $\le L^B$. Por (7) con desplazamiento $b/\sqrt{\mu U}$ en el argumento central de cada mitad,
$$
            R(x,v) R(v,y)\le C(l/b_*)^2 R(x,v')R(v',y)
                                                 +C\exp(-L^{11}).
$$
En efecto el costo exponencial de (7) es acotado y los cocientes de orden exactos son a lo sumo uno, lo que absorbe los errores absolutos de (4).

Se multiplica por $p(v)$, se promedia en $b$ y se suma en los vectores considerados. Un mismo $v'$ aparece a lo sumo $\lfloor l\rfloor$ veces porque $b=v'_i-v'_{i+1}-(v_i-v_{i+1})$ y el vector original queda determinado con $b$. Al sumar los errores absolutos se usa $\sum_v p(v)\le1$. Así el numerador, descartando el piso e incluyendo el fallo de ventana, es a lo sumo
$$
             C (l/b_*)^3 P_o+C\exp(-L^{11})+Cj\exp(-c L^{12}).
$$
Dividimos por la aceptación de §4. Se obtiene (2) porque $b_*\ge\sqrt U\,L^{-B-6}/2$. La división por una probabilidad pequeña afecta sólo a los errores absolutos. El factor cúbico se compara con el mismo $P_o$ que se usó en el denominador.

Todas las cotas son condicionales a los extremos y al piso de la hipótesis, sin imponer al interior que se cumpla una regularidad adicional. La escala inferior para $U$ permite, por ejemplo, fijar $L$ y llevar $U$ a infinito antes de hacer crecer $L$.
