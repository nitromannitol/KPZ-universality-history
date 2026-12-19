# Revisión de [136] · Dos omisiones y el error de los nodos

**13 de diciembre de 2026. Dictamen favorable a (1) y al reemplazo (2)** de [136](136_precio_de_dos_omisiones_en_la_malla.md), prefijo SHA-256 5cefd1c4237c5d20. Verifiqué también (3)–(6). No encontré una implicación inválida. El enunciado revisado ya incluye para (2) las hipótesis de [134, §§1–2] sobre la raíz. La versión inicial remitía sólo a §2, con una posible ambigüedad al bajar de $M=\ell^{1+c}$.

Son importantes estas precisiones de lectura.

* En (3), al pasar de $u$ a $K's_r$ se mantiene **la misma condición exterior** sobre la tupla de testigos. Se amplía únicamente el presupuesto. El test no puede exigir distinciones entre las cadenas que sólo se vean dentro de las filas reemplazadas.
* $T_k$ en (6) pide **sólo la separación de los dos cortes en $k$**. La disjunción de $\mathcal E$ se usa para producirla. La banda privada de la derecha puede tocar las últimas filas de las $m$ libres cuando $J$ comienza en $f+m+1$. Exigir de nuevo disjunción en las $m$ filas al usar (3) carecería de justificación.
* El lado izquierdo de (1) es el módulo de la esperanza. (2) sustituye el primer término **dentro de esa cota**, al estimar un producto con el peso de la malla. La ganancia de duración se obtiene para ese peso particular. No es una cota mejorada de $\mathcal D$ para todos los tests.

## 1. Datos, amplitudes y regularidad

Uso la ley de [119, §1](119_anticoncentracion_con_testigo_de_un_solo_lado.md) y [126, §1](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md). Hay $M$ filas independientes de Poisson de tasa uno en $[0,M\lambda]$, $\ell^\gamma\le M\le\ell^P$. Se fijan las filas $A,J$, la frontera $f$, $m,H,d$ y la malla antes de observar los relojes. Las constantes pueden depender de los exponentes positivos fijos, de los márgenes y del compacto de $\lambda/\ell$ en $(0,\infty)$. La uniformidad se refiere a las estimaciones sobre esos datos deterministas. Los extremos temporales de las cadenas y las testigos pueden ser elegidos con el ambiente. Uso los dos lados de los saltos y el mismo lado al concatenar. La canónica es la inferior de últimos cruces. El caso de grupo vacío da interacción cero.

Se tienen $A\subset[1,f-m]$, $J\subset[f+m+1,M]$ y $f-m,M-f-m\gtrsim M$. Con $D=\sqrt\lambda\asymp\sqrt\ell$,
$$
 m^{1/3}\ge (D/\sqrt\ell)\ell^{2\eta},\qquad
 20b=o(D),\qquad b=B\le d\ell^{-\eta},\qquad
 d^2\le w_m\ell^{-2\eta}\le w_M\ell^{-2\eta}.
$$
Estas comparaciones valen también cuando $m$ es una fracción fija de $M$. Los cargos $a_i,e_i$ de [126] pueden elegirse nulos porque, para un corte de déficit $\le20b$, [08, (2)](08_geometria_minima.md) da pendiente comparable en cada cara. Por [10, (1)](10_cortes_canonicos.md) con [06, (3)](06_puntaje_y_campo.md), imponer un intervalo de longitud $\le H\le\ell$ en esa cara cuesta $\le C+C_\theta\ell^\theta$ simultáneamente para cualquier $\theta>0$. Basta $\theta<\xi$. Para el signo alto de esta cota se puede imponer la visita completa entre cruces canónicos del intervalo ampliándolo a altura polilogarítmica si hace falta. La precisión requerida concierne a ese tramo, aun en una cara muy grande. La cota inferior en $f+m$ se reduce a no negatividad. El cero en inviabilidad total de la raíz afecta las identidades con probabilidad $\le M e^{-\lambda}$, reservando a cada fila su propio intervalo de longitud $\lambda$. Los perfiles locales conservan la convención de $-\infty$ en inviabilidad antes del recorte, sin condicionar $g$ a la viabilidad de la otra cara.

Escribo $U_f=C+F$. Los candidatos $U_f\ge L-20b$ están en el corredor de radio $K w_M$ de $f\lambda$ por duración. Se amplía la malla dos intervalos de cada lado como en [126, §2]. En toda ella, para $|t-z|\le2d^2$, [07, (MC3)](07_tres_brazos.md) da
$$
 C(t)-C(z)=(1+\lambda^{-1/2})(t-z)+O(Kd),\qquad
 F(t)-F(z)=-(1+\lambda^{-1/2})(t-z)+O(Kd).
