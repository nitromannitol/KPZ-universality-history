# Revisión independiente de [299] · Excursiones y defectos en las caras

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [299](299_excursiones_bajas_y_defectos_en_cada_cara.md), SHA-256 705084350ae9db7259ce88025da8472dc6471c39975d6dccef3a3ac86fd05eb1. Se sostienen (1)–(6) para $0\le x\le1$, con $k\ge1$ en la descomposición por excursiones. No encontré una implicación inválida. El vértice tiene multiplicidad uno en los productos de núcleos. La prueba inicial que se aplica allí sí depende de la cara, como exige (1).

Usé [294, §§2–4](294_estados_en_el_corte_y_leyes_separadas_de_los_signos.md), 86ac90d916ae0b6e, [296, §2 y (4)](296_expansion_del_ahorro_positivo_de_dos_vecinas.md), 532bef282c566011, y [297, §1](297_puentes_entre_los_ejes_de_la_pareja.md), debf8022a71c7599. Los identificadores breves son prefijos SHA-256. A $x=0$ la ley de partida es la transformada crítica de [294, (4)]. No se requiere distribuir los estados iniciales con una ley de probabilidad a $q=1$.

## 1. Etiqueta virtual y signo de las dos diferencias

Desde $j=0$, la etiqueta virtual de $Q$ sólo agrega a la lista de costos el número de letras $P$ estrictamente anteriores a cada $P$ etiquetada. Su mínimo es $W$. La etiqueta virtual no altera $i,j,y$, no aporta tasa y tampoco añade una unidad al costo. Esto vale incluso en $B_0$. Como $j(w-)\le P(w-)$, la condición $V\ge k$ implica $W\ge k$. Cada par real cuesta al menos los déficits después del $Q$ y antes de la $P$, respectivamente. Así las pruebas individuales implican las de pares en las dos caras y $\Delta\ge0$. El proceso $(i,j)$ no usa $y$ ni el cuarto reloj, tampoco bajo la transformación, lo que confirma la independencia de $a_{A,k}$ respecto de $m$.

Por [294, (8)] para $m\ge1$ obtuve los siguientes datos. Los superíndices indican la mitad de la recta en su orientación hacia afuera.

| Estado | Pasado y futuro | Pérdida nula | Otra pérdida individual | Pérdida doble |
|---|---|---|---|---|
| $(m,0)$ | $A_m,B_m$ | $d'_1$ | $\min(U^-,1+V^+)$ | $\min(D^-,1+D^+,1+W^+)$ |
| $(0,m)$ | $B_m,A_{m-1}$ | $d'_2$ | $\min(V^-,1+U^+)$ | $\min(D^-,1+D^+,W^-)$ |

En la primera fila $y_0^-=m>0$ y la primera $P$ del pasado tiene etiqueta, con $j=0$ inmediatamente antes por supervivencia. En la segunda la caída central está etiquetada y consume una unidad. Para $m=1$ el inicio futuro es $A_0$ y no se impone $W^+\ge k-1$.

La parte negativa es la pérdida doble menos la otra pérdida individual. Tomando las colas en $k\ge1$ y usando la independencia condicional de las mitades salen los dos productos de pares menos los dos productos individuales. En ambos se aplica $b_A b_B-a_Aa_B=\Delta_A b_B+a_A\Delta_B$ con sus respectivos índices. Es (2), incluido $k=1$ pues $a_{U,0}=b_{U,0}=1$. La suma en $k$ converge por [294, (6)]. Para recuperar la contribución en $j^-$ de [294, (7)] se multiplica por $q^4(m+1)q^m$ y se suma en $m\ge1$ a $q<1$. En $j^+-j^-$ entra restando. La identidad por estado crítico no presupone que se pueda derivar esta última suma en el punto crítico.

## 2. Localidad exacta de la prueba

Para etiquetas $v<w$ de $Q,P$, respectivamente, y un corte $v\le t<w$ en la orientación de la mitad, el costo es
$$
 j(v)+P(w-)-P(v)=j(t)+Q(t)-Q(v)+P(w-)-P(t).
