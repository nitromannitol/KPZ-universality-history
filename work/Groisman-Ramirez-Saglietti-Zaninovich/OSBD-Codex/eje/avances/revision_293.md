# Revisión independiente de [293] · Dos colas, caída elegida y etiquetas

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [293](293_corte_libre_y_dos_colas_con_etiquetas_de_visita.md), SHA-256 e425d7c55c742405ffa28e38345c78df0c2001c2735d1218c8ca0712008338c9. Se sostienen la igualdad conjunta (3), el momento exponencial uniforme para $1<\mu\le2$ y la transferencia (4) con ambos signos. No encontré una implicación inválida. En §5 preciso el orden de los truncamientos que permite usar [127] sin atribuirle una cota para máximos restringidos a una ventana elegida.

## 1. Las obligaciones y los dos sentidos de lectura

Usé [145, (1)–(2), (4) y §2](145_reduccion_a_dos_pares_ordenados.md), cfb9fbbcd9c973da, y [su revisión](revision_145.md), 132cbfeaf4079bc6. Aquí y en lo que sigue los identificadores cortos son prefijos SHA-256. Una obligación simple permite usar también la otra fila. En la notación de las tres clases exclusivas de [145], con el privado ya restado, los cuatro máximos son
$$
 G_\varnothing=\max(0,x,y,z),\qquad
 G_1=\max(x,z),\qquad G_2=\max(y,z),\qquad G_{12}=z .
$$
En particular $Z=G_\varnothing+G_{12}-G_1-G_2$, con el signo de [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md), ae6c38970910ce94, y [142, §1](142_reduccion_a_una_pareja_de_vecinas.md), b6e1f399152abcd5.

En un corte derecho $s$, se incluyen en el prefijo las marcas hasta $s$ inclusive y en el sufijo las estrictamente posteriores. Para el prefijo libre, maximizar $A(u)+N_1((u,s])$ en $u\le s$ da $L(s)$, incluida la opción vacía en $u=s$. Para realizar una lista que comienza en una marca de $N_1$ se puede tomar el corte inmediatamente antes de ella. El sufijo tiene la expresión simétrica al invertir el tiempo y los lados. En una marca $t$ de $N_1$ el prefijo obligado alcanza $L(t-)+1=L(t)$. Entre dos marcas de esa fila el obligado no cambia, aunque avance $A$. Por tanto la pérdida son los saltos de $L$ estrictamente posteriores a la última marca de $N_1$ y hasta $s$ inclusive. En el sufijo se cuentan las caídas de $R$ estrictamente posteriores a $s$ y estrictamente anteriores a la próxima marca de $N_2$. Los cortes izquierdos invierten la asignación de la marca en el corte.

Toda palabra con ambas filas tiene un corte entre ellas, y para una sola fila el corte puede quedar antes o después de la palabra según la fila usada. Si ambas partes están vacías el mejor valor es $\max(A+C)$. Recíprocamente dos partes elegidas en el mismo corte se concatenan respetando el orden y las obligaciones. Así en la ley privada, al liberar el corte, (5) devuelve $G_I+\max(A+C)$. Esta identidad incluye los empates y las palabras de una sola marca.

## 2. Inversión antes de elegir el máximo

Cotejé [91, §1](91_dos_tableaux_y_el_indice_del_salto.md), 5d55adf6de27a5f6. En la ley ordinaria sin ancla, la solución de la primera cola por supremo desde el pasado es finita por deriva estricta, es estacionaria y a tiempo determinista sólo depende del pasado. La cadena de nacimiento y muerte resultante tiene única ley estacionaria $\pi_a=(1-1/\mu)\mu^{-a}$. El detalle que se necesita de la inversión es la ley conjunta de los dos relojes. Para cada lista de instantes en un intervalo de largo $t$, la densidad es la masa inicial por $e^{-(1+\mu)t}$ y el producto de tasas de las marcas, incluyendo las que dejan la cola en cero. Se usa $\pi_a=\mu\pi_{a+1}$ y la igualdad trivial del peso de cada paso $0\to0$ con su inverso. La lectura queda así.

