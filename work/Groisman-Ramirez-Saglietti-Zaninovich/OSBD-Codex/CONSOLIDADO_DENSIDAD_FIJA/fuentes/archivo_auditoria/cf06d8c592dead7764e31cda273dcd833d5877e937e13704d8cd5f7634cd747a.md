# Diferencias mixtas y alturas simultáneas en el paisaje

## 1. Por qué importa la compatibilidad temporal

Escribimos $R$ para el paisaje dirigido estándar. La traslación por una misma constante de [N371](trasladar_paisaje.md) exige una losa común. El contraejemplo que sigue fue propuesto en su revisión independiente. Tómense en un mismo compacto las observaciones
$$
      R(0,0;z,1),\qquad R(z,1;0,2)\quad(|z|\le B),
         \qquad R(0,0;0,2).
$$
Sea $F$ el valor directo menos el máximo de la suma de los dos primeros con el mismo $z$. La composición da $F\ge0$, y $\mathbb P(F=0)$ tiende a uno al aumentar $B$ por existencia de un maximizador. Al sumar $\delta>0$ a cada observación se tiene $F\mapsto F-\delta$. El evento $F<0$ separa las dos leyes con distancia al menos $\mathbb P(F=0)$, positiva para $B$ fijo grande, independientemente de $\delta$. Esto no afecta la comparación de rectángulos mixtos de N371, que agrupa las desigualdades antes de acotar las franjas.

Estudiamos desplazamientos que respetan la composición. Fijamos $m$ intervalos interiores de tiempo
$$
          u_1<v_1<u_2<v_2<\dots<u_m<v_m .
$$
Sea $\mathcal K$ un compacto de consultas $q=(x,s;y,t)$ con $s<t$. Ningún tiempo extremo de una consulta pertenece a la unión de los $[u_i,v_i]$. Sea $O$ la colección completa de las restricciones de $R$ a cada uno de los $m+1$ intervalos exteriores cerrados, incluidas las semirrectas. En todo el texto las restricciones de paisaje se entienden en duraciones positivas, con topología uniforme sobre compactos.


Definamos $a_i(q)=\mathbf1_{\{s<u_i<v_i<t\}}$, continua en $\mathcal K$. Para $g$ una función de un campo y el exterior, sea
$$
         \Delta_i^h g(f,o)=g(f+h a_i,o)-g(f,o).
$$

**Teorema.** Hay una constante finita $C$ tal que para cualesquiera $h_1,\dots,h_m\in\mathbb R$ y todo test boreliano real $|g|\le1$,
$$
  \left|\mathbb E\left[
      (\Delta_1^{h_1}\cdots\Delta_m^{h_m}g)(R|_{\mathcal K},O)
                       \right]\right|
                   \le C\prod_{i=1}^m |h_i| .
      \tag{Diferencias mixtas}
$$
Se obtiene la misma cota para cualquier subcolección de operadores, con el producto correspondiente. Las constantes pueden elegirse según $m$, una cota de las posiciones y tiempos, y una cota inferior positiva de las duraciones en $\mathcal K$, las longitudes de los intervalos interiores, sus separaciones y sus distancias a los tiempos extremos de las consultas. Para subcolecciones basta incorporar los tramos omitidos al exterior y proyectar.

La desigualdad con un solo operador es una estimación de variación total. El producto de los pasos en (Diferencias mixtas) requiere más que la suma de tales estimaciones. En §4 obtendremos una cota para la densidad condicional conjunta y en §5 una aplicación a grafos de tiempos.


## 2. Comparar medidas antes de tomar máximos

Usamos primero un hecho de medida. En un espacio de probabilidad $(\Omega,\mu)$ sea $T$ una aplicación inyectiva medible con imágenes medibles y sea $w\ge0$ tal que
$$
             \mu(TB)=\int_B w\,d\mu
$$
para todo medible $B$. Ponemos $\nu=T_*\mu$. Si $E$ satisface $\mathbf1_E\circ T=\mathbf1_E$, se cumple
$$
              |\nu-\mu|(E)\le 2\int_E(1-w)_+\,d\mu ,
               \tag{Pérdida}
$$
donde las barras denotan la medida de variación de una diferencia firmada. En efecto $\nu(E)=\mu(E)$ y para $B\subset E$,
$$
       \nu(B)-\mu(B)\le
            \mu(T^{-1}B)-\mu(T(T^{-1}B))
                      \le\int_E(1-w)_+\,d\mu .