$$
La segunda estimación invierte filas, tiempos y lados. Las dos alturas son proporcionales a $M$ y $d^2$ cabe en sus escalas de tiempo con margen. Esto da tanto el módulo $|U_f(t)-U_f(z)|\le Kd$ como [125, (1)](125_desplazamientos_en_una_malla_y_momentos_del_peso.md). En efecto los incrementos de paso $d^2$ valen $(1+\lambda^{-1/2})d^2+O(Kd)$ y el error de cuerda es $\le Kd$. Se escoge un mismo polilogaritmo $Q_0\ge\Lambda^2$ para todos los nodos. Designo por $H_{\rm nodo}=1000Q_0d$ la altura del tubo de [125], distinta de la longitud máxima $H$ de los grupos.

## 2. Remuestreo y listas en la caja nueva

Sean $L,\widetilde L$ los libres globales y $V,\widetilde V$ los de las $9r$ filas privadas en la realización inicial y en su reemplazo. Para $u\le K s_r$ el parámetro de [08, (2)] en la banda es $O(r^{-1/3}\sqrt{\Lambda+K})=o(1)$. Las duraciones de toda testigo inicial en ese presupuesto y de la nueva óptima están en $9r\lambda\pm K_1 w_r$. El intervalo es de duraciones comparables pues $K_1 r^{-1/3}=o(1)$. En esos mismos pares de cortes
$$
 |V(x,y)-\widetilde V(x,y)|\le K_2s_r.
$$
Por [113, (1)](113_colas_de_charlier_por_el_semigrupo.md) ambos libres tienen el mismo centro $(y-x)+2\sqrt{9r(y-x)}$ y escala comparable con $s_r$. Se usa una malla unitaria interior y exterior en la ventana polinómica, con error de centro $O(1)$ por la derivada acotada. La monotonía incluye los lados de los cortes. Estas dos comparaciones se hacen con excepciones **incondicionales en la ley conjunta**.

Llevar la nueva óptima a la caja anterior da $\widetilde L\le L+K_2s_r$. Al reoptimizar cada testigo anterior en la banda nueva, su peso es $\ge L-u-K_2 s_r$. Por tanto su déficit respecto de $\widetilde L$ es $\le u+2K_2 s_r\le K's_r$. Se conservan todos los cortes exteriores y ambos cortes de la banda. Se puede tomar $K'$ fijo polilogarítmico dominante, aumentando una potencia de logaritmo para absorber constantes de excepción. La testigo que dio la omisión también se transporta, sólo para saber que su **entrada** figura en la lista nueva.

En la caja nueva uso ancho $l=w_r\ell^\sigma$ con $0<\sigma<2c/3$ y $2\sigma<\epsilon$ en (3). Así $l\le w_M$ y $K's_r/\sqrt l=K'\ell^{-\sigma/2}\le\ell^{-\sigma/3}$ para $\ell$ grande. La frontera de entrada es interior. Por [119, (3)] y Markov con un orden suficientemente grande hay $\le\ell^\sigma$ celdas relevantes salvo fallo de potencia arbitraria. Cada una se cubre por $O(\ell^\sigma)$ celdas de ancho $w_r$, con $O(1+K_1)$ posibles celdas de salida por cada entrada fina. La cobertura usa el intervalo determinista completo de duraciones admisibles $9r\lambda\pm K_1w_r$. En particular cubre la duración original preservada en el transporte sin tener que conocerla. La lista truncada de pares se construye exclusivamente en la caja nueva.

Fijada esta caja, los relojes anteriores de la banda son independientes de ella. Ya se retiraron las condiciones de regularidad conjunta. En cada par se usa [08, (6)] para el intervalo unitario $\{i\}$ en $9r$ filas. El centro está a distancia proporcional a la altura de ambas puntas. Los anchos son $\le w_{9r}$ y la diferencia de centros es $9r\lambda+O(K_1 w_{9r})$. Se obtiene $K/\ell$ más fallo arbitrario por par, incluidos los extremos elegidos. Aquí importa la versión de [08, §5] a altura de potencia, aun si $r<\ell$. Esa versión pasa de la media de omisión en vértices deterministas al supremo en dos celdas por recortes exteriores, manteniendo la fila interior. [07, (B3)] permite la contracción tras unir las piezas de un solo borde. La testigo global no necesita ser libre. El evento pedido en los relojes viejos es que su **canónica privada** omita $i$.

