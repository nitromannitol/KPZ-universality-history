# Búsqueda adaptativa en una lámina de ancho creciente

**15 de diciembre de 2026. Objetivo B.** Controlamos una banda completa, sin pago en el exponente temporal por la precisión pedida. Se consultan en las dos mitades de la lámina todos los extremos necesarios pero sólo parte de las abscisas de corte. Las consultas de la vez siguiente dependen de las respuestas ya recibidas. Para justificar el procedimiento sumaremos sobre los posibles conjuntos de abscisas de corte y usaremos una cota inferior por transcripciones que admiten perturbaciones en la referencia.

## 1. Resultado

Para $1\le Y\le n^b$, $1\le D\le3Y$ escribamos
$$
            \mathcal B=\{(x,y):|x|,|y|\le Y,\ |x-y|\le D\}.
$$
Sean $b,J,\eta>0$ fijos y usemos las mismas unidades, fase y direcciones que en [386]. Si
$$
                         \log\log K\ge n^\eta Y^3 D^6,             \tag{1}
$$
para $n$ grande existe un acoplamiento de la semilla $A$ y la lámina $R$ de duración uno con
$$
   \boxed{\displaystyle
      \Pr\{\sup_{\mathcal B}|A(x;y)-R(x;y)|>n^{-J}\}\le C n^{-J}.} \tag{2}
$$
Vale en el mismo acoplamiento con el piso, con igual cota aumentando $C$. La falta de acceso se cuenta como fallo para el crudo. Las constantes y umbrales pueden depender de $b,J,\eta,c_0$. El acoplamiento se puede levantar a las losas completas en sus respectivas leyes, y efectuar por separado en intervalos independientes.

La hipótesis sobre $D$ es una convención útil para emplear (1). También se obtiene el control del cuadrado completo con $D=2Y$. A diferencia de [386], el conjunto objetivo ahora es continuo. No se requiere comparación de matrices condicionada en respuestas anteriores.

## 2. Preparación de las consultas

Fijemos $0<\xi<\min(1/100,\eta/100)$ y $A_0=100(1+b+J)$. Llamemos rápido a un costo de probabilidad $\le C_s n^{-s}$ para todo $s>0$ fijo. Se permiten uniones polinómicas en $n$. En particular (1) hace que $K$ sea mayor que cualquier potencia fija de $n$ y los parámetros de [383] aplican también en las mitades.

Cubrimos $[-Y,Y]$ por $\le C Y/D$ intervalos de longitud $D$ con centros $u_j$. Elegimos una malla determinista en $[-Y,Y]$ con extremos incluidos y paso a lo sumo $n^{-A_0}$, con una cantidad polinómica de puntos. Para el intervalo $j$ se consideran los pares de la malla con
$$
                     |x-u_j|,|y-u_j|\le 3D .
$$
Así cada pareja de $\mathcal B$ se puede aproximar en la malla entre las consideradas, a distancia a lo sumo $n^{-A_0}$. Por [383, (1)–(2)] en duración total, salvo fallo rápido el error de esa sustitución en cada campo es $\le n^{-J}/20$, incluyendo acceso. Se usa un $\epsilon$ suficientemente pequeño según $b,J$ y Markov a orden alto para el costo de raíz, y $O(Y n^{-A_0})$ para la parte determinista.

Para cada pareja de malla sea
$$
   H_{x,y}(z)=P_{0,1/2}(x;z)+P_{1/2,1}(z;y),\qquad P=A,R.
$$
Por composición exacta el supremo en $z$ da $P_{0,1}(x;y)$. Para OSBD se componen los crudos, cada uno con los índices de [381, §5]. Se consultarán los valores con piso de las mitades que coinciden con aquéllos en el acierto de acceso. En la referencia se usan los valores continuos.

Tomemos $R_0=D n^\xi$. Para $n$ grande rige lo siguiente en cada uno de los modelos salvo fallo rápido.

1. Para todas las parejas de la lista $j$, el supremo se obtiene restringiendo a $I_j=[u_j-R_0,u_j+R_0]$. Hay acceso simultáneo en esas cajas y en la lámina completa para las consultas. En efecto la referencia de comparación es el valor en $z=x$, de costo inferior $-C D^2-n^\xi$ por [383] aplicado en $[-4Y-2R_0,4Y+2R_0]$ y por (2) de esa nota. Usamos el dominio de tiempos $0,1/2,1$. En $|z-u_j|>R_0$, [361] en la losa total con traslación por el centro de la caja da en cada mitad una cota superior
$$
       C Z_j(1+|z-u_j|)^{1/4}
                -d_0\min(|z-u_j|^2,K^{1/3}|z-u_j|),
$$
   con $Z_j$ de momentos uniformes. Basta usar que los extremos están a distancia $\le3D$ del centro, $R_0\gg D$, y el error de red es $O(K^{-2/3})$. Para la referencia vale la misma cota sin el mínimo, por [289, (2)] y suma sobre cajas unitarias con el peso en las dos abscisas. En $Z_j\le n^\xi$ la pérdida domina los errores y el candidato $z=x$. El factor polinómico de las cajas se paga con momentos altos.