$$
La fórmula sigue valiendo con $v=0$ virtual. Un corte alto entre ambas etiquetas basta para que el par pase la prueba. El intervalo de cortes incluye el lado posterior de la bajada y el anterior de la subida. De ahí la necesidad de incluir ambas letras al probar una excursión. Después del primer acceso a $k$ cualquier par con la etiqueta virtual cuesta ya al menos $k$. Esta etiqueta no reaparece en $L$ ni en $F$.

En cada corte bajo con $i>0$, el último $Q$ de ese tramo, admitiendo el virtual inicial en $B$, está etiquetado. En los tramos no iniciales existe la bajada de entrada y un $Q$ sin etiqueta deja $i=0$, desde donde sólo $N$ vuelve a hacerlo positivo. En el primer tramo de $A$ se parte con $i=0$. Si además $y>0$, la próxima $P$ tiene etiqueta y existe a más tardar en la subida de salida. Con esas dos etiquetas los dos conteos adicionales de la fórmula son cero. La contradicción obliga a $iy=0$. La bajada no disminuye $i$ y conserva $y$, la subida conserva $i$ y no aumenta $y$. Por tanto los extremos altos inmediatos también están en $\mathcal S$.

La condición de ejes por sí sola perdería información. Por ejemplo desde el vértice alto con $k=1$, la palabra $N,E,N',P$ permanece en los ejes y viola la prueba de pares a costo cero. El texto conserva la prueba completa. Para la prueba individual en $A$, toda entrada desde arriba debe ser por $E$ con $i=0$ y en el tramo bajo no se admite $N$. Para la de $B$, cualquier $y>0$ abajo fuerza una $P$ etiquetada con partida baja, prohibida, y la bajada de entrada conserva $y$. Esto justifica restringir los dos extremos a la cara propia para las individuales. No hay exigencia de permanecer en esa cara durante el puente alto.

## 3. Pesos ordinarios, longitudes e inversión

Sea $d=2+2\mu$. Una palabra alta de largo $r$, con producto de tasas $p$, aporta $p/d^{r+1}$ a $G$ al integrar $e^{-dt}t^r/r!$. Incluye la palabra vacía con peso $1/d$. Una excursión baja completa de largo $l$ y producto de tasas $p'$ aporta $p'/d^{l-1}$ a $L$ por la tasa de entrada. El producto de ambos pesos es la probabilidad ordinaria de la palabra concatenada. En $M$ se parte ya en $j=0$, de modo que el denominador es $d^l$. La diferencia entre los dos convenios de primera letra es necesaria.

En un bloque que empieza abajo, $N,N',P$ mata desde $j=0$ y desde $0<j<k$ da un par de costo $j-1$. Su probabilidad ordinaria es $\mu/d^3\ge1/216$. Para $L$ se paga primero la suma de tasas de bajada, a lo sumo tres, y se consideran bloques disjuntos de tres entre las $l-1$ letras restantes. Para $M$ se consideran desde la primera. El resultado da la cota exponencial uniforme incluso al exigir una longitud exacta, y llegar desde cero requiere $l\ge k$. Los defectos son sumas sobre palabras que satisfacen la regla de pares y fallan la individual. Si $m>l$, en $A_m$ nunca se anula $y$ y la regla de pares excluye todo $N$ abajo, incluida la entrada. En $B_m$ no se anula $i$ y se fuerza $y=0$ abajo. En ambos casos la regla individual se cumple. Así en los defectos $m\le l$ y $i'+y'\le m+l\le2l$. Para pesos $\mu^s/d^{l-e}$, $e=0,1$ y $s\le l$, las dos derivadas logarítmicas cuestan $O(1+l)$ cada una. Las derivadas de los pesos cuestan a lo sumo $C(1+l)^2$ en términos relativos, absorbibles en la exponencial.

En la inversión de [297, (1)], $N$ se intercambia con $P$ etiquetada, $E$ a $i=0$ con $P$ sin etiqueta y $E$ a $i>0$ con $N'$. Tras permutar $i,y$, la última subida se vuelve la bajada de entrada y se mantiene la primera vuelta por la restricción estricta en los niveles intermedios. El costo inverso de un par es $j(w-)+Q(w-)-Q(v)$, igual al directo. La condición individual $U\ge k$ se invierte en $V\ge k$. La razón de tasas directa sobre inversa es $q^{(i'+y')-(i+y)}$ y el denominador $d^{l-1}$ se conserva. Éstos son exactamente los dos sentidos y pesos de (3).