$$
Se duplica el control de la parte positiva. Esto también cubre las regiones de la llegada sin preimagen.

En un producto de $m$ espacios con las mismas hipótesis, más un exterior independiente de ley $\lambda$, supongamos que $E$ es invariante en el sentido anterior al actuar con cada $T_i$ sobre su coordenada. Escribamos $\mathbb P=\bigotimes_i\mu_i\otimes\lambda$. Por (Pérdida) aplicada a las secciones, para $|f|\le1$,

$$
 \begin{aligned}
  \left|\int \mathbf1_E f\,d\left(\bigotimes_i(\nu_i-\mu_i)\otimes\lambda\right)\right|
    &\le \int\mathbf1_E\,d\left(\bigotimes_i|\nu_i-\mu_i|\otimes\lambda\right)\\
    &\le 2^m\,\mathbb E\left[\mathbf1_E\prod_i(1-w_i)_+\right]\\
    &\le 2^m\,\mathbb P(E)^{1/2}\prod_i\|(1-w_i)_+\|_{L^2(\mu_i)} .
 \end{aligned}
       \tag{Pérdida conjunta}
$$
En la segunda línea se reemplaza una medida por vez. Los pesos que ya se introdujeron son funciones de otras variables. La última desigualdad usa Cauchy–Schwarz y la estructura de producto. Este paso evita perder factores de $h_i$ al descartar una caja de gran radio.

Apliquemos esto a una hoja finita sobre $[-D,D]^2$ de [N371 §§3–4](trasladar_paisaje.md), $D\ge1$. El espacio es el de las curvas continuas estrictamente ordenadas en el intervalo de [N361](trasladar_hoja.md). Se toma $T$ igual a $\Theta_k$ en $K_n=k$ para **todos** los $k=1,\dots,n$ con rampa de altura $0<h\le1$. Es una aplicación medible e inyectiva porque conserva $K_n$. Las imágenes son medibles por partición finita y traslación en el espacio ambiente de curvas. En (Densidad) de N361,
$$
        w=\exp\{-V_{K_n}-K_n h^2/2\}.
$$


Con el control simultáneo de §4 de N371,
$$
       (1-w)_+
          \le \mathbf1_{\{K_n>b\}}+C h(D(K_n\wedge b)+U_n)
$$
para todo entero $b\ge1$ con $\sup_n\mathbb E U_n^2<\infty$. Tomamos primero límite superior en $n$, después $b\to\infty$. Por (Profundidad exponencial) y (Truncación) de N371 queda
$$
                 \limsup_n\|(1-w)_+\|_2\le C D^4 h .
                 \tag{Pérdida cuadrática}
$$
El límite se refiere al costo de una caja fija. En particular no se necesita controlar $\sup_n\mathbb E K_n^2$.

## 3. Retirar las cajas de todas las losas

Para una consulta $q$ escribimos $I(q)=\{i:a_i(q)=1\}$. Descomponemos su intervalo temporal en los $[u_i,v_i]$ que cruza y las porciones exteriores intercaladas, incluyendo la primera y la última. La suma de los valores del paisaje correspondiente a posiciones intermedias $z=(p_i,r_i)_{i\in I(q)}$ en los cortes $u_i,v_i$ se denota por $H(q,z)$. Es continua para cada patrón $I(q)$, con $q$ en un compacto abierto y cerrado relativamente a $\mathcal K$. Sea $Z_D(q)$ el máximo restringido a $\|z\|_\infty\le D$. Si $I(q)$ es vacío, usamos $Z_D(q)=R(q)$. Por independencia en tiempos los campos en los $m$ intervalos interiores son mutuamente independientes e independientes de $O$. Esto rige simultáneamente por refinamiento de particiones como en N371 §5.


Si $z_0=x,z_{2j+1}=y$ y $j=|I(q)|$, con los $z_l$ intermedios ordenados por tiempos $\theta_l$, la suma de costos parabólicos positivos
$$
                \sum_{l=1}^{2j+1}\frac{(z_l-z_{l-1})^2}{\theta_l-\theta_{l-1}}
                         \ge c\|z\|_\infty^2-C