| Marca en el sentido original de la cola | Transición original | Marca al invertir | Etiqueta |
|---|---|---|---|
| $N_1$ | $a\to a+1$ | Oportunidad de $L$ usada | 1 |
| $A$ con cola positiva | $a\to a-1$ | Nacimiento $N'_1$ | Ninguna |
| $A$ con cola nula | $0\to0$ | Oportunidad de $L$ sin uso | Ninguna |

A partir del estado inicial invertido, cada lista de los dos tipos de reloj determina la trayectoria, también en cero. La densidad invertida factoriza en la masa de ese estado y la de dos Poisson independientes de tasas $\mu,1$. Esto identifica sus incrementos en toda la recta, tomando intervalos finitos arbitrarios. Para la fila 2 se aplica lo mismo con el sentido original de la cola desde el futuro. Sus oportunidades invertidas son las caídas de $R$ leídas hacia el futuro y sus nacimientos son $N'_2$. Las dos transformaciones usan fuentes disjuntas.

Para recuperar la trayectoria invertida, la recursión reflejada desde una frontera lejana es el máximo entre el supremo de excesos internos, incluido cero, y el estado en la frontera más el exceso desde allí. El segundo término tiende a $-\infty$ en cada compacto al alejar la frontera por enteros. La cola geométrica da sublinealidad casi segura allí y el exceso tiene pendiente $1-\mu<0$. La recuperación vale simultáneamente por finitud local. Por eso las etiquetas son funciones de los dos nuevos relojes por lado y coinciden con las marcas interiores originales. Esta independencia de relojes se obtiene antes de seleccionar cualquier corte. No se está invirtiendo una cola estacionaria bajo la ley con máximo condicionado.

## 3. Caída distinguida y dos límites del mismo vector

Se fija el intervalo $[-H,H]$ sólo para el corte en $V_I(H)$. Los cuatro problemas conservan los prefijos y sufijos ilimitados. Las diferencias $V_\varnothing(H)-V_I(H)$ no dependen de las constantes de altura. Se reanclan por separado según $A+C$ o según $L+R$. No se condiciona simultáneamente a la ubicación de ambos máximos.

Para la suma de dos relojes de signos opuestos sin ancla, que el extremo derecho alcance el máximo tiene probabilidad $s_0(2H)$ al recorrer hacia atrás. Fuera de esa excepción hay una única caída inmediatamente posterior al último máximo. En Mecke, al insertar la caída en $x$, la diferencia de la suma respecto de su valor en $x-$ es $-P^-+Q^-$ en el pasado y $-1-P^++Q^+$ en el futuro. Se pide $\le0$ en el pasado y $<0$ en el futuro. Ambas son el orden débil por integridad. Resulta la densidad sin normalizar $\mu s_0(H+x)s_0(H-x)$ en el interior, de masa $1-s_0(2H)$. No hay ponderación por la duración de una meseta. En la segunda lectura la caída de $R$ insertada en cero es una oportunidad de la segunda cola. Lleva etiqueta si y sólo si $Y(0-)>0$. Si queda sin etiqueta, cuenta en $r(0-)$.

Por reflexión a nivel $-1$, $s_j(t)=\sum_{k=-j}^{j+1}p_t(k)$. Fourier y la comparación de $1-\cos u$ con $u^2$ en $[-\pi,\pi]$ dan $s_0(t)\asymp(1+t)^{-1/2}$ uniformemente para las tasas consideradas y $s_j(t)/s_0(t)\to j+1$ a $j$ fijo. La masa de caída a distancia acotada de cualquiera de los extremos es $O(H^{-1/2})$ a distancia prefijada. Dada su ubicación, cada mitad tiene la ley condicionada al orden hasta la frontera, los incrementos exteriores son ordinarios y las fuentes auxiliares siguen siendo independientes. Para el máximo de $L+R$ estas últimas son $N'_1,N'_2$.