2. Dividimos $I_j$ en intervalos de igual longitud $q_0\in[1/(2R_0^2),1/R_0^2]$ y hacemos bisecciones sucesivas hasta el primer $q_s=2^{-s}q_0\le n^{-A_0}$. Si $q_0$ ya satisficiera la cota bastaría ese nivel. Para todo nivel, el módulo de $H_{x,y}$ en cada celda de ancho $q$ es
$$
                            \le n^\xi\sqrt q .                     \tag{3}
$$
   En la parte determinista de cada mitad la variación cuesta $C R_0 q\le C\sqrt q$ por [383, (2)]. En la parte aleatoria, para obtener en (3) el precio indicado se usa (1) de la misma nota con radio $4Y+2R_0$, $a=q$, $b=0$ en su notación, y $\epsilon$ tan pequeño que $(4Y+2R_0)^\epsilon q^{-\epsilon/2}=o(n^{\xi/2})$ incluso en el último nivel. Se toma el orden del momento grande según la probabilidad deseada y se une en $O(\log n)$ niveles. Los centros y las mallas son deterministas.

Las cajas se pueden trasladar y volver a unidades de duración propia en estos cálculos. Sólo se usa composición en el mismo marco total, incluida la misma partición de filas en ambas caras del corte.

## 3. Decisión de las bisecciones

Para todo origen o destino de la malla, y cada corte posible en el centro de una celda de cualquiera de los niveles de su caja, preparamos una consulta a la mitad correspondiente. Se pueden usar todas las combinaciones en cada caja. Hay a lo sumo $n^{b_1}$ consultas primitivas para cierta constante $b_1$ según $b,J,\xi$, incluidas las etiquetas de caja, y a lo sumo ese número de celdas posibles, aumentando $b_1$.

Redondearemos cada valor de una mitad a una malla de valores de paso $\gamma=n^{-2A_0}$, con una misma traslación uniforme en $[0,\gamma)$ independiente del campo en cada ley marginal. Después de acoplar no se pide independencia de la pareja conjunta. Se usa redondeo hacia abajo. Hasta el último nivel el error por la suma de los dos redondeos es a lo sumo $2\gamma=o(\sqrt q)$. El algoritmo sólo usa esos valores redondeados para decidir las celdas siguientes.

* En cada caja se empieza con todas las celdas iniciales. En cada nivel se consultan los centros de las celdas presentes para todas las parejas de la caja. Para cada pareja se calcula el máximo actual de las sumas redondeadas.
* Se conservan aquellas celdas presentes para las que alguna de las parejas da en su centro una suma redondeada a distancia $\le4 n^\xi\sqrt q$ de su máximo actual. Se pasa a los dos hijos de cada celda conservada. En el último nivel se devuelve el máximo actual para cada pareja.
* Se fija un tope global $k_0=\lceil n^{10\xi}Y D^2\rceil$ en el número de centros consultados, contándolos con sus etiquetas aunque coincidan. Si la siguiente tanda lo excediera, se interrumpe devolviendo un símbolo de fallo. El orden de procesamiento es determinista.

Sin interrupción y en el acierto de §2, cada máximo actual para cada pareja está a distancia $\le n^\xi\sqrt q+2\gamma$ del supremo completo y por debajo de él. En efecto la celda que contiene un maximizador se conserva en cada nivel. En OSBD hay finitos valores en el compacto accesible, y en la referencia hay continuidad. Por (3) el centro pierde a lo sumo la tolerancia indicada, menor que la de conservación. En el último nivel el error es $\le n^{-J}/20$.

Sólo necesitamos acotar el fallo por tope en la referencia. En ella cada celda conservada contiene un punto a distancia $\le6 n^\xi\sqrt q$ del máximo completo de una pareja de la caja. En cada nivel se puede aplicar [385, (2)] después de trasladar por $u_j$, con $R=R_0$, $a=6 n^\xi$, $h=q$. Las parejas están en radio $3D\le R_0$ para $n$ grande. El número de celdas iniciales por caja cuesta $C R_0^3$, y para pasar al siguiente nivel basta dos veces el conteo de [385]. En el acierto, aun sin límite de consultas, el número total queda dominado por una variable de norma $p$ a lo sumo
$$
              C_p (Y/D) R_0^3 n^{2\xi}(\log n)^2
                         \le C'_p Y D^2 n^{5\xi}(\log n)^2 .
$$
No se requieren momentos condicionados en el acierto. Por Markov con $p$ suficientemente grande el tope sólo se alcanza con probabilidad rápida. Esto vale también para cualquier valor fijo del desplazamiento de redondeo.

## 4. Comparación de los resultados de la búsqueda