Por la cota determinista sobre la lista, el factor $C K\ell^{2\sigma}/\ell$ multiplica a $\Pr(Q(K's_r))$ en la nueva ley, idéntica marginalmente a la original. Esto demuestra (3). El parámetro $\sigma$ de esta prueba se vuelve a elegir en cada aplicación, especialmente al usar $r=\lceil\ell^\delta\rceil$, cuando hay que tomar $\sigma$ menor que una fracción de $\delta$.

## 3. Factor de la izquierda y segunda línea de (4)

Si $Z_\iota(u)$ ocurre para $20b\le u\le d$, en un $I_n$ hay una salida $z$ con $U_f(z)\ge L-u$ y un punto $t$ con $g(t)>0$. Por §1, $U_f(t)\ge L-Kd$. La canónica de la cara izquierda hasta $t$ omite alguna $i\in A$, pues de otro modo $C_A(t)=C(t)$. Al completarla con el libre de la derecha y restringirla a la banda privada se hereda la canónica entre sus dos cortes, por sustitución del peso y del desempate. Se obtiene $O_{i,r_1}(Kd)$ con
$$
 r_1=\lceil(d/\sqrt\ell)^3\rceil,\qquad
 r_1\gtrsim\ell^{3\eta},\qquad
 r_1/m\le\ell^{-3\eta}+1/m,\qquad s_{r_1}\asymp d .
$$
En particular los $9r_1$ filas conservan los márgenes proporcionales y quedan antes de las últimas $\lfloor m/2\rfloor$ filas de la izquierda.

En el caso $\iota=1$, el fallo de [125, (2)] en la regularidad implica $G_f(y)\le6H_{\rm nodo}$ para algún $y\in I_n$. La holgura absorbe una aproximación del ínfimo en una unidad. Otra vez $U_f(y)\ge L-Kd$. No se exige que $y=t$ ni que $t=z$. Con entrada $f-m$ en [124, §3](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md), las copias del perfil inicial se escriben en orden decreciente dentro de cada aumento, por lo que las primeras dos longitudes son $C(y),B_f(y)$. Greene da dos cadenas disjuntas de suma $2C(y)-G_f(y)$, cada una de peso $\ge C(y)-G_f(y)$. Reponer en cada una un prefijo real hasta su entrada en las $m$ filas finales no pierde peso. Se completa con el mismo libre desde $y$. Así hay dos cadenas con **el mismo corte en $f$**, disjuntas en las $m$ filas precedentes, ambas de déficit $\le Kd$.

En (3) sólo exigimos al par disjunción en las últimas $\lfloor m/2\rfloor$ filas y el corte común, propiedades exteriores. Se escoge un presupuesto común $Kd$ que domina el de la testigo de omisión y el de ambas cadenas. La ampliación $K's_{r_1}$ sigue siendo $\le K''d$. Por [130, (1)](130_dos_cadenas_disjuntas_con_una_salida_comun.md) la probabilidad del par en la nueva ley es $\le K(d/s_m)^4$. La nueva banda termina en $f$, tiene márgenes proporcionales y altura comparable con $m$. Se puede tomar un exponente positivo menor que $\eta$ en sus hipótesis. No se fija $y$ antes del ensayo.

Revisé en particular la potencia que se importa de [130]. La primera amplificación es anterior a la parte de la banda que aporta la brecha y el techo local, por lo que [119, (2)] en la orientación reflejada sólo conserva un test del lado no modificado. Su precio es $Kd/s_m$. Para el test conservado, el techo de la raíz se deduce al volver a la ley ordinaria. En un par de malla, la brecha a un tiempo cuesta $K(d/s_m)^3$. Con puntas fijadas, los dos cocientes de tres puentes de [08, §4] dan juntos $K(d/s_m)^4$ y los dos cocientes exteriores $K(s_m/s_M)^2$. Los ensayos se hacen en ventanas disjuntas con los niveles inferiores y puntas fijados. Quitar pisos aumenta la probabilidad de los techos decrecientes, conservando el orden del par de líneas en las dos interiores. La brecha se integra una vez. La unión de $O(Ks_m^2s_M^2/d^4)$ pares cuesta en conjunto $K(d/s_m)^3$ antes del factor temprano. Es la estimación para una salida común variable dentro de la raíz. La cota para una salida determinista en una sola cara no daría la cuarta potencia.

Para $\iota=0$ se usa (3) con test seguro. La suma sobre $i\in A$ cuesta en ambos casos $H/\ell$ salvo pérdidas, sin unir sobre nodos. Esto da (5). El suceso $Z_\iota(20b)$ es un test permitido en [119, (2)] para la banda posterior de altura $m$. Sólo consulta el prefijo hasta $f$ y el corte en $f$, aparte del presupuesto. En particular la bondad de nodo se determina en esas filas. Como $20b/s_m$ decrece con margen de potencia, sale la segunda línea de (4) por (5).

## 4. Primera amplificación a la derecha

Fijo $\delta>0$ pequeño frente a $\eta$ y a la pérdida final. Si $Z_R$ ocurre, en el corte correspondiente se completa un prefijo libre con el sufijo canónico que omite alguna $i\in J$. Por herencia hay $O_{i,r_0}(20b)$ para $r_0=\lceil\ell^\delta\rceil$. Los $9r_0$ filas quedan después de $f+\lceil3m/4\rceil$. En $\mathcal E$, las dos restricciones al tercio central de las $m$ filas posteriores a $f$ tienen déficit local $\le20b$ por sustitución y pendiente comparable por [08, (2)]. Se tiene $20b\ll s_m/\Lambda$. Por [08, §3] basta una lista determinista de $K$ fronteras $k$ en el tercio para obtener separación $U=c' w_m/\Lambda^3$ en una de ellas, con $c'>0$ suficientemente pequeño. Se mantiene sólo $T_k$ a partir de aquí. Para cada $i,k$ consideré $R(u)$ de [136, §5], dejando que cada condición use sus propias testigos.

**Rectángulo y presupuesto.** Las $n_0=\lceil\Lambda^{12}\rceil$ filas inmediatamente posteriores a $k$ son disjuntas de la banda privada y están después de $f$. La duración de cada cadena de $T_k(20b)$ allí pertenece a $[n_0\lambda/2,2n_0\lambda]$ en la regularidad de [08, (2)]. En efecto $n_0^{-1/3}\sqrt{\Lambda+20b/s_{n_0}}=o(1)$. La constante fija en el mínimo logarítmico de [08] permite el cambio de escala de $\Lambda$. Además
$$
             U/(n_0\lambda)\asymp m^{2/3}/\Lambda^{15}\longrightarrow\infty.
$$
Para una entrada en $I=[z,z+n_0\lambda)$ el tránsito completo queda en $[z,z+3n_0\lambda]$. La segunda entrada, incluso si está antes de la primera, deja todo el tránsito de su cadena fuera de $J_I=[z-n_0\lambda,z+4n_0\lambda]$. Los cortes de ingreso están en el corredor interior de $k$ porque la frontera tiene márgenes proporcionales. Las celdas deterministas que tocan ese corredor son de cantidad polinómica y los correspondientes $J_I$ caben en la caja.

**Cuenta a lista fija.** Para cada $I$ fijo el exterior del rectángulo. En su interior uso una lista infinita de puntos uniformes independientes y un índice independiente de masa $p_n=e^{-\mu}\mu^n/n!$, $\mu=5n_0^2\lambda$. La fila de cada punto es uniforme entre las $n_0$ y su tiempo uniforme en $J_I$. El óptimo $P_n$ y el competidor $P_*$ son valores en la raíz entera, con las restricciones indicadas en [136]. En particular $P_*$ es constante al variar $n$. En la fuente ambos están entre $L-20b$ y $L$. Para cada $n$ en $|n-\mu|\le\Lambda\sqrt\mu$ se elige un óptimo restringido con cortes usando sólo el exterior y el prefijo de $n$ puntos. La selección puede hacerse descomponiendo la palabra finita y las restricciones de tiempos, incluidas puntas semiabiertas. La probabilidad de que un punto siguiente esté en la fila activa durante el recorrido es al menos
$$
       \frac{n_0\lambda/2}{5 n_0^2\lambda}=\frac1{10n_0}.
$$
Todos los aciertos se insertan conservando los cortes. Con $l=\lceil20 n_0^3 b\rceil$ la media de la cuenta domina $2 n_0^2 b$. Chernoff y la unión en $n$ dan $P_{n+l}>P_n+40b$ simultáneamente salvo fallo de potencia arbitraria. La cola del índice de Poisson fuera del rango tiene también ese costo. Por monotonía de $P_n$, si dos índices en el rango satisfacen el casi empate, difieren en menos de $l$. Quedan a lo sumo $l$ índices de origen para esa lista.

**Pesos e imágenes.** Para $1\le j\le\lfloor D\rfloor$ en ese rango,
$$
 \log (p_{n+j}/p_n)
    =-\sum_{a=1}^j\log((n+a)/\mu)
    \ge -C\big(D\Lambda/\sqrt\mu+D^2/\mu\big)=-o(1).
$$
Como $20b+D\le2D$ para $\ell$ grande y cada marca añadida sube el libre global a lo sumo una unidad, todas las cadenas previas conservan el presupuesto $2D$ y sus cortes. Las marcas nuevas pueden ignorarse. El test de $Z_\iota$ permanece en la izquierda intacta. La separación permanece en $k$ y la condición de $O_{i,r_0}$ se refiere a la misma canónica privada a extremos conservados. Queda en particular $R(2D)$ y una cadena a ese presupuesto que entra en $I$.

Para hacer explícita la multiplicidad, sea $E_I$ la condición de origen con ese par de tránsitos y $R(20b)$, y $D_I'$ la existencia de una entrada en $I$ a déficit $\le2D$. En la lista buena, cada origen regular distribuye su masa entre $\lfloor D\rfloor$ imágenes de masa comparable por abajo. Un índice imagen tiene a lo sumo $l$ preimágenes porque un origen fija el desplazamiento. Así, integrando la lista y el exterior,
$$
 \Pr(E_I)\le C (l/D)\Pr(R(2D),D_I')+O_A(\ell^{-A}).
$$
Las excepciones se pagan en la fuente y la probabilidad de la derecha es ya la ley ordinaria. Se puede sumar ahora en $I$, aun cuando los rectángulos se solapen. Con $l'=\lambda\ell^{\delta'}\le w_M$ para $\delta'>0$ pequeño se cumple $2D/\sqrt{l'}=2\ell^{-\delta'/2}$. [119, (3)] y Markov dan $\le\ell^{\delta'}$ celdas gruesas relevantes salvo fallo arbitrario. Cada una toca a lo sumo $2+\ell^{\delta'}/n_0$ de las originales, sin requerir coincidencia de las dos mallas. Se obtiene $\sum_I\mathbf1_{D_I'}\le C\ell^{2\delta'}$ salvo ese fallo. El total es siempre polinómico. Con $l\le Kb$ y $2\delta'<\epsilon'$ queda (6). Se ha usado el mecanismo de [01, §3](01_dos_omisiones.md) con el presupuesto de [136], sin transferir al nuevo enunciado las hipótesis de altura de [01].

## 5. Restaurar la ley y cobrar el casi empate

En (3) aplicado a $R(2D)$, el test exterior es la existencia conjunta de las testigos de $Z_\iota$ y de $T_k$. Las últimas sólo deben conservar sus dos cortes en $k$. Se tiene $2D\le K s_{r_0}$, $r_0/M$ pequeño como potencia y el margen requerido. El costo es $C_{\epsilon'}\ell^{-1+\epsilon'}$ con presupuesto nuevo $u_0=K's_{r_0}$. Para $0<\delta<\eta/2$ se cumple
$$
 20b\le u_0,\qquad
 u_0/d\lesssim K'\ell^{\delta/3-\eta}=o(1),\qquad
 u_0/\sqrt U\lesssim K'\Lambda^{3/2}(r_0/m)^{1/3}
                      \le\ell^{-c''}
$$
para algún $c''>0$ fijo. Se tiene $1\le U\le w_M$ y $k$ interior.

En la ley restaurada se usa [119, (1)] con presupuesto $u_0$ y test $Z_\iota(u_0)$. Es crucial que el presupuesto sea común y que sólo se conserve la testigo de ese último suceso. Al elevar la celda del corte de la testigo en $k$ se cambia la cara posterior, conservando sus relojes anteriores y cortes hasta $k$. Su prefijo se completa por el nuevo libre desde el mismo corte y mantiene el déficit, aunque no fuera óptimo. Una de las dos salidas de $T_k$ está a distancia $\ge U/2$ del corte de la testigo. Por ello, con celdas de ancho $U/10$, hay un competidor fuera de la terna. En el reparto binomial de [119, §2] el máximo de la central es afín de pendiente uno y el exterior es fijo, lo cual deja $O(u_0+1)$ preimágenes frente a $\gtrsim\sqrt U/K$ imágenes. No se impone ya en esta operación la omisión de $i$. Tampoco se necesita que la testigo de $Z_\iota$ sea una de las dos cadenas separadas.

En resumen, omitiendo los errores de potencia arbitraria, el costo por par $i,k$ es
$$
 \begin{aligned}
 \Pr(R(20b))
 &\le C_{\epsilon'}K\ell^{3\epsilon'}
         \frac bD\,\frac1\ell\,\frac{u_0}{\sqrt U}\,
                              q_H(d/s_m)^{4\iota}\\
 &\le C'_{\epsilon'}K\ell^{3\epsilon'+\delta/3}
            \frac b{\ell s_m}\,q_H(d/s_m)^{4\iota}.
 \end{aligned}
$$
La última probabilidad de $Z_\iota(u_0)$ se estimó por §3, ya en la ley ordinaria. La suma en $|J|\le H$ y en las $K$ fronteras da la primera línea de (4). Así se recuperan dos factores de tamaño sin suponer independencia entre omisiones. Volver a muestrear primero la banda derecha a costo $s_{r_0}$ y aplicar sólo [119] a ese presupuesto perdería el factor $b/D$ de (6).

## 6. Regreso a la malla y primera cota

En la regularidad de §1, para
$$
 \Phi(Y_0)=\tfrac12\{\sup(Y_0+F)-\sup(Y_0+F-h)\}
$$
se tiene $2\Phi(C)=D_J$ y $2\Phi(C-g)=L_A-L_{A\cup J}$, luego $\delta(A,J)=2(\Phi(C)-\Phi(C-g))$ con el signo de [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md). Para perturbaciones de $C$ de módulo $\le b$ sólo importan cortes relevantes. En efecto el valor libre pierde a lo sumo $b$ en el corte libre óptimo y el perfil con $-h$ pierde allí a lo sumo $2b$. Todo maximizador elegido tiene déficit libre $\le3b$ y allí los costos de las caras coinciden con los recortados.

Si dos lecturas difieren, se eligen en el lado mayor al cruzar la desigualdad los máximos libre y con visitas de $J$. Compartir una marca en las $m$ filas tras $f$ permitiría intercambiar sus colas desde esa marca, conservando los dos valores de las perturbaciones en sus entradas. Se obtendrían competidores para el otro lado con la misma suma, contradicción. Al anteponer prefijos libres originales en ambos cortes hay dos cadenas de déficit $\le20b$ disjuntas en esa banda. Se obtiene $\mathcal E$. También es necesario $Z_R$, porque si $h$ es cero en todos los cortes relevantes, ambas lecturas se anulan.

Para aplicar [125] se usa $k_0=f-m$ y los desplazamientos $g(x_n)$ con extremos de la malla en cero. Son funciones de los déficits a tope $B=b$ admitidos por [124, (3)]. El funcional sólo consulta su argumento y los datos independientes del sufijo. La fórmula de cambio y los momentos se aplican en la ley original. Con las puntas de $I_n$, el exterior de la primera línea, los terminales y las expulsiones fijos, [125, §3] deja en la zona central las dos listas uniformes con reparto binomial. En presencia de una realización buena, la holgura del tubo conserva el nivel $k_0$ y la brecha, y [124] conserva todo el vector de desplazamientos. La variación del nodo pasa del reparto $a$ al $a-g(x_n)$ en la comparación de las dos lecturas auxiliares. Al reindexar aparece el cociente $p_{a+g(x_n)}/p_a$ de [125, (3)]. En esa zona el error de retirar el piso es de potencia arbitraria. En particular [125, (4)] vale sin condicionar a los eventos de (4) de [136]. [125, (5)–(6)] usa la constancia en el tubo de los demás pesos de la misma paridad, lo que da la cancelación de los índices de multiplicidad uno. No se pide una cota condicionada de los momentos.

Verifiqué las condiciones necesarias de cada diferencia.

1. En el paso $n$ de $\Psi_{n-1}$ a $\Psi_n$ se pueden tomar idénticas las operaciones auxiliares fuera de $I_n$, y en todas partes si $g(x_n)=0$. El módulo de la perturbación respecto de $C$ es $\le b$ en ambos perfiles. Una variación requiere $g(x_n)>0$ y un corte relevante en $I_n$, luego $Z_0(20b)$. Si se descarta el paso, el nodo es malo porque $\psi(a_n)=1$ en la regularidad, dando $Z_1(20b)$.
2. Para la comparación final, en un intervalo de malla relevante ambos nodos son interiores. Si son buenos, [124, (6)] da constancia de $g$ en todo el intervalo por la brecha $>3H_{\rm nodo}>b$. Se mantienen los puntos del intervalo y la traslación es exacta. Si alguno es malo, en ausencia de $Z_1(20b)$ la función $g$ es cero en todo el intervalo porque está contenido en el $I_n$ de ese nodo. También aquí es exacto el ajuste. Se usan ambos lados de cada marca.
3. El número $N_*$ de $I_n$ con corte relevante está acotado por un múltiplo fijo del número de celdas relevantes de paso $d^2$, incluyendo coincidencias de borde. Se aplica [119, (3)] porque $20b/d$ decrece con margen. Así $N_*\le\ell^\nu$ salvo fallo arbitrario para todo $\nu>0$.

En particular el error de [126, (6)] cuesta a lo sumo $2b(1+N_*)$ en la primera intersección de (4) con $\iota=1$ y cero fuera, salvo la excepción. Su media es $\lesssim\ell^\epsilon(b^2/s_m)q_H^2(d/s_m)^4$. Para $S_j=\sum_{n\le j}W_n$, al reemplazar $\Psi_{n-1}$ por $\Psi_0$ en la suma ponderada se usa la identidad
$$
 \sum_n W_n(\Psi_{n-1}-\Psi_0)
       =\sum_{j=1}^{N-1}(S_N-S_j)(\Psi_j-\Psi_{j-1}).
$$
Se acota su módulo por $4b N_*\max_j|S_j|$ en la primera intersección de (4) con $\iota=0$. Por [125, (6)] y $\sqrt N\le K s_M/d$ el máximo es $\le K\ell^\nu b s_M/d^2$ salvo fallo arbitrario. El costo integrado es $\lesssim\ell^\epsilon(b^2/s_m)q_H^2(b s_M/d^2)$.

Sólo queda el término con $S_N\Phi(C)$. Se sustrae una constante por [125, (4)] y se trunca $S_N$ al tope anterior. Dividido por éste, el peso es un test permitido en $\mathcal D$ de [126]. El costo es $\lesssim\ell^\epsilon(b s_M/d^2)\mathcal D$. Esto prueba (1). El test normalizado no se multiplicó por ninguna condición sobre el sufijo.

## 7. Término de duración y reemplazo (2)

Aquí se requieren [134, §§1–2](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md), $M\ge\ell^{1+c}$, $H\le M\ell^{-c_2}$, $|A|,|J|\in[H/4,H]$ y $\ell^{c_1}\le m\le H/4$. Se elige $r=\lfloor m/2\rfloor$ en [134, (1)], reduciendo el exponente mínimo. Entonces $r\le |J|$, $r\le c_0M/20$ para $\ell$ grande y $f+r\le\min J$. El test truncado del final de §6 sólo lee los relojes de las primeras $f$ filas en todo el horizonte. Es justo la información que admite [133, (1)](133_correlacion_del_conteo_con_duracion_y_relojes_anteriores.md).

Comprobé las entradas de [134, (1)] en este rango.

* En [128, (3)](128_cortes_y_costos_interiores_uniformes_en_la_altura_madre.md) puede tomarse $H'=|J|\le\ell$. En particular basta su telescopado con [127, (1)](127_dos_omisiones_de_optimos_con_visitas_previas.md), con las exigencias previas a la izquierda de cada par. Las distancias menores que $\ell^{1/10}$ cuestan $C_\nu q_H\ell^{-9/10+\nu}$ y las demás $C_\nu q_H H^{2/3}\ell^{-3/2+\nu}\le C_\nu q_H\ell^{-5/6+\nu}$. Se usa una primera media de módulo.
* El término por fila frente a $\kappa_D\mathbf1_{O_i}$ es el de [134, (2)]. El enunciado agregado de [20, (3)](20_pisos_y_costos.md) empieza en $\ell$ y no bastaría. Para la prueba por fila se toma $u=\lfloor r/2\rfloor$ de retardo, $f\le i-1-u$, con $u$ todavía de potencia. Los radios temporales de [20, §2] tienen raíces entre $\ell^\rho$ y $s_u\ell^{-\rho}$, $\rho$ suficientemente pequeño. Las distancias de retorno son de potencia y menores que $w_u$ con margen. Las bandas en [04, (R2) y (R3)](04_costos_y_omision.md) tienen altura comparable con $u$ y presupuestos $\le K s_u\ell^{-\rho}$, dentro de [08, §§2–4]. La lectura del test de relojes se detiene antes de la banda del prefijo. Las cotas de brecha [20, (4)–(5)] usan los márgenes de la **raíz** y para radios temporales $W<\ell$ se tiene $(\sqrt W/s_M)^4\le M^{-4/3}\le\ell^{-1}$. El precio por radio de raíz $\sqrt t$ con sucesor $\sqrt W$ es $\le C_\alpha K\ell^\alpha(1+\sqrt{W/t})/(\ell s_u)$, con $\sqrt{W/t}\le\ell^{2\rho}$. En la punta superior y en el fallo del radio mínimo basta el mismo orden con pérdida $\ell^\rho$. Así se mantiene la suma $C_\nu\ell^\nu q_H/s_r$, absorbible por $q_H r^{-2/3}$ con la misma pérdida porque $r\le\ell^{3/2}$.
* [133] ensaya el conteo centrado por la duración efectiva en la raíz. Su elección de radios hasta $n_*\asymp r^{2/3}\ell^{-\rho}$ es admisible, en particular $n_*\le\ell$. En la fibra ampliada de [132, §§1–3](132_influencia_de_una_fibra_espacial_en_los_relojes_lejanos.md) los registros y tiempos dejan uniforme el par de recorridos del pivote. Las alternativas regulares conservan los relojes hasta $f\le h-r$ en el radio admitido para cada predecesor $h\in J$. La elección de radio mayor se lee en su exterior por anidamiento. Al aplicar Mecke para insertar en $h+j$, el test de relojes anteriores queda idéntico. Los precios de [131, (2)–(3)](131_salidas_proximas_y_marca_de_una_omision.md) en el fallo y la media $Kp^2/n$ en la fibra buena de [133, §3] dan por fila $K\ell^{-1}(n_*^{-1}+n_*r^{-4/3})$ más $C_\alpha\ell^{-1+\alpha}r^{-4/3}$. En las puntas se cobran omisiones en vecindades deterministas, con error $K/\ell$. La tangente aporta $Kp^2s_{|J|}$. Ambos caben en $Kq_H r^{-2/3}$. El signo final usa $p^2(1+\lambda+2D)=p$ y $p'=-p^2(1+1/D)$.

Por tanto, al sustraer la constante $\kappa_D p|J|$, el residuo frente a $\kappa_D p'(V_J-\lambda|J|)$ cuesta con el peso truncado
$$
 C_\epsilon\ell^\epsilon (b s_M/d^2)q_H(m^{-2/3}+\ell^{-5/6}).
$$
Falta el producto con la duración. En el ensayo de [134, §2] se cambia únicamente el nodo $n$. El peso $W_n$ sigue siendo exactamente el de la malla completa por [125, (3)]. El argumento de $\Theta$ usa la última salida que maximiza el perfil modificado más $F$, y desde ella la canónica del sufijo. La lectura truncada en $L_H=K_0 w_H$ y dividida por $L_H$ tiene módulo $\le1$ y sólo agrega datos independientes. Se aplica [125, (4)] antes de imponer ninguna condición de activación.

Si $g(x_n)=0$ no cambia el perfil. Si no hay un corte relevante en $I_n$ tampoco cambia la salida seleccionada. Una diferencia de lectura requiere además $\mathcal E$. En efecto el sufijo original y el nuevo se pueden completar con prefijos libres **originales** a déficit $\le2b$. Si comparten una marca en la banda de $m$ filas posteriores, desde ella, incluida la posibilidad de tomar más marcas en la misma fila, el óptimo restante con últimos cruces es común. Esto determina los dos cruces de $J$, incluso si la marca está en la fila justo anterior a $J$. Luego una diferencia requiere disjunción, un corte relevante en $I_n$ y $g(x_n)>0$. Los dos últimos requisitos implican $Z_0(20b)$. Aquí no se exige que el costo de visitar $J$ sea positivo.

Así, salvo errores de potencia arbitraria, sumando las diferencias de lecturas y retirando el tope en la duración original por [08, (2)],
$$
 \begin{aligned}
 |\mathbb E[S_N(V_J-\lambda |J|)]|
 &\le 2 L_H\,\mathbb E[N_*\mathbf1_{\mathcal E\cap Z_0(20b)}]
        +O_A(\ell^{-A})\\
 &\le C_\epsilon\ell^\epsilon w_H (b/s_m)q_H .
 \end{aligned}
$$
Se usó la segunda línea de (4). Como $|\kappa_Dp'|\lesssim\ell^{-2}$ y $\ell^{-2}w_H=q_H H^{-1/3}$, se obtiene el segundo término de (2) con $q_H^2$. La prueba de este producto usa el cambio de un nodo, mientras que el factor $\sqrt N$ se reserva para el residuo anterior.

## 8. Orden de las elecciones

Para fijar una pérdida final $\epsilon$ se puede tomar $\nu=\epsilon'=\min(\epsilon,\xi,1)/20$, $0<\delta<\min(\eta/2,\nu)$ y $0<\delta'<\min(\gamma/3,\nu/4)$ en la amplificación. En (3) se elige internamente $\sigma<\min(2c/3,\nu/4)$ con el margen $c$ del radio correspondiente. Los exponentes de las demás cotas con pérdida arbitraria se toman menores que $\nu$ y que los requeridos por sus hipótesis. En la primera línea de (4) se consumen $3\nu+\delta/3$ y al volver a la malla a lo sumo $2\nu$ adicionales, además de polilogaritmos. La pérdida del producto de duración también cabe. Las constantes de los momentos se eligen para las uniones y los topes de grado fijo. Se aumenta la potencia de excepción antes de integrar con los momentos del total de marcas. Con grupos no vacíos los términos positivos de las cotas son al menos potencias inversas fijas, por lo que absorben esos errores.

Con estas elecciones se justifican ambas estimaciones en sus rangos. La primera usa [130, (1)] en la ley recuperada y deja la correlación como dato. La segunda necesita además el conteo con duración y el control de costos individuales de [134, (1)]. No se utilizó una hipótesis de cancelación de la propia diferencia mixta.