La convergencia en variación total en un prefijo de largo fijo se sigue por convergencia de las densidades de §3 y conservación de masa, pues $1+P-Q$ detenido al morir es martingala. En todo el intervalo, para $k=1+P-Q$ se usa [12, §3](12_reinsercion.md), b656cee99a3d9673. Su fórmula de reflexión da $\Pr_{(1)}(k(t)=a)\le C a^2(1+t)^{-3/2}$. Sumando hasta $\sqrt{1+t}$ y usando después $k^{-2}\le(1+t)^{-1}$ resulta
$$
 \mathbb E_{(1)}[k(t)^{-2}]\le C/(1+t).
$$
El cociente de densidades de la ley condicionada respecto de (1) es $1/(k(t)s_0(t))$. Su segunda norma está acotada, también en producto para ambos lados y con continuaciones ordinarias independientes. Esto prueba (6).

## 4. Colas desde el infinito y ajuste de los cortes

En la orientación de (1) el cociente de pesos desde una brecha $k\ge1$ es a lo sumo $1+\#P+\#Q$ en el segmento, incluido el indicador de no morir. Para leer un segmento en dirección contraria basta integrar primero el estado de inicio en el sentido de (1). Al cruzar el ancla, se parte el segmento en dos. Los trozos más allá de las fronteras condicionadas tienen ley ordinaria. El momento cuadrático del mayorante de densidad crece a lo sumo polinómicamente en el largo, con constante independiente de la posición. La caída fija en cero es una oportunidad adicional y sólo ayuda a acotar el exceso por arriba.