## 4. Contracciones, última salida y sustracción de núcleos

La suma de fila de $G$ es la probabilidad ordinaria de que la primera bajada por debajo de $k$ ocurra por $N$ con estado previo en $\mathcal S$, porque su tasa es uno. Con el armónico trasladado a $j+1-k$, se toma el mismo evento y se suma en el índice finito de la bajada. Para $z=(i,y)$ se obtiene
$$
 \sum_{z'=(i',y')\in\mathcal S}G(z,z')(i'+2)
     \le H_q(i,1)=2+q+(1+q)i \le 3h(z).
$$
Se usó $H_q(i'+1,0)=i'+2$ después de $N$. No se necesita parada finita casi segura en la ley trasladada. De [294, (3)] se tiene $h\le h_k\le(k+1)^2h$.

En la transformada sin traslación, la masa de una primera vuelta admisible es $(GLh_k)(z)/h_k(z)$. El cilindro inicial $N,N',P$ desde $j=k\ge1$ vuelve a $k$ con un par de costo $k-1$ y tiene probabilidad
$$
 \frac{\mu}{d^3}\frac{H_q(i+1,k)}{H_q(i,k)}\ge\frac1{216}.
$$
Por consiguiente sirve $\rho=215/216$ en las dos contracciones de (4), pues las vueltas individuales están incluidas en las de pares. Se justifican (5) y la inversión de $I-G_UL_U$ en la norma indicada. Los productos con los núcleos bajos también están definidos a $k$ fijo por sus colas exponenciales y $1+i'\le 1+i+l$.

Por [296, §2] se tiene $j(t)\to\infty$ desde cualquier estado. Hay un primer acceso a $k$ y un número finito de vueltas desde arriba. Por [296, (4)] la probabilidad de no bajar más desde $j=k$ es $h/h_k$. Al multiplicar los cocientes de la transformada en cada prefijo finito se cancelan los pesos adyacentes. Queda $h$ en la última salida, y al inicio $h_U$ cuando se parte de cero. Así se obtiene la primera línea de (6). El cuarto reloj no modifica la probabilidad de no bajar.

Para cada fila inicial de $U$ la suma intermedia en $GLF$ se parte en $U$ completo y $\bar U$ con índice positivo. En el primer conjunto $LF=L_U(F|_U)+E_UF$. Restar $F_U^0=h_U+G_UL_UF_U^0$ y aplicar $R_U$ da exactamente el corchete de (6) multiplicado por $R_U$. La diferencia inicial es $E_U^0 F+M_U(F|_U-F_U^0)$, de modo que ambos sumandos son positivos o nulos. La columna cero pertenece sólo al primer conjunto. Aunque $A_0=B_0$ como estado, desde $j=0$ con $k=1$ la palabra inicial $N',P$ satisface la prueba de pares de $A$ y viola la de $B$ por $W=0$. La distinción se conserva en $M_U^{\rm par}$, y desaparece para la regla de pares al llegar a lo alto. La fórmula aísla la primera diferencia y conserva en $F$ todas las vueltas posteriores.

## 5. Control finito complementario

Enumeré en memoria palabras de hasta ocho letras desde ambas caras, $0\le m\le3$ y $1\le k\le4$, terminadas en una subida de $k-1$ a $k$. Calculé los pares globalmente desde sus primeras etiquetas. Por separado construí los tres núcleos por palabras, usando en cada tramo el costo desde la segunda etiqueta, y multipliqué sus series por longitud. Comparé los coeficientes con peso terminal $1+i$ a longitud y potencia de $\mu$ fijas, quitando el denominador común $d^{\text{longitud}}$. Las 833 celdas positivas coincidieron. Hubo 7 506 palabras con multiplicidad de estado y umbral que pasan la individual, 654 con primer defecto inicial, 1 356 con primer defecto en una excursión desde la cara propia y 837 en la opuesta estricta. Para (3) también coincidieron las 1 750 celdas positivas de los núcleos de vueltas y sus dos restricciones, a longitud hasta ocho y coordenadas de ambas puntas entre cero y ocho, conservando la potencia de $\mu$ tras el peso de partida. Estos controles verifican convenciones finitas. La conclusión general se apoya en §§1–4 y no utiliza una expansión asintótica de las masas de puente.