Una transcripción es la lista de celdas consultadas con sus etiquetas y los **índices enteros** de cada una de las respuestas redondeadas, junto con el indicador de interrupción. Para fijar el resultado numérico se conservará el desplazamiento común. A desplazamiento fijo, si para la transcripción de un campo se dan en otro campo exactamente los mismos índices de todas las consultas que figuran en ella, la búsqueda determinista reproduce la transcripción completa por inducción.

La cantidad de posibles conjuntos $\mathcal S$ de celdas etiquetadas consultadas, sin contar las respuestas, es a lo sumo
$$
                       \exp(C_4 k_0\log n)
$$
por el tamaño de la lista de celdas posibles. Fijemos
$$
                 h_*=(C_4+2J+10) k_0\log n,\qquad
                 \beta=n^{-J_1},\qquad
                 J_1>2A_0+b_1+2J+10 .
$$
A cada $\mathcal S$ fijo se le asignan todas las consultas de sus centros en ambas mitades. Las leyes de los dos vectores de respuestas, en un modelo y en el otro, se pueden acoplar de modo que su diferencia en norma uniforme sea $\le\beta$ salvo probabilidad $\le 2 e^{-h_*}$. En efecto en la primera mitad contamos destinos distintos y en la segunda orígenes distintos. Hay a lo sumo $k_0$ en cada una y las separaciones en unidades de la mitad son $\le C R_0$. El radio, el número total de consultas y $h_*$ son polinómicos en $n$. Se usa [386] en las unidades de $K/2$ con las fases correspondientes, $J_1$ y un nuevo exponente polinómico fijo que domine los del radio, el número de consultas y $h_*$. En efecto
$$
    \begin{aligned}
       k_0^3+k_0^2(h_*+C R_0^3)
                    &\le C n^{30\xi} Y^3 D^6\log n ,\\
       \log\log(K/2)&\ge \tfrac12 n^\eta Y^3D^6 .
    \end{aligned}
$$
En la primera línea se usa $D\le3Y$. El factor adicional $(\log n)^4$ y toda constante de [386] son absorbidos en (1). Se pueden multiplicar los dos acoplamientos por independencia de las mitades en cada ley. Esto se hace con $\mathcal S$ fijado de antemano y sin ningún condicionamiento en la búsqueda.

Llamemos segura a la referencia si todas sus respuestas **posibles** en la lista primitiva distan más de $\beta$ de las fronteras de redondeo. Promediando sólo en el desplazamiento, la probabilidad de inseguridad es $\le 2n^{b_1}\beta/\gamma$. Para cada desplazamiento fijo y cualquier conjunto $E$ de transcripciones completas, tenemos
$$
 \begin{aligned}
  &\Pr_A\{\text{transcripción en }E,\ \text{conjunto }\mathcal S\}\\
  &\qquad\ge
   \Pr_R\{\text{transcripción en }E,\ \text{conjunto }\mathcal S,\
                        \text{referencia segura}\}-2e^{-h_*}.
 \end{aligned}                                                       \tag{4}
$$
En efecto para el vector de $\mathcal S$ basta exigir seguridad en ese vector, que da un suceso mayor que el usado a derecha. En el acierto del acoplamiento anterior todos sus redondeos coinciden. El hecho de terminar en $\mathcal S$ con una transcripción de $E$ se decide mediante esas respuestas, simulando hasta que se pida algo ajeno al conjunto o hasta terminar. En particular (4) no supone que el acoplamiento tenga ninguna consistencia entre distintos $\mathcal S$.

Al sumar (4), las masas de transcripciones con conjuntos distintos son disjuntas de cada lado. El costo de inseguridad se paga una sola vez y la suma de los fallos exponenciales es $\le C n^{-2J-5}$. Así la distancia en variación total de las transcripciones condicionalmente en el desplazamiento, promediada en él, es $\le C n^{-2J-5}$. Se acoplan por la masa común a desplazamiento igual. Se puede hacer mediblemente porque el espacio de transcripciones es numerable y las probabilidades condicionadas en el desplazamiento son medibles. La elevación a los campos usa las leyes condicionales regulares de los relojes y del paisaje, en espacios estándar de Borel.

En el acoplamiento resultante la interrupción y los fallos de §2 en cualquiera de las dos leyes cuestan en conjunto $O(n^{-2J})$ por las marginales, la cota para la referencia y la comparación de transcripciones. Si coinciden las transcripciones sin interrupción, los máximos devueltos son iguales para cada pareja de malla. Las cotas de §§2–3 transfieren esa igualdad a (2) en todo el dominio. $\square$

El paso (4) es esencial para los exponentes. Una comparación por cada lista de **valores** en la transcripción exigiría una probabilidad de fallo mucho menor. Tampoco se puede pagar un error aditivo $n^{-J_1}$ por cada conjunto $\mathcal S$. Ese error es un radio de aproximación, absorbido mediante la seguridad de los redondeos.