Para cortes en una unidad y longitudes en $[m,m+1]$, bastan un intervalo exterior de largo $\le m+3$ para nacimientos y otro interior de largo $\ge(m-2)^+$ para oportunidades. En la ley ordinaria con $D=(\mu-1)^{-1}$ y $a=\alpha/D$, el logaritmo de la transformada del exceso así mayorado está acotado por
$$
 O(1)+m\{e^a-1+\mu(e^{-a}-1)\}
 \le C+m(-\alpha+C'\alpha^2)/D^2 .
$$
Se elige $\alpha$ pequeño absoluto. Cauchy–Schwarz para los incrementos, y (6) cuando corresponde, sólo reducen los exponentes por factores fijos y agregan un polinomio en $1+m$. Al sumar desde $m_0$ se obtiene (7) con el factor adicional $e^{-d'm_0/D^2}$. Esta deducción vale también para exceso $\ge-b_0$ con $b_0\ge0$ reemplazando el factor de cola en el nivel por $e^{C b_0/D}$. A $D$ fijo se puede truncar el origen de cada cola en una frontera determinista con error arbitrariamente pequeño sobre un compacto. Los supremos se alcanzan por finitud local, incluyendo ambos lados.

Para conseguir una etiqueta 1 en un intervalo basta un nacimiento de $N'_1$ en la segunda mitad cronológica y una oportunidad en la primera. Antes de llegar a esa oportunidad el nacimiento ya produjo un descenso o la cola sigue positiva. Para la etiqueta 2 se intercambian las mitades. Las probabilidades de ausencia decaen exponencialmente con constantes absolutas por la cota de incrementos. Para controlar un conteo mayor que $b$ desde la etiqueta anterior o hasta la siguiente basta pedir esa etiqueta a distancia $\le b/8$ y acotar el número total de oportunidades en ese intervalo. Su tasa ordinaria es $\le2$, con a lo sumo una marca adicional. La misma cota en la ley privada usa la última $N_1$ y la próxima $N_2$, y entre ellas y el corte solamente pueden añadir saltos de salida las caras $A,C$. Esto verifica la cola exponencial uniforme de $l(0-)+r(0-)$.

Bajo (1), $1/k$ es supermartingala por la transformación del paseo matado y su media a tiempo $U$ es $s_0(U)$. La desigualdad maximal en $[U,t]$ seguida de $t\to\infty$ prueba (8). Para el máximo de salidas, $J$ es $k-1$ en el pasado y $k$ en el futuro. Cada competidor del corte $0-$ satisface $J\le l(0-)+r(0-)$. Para el máximo privado el déficit de $A+C$ tiene las mismas expresiones. En un corte competidor es a lo sumo $X(s)+Y(s)+l(0-)+r(0-)$ pues $X(0-),Y(0-)\ge0$. La unión de (7) en $O(u)$ unidades de una corona paga el polinomio en $D$ al nivel $C_A D\log(2+Du)$. Sumar (8) en $u=2^jU$ cuesta $C D\log(2+DU)/\sqrt U$ y la suma de las raíces de esas cotas tiende a cero a $D$ fijo. En el cálculo con fronteras se limita cada retorno al intervalo condicionado.

Así se puede primero limitar los cortes a un compacto, después buscar etiquetas hasta una ampliación y finalmente limitar las longitudes que construyen las colas en esa ampliación. Basta una etiqueta anterior al borde izquierdo y otra posterior al derecho. Cada error es arbitrariamente pequeño a $\mu$ fijo, uniformemente al alejar ambas fronteras. En la ventana finita se puede aplicar variación total, incluso para el máximo con empates. Esto identifica ambos límites del mismo vector y da (3), alcanzabilidad de los extremos y el momento exponencial por $d'_{12}\le l(0-)+r(0-)$. No hace falta intercambiar el límite $H\to\infty$ con $\mu\downarrow1$.

## 5. Transferencia física y magnitud de cada error

El objetivo es exactamente la raíz de [160, §1](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md), 1372af17861c2b17, de altura $N=\lceil\ell^{120}\rceil$, duración $N\ell$, pareja central determinista y convención de cero conjunto en inviabilidad. La ventana polinómica se elige de grado que cubra también la duración. Sólo se usa la definición de $j$. No se emplea la aproximación escalar (5) de [145] con su indicador de ganancia pequeña.

Por [127, §2](127_dos_omisiones_de_optimos_con_visitas_previas.md), 1389e6ea8700092d, en el intervalo de las dos filas los dos incrementos al imponer las visitas cuestan a lo sumo un polilogaritmo $K$. El libre y las tres optimizaciones con obligaciones tienen entonces déficit $\le K$ salvo fallo arbitrario. La inviabilidad total cuesta $\le Ne^{-\ell}$. Con [08, (2)](08_geometria_minima.md), e290b22afb1755c4, en una banda circundante de altura comparable con $\Lambda^{12}$ se obtiene duración $\le K\ell$ para las marcas de la pareja. Retirarlas y usar la fila inmediatamente anterior entre la primera y la última baja el valor a lo sumo $K\sqrt\ell$ por las cuentas simultáneas de Poisson, incluso si coinciden esas dos épocas. La cadena proyectada tiene un corte en la última de ellas, de déficit privado $\le K'\sqrt\ell$ porque el libre privado es a lo sumo el completo.

La caja privada tiene $N-2$ filas, pendiente $\theta=N\ell/(N-2)$, ambos márgenes proporcionales y escala $w_{N-2}\asymp\ell^{81}$. En [119, (1)](119_anticoncentracion_con_testigo_de_un_solo_lado.md), 7841aac02710d3de, se puede tomar el test seguro, distancia $U/2=\ell^{20}/2$ y presupuesto $K'\sqrt\ell$. La razón es $O(K'\ell^{-19/2})$, de modo que se cumple la separación en potencias y se paga $O(K''\ell^{-19/2})$ en probabilidad. El evento ya cuantifica sobre todos los cortes. No se requiere unir en las épocas elegidas. Fuera de ese fallo y de las excepciones de regularidad, se preservan los cuatro máximos al restringir las marcas interiores a la ventana.

**Precisión sobre la frase de truncamiento en §5.** Conviene recortar primero el $Z_i$ de la raíz completa al nivel $b=\ell^{1/4}$. El costo es menor que cualquier potencia inversa por [127] y los momentos polinómicos del total, de media $N^2\ell$. Luego se compara con el test también recortado en la ventana, cobrando a lo sumo $2b$ en el fallo de localización. Basta así el control de [127] para la raíz original. No sería inmediato invocarlo para una optimización con las marcas interiores restringidas a una ventana aleatoria. El costo de localización tras recortar es $O(K\ell^{-37/4})$.

Para el cambio de ley se usa la desintegración de [145, §2] sin condicionar a la conservación de los óptimos. El último máximo privado depende sólo de las caras y marca una caída única, con la misma reserva de una unidad y los mismos dos órdenes débiles de §3. Los relojes retirados son independientes. La prueba de puentes de [08, §4] fija los pisos y las puntas. Por [07, (MC3)](07_tres_brazos.md), 8ccef29692a96d46, con el alcance de [la auditoría geométrica, §3](auditoria_coeficiente_geometria.md), cceba3516ce42fc2, las desviaciones cuestan $K\sqrt V$ y $\sqrt V\,|\theta^{-1/2}-\ell^{-1/2}|\le 2\sqrt{V/\ell}/N$. El precio de los pisos usa [113, (2)](113_colas_de_charlier_por_el_semigrupo.md), 46a233703d175e83, a tiempos deterministas comparables con $N\ell$, en las dos caras de altura comparable con $N$. Antes de condicionar, el costo es
$$
 K\,\frac{w_{N-2}}V\left(\frac{\sqrt V}{s_{N-2}}\right)^3
 =K\,\frac{\sqrt V}{s_{N-2}}=O(K\ell^{-41/2}).
$$
Los prefijos de radio $U$ de puentes de duración $V$ satisfacen [12, (12)], con costo $K\sqrt{U/V}=K\ell^{-10}$. Es un control de la ley de los datos de la ventana entera, así que sirve para el nuevo test. Al multiplicar por el tope y la constante de variación total, el orden dominante es $K\ell^{-39/4}$.

En la recta, (9) a distancia $U/2$ cuesta $O(\ell^{-19/2}\log\ell)$. Para las unidades restantes basta buscar una marca anterior de la fila 1 y una posterior de la fila 2 en sendos intervalos de largo $\log^2 U-O(1)$ que cubran la necesidad de todos los cortes de esa unidad. Se pide que estén a distancia $\le\log^2 U$ y se controlan las cuentas de las caras allí. Todo esto falla con probabilidad menor que cualquier potencia, incluso tras la unión. Una lista que empiece o termine fuera de la ventana sólo compite entonces con exceso $\ge-C\log^2 U$ en un intervalo de largo $\ge U/2$. La versión con nivel negativo de §4 da costo
$$
 C U D^C \exp\{C'\log^2 U/D-d' U/D^2\},
$$
menor que cualquier potencia porque $U/D^2=\ell^{19}$. Se paga de nuevo $2b$ en los fallos para comparar los tests acotados, y el momento exponencial de $d_{12}$ permite quitar el tope del valor completo pues $|Z|\le d_{12}$. La suma es $O(\ell^{-8})$ antes del factor $\ell^2$, suficiente para (4). Las partes positiva y negativa son funciones de Lipschitz uno, así que conservan la estimación por separado.

## 6. Control finito complementario

Enumeré en memoria las 87 381 palabras de longitud hasta ocho de las cuatro letras $A,N_1,N_2,C$. Comparé por programación dinámica los cuatro máximos de subsecuencias con los obtenidos por los cortes y las etiquetas de las dos colas invertidas, conservando en la inversión el estado terminal efectivo. No hubo diferencias, incluso al faltar una exigencia. Entre las 52 936 palabras viables para la pareja hubo 1 187 interacciones positivas y 1 616 negativas. En 37 210 el último máximo libre acabó en una caída etiquetada y en 6 370 en una caída sin etiqueta. El resto alcanzó el extremo derecho. Esto controla los convenios finitos de las etiquetas. El cambio de ley y el paso a la recta se justifican en §§2–4.