$$
por Cauchy–Schwarz hasta el índice de mayor módulo. Todos los tiempos de paso tienen duración acotada y separada de cero. Por [DOV v7, proposición 10.6 y corolario 10.7](https://arxiv.org/pdf/1812.00309v7#page=59), el error total respecto de las parábolas es a lo sumo $U(1+\|z\|_\infty)^{1/4}$ con $U$ de todos los momentos. Por lo tanto $Z_D=R|_{\mathcal K}$ para $D$ suficientemente grande casi seguramente, usando la composición simultánea. Y para $M>0$,
$$
 \mathbb P\{\exists q,z,\ \|z\|_\infty\ge D,\ H(q,z)\ge H(q,0)\}
                             \le C_M D^{-M}.
$$
Se omiten en el evento las consultas sin cortes.

Para comparar $Z_D$ con $Z_{2D}$ sustituimos conjuntamente cada hoja central $i$, de duración $d_i=v_i-u_i$, por la versión finita independiente en unidades de espacio $d_i^{2/3}$ y altura $d_i^{1/3}$, en el cuadrado normalizado de radio $D_i=\max(1,2D d_i^{-2/3})$. Usamos las mismas réplicas en los dos recortes. Denotamos por superíndice $n$ la construcción resultante. Para $0<h_i\le d_i^{1/3}$, usamos en cada hoja la transformación de §2 con altura $h_i d_i^{-1/3}$. Cada una aumenta $H^n(q,z)$ en $h_i a_i(q)$ en toda la caja. En particular

$$
       E_n=\{\exists q,z,\ D\le\|z\|_\infty\le 2D,\
                                  H^n(q,z)\ge H^n(q,0)\}
$$
cumple la invariancia de §2 en cada coordenada. La condición es cerrada por continuidad y compacidad para cada uno de los finitísimos patrones. La convergencia conjunta por independencia, continuidad y [DOV, teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=3) da $\limsup_n\mathbb P(E_n)\le C_M D^{-M}$.

Sea $\Delta=\prod_i\Delta_i^{h_i}$ y $g$ continuo acotado en módulo por uno. Para estudiar
$$
       \mathbb E\big[(\Delta g)(Z_{2D}^n,O)-(\Delta g)(Z_D^n,O)\big]
$$
se inserta $\mathbf1_{E_n}$, pues fuera de $E_n$ ambos campos coinciden. Para cada uno de los dos sumandos con indicador, se expande $\Delta$. Cada término usa la ley imagen en las coordenadas que se trasladan, gracias a la invariancia de $E_n$ y al aumento exacto del campo bajo esas transformaciones. Por multilinealidad, cada sumando con indicador es la integral del lado izquierdo de (Pérdida conjunta) antes del valor absoluto, usando $f=g(Z_{2D}^n,O)$ o $f=g(Z_D^n,O)$. Aplicando esa cota y (Pérdida cuadrática), y pasando al límite en la diferencia original **sin** indicador, se tiene
$$
       |\mathbb E[(\Delta g)(Z_{2D},O)-(\Delta g)(Z_D,O)]|
                \le C_M D^{4m-M/2}\prod_i h_i .
$$


Para $Z_1$ se usa el suceso seguro. Se suman los costos en $D=2^j$, $j\ge0$, con $M>8m$, y se pasa al campo completo. Para un paso negativo sirve el paso positivo con un test trasladado y signo cambiado. Para un paso largo se suman incrementos iguales de longitud suficientemente pequeña, con tests trasladados. Las operaciones conmutan, y el producto de longitudes totales es la suma de los productos de longitudes parciales. Se concluye por regularidad de medidas finitas en estos espacios polacos, pues la combinación firmada de leyes ya es una medida finita antes de estimarla.

## 4. Densidades condicionadas

Sea $A:\mathbb R^m\to C(\mathcal K)$ la aplicación $A z=\sum_i z_i a_i$. Supongamos que es inyectiva. Sean $X=X(f,o)$ un vector boreliano y $Y=Y(f,o)$ con valores en un espacio boreliano estándar, tales que para todo $z\in\mathbb R^m$
$$
   X(f+A z,o)=X(f,o)+z,\qquad
   Y(f+A z,o)=Y(f,o).
$$
En particular se puede elegir $Y=(f-A X(f,o),o)$. Al observar $(f,o)=(R|_{\mathcal K},O)$ se cumple
$$
         \operatorname{Ley}(X\mid Y)(dx)=p_Y(x)\,dx
             \quad\text{c.s.},\qquad
         \mathbb E\|p_Y\|_\infty\le C .
         \tag{Densidad conjunta}
$$


En efecto, para vectores reales $b$ elegidos mediblemente en función de $Y$, usamos
$g=\prod_i\mathbf1_{\{X_i\le b_i(Y)\}}$. Para $h_i>0$, la diferencia mixta es $(-1)^m$ por el indicador de que $X_i\in(b_i(Y)-h_i,b_i(Y)]$ simultáneamente. Por (Diferencias mixtas), la probabilidad de tal caja es a lo sumo $C\prod_i h_i$.

Para la ley condicional regular $\mu_Y$ de $X$ pongamos
$$
        B_j(Y)=\sup_{Q}\frac{\mu_Y(Q)}{|Q|},
$$
sobre cubos de la partición diádica de paso $2^{-j}$, abiertos por la izquierda y cerrados por la derecha, $j\ge0$. Eligiendo el cubo de mayor masa en cada sublista inicial de una enumeración, y pasando al límite, obtenemos $\mathbb E B_j(Y)\le C$. Además $B_j$ es no decreciente por subdivisión. Su límite $B$ tiene media a lo sumo $C$ y $\mu_Y\le B(Y)\,dx$ en los cubos diádicos, luego en todos los borelianos por generación en cada cubo unidad. Se puede tomar una versión conjuntamente medible de la densidad por diferenciación en la partición diádica, o por Radon–Nikodym en el producto. La norma esencial también se obtiene como el supremo de los promedios diádicos. Esto prueba (Densidad conjunta). Si la suma a $X$ fuera $Pz$ con $P$ una matriz cuadrada invertible, basta trabajar con $P^{-1}X$. El precio en la cota de densidad es el factor $|\det P|^{-1}$.


## 5. Un grafo de tiempos

Fijemos tiempos distintos $t_0<\dots<t_r$ y un grafo simple con esos vértices sin ciclos en el grafo no orientado. Para cada una de sus $m\ge1$ aristas $e=(i,j)$, $i<j$, elijamos un conjunto compacto no vacío $D_e$ de pares espaciales en una caja acotada, y pongamos
$$
          R_e=(R(x,t_i;y,t_j))_{(x,y)\in D_e}.
$$
En cada arista observamos una altura $H_e=\Phi_e(R_e)$ donde $\Phi_e$ es cualquier funcional boreliano real con $\Phi_e(f+b)=\Phi_e(f)+b$ para toda constante $b$. En particular se permiten valores puntuales, supremos e ínfimos con niveles, aun si los conjuntos de posiciones se solapan entre aristas.

**Corolario.** El vector $(H_e)_e$ tiene una densidad conjunta acotada. Incluso al fijar los campos $(R_e-H_e)_e$, la densidad condicional tiene norma esencial máxima acotada en media. Las cotas son uniformes en las regiones y los funcionales con tiempos en un compacto, separación mínima positiva y una caja espacial común fija.

En efecto, la matriz que lleva los incrementos $z_l$ entre tiempos consecutivos al vector de incrementos acumulados por arista tiene filas
$$
          P_{e l}=\mathbf1_{\{i<l\le j\}},\qquad 1\le l\le r .
$$
Es sobreyectiva. Dados valores arbitrarios en las aristas, se integra su diferencia en los vértices fijando un potencial por componente y avanzando desde allí según el único camino del árbol. Basta usar como $z_l$ las diferencias entre vértices consecutivos de la lista ordenada. Recíprocamente un ciclo impondría una relación por suma con signos. Esta última observación se refiere al rango, sin concluir singularidad de una ley de alturas puntuales por el solo hecho de existir un ciclo.


Seleccionamos $m$ columnas que dan una matriz invertible de determinante entero no nulo. En cada intervalo de tiempos correspondiente elegimos el tercio central cerrado como losa interior. Con $\mathcal K$ la reunión de las aristas, la acción en las alturas es precisamente la submatriz seleccionada. Por (Densidad conjunta) con los campos reanclados como $Y$ se obtiene la conclusión. Se puede añadir el exterior de las losas elegidas a lo observado. La separación y el horizonte acotan asimismo el número de vértices.

