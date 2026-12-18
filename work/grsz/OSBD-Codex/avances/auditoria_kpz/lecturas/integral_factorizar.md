# Lectura integral de III.100–101 · Del área sesgada al equilibrio browniano

**Dictamen.** Verifico las implicaciones de [49](../prueba/49_masas.md), [50](../prueba/50_acoplar.md), [51](../prueba/51_factorizar.md), [52](../prueba/52_abrir.md) y [53](../prueba/53_browniano.md) desde los enunciados previos precisados abajo. La tasa de comparación, la del perfil y la de la varianza por sitio son $C\exp[-d(\log(2+n))^{1/5}]$ con posibles cambios de constantes. La varianza límite es $2M_\infty/v'$, localmente acotada y separada de cero. No intervienen (CU), (IB) anterior, una ley del paisaje ni una expansión de la presión. La frase sobre una potencia inversa de 49.12 necesita el cuantificador del §6. La prueba usa la tasa exponencial escrita y supera ese reparo.

Revisé la deducción completa desde las premisas de 01–48, en particular cómo se emplean el empalme, el transporte de ventanas y el cambio de tiempos. El dictamen no certifica por sí mismo las pruebas internas de esas premisas. En §§7–9 propongo extensiones independientes pendientes de segunda lectura. Ninguna se necesita para el dictamen. Las referencias como 49.16–33 indican líneas de la versión consignada al final.

## 1. Leyes y datos de cada generación

Fijo $K\Subset I=(-\infty,r_*)$, con las ampliaciones interiores de las premisas, y $r\in K$ determinista. Escribo $c=v'(r)$ y $j_v=v(r)$ para no confundir la corriente con el índice. Uso 01.5–22, 31, 111–119, 03.12–28, 67, 06.198–204, 07.16–20 y 34.17–19. La dinámica tiene $\eta_i=h_{i-1}-h_i$, entrada de media $-ri$ anclada en cero y corriente de media $j_v>1$. En $K$ hay $0<c_-\le c\le c_+<1$. El equilibrio a tiempo fijo se obtiene del pasado de los relojes y sus diferencias son causales. Las comparaciones de dos distancias emplean **la misma pendiente**. Uniformidad significa cotas para toda elección determinista en el compacto, incluidas sucesiones móviles.

Escribo $P$ para la ley bilateral ordinaria de Poisson, $\lambda=P\otimes\#(di)\otimes du$ con $u<0$. En el ambiente sin las dos marcas de ensayo uso $I=I_{0n}$, $B=B_{0n}$ y $D=D_{0n}$ de 09.19–33, 53–57 y 17.3–18. De 17.73–106 y 34.3–13,
$$
 I=D+B/2,\qquad \int B\,d\lambda=j_v,\qquad
 j_v/2\le M_n=\int I\,d\lambda\le C_K,\qquad
 d\nu_n=I\,d\lambda/M_n.
$$
Bajo $\nu_n$, $Z_*=B/(2I)\in[0,1]$ tiene media $\bar z_n=j_v/(2M_n)$. Extiendo el cociente por cero en $I=0$. Los puntos de $\nu_n$ se integran respecto de Lebesgue. Una separación real se registra en la fila **inferior** $i$ de un salto a $i+1$. Su ley tras borrar la marca satisface la dominación de 37.26–37.

**Celdas.** Por 22.29–45, $R_s=B_s^2$ y $d(t/s)^\theta\le B_t/B_s\le C(t/s)^\Theta$ para $1\le s\le t$, con $0<\theta<1/3<\Theta<1/2$. Para $N=\log_2 n$, 44.3–32 da celdas deterministas en tiempo y coordenada $i-cu$, índices en $[N/4,N/2]$, duración $S=2^j/c$ y anchos diádicos comparables a $R_S$. Los recintos $U_C$ se anidan a lo largo de cada descendencia. Las hijas de índice $j-k$ son a lo sumo $Cq^{-1-2\Theta}$, $q=2^{-k}$. Una traslación entre madres del mismo índice respeta las filas enteras y las subdivisiones por la igualdad $cS=2^j$. Las fronteras de la familia numerable son nulas para las marcas reales y para la integración de ensayos a pendiente fija.

**Desintegración, 49.16–33.** Para cada exterior $o$ integro directamente en el relleno ordinario de $U_C$ y los puntos de ensayo de $C$, restringiendo a $u<0$. Así obtengo $m_C(o)$. Si $\Phi$ es una prueba positiva del dato $G_j=(C_j,\mathcal O_{C_j})$, Tonelli da
$$
 M_n E_{\nu_n}\Phi(G_j)
   =\sum_C \int \Phi(C,o)m_C(o)\,dP_{\mathcal O_C}(o).
$$
Se puede fijar una versión de los gradientes en cortes racionales y evolucionar entre ellos. Los premios y los datos de arista son medibles por agotamiento de conos finitos. En los datos visitados la masa es positiva y finita casi seguramente. El interior y el punto tienen ley condicional $I\,dP_{U_C}\#(di)\,du/m_C$ restringida a $C$. Al partir la integral en sus hijas $D'$ e integrar primero el interior de cada $U_{D'}$ se obtiene
$$
 \Pi_{j,j-k}(C,o;D',d\omega)
 =\frac{m_{D'}(o,\omega)}{m_C(o)}\,dP_{U_C\setminus U_{D'}}(\omega).
$$
Sumar e integrar da uno. Los distintos $U_{D'}$ pueden solaparse. La partición que se empleó es la del **punto**. El dato hijo determina el dato materno por restricción y por la partición anidada. Este argumento da versiones en una familia numerable a $r$ fijo. No se requiere ninguna independencia interior bajo $\nu_n$.

## 2. Los dos fallos que hay que pagar en ley marcada

**Masa excesiva, 49.35–51.** Sea $p_t=\nu_n(m_{C_j}>t)$. Por la fórmula precedente y unión,
$$
 P\{\exists C:m_C>t\}\le t^{-1}\sum_C E_P[m_C\mathbf1_{\{m_C>t\}}]
 =M_n p_t/t .
$$
Para $t$ grande hasta $N^L$, $L$ fijo, tomo $l=\lfloor a t^{1/3}\rfloor$. Incluso en los bordes $U_C$ contiene las filas de radio $l+2$ en la unidad previa al punto, pues $S\ge n^{1/4}$, $R_S\ge d n^{\theta/2}$ y el desplazamiento por el tiempo es $\le c$. El suceso $m_C>t$ se lee en el exterior. Por 17.124–133,
$$
 (1-Ca^3)M_n p_t\le C e^{-dl}.
$$
Se elige $a$ pequeño antes de $t$ y se absorbe por $M_n\ge1/2$. Sustituir $p_t$ por uno en la unión impediría esta conclusión.

**Suceso en la llegada, 49.74–79.** Escribo $m_i=f_i+f_{i+1}$ para las amplitudes sin insertar, $K_i$ para el número de antecesoras de la última unidad. Por 09.19–33, 53–57, $I>0$ implica $X_0>0,d_n>d_0$ e $I\le m_i^2$. Por 15.171–186 descartar $m_i+K_i>l$ cuesta $Ce^{-dl}$, reduciendo $d$. Tomo un solo anclaje entero antes de un intervalo acotado de épocas de ensayo ampliado por una unidad. Para cada ensayo con el corte, la contracción de 09.96–104 admite densidad $\le\mathrm e$, pues preserva todos los órdenes de pares de filas iguales o contiguas y deja recuperable la lista de antecesoras. La primera marca agregada tiene densidad $l+1$ en el hueco y la segunda cae en $(i+1,u)$.

En el ambiente de llegada, el salto del máximo estricto en la segunda marca atraviesa al menos $X_0$ niveles enteros en la ventana de $2l+1$ niveles que termina en la altura final de cero por 09.75–93. Es aquí donde entran los dos destinos fijos y la altura **de llegada**. En el evento de partida usamos $I\le l X_0$, imponemos que la primera marca sea la última de $i$ anterior a la segunda y dominamos el evento por un mismo $\mathbf1_A$ en la llegada para todos los pares. Sólo ahora se sueltan las restricciones restantes. Por Mecke de dos puntos, en una realización ordinaria de llegada cada segunda marca tiene a lo sumo una primera admisible. La suma de niveles sobre **todas** las segundas marcas no excede $2l+1$ por monotonía del máximo estricto, con ventana común por el anclaje. Agotando el horizonte de partida por monotonía resulta
$$
 M_n\nu_n(E)\le \mathrm e\,l(l+1)(2l+1)P(A)+Ce^{-dl}.
 \tag{1}
$$
No hace falta reconocer $E$ a partir de la llegada. Habría sobreconteo si se perdiese la condición de última marca al integrar los pares.

**Hija marcada, 49.53–68, 81–94.** El fallo $F_j$ de 45.26–42 se lee en el fondo de la hija del punto, antes de insertar marcas de prueba. Para una hija fija se usa 24.3–19 en un intervalo de duración $S$ centrado en ella y con la recta materna. Cada subintervalo tiene duración relativa redondeada $\le 5q$. Con $V\le q^{-\theta/4}$ el término positivo en el compacto es $\le Cq^{\theta/2}$ y el descuento es $\ge k_*5^{-\theta} q^{-\theta}$. Para la conexión a una salida dada se suman las dos cotas en esa salida sobre el camino elegido. Así $D_{\rm osc}\le C q^{3\theta/2}$ y el camino se contiene en radio dos para salidas de radio uno. Tomando $k_2\le k_*5^{-\theta}$ al inicio y $q$ pequeño se obtienen el techo en radio tres y los enlaces en **cada** subintervalo con las tolerancias divididas por diez. El costo es $C_h q^h$ para todo $h$ fijo por los momentos de $V$.

Los ensayos reforzados se leen dentro de $U_C$ con $W>4$. En esa banda finita se enumeran las filas y las sublistas de saltos. Fijados los órdenes de los cortes y las caras, las condiciones sobre sus tiempos son combinaciones finitas de desigualdades afines por linealidad de la posición entre saltos. La eliminación de los tiempos de corte da sucesos medibles. Los relojes auxiliares para demostrar la cota de probabilidad se pueden olvidar. Sólo en $P$, el fallo de una hija fija es independiente de $m_C$. Por tanto la unión $A$ de los fallos reforzados en alguna hija de alguna madre con $m_C\ge b_0$ cumple
$$
 P(A)\le C_hq^{h-1-2\Theta}\sum_C P(m_C\ge b_0)
 \le C_hq^{h-1-2\Theta} M_n/b_0.
 \tag{2}
$$

Para usar (1) con $l=k$, o $l=\lceil C_p k\rceil$, toda operación queda en el recinto de la madre, así que $m_C$ no cambia. La unidad afectada está dentro de la losa temporal de la hija aun para $u$ en un borde de su celda, por el margen $3qS/2$. Comprobé la implicación hacia $A$ en los dos casos difíciles.

* Dos marcas lejanas pueden invertir orden. Sin embargo cada avance cobra y dos cobros consecutivos de un mismo camino original son en filas iguales o contiguas. Por tanto se preserva el orden de la lista completa de cobros de ese camino. Se pueden repetir sus avances en los tiempos contraídos, conservando el final del tramo y adelantando el comienzo hasta una unidad con tope en la cara inferior de la losa. Los cobros extras por permanencia sólo suman. Se conservan el avance total y las filas extremas. El premio centrado nuevo es al menos $U-j_v/B_S$, la oscilación nueva es al menos $D_{\rm osc}-2c/R_S$ y el radio sube de dos a lo sumo a tres. Para la segunda desigualdad se miran los extremos y ambas caras de cada salto. El sobrecosto del techo es $\le j_v/B_S+2k_2c q^{-\theta}/R_S=O(q^\theta)$ por $qS\ge1$. Cabe en el margen de $q^{\theta/4}$.
* Un enlace reforzado podría utilizar las nuevas marcas. En el ambiente anterior se usan sólo los enlaces de la parte posterior a $u$ y la anterior a $u-1$, uniéndolos por permanencia. Se corta después de la marca en $u$ y antes de las de $u-1$. La segunda salida al retroceder tiene radio $\le1/2+q^{\theta/2}/10+c/R_S<1$. La pérdida es $\le q^{\theta/4}/5+j_v/B_S$ y la oscilación $\le q^{\theta/2}/5+c/R_S$. Son menores que las tolerancias requeridas y se mantiene la banda.

Así el éxito reforzado en la llegada fuerza el éxito ordinario de la hija en la partida. (1)–(2) con $h>1+2\Theta$ dan $\nu_n(m_{C_j}\ge b_0,F_j)\le C_{b_0}e^{-dk}$. Incluso resulta $C_{p,b_0}q^p$ para cada $p$ fijo tomando $h>p+1+2\Theta$ y $dC_p>p\log 2$. No se ha condicionado ningún ensayo local en una elección favorable de la hija.

## 3. Dominación, acoplamiento y parada

**Parte común, 50.4–33.** Fijo los dos datos maternos admisibles. Por 44.43–48, 121, 45.7–24, 46.4–11, 47.18–27 y 48.4–19 uso exactamente lo siguiente.

1. Se elige la opción de fechas con los exteriores antes del primer sorteo. Tras integrar ambos sorteos y también los fracasos, cada relleno tiene ley ordinaria dado el **par** de exteriores.
2. Hay una parte de probabilidad $\ge p_*>0$ con la misma separación en coordenadas relativas dentro de ambas celdas, margen temporal $\beta$ y relojes comunes en la losa media en radio $W$.
3. Para $q$ suficientemente pequeño y $qS$ grande, cualquier relleno común nuevo del recinto de la hija que contiene la separación, con los dos controles de 45.30–42, da igualdad de $I$ y $B$ en todos los puntos de ensayo de esa hija salvo las épocas de marcas. Se trata de una garantía sobre reemplazos. No se exige que la separación permanezca en esa celda.

Sea $\rho$ la ley sin normalizar del par de datos hijos proyectados desde el éxito. Para cada test positivo $\psi$ de una marginal, al olvidar el éxito se obtiene el mayorante por la suma de $\psi$ sobre las separaciones ordinarias dentro de la celda madre. El ensayo se indexa con la fila inferior $i$, aunque la marca real a borrar sea de $i+1$. Esa marca está dentro de $U_{D'}$ aun en un borde por $R_{qS}\to\infty$. Por ello el dato exterior de la hija no cambia. Aplico 37.26–37 con exterior materno fijo e integro por separado en cada hija. Para $a=1,2$,
$$
 \rho_a(\psi)\le 2\sum_{D'\subset C_a}\int
      \psi(D',\mathcal O_{D'})m_{D'}\,dP_{U_{C_a}\setminus U_{D'}}
 =2m_a\Pi_a(\psi).
$$
El paso a $\psi=1$ antes de la última igualdad fuerza $m_a\ge p_*/2$. Al dividir $\rho$ por $2\max(m_1,m_2)$ queda una submedida $\gamma$ de masa $s\ge p_*/(2\max(m_1,m_2))$ y marginales dominadas por $\Pi_a$. Si $s<1$ añado $(\Pi_1-\gamma_1)\otimes(\Pi_2-\gamma_2)/(1-s)$, si $s=1$ ya están las marginales. El indicador de aceptación distingue las dos partes. La construcción por integración y elecciones en listas deterministas da un núcleo medible.

Para la parte aceptada se integra otra vez en un **solo** Poisson ordinario trasladado en las hijas, con cada dato hijo fijo, sin sesgo por la separación anterior. En la losa de la hija y en el radio dos usado para comprobar $F_j$, la parte del exterior leída ya coincide. El fallo es por eso el mismo para cada relleno común. En los rellenos buenos coinciden las integrales de $I$ y las de $IZ_*=B/2$. Se usa que ambas celdas están enteramente antes del presente por la condición exterior, con la misma medida de tiempo y conteo. La garantía se integra sobre cada realización de éxito **antes de proyectar**. Los resultados son funciones de los datos proyectados, de modo que la posible singularidad de su ley conjunta respecto del producto es inocua.

Si la integral buena de $I$ es positiva, escribo $z$ para la razón de las dos integrales buenas y $r_a=\nu^{(a)}(F_j\mid G_{j-k}^{(a)})$, con $\nu^{(1)}=\nu_n$, $\nu^{(2)}=\nu_{n'}$. Bajo esas leyes originales
$$
 g_{j-k}^{(a)}=(1-r_a)z+e_a,\qquad 0\le e_a\le r_a.
$$
No se identifican las masas totales de ambas hijas. En particular la diferencia absoluta se acota incluso por $\max(r_1,r_2)$, usando $r_1(1-z)+r_2 z$ en una orientación y el análogo en la otra. Si la masa buena es cero los dos $r_a$ valen uno. La dominación anterior garantiza masa total positiva y finita en ambas marginales.

**Exploración adaptativa, 50.38–52.** Se toman datos iniciales independientes a $j_0=\lfloor2N/5\rfloor$, se completa hasta $j_1=\lceil(N+1)/4\rceil$ y se congela. Los extremos pertenecen al rango común por $\log_2 n'\in[N,N+1]$. Sea $\mathcal H_t$ la historia conjunta después del paso $t$, con sus indicadores, e $L_t$ su índice geométrico. El índice $L_{t+1}$ se conoce dado $\mathcal H_t$, pues la admisibilidad se lee en los datos ya obtenidos. En la marginal $a$ fijo $\psi$ acotada del dato de $j_1$ y pongo $h_j=E_{\nu^{(a)}}[\psi(G_{j_1})\mid G_j]$. Al integrar también el próximo indicador,
$$
 E[h_{L_{t+1}}(G_{L_{t+1}}^{(a)})\mid\mathcal H_t]
   =(\Pi_{L_t,L_{t+1}}h_{L_{t+1}})(G_{L_t}^{(a)})
   =h_{L_t}(G_{L_t}^{(a)}).
 \tag{3}
$$
La segunda igualdad usa la torre de datos anidados. Si un conjunto es nulo en la ley de llegada, cada transición fija desde un nivel anterior le da masa cero casi seguramente allí. La inducción en el número finito de pasos, sumando sobre pares posibles de índices, da continuidad absoluta de la medida de visitas de cada índice respecto de su ley marcada. Con eso bastan las versiones de la torre. Una restricción al éxito o fracaso conserva la continuidad absoluta, aunque pueda alterar por completo las probabilidades condicionales.

El tiempo total está acotado determinísticamente por $j_0-j_1+1$. Integrando (3) hasta el final se obtiene para cada marginal la ley del dato de $j_1$ y, por restricción de éste, la ley de la lista entera. Los relojes y las celdas recuperados coinciden con todos los vistos, incluso cuando la otra exploración decidió el tamaño del paso. La frecuencia se aplica a estas listas completadas.

**Potencias y parada, 50.43–79.** Tomo $k=\lceil N^{1/5}\rceil$, $t_*=N^{3/5}$. La versión reforzada de frecuencia está en la última demostración de 44.121. La mera formulación de 44.46 con todas las potencias inversas de $\log n$ no implicaría por sí sola la tasa escrita en 50.43. Al sumar las colas de masa del §2, el costo conjunto de fallar la frecuencia admisible es
$$
 C e^{-d\sqrt N}+C N e^{-d t_*^{1/3}}\le C' e^{-d' N^{1/5}}.
$$
Fuera de esta excepción, si no hubo aceptación al menos $(j_0-j_1-k-4\eta N)/k\ge d_0 N^{4/5}$ intentos se hicieron. Sea $A_m$ el evento de hacer y fallar los primeros $m$ intentos y $B_m$ el de llegar a comenzar el intento $m$. Como $B_m\subset A_{m-1}$ y el éxito tiene probabilidad condicional $\ge p_*/(2t_*)$ al comenzar cada intento,
$$
 P_{\rm ac}(A_m)\le(1-p_*/(2t_*))P_{\rm ac}(B_m)
                \le(1-p_*/(2t_*))^m .
$$
La ley $P_{\rm ac}$ es la de la exploración conjunta. No se condicionó en la frecuencia futura. Sustituir $m=\lfloor d_0 N^{4/5}\rfloor$ y agregar los fallos de frecuencia cuesta $C e^{-d N^{1/5}}$.

Sea $A(j)$ aceptar saliendo de $j$ y $J$ el índice de parada antes de completar. En $A(j)$, $J=j-k$ y ambas masas están por encima de $p_*/2$. Conservo $\mathbf1_{A(j)}$ al aplicar la cota de proximidad, después la domino por el requisito de masa en cada lista completada. Queda
$$
 E_{\rm ac}\!\left[\mathbf1_{\cup_j A(j)}
        |g_J^{(1)}-g_J^{(2)}|\right]
 \le \sum_{j=j_1+k}^{j_0}\sum_{a=1}^2
 \nu^{(a)}(m_{C_j}\ge p_*/2,F_j)\le CN e^{-dk}.
$$
Aquí $m_{C_j}$ se lee en $G_{j-k}$ y se aplicó la torre en la ley original. No se estimó la probabilidad de un fallo **dado** que la hija fue aceptada. Por (3) con $\psi=g_{j_1}$, la parada acotada y Jensen condicionada en los dos datos de partida,
$$
 E_{\rm ac}|g_{j_0}^{(1)}-g_{j_0}^{(2)}|
 \le E_{\rm ac}|g_J^{(1)}-g_J^{(2)}|
 \le C e^{-dN^{1/5}}.
 \tag{4}
$$
Se usó la cota uno al faltar aceptación. De las medias resulta la primera línea de 49.6 con factor $2M_nM_{n'}/j_v\le C$. Para $n'=n$, Jensen en la segunda copia inicial independiente da $E_{\nu_n}|g_{j_0}-\bar z_n|\le C e^{-dN^{1/5}}$. La independencia sólo se requiere aquí al comenzar.

## 4. El regreso al perfil y la dimensión de la lista

**Test exterior, 51.4–27.** Por 22.29–45, $d n^{1/(2\Theta)}\le T_n=t_r(\sqrt n)\le C n^{1/(2\theta)}$. El exponente inferior supera uno. En 34.55–71 tomo $L=n^{\epsilon'}$, con $0<\epsilon'<\min(1/2,1/(2\Theta)-1)$, y $A'>1+1/(2\theta)$. Salvo costo marcado $C e^{-d\sqrt N}$ alcanza considerar las celdas de $j_0$ que tocan $n\le-u\le n^{A'}$, $|i-cu|\le n^{3/2}$. La lista determinista es polinómica, sus dos cortes $t_\pm$ están antes de cero y distan $4S=O_K(n^{2/5})$.

En una celda de esa lista anclo las alturas en $t_-$ y omito la losa entera en toda la recta. La entrada relativa de $t_-$ y todos los relojes desde $t_+$ son exteriores, luego el nuevo test $\widehat\Phi$ es medible en $G_{j_0}$. Fuera de la lista lo fijo en cero. En $P$, cada cono desde un destino determinista hasta $t_+$ tiene alcance Poisson de parámetro $O(n^{A'})$. Para las filas consultadas de radio $An$ se puede limitar el radio de la base de los conos a $n^{A'+2}$, con costo menor que toda potencia inversa prefijada. En cada fila de ese radio, el aumento **sin centrar** entre cortes tiene norma de orden $h$ acotada por $C_h n^{2/5}$ por 08.51–55. Superar $n^{9/20}$ cuesta $C_h n^{-h/20}$. Al elegir $h$ después de contar celdas y filas se obtiene costo $O_p(n^{-p})$ para todo $p$ fijo en la unión.

En (1) uso como $E$ el fallo de la **propia celda** del punto dentro de la lista y como $A$ el fallo de **alguna** candidata. El cono posterior de esa celda se conserva, las alturas inferiores también y los aumentos sólo pueden crecer en la llegada, pues la contracción conserva el estado y las adiciones son monótonas. No hace falta una implicación de este tipo para las otras celdas. Con $l=\lceil N\rceil$ resulta costo $Ce^{-dN}$. En el éxito, por 01.17–22, el cambio de entrada en el cono limita el de cada altura consultada por $n^{9/20}$. Los accesos se calculan con $H=-\infty$ fuera del cono. Usar $H^+$ en esta composición permitiría orígenes espurios. Una diferencia normalizada cambia a lo sumo $2n^{-1/20}$. Esto prueba el error en primera norma de 51.6–9.

**Dos sesgos, 51.31–52.** Para una función invariante $F$ de una lista finita con costos $L_z$ por altura, incluyo $0,n$ si faltan, a costo cero. Reúno los índices repetidos sumando sus costos. Por el cálculo de covarianza y 17.75–98,
$$
\begin{aligned}
 |\operatorname{Cov}_{\nu_n}(Z_*,F)|
 &\le \|F\|_\infty E_{\nu_n}|g_{j_0}-\bar z_n|+
                  E_{\nu_n}|F-\widehat F|,\\
 j_v(E_{\nu_n}F-E_PF)
 &=\int BF\,d\lambda-j_vE_PF-2M_n\operatorname{Cov}_{\nu_n}(Z_*,F),\\
 \left|\int BF\,d\lambda-j_vE_PF\right|&\le C\sum_z L_z .
\end{aligned}
\tag{5}
$$
La primera línea usa $|Z_*-\bar z_n|\le1$ en el error y medibilidad de $\widehat F$ en el término principal. Para el test anunciado en 49.12, $\sum L_z=O(n^{-1/2})$ y se concluye (Comparar). El paso por $B$ es necesario en (5). Tener por sí sola una covarianza pequeña en $\nu_n$ no identifica $E_PF$.

**Listas crecientes, 52.11–37.** Sobre $n=2^m$ la primera línea de (Comparar) es sumable, pues
$$
 \sum_{j\ge m}e^{-d j^{1/5}}\le e^{-d m^{1/5}/2}
                       \sum_{j\ge1}e^{-d j^{1/5}/2}.
$$
La comparación con el tamaño diádico anterior cubre cada entero. Con $L_n=(\log(2+n))^{1/5}$ resultan $|M_n-M_\infty|\le C e^{-d L_n}$ y $j_v/c\le \chi=2M_\infty/c\le C_K$. Esta definición por contacto antecede a la identificación con una varianza.

Para un contacto $a<b$, $d_0=b-a\in[n^{4/5},C_A n]$, todas las filas de radio $C_A n$ caben, trasladando $a$, en $[-d_0^2,d_0^2]$ a $n$ grande. La unión anterior a escala $d_0$ sigue siendo polinómica aunque el número de repeticiones sea arbitrario. Vuelvo a (4)–(5) y al cálculo del test exterior. Se puede usar el mismo anclaje previo, luego el cambio del test cuesta $d_0^{9/20}\sum_z L_z$ en el éxito. Se obtiene
$$
 \left|\int I_{ab}F\,d\lambda-M_\infty E_PF\right|
 \le C \|F\|_\infty e^{-d L_{d_0}}+
                    C(1+d_0^{9/20})\sum_z L_z .
 \tag{6}
$$
El retiro al pasado de 17 se hizo para cada lista fija antes de emplear la desigualdad independiente del número de filas. Como $L_{d_0}\ge c_0 L_n$ y $(1+d_0^{9/20})/\sqrt n=O_A(n^{-1/20})$, se obtiene (Lista-perfil). La segunda línea de 49.6–12 en su alcance literal de dimensión fija sería insuficiente para este uso.

## 5. De una traslación de ventanas al límite funcional

**Desplazar, 52.41–80.** Uso 29.34–47, 65–89 con ventanas $A_i=(a_i,a_i+\ell]\cap\mathbb Z$, $\ell=\lfloor n^\delta\rfloor$, ordenadas, que pueden repetirse. Fijo
$$
 \max\{4/5,1/[2(1-\Theta)]\}<\delta<1,\qquad
 0<\epsilon<1/2-\Theta .
$$
En las pruebas $G$ invariantes de clase $C_b^3$ uso $D_G$ de 52.48–54, que suma todas las normas de derivadas hasta orden tres con índices repetidos. Si $J$ es el sufijo desplazado a la derecha y $Y(A)=\sum_{k\in A}(\eta_k-r)$, para $i\in J$ las identidades de borde y 16.3–9 dan
$$
 \Delta Q_i=-\frac{Y(A_i+1)}{\ell\sqrt n},\quad
 \|\Delta Q_i\|_2\le C(\ell n)^{-1/2},\quad
 \|n\Delta Q_i-T_i\|_1\le C\sqrt n/\ell,\quad
 T_i=-\frac{\sqrt n}{\ell}Y(A_i).
$$
El $+1$ de la primera fórmula es esencial. Al aplicar Taylor multiplicado por $cn$, el resto cuadrático cuesta $CD_G/\ell$ por Cauchy–Schwarz aun con superposición completa. El reemplazo por $T_i$ cuesta $CD_G\sqrt n/\ell$. En (Campo-finito) se toma $\phi=\partial_iG$, todavía invariante. Las sumas en $i\in J$ de cada uno de los tres costos $C_e(\partial_iG)$ se acotan por $D_G$. Así el resto total es
$$
 C_\epsilon D_G\{\sqrt n\,\ell^{\Theta-1}
              +\ell^{\Theta-1/2+\epsilon}+\ell^{-1}
              +n^{-1/2}(1+\ell^{\Theta-1})\}.
$$
Queda la suma de $E[\mathcal A_{ij}\partial_{ij}G(Q)]$ con signo $\operatorname{sgn}(z-u)$ para $u\in A_i,z\in A_j$, pues la orientación en (Flujo) se invierte por el signo de $T_i$.

En cada pareja lejana de estas ventanas aplico (6) con la pareja de contacto ordenada. El test $\partial_{ij}G(Q)$ se construye en el mismo ambiente. La suma de sus costos está acotada por
$$
 \sum_z\sum_h\frac{\mathbf1_{\{z\in A_h\}}}{\ell\sqrt n}
                      \|\partial_{ijh}G\|_\infty
 =n^{-1/2}\sum_h\|\partial_{ijh}G\|_\infty.
$$
Las parejas a distancia $<n^{4/5}$ son una fracción $O(n^{4/5}/\ell)$ por par de ventanas, incluida la diagonal de peso cero. Se pagan por (Masas) y el techo de $M_\infty$. Al sumar $i,j$ sólo se consume $D_G$. Aparte del error exponencial en $L_n$, todos los costos son $O(D_G n^{-\gamma})$ con
$$
 \gamma=\min\{\delta-4/5,\ \delta(1-\Theta)-1/2,\
                  \delta(1/2-\Theta-\epsilon),\ 1/2\}>0.
$$
Así se obtiene (Desplazar) con los $s_{ij}$ de 52.51–52. Ni la dimensión de la prueba ni la cercanía de $\Theta$ a $1/2$ obligan a usar (CU). La elección de $\delta$ es fija para cada compacto ampliado.

**Un incremento y su suma, 52.84–111.** Se anulan los términos con ambos índices en $J$ por simetría de la Hessiana y antisimetría de $s$. Si el hueco es $\ge\ell$, incluso en igualdad, todo sitio de la ventana derecha excede a los de la izquierda. Para $i\in J,j\notin J$ queda signo menos. Como $\sum_j\partial_{ij}G=0$,
$$
 -\sum_{i\in J,j\notin J}\partial_{ij}G=\partial_J^2G,\qquad
 \partial_J=\sum_{i\in J}\partial_i.
$$
Con $G(x)=f(x_2-x_1)$ da $+f''$. Al dividir por $cn$ el coeficiente es $M_\infty/(cn)=\chi/(2n)$. Taylor para una sola normal de varianza $\chi/n$ sumada en todo el sufijo reproduce ese término con error $\le CD_Gn^{-3/2}$. Con hueco menor simplemente se pagan ambos términos de orden $D_G/n$.

Sea $a^0,\ldots,a^p$ la lista de configuraciones de centros desde todas las posiciones iguales a la menor hasta las solicitadas. Se abre cada hueco con pasos unitarios del sufijo, de izquierda a derecha. Tomo $G_p=G$, $G_{t-1}=\mathcal T_{J_t} G_t$, donde $J_t$ es el sufijo del paso $t$. Estos tests son deterministas, invariantes y satisfacen $D_{G_t}\le D_G$. La suma de $E G_t(Q(a^t))-E G_{t-1}(Q(a^{t-1}))$ telescopa. Hay $a_m-a_1=O_A(n)$ pasos, y los de hueco menor que $\ell$ son $\sum_{i<m}\min(\ell,a_{i+1}-a_i)\le m\ell$. El error es
$$
 C_A D_G\big(e^{-d_A L_n}+m\ell/n\big).
$$
El valor común inicial se cancela. Cada incremento adyacente recibe sólo las normales de su propio hueco, de varianza total $\chi(a_{i+1}-a_i)/n$. Son grupos independientes en la comparación gaussiana. Eso identifica la ley de los incrementos ordenados de un browniano bilateral incluso al cruzar cero. El valor en la primera posición puede estar correlacionado con ellos y desaparece por invariancia. Los huecos de tamaño cero no reciben ningún incremento.

**Malla y suavizado, 53.4–20.** Con $P_0=\lceil e^{\omega L_n}\rceil$ uso la malla de paso entero $\lfloor n/P_0\rfloor$ a ambos lados del cero hasta cubrir $[-A,A]$. Para $n$ grande queda en el compacto ampliado y tiene $m\le C_A P_0$ nodos. El encadenamiento de 16.63–68 da cota media de la seminorma de Hölder $1/4$, sumando $O_A(2^{-k/8})$ a orden ocho. El mismo cálculo funciona para el browniano con $\chi$ acotada. El costo en distancia acotada Lipschitz por interpolar es $O_A(P_0^{-1/4})$. Restar el valor del nodo cero antes de interpolar produce un test invariante de constante a lo sumo dos en supremo. En el perfil discreto pasar a las medias cuesta por nodo $\le C\ell^{-1}\sum_{k=1}^\ell\sqrt{k/n}\le C\sqrt{\ell/n}$.

La convolución con normales independientes de desviación $P_0^{-2}$ cuesta $O(mP_0^{-2})$ en supremo. Cada derivada mixta de orden $e\le3$ se acota por $C_e P_0^{2e}$ con independencia de $m$, usando las normas integrales de las derivadas gaussianas, incluidas las repeticiones. Así $D_G\le C_A P_0^9$. El costo total es
$$
 C_A(P_0^{-1/4}+P_0\sqrt{\ell/n}+P_0^{-1}
               +P_0^9 e^{-d_A L_n}+P_0^{10}\ell/n).
$$
Con $9\omega<d_A/2$ resulta (Perfil-normal). No se amplía el radio $A$ en función de $n$.

**Varianza e identificación, 53.24–49.** En la ley ordinaria, $B_n^r(1)=-(S_n-nr)/\sqrt n$, centrado. A radio uno el test $x\mapsto x(1)^2\wedge U^2$ tiene ambas cotas $\le U^2$ para $U\ge2$ y retirarlo cuesta $CU^{-2}$ por las cuartas normas. Con $U=2e^{d L_n/4}$ queda
$$
 |\operatorname{Var}_{\mu_r}(S_n)/n-\chi(r)|\le C e^{-d L_n/2}.
$$
Para $r,s$ en $K$ el acoplamiento ordenado da $E|S_n^r-S_n^s|=n|r-s|$. La diferencia de variables centradas y normalizadas tiene primera norma $\le2\sqrt n|r-s|$ y cuarta acotada, luego segunda $\le C(\sqrt n|r-s|)^{1/3}$. Por Cauchy–Schwarz el mismo costo acota la diferencia de varianzas normalizadas. Con $n=\lceil |r-s|^{-1}\rceil$ el término de potencia es $O(|r-s|^{1/6})$, absorbible en el módulo de 53.35–38. Separado de cero basta la cota de $\chi$. Por ajuste de 16 y unicidad en cada compacto se obtiene (IB) para cualquier sucesión determinista $r_n\to r\in I$. Comparar a tamaño $n$ con el browniano del precio límite añade el costo del módulo en $|r_n-r|$. Para funcionales continuos de crecimiento polinómico en un compacto se usan las normas de orden mayor de (Difusivo), trasladando los incrementos también para el semieje negativo.

## 6. Uso en la prueba de curvatura y alcance de la tasa

Leí 54.7–35, 40–73 y 55.4–37, 43–60 sólo como usuarios de las estimaciones. Con $r_z=r+z/\sqrt n$, $|z|\le1$, el reloj $t=n/w_{1/\sqrt n}(r)$ se mantiene fijo. Por 22.45, $B_t(r_z)\asymp\sqrt n$ sin reemplazar $w_H$ por $H$. La identidad de centrado tiene corrección $+z(m-ct)/n$ al pasar de $E X(z)$ a $Q(z)$, pues $-ri+r_z i-zi/\sqrt n=0$. Fijado el futuro independiente, con $L=\lceil e^{\alpha_0 L_n}\rceil$ entero se usa exactamente $B_n^{r_z}(y)=\sqrt L B_{nL}^{r_z}(y/L)$. La resta del máximo a entrada de referencia deja un test que se anula en cero, de constante $\sqrt L$. Cortándolo a $\pm L^2$ se paga $C L^2 e^{-d_1 L_{nL}}$ a radio **uno**. Las colas de los supremos, el confinamiento y la retirada de cortes permiten $C_pL^{-p}$ a cada orden fijo. El piso y el módulo de $\chi$ dan $C\sqrt L e^{-d_2 L_n}$ al pasar de $r_z$ a $r$. Esto es uniforme después de tomar expectativas para cada $z$. Con $d_*<\min(d_1,d_2)/2$, $\alpha_0<d_*/4$, $p>d_*/\alpha_0$ se obtiene la precisión usada en 54.

El control de 55 divide el costo de aproximación por $z^2D_z^2Q(0)$, cuyo piso es $d z^{\beta+1}$ por 22.5–11 y la integral de $w_s$. Para $z$ comparable a $\exp[-b(\log(1/h))^{1/5}]$ basta $(\beta+1)b<d_*/2$. La otra condición $L^2 z\to0$ con la misma forma de tasa se logra reduciendo $\alpha_0<b/8$. Los errores resultantes son sumables en los pasos diádicos. En esta comprobación no se tomaron el paisaje ni el límite de curvatura como insumo.

**Precisión editorial y refutación del cuantificador débil, 49.12.** Si «cualquier potencia inversa» significa disponibilidad de $C_p N^{-p}$ **para todo** $p>0$, se pueden usar potencias de logaritmo en las elecciones posteriores. Una potencia arbitraria fija que sólo tienda a cero no basta. La sucesión positiva $m_n=2+\sin(\log(1+\log n))$ satisface $\sup_{n\le n'\le2n}|m_n-m_{n'}|\le(\log2)/(1+\log n)$ y carece de límite. Es un contraejemplo a la inferencia abstracta por comparación, ajeno al modelo. Sugiero explicitar «bastaría disponer de todas las potencias inversas de $N$ en la comparación de masas y en (Etiqueta-inicial), adaptando las escalas posteriores». También se puede suprimir la frase.

Para precisar esta última sugerencia, si ambos errores son $O(N^{-p})$ con $p>1$, la suma diádica pierde un exponente y la malla $P_0=\lceil N^{4(p-1)/37}\rceil$ da error de perfil $O(N^{-(p-1)/37})$ con los costos del §5. La varianza y su módulo conservan exponente $e=(p-1)/74$. Si $e>\beta+2$ basta tomar $L=\lceil N^\alpha\rceil$, $\alpha$ pequeño, para una aproximación de 54 de exponente $e'<e$ arbitrariamente próximo a $e$. Se usa $2e-2\alpha>e'$, $e-\alpha/2>e'$ y suficientes momentos. Con $R=\log(1/h)$ se toma $n=\lfloor h^{-2}R^{-2b}\rfloor$ y $z_0=h\sqrt n\asymp R^{-b}$. Se puede pedir $b-2\alpha>1$ y $e'-(\beta+1)b>1$. Entonces $L^2 z_0$ y el costo relativo son sumables en escalas diádicas. Es una condición suficiente, sin afirmar que sea necesaria.

## 7. Propuesta nueva · Ley límite de las marcas de contacto

Los §§7–9 son **candidatos a revisión independiente**. Examiné si la concentración de la media condicional de la etiqueta autorizaba reemplazar la etiqueta misma por una constante. En realidad se puede pasar a la ley condicional completa, que resulta no degenerada.

Bajo $\nu_n$ escribo $Y_n=(I_{0n},B_{0n})$ y $\pi_{n,r}=\mathcal L_{\nu_n}(Y_n)$. Por (Mitad) los pares toman valores en un espacio fijo numerable $\mathcal Y\subset(\tfrac12\mathbb N_{>0})\times\mathbb N_0$. Para cada índice $j$ admisible, sea $K_{j,n}=\mathcal L_{\nu_n}(Y_n\mid G_j)$. Uso $d_{\rm TV}=\tfrac12\|\cdot\|_1$ entre probabilidades en ese espacio. Existe una probabilidad $\pi_r$ tal que, con $j_0$ del §3 a $n$ suficientemente grande,
$$
 \begin{aligned}
 E_{\nu_n}d_{\rm TV}(K_{j_0,n},\pi_r)&\le C e^{-d L_n},\\
 d_{\rm TV}(\pi_r,\pi_s)&\le C\exp[-d(\log(2+|r-s|^{-1}))^{1/5}]
                  \quad(r\ne s),\\
 \int Z_*\,d\pi_r&=\frac{j_v}{2M_\infty(r)},\qquad
 \sup_{r\in K}\int e^{d\sqrt I}\,d\pi_r<\infty .
 \end{aligned}
 \tag{7}
$$
En particular la primera cota controla la distancia de variación total entre la ley conjunta de $(G_{j_0},Y_n)$ y $\mathcal L_{\nu_n}(G_{j_0})\otimes\pi_r$. Aquí se conserva la ley **marcada** del exterior.

**Prueba.** En la parte aceptada de §3, la igualdad puntual de $I,B$ de 45.16–22 se puede integrar para cada átomo $y\in\mathcal Y$ con peso $I\mathbf1_{\{(I,B)=y\}}$ en los rellenos buenos. Tras normalizar su masa buena, las dos leyes en los datos hijos son de la forma
$$
 (1-r_a)\pi_{\rm buena}+r_a\pi_{{\rm mala},a},\qquad a=1,2 .
$$
Comparten al menos la submedida $(1-\max_a r_a)\pi_{\rm buena}$. Cuando la masa buena se anula basta la cota uno. Así la cota de proximidad de §3 vale directamente para $d_{\rm TV}$, sin sumar un costo de error por átomo. En cada coordenada del núcleo se aplica (3) y la parada acotada. Se suman los módulos por Tonelli **después** de Jensen en la historia inicial, obteniendo
$$
 E_{\rm ac}d_{\rm TV}(K_{j_0,n}^{(1)},K_{j_0,n'}^{(2)})
        \le C e^{-d N^{1/5}} .
$$
Por promedio se obtiene la comparación de $\pi_{n,r},\pi_{n',r}$. Para $n'=n$ se promedia sólo en la segunda copia inicial independiente. La completitud de $\ell^1$ y la misma suma diádica que en §4 dan $\pi_r$ y la primera línea. Para la afirmación conjunta se puede usar como sección positiva el conjunto medible de átomos donde el núcleo condicional supera a $\pi_r$. La fórmula de la media se sigue por acotación del cociente. Como $I\le m_i^2$, 15.171–186 da el momento exponencial de $\sqrt I$ uniformemente bajo $\nu_n$. Se pasa al límite por truncación.

**Pendientes próximas.** Sean $\Delta=|r-s|$ pequeña, $A'>1+1/(2\theta)$, $n=\lceil\Delta^{-1/(10A')}\rceil$ y $T=n^{A'}$. Por 34.55–71, simultáneamente como estimación de cada ley, el costo de limitar los ensayos a $-T\le u<0$, $|i|\le3T$ es $C e^{-d\sqrt{\log n}}$ en la masa $I\,d\lambda$, pues $A'>3/2$. Uso el acoplamiento ordenado causal de ambas pendientes en los mismos relojes. A $i,u$ fijos, ambos conos hacia $0,n$ tienen alcance $\le4T$ salvo $Ce^{-dT}$. En tal caso, si coinciden los gradientes de la entrada en $[-6T,6T]\cap\mathbb Z$, las alturas previas relevantes coinciden hasta suma de una constante. Este radio contiene también $i-1,i,i+1$. Por 09.19–33 las dos lecturas de $I,B$ son entonces idénticas, incluidos los accesos fallidos. La excepción de gradientes cuesta a lo sumo $C T\Delta$ por integralidad, orden, medias y unión. Las segundas normas ordinarias de $I$ a $i,u$ fijos son acotadas por 07.89–92.

Para cada prueba $|\psi|\le1$ en $\mathcal Y$, extiéndase a cero en $I=0$. Por Cauchy–Schwarz primero a punto fijo y después por integración en una región de volumen $\le C T^2$,
$$
 \left|M_n(r) E_{\pi_{n,r}}\psi-M_n(s)E_{\pi_{n,s}}\psi\right|
 \le C e^{-d\sqrt{\log n}}
      +C T^2(\sqrt{T\Delta}+e^{-dT}).
$$
Con $\psi=1$ se controla la diferencia de normalizaciones. El piso $M_n\ge1/2$, $T^{5/2}\sqrt\Delta=O(\Delta^{1/4})$ y la primera línea de (7) prueban la continuidad enunciada. El argumento usa el límite de masas del §4, sin el módulo ya obtenido para $\chi$.

## 8. Propuesta nueva · Factorización con posiciones arbitrarias

Sea $F$ una función acotada de cualquier lista finita determinista de alturas presentes, invariante por suma de constantes, con costos por coordenada $L_z$ ya agregados por fila. No impongo ninguna cota al diámetro de la lista. Para cualquier $|\psi|\le1$ en $\mathcal Y$ y $\varepsilon>0$ fijo propongo
$$
 \left|\int I_{0n}\psi(Y_n) F\,d\lambda
                -M_\infty(r)\pi_r(\psi)E_P F\right|
 \le C_\varepsilon e^{-d_\varepsilon L_n}\|F\|_\infty
              +C_\varepsilon n^{\Theta/4+\varepsilon}\sum_z L_z .
 \tag{8}
$$
Todos los datos de la consulta se fijan antes de observar los relojes. A $\psi=1$ se obtiene una variante de (6). La lista puede crecer con $n$ sin restricción de cardinalidad. La cantidad que cuenta es la suma de costos.

**Prueba.** Elijo $1/4<b<2/5$ y $\zeta>0$ con $b\Theta+\zeta<\Theta/4+\varepsilon$. Puedo reemplazar $j_0$ por $\lfloor bN\rfloor$ en (4) y (7). En efecto las pruebas 44.43–48, 121 admiten cualquier presupuesto fijo $\eta>0$ y elijo $4\eta<(b-1/4)/2$. La cantidad de intentos en §3 sigue siendo $\ge d_bN^{4/5}$ fuera de las excepciones si no hay aceptación. Todos los índices utilizados se conservan en el rango original. Con esta elección las celdas candidatas del §4 tienen $S=O(n^b)$.

Para una celda candidata $C$ pongo $s=4S$ y $m=\lfloor cs\rfloor$. Propago desde $t_+$ por los relojes verdaderos, sustituyendo sólo la entrada en ese corte por
$$
 \widetilde h_w(t_+)=h_{w-m}(t_-)+j_v s-rm .
$$
La entrada es medible en el exterior hasta constante global. A fila $w$ fija el error real menos el aproximado tiene ley $X_r(s)$ de 19.16–26. Por 22.47–52 sus normas de orden $p$ son $\le C_p n^{b\Theta}$. Para una salida $z$ sea $E_{C,z}$ el máximo del error absoluto sobre todas las filas $w$ con acceso a $z$ desde $t_+$. Por (Caminos) domina el cambio de la altura de salida con la misma ancla previa. En $P$ el cono futuro es independiente de los errores de entrada y tiene cantidad media de sitios $\le C n^{A'}$. Mayorando la potencia del máximo por la suma,
$$
 E_P E_{C,z}^p\le C_p n^{A'+pb\Theta},
$$
uniformemente en la posición entera $z$.

Si $L=\sum_z L_z>0$ pongo $\alpha_z=L_z/L$ y $E_C=\sum_z\alpha_z E_{C,z}$. Si $L=0$ el test es constante y basta (7). Jensen da la misma cota de momento para $E_C$ sin pagar el número de filas. Por Markov a orden suficientemente grande y unión sólo sobre las celdas candidatas, el evento de que alguna satisfaga $E_C>n^{b\Theta+\zeta}/2$ tiene probabilidad $O_p(n^{-p})$ para todo $p$ fijo.

En (1) con $l=\lceil N\rceil$ el cono futuro y la entrada aproximada no cambian para la celda afectada. Las alturas del corte superior cambian en a lo sumo $2l$ por 09.19–33, 96–104 y contracción por máximos. Por tanto $E_C$ cambia en a lo sumo $2l$. Ésta es una comprobación necesaria porque ahora los errores pueden tener ambos signos. El fallo marcado $E_C>n^{b\Theta+\zeta}$ en la propia celda implica el evento ordinario anterior en la llegada. Sumando el costo de zona y usando el test aproximado $\widehat F$ que vale cero fuera de la lista,
$$
 E_{\nu_n}|F-\widehat F|
       \le C e^{-d\sqrt N}\|F\|_\infty+n^{b\Theta+\zeta} L .
$$
El primer renglón de (5) vale con $\psi(Y_n)$ en vez de $Z_*$ y un factor dos en el error de aproximación, por (7). Para retirar el sesgo del factor $E_{\nu_n}F$ se mantienen (5) con $Z_*$ y (Unidad). Al multiplicar por $M_n$ se pasa a $M_\infty$ por §4 y a $\pi_r$ por (7). Esto prueba (8).

En particular, para una lista fija de diferencias a escala $\sqrt n$ las marcas $Y_n$ y los valores del perfil quedan asintóticamente independientes bajo $\nu_n$, con marginal ordinaria del perfil en las pruebas de (8). La desigualdad no extiende el control a variación total de perfiles completos.

## 9. Propuesta nueva · Átomos y obstrucción al reemplazo puntual de la etiqueta

Para $h\ge1$ entero propongo, uniformemente en $n\ge1$ y $r\in K$,
$$
 \nu_n\{(I,B)=(1,0)\}\ge a_K>0,\qquad
 \nu_n\{(I,B)=(h-1/2,1)\}\ge
                  \exp[-C_K h\log(2+h)] .
 \tag{9}
$$
Por (7) esto pasa a $\pi_r$. En particular $Z_*$ tiene masa positiva en cero y en todos los recíprocos impares, incluidos uno y $1/3$. Aquí se prueba una inclusión en el soporte. No se ha clasificado el resto de los valores posibles. La cuenta de los átomos a tamaño finito sólo usa 01, 09, 14–15, 17, 34 y 37.

**Preparar un exterior con masa uniforme.** Sean $l=i+1$, $u<0$. Escribo $S(i,u)$ para el indicador de que, insertando en $l$ a tiempo $u$, esa marca resulte la separación de los dos elegidos inferiores hacia $0,n$. Por 01.111–119 y la existencia de una única separación de 34.17–19, $\int S\,d\lambda=1$. Se cuenta primero en un horizonte finito, con entrada causal y el mismo desempate, y se agota por monotonía. En el fondo sin insertar anclo las alturas en $h_i(u-)=0$, denoto $h_k=h_k(u-)$ y uso $P_k,Q_k$ para los premios futuros desde $u$ hacia $0,n$. Por 37.10–17, en $S=1$,
$$
 h_l\le0,\qquad P_i\ge1+P_l,\quad Q_l\ge Q_i,\qquad
 h_k+P_k\le P_i,\quad h_k+Q_k\le1+Q_l .
 \tag{10}
$$
$P_i,Q_l$ son finitos y pueden faltar $P_l,Q_i$. La comparación débil de los $Q$ usa integralidad y el desempate inferior. En la notación de 15.3–19 se tienen $J_i$ y $D_i\le1$, porque las alturas terminales del fondo están dominadas por las de la realización con la marca.

Exijo además $|h_k|\le C$ para $i-3\le k\le l$, $C$ entero grande, y caja vacía en las seis filas $i-3,\ldots,i+2$ y tiempos $(u-2\tau,u)$, $0<2\tau<1$. Por 14.19–30 y 15.13–19 se pierde masa $\le C_K(e^{-d_K C/3}+\sqrt{12\tau})$. Para lo primero basta controlar cuatro gradientes en $u$, para lo segundo el fallo del vacío tiene probabilidad $\le12\tau$ dados el pasado hasta $u-1$ y el futuro posterior a $u$. Se trabaja a horizonte finito y las cotas son uniformes al retirarlo. Elijo $C,\tau$ para conservar masa al menos $1/2$ en el suceso $E_0(i,u)$ resultante.

Para cada $i,u$ fijos conservo los exteriores que en caja vacía dan $E_0$. **No** dejo la marca que definió $S$. Sustituyo el vacío por palabras ordinarias en las dos mitades de duración $\tau$, separadas por $u'=u-\tau$. El superíndice en una letra de la palabra indicará cantidad de repeticiones. Esas palabras especifican todas las marcas de la caja en orden, con las filas de guarda $i-3,i+2$ sin marcas. Las operaciones ajenas a la caja no interfieren. Si las longitudes son $p,q$, la probabilidad de ambas palabras dividida por la del vacío dado el exterior es exactamente
$$
 \gamma(p,q)=\tau^{p+q}/(p!\,q!).
$$
Esto se obtiene integrando por los dos símplices de tiempos ordenados. El ancla común se toma antes de la caja. Los ensayos virtuales al corte $u'$ se usan sólo para leer $I,B$ en ese nuevo fondo.

**Átomo $(1,0)$.** Tomo $L=C+1$, palabra anterior $(i-1)^L$ y posterior $l^L i^L l i$. En $u'$ la altura de $i-1$ es $Z=L+\max(h_{i-2},h_{i-1})\ge1$. Para la arista $(i,l)$ comparo la marca $l$, la palabra $li$ y la palabra $il$ en $u'$. Al tiempo $u$, en las filas $i,l$, las parejas son
$$
\begin{array}{c|cc}
 &i&l\\\hline
 l& L+Z+1&L+Z+1\\
 li&L+Z+2&L+Z+2\\
 il&L+Z+2&L+Z+3
\end{array}
$$
En efecto antes del sufijo $li$ las parejas, restando $L$, eran $(Z,1),(Z+1,Z+1),(Z+1,Z+2)$. La otra fila cambiada $i-1$ vale $Z$. Por (10), $P_{i-1}\le C+P_i$ y $Q_{i-1}\le C+1+Q_l$. Su aporte queda dominado por las columnas de la tabla y lo mismo vale para las demás opciones. Cada fila de la tabla tiene segunda altura igual a la primera o una unidad mayor. Por (10) las alturas terminales se obtienen sumando $P_i$ a la primera columna y $Q_l$ a la segunda, respectivamente. Luego por 09.19–33
$$
 (X_0,X_n,d_0,d_n)=(1,1,0,1),\qquad I=1,\quad B=0 .
$$
Se usan los máximos, incluso si hay empates. El traslado $(i,u)\mapsto(i,u')$ preserva conteo y Lebesgue en su imagen, contenida en $u'<0$. Por integración positiva resulta $\int I\mathbf1_{\{I=1,B=0\}}\,d\lambda\ge\gamma(L,2L+2)/2$. Al dividir por $M_n\le C_K$ se obtiene la primera cota de (9).

**Átomos $(h-1/2,1)$.** El siguiente diseño modifica la idea de elevar una fila a la izquierda de la separación en [la alternativa de varianza estricta](../alternativas/estricta.md), líneas 25–56. Fija exactamente la diferencia de altura requerida y agrega dos últimas letras para eliminar la dependencia de $Q_i-Q_l$. Sean $R=3C+5$, $L=h+C+5$. Las dos palabras son ahora
$$
 (i-2)^R\,(i-1)\,(i-2)^{h+1},\qquad
                 l^{L+1}\,i^L\,l\,i .
$$
Pongo $P_*=R+\max(h_{i-3},h_{i-2})>C$, $b=P_*+2$, $a=b+h$. Al corte $u'$ las alturas de $i-2,i-1,i,l$ son $P_*+h+1,P_*+1,0,h_l$. Para $e=i-1$ la arista de prueba es $(e,i)$ y leo las tres versiones $i,ie,ei$. Inmediatamente después de las pruebas las alturas en $e$ son $(P_*+1,a,a)$ y en $i$ son $(b,b,a+1)$. Al tiempo $u$ las dos columnas de interés, **restando $L$**, dan
$$
\begin{array}{c|cc|cc}
 &i_{-}&l_{-}&i_{+}&l_{+}\\\hline
 i & b&b+1&b+1&b+2\\
 ie& a&b+1&a+1&a+1\\
 ei& a+1&a+2&a+2&a+3
\end{array}
$$
Los subíndices indican antes y después del sufijo $li$. Para $h=1$ las dos alturas intermedias de la fila central de la tabla antes del sufijo son iguales. Las otras filas modificadas tienen alturas a lo sumo $a$. Como $L+b=a+C+5$, sus aportes se dominan por (10). Las últimas columnas vuelven a dar los valores terminales sumando $P_i$ y $Q_l$, respectivamente. Así
$$
 (X_0,X_n,d_0,d_n)=(h,h-1,1,2),\qquad
 I=\int_0^1(h-1+s)\,ds=h-1/2,\qquad B=1 .
$$
Ahora el traslado es $(i,u)\mapsto(i-1,u')$. Las longitudes son $R+h+2,2L+3$. En la integral con peso $I$ se obtiene al menos $(h-1/2)\gamma(R+h+2,2L+3)/2$. Ambas longitudes están acotadas por $C_K(1+h)$, por lo que la cota factorial elemental $m!\le m^m$ y $M_n\le C_K$ dan la segunda desigualdad de (9).

**Consecuencias adversas.** Para algún $\rho_K>0$ ambas masas $\nu_n(Z_*=0),\nu_n(Z_*=1)$ son $\ge\rho_K$. Por tanto para cualquier constante $z\in[0,1]$,
$$
 E_{\nu_n}|Z_*-z|\ge\rho_K,\qquad
 \operatorname{Var}_{\nu_n}Z_*\ge\rho_K/2.
$$
La segunda cota usa $z=\bar z_n$ en el costo cuadrático. En particular sería falso quitar la esperanza condicional en 50.77. Las probabilidades $I\,d\lambda/M_n$ y $B\,d\lambda/j_v$ en el ambiente **con punto** distan en variación total al menos $\rho_K$, tomando $\{I=1,B=0\}$. La proyección contra tests macroscópicos en (5) no contradice esa obstrucción. Además la primera palabra sola, con $L=C+1$, da $2M_n\ge j_v+\gamma(L,2L+2)$ por (Mitad) y (Masas), luego $c\chi\ge j_v+\gamma(L,2L+2)$ por §4.

Como control finito adicional verifiqué las tablas con $C=2$, $h=1,\ldots,10$ y el caso de etiqueta cero, para los cinco valores de cada una de las tres alturas a la izquierda, $h_l\in\{-2,-1,0\}$, $P_l-P_i\in\{-1,-3,-\infty\}$, $Q_i-Q_l\in\{0,-2,-\infty\}$, saturando las otras cotas de (10). Son 37 125 elecciones. La prueba general está en las cuentas de las dos palabras, la cuota integrada de exteriores y el cambio de ley.

## 10. Contraste posterior y versiones

Reconstruí primero las implicaciones de 49–53. Después contrasté las cuentas con [traslado](traslado.md) 9–74, [parada](parada.md) 12–129, [browniano](browniano.md) 7–95 y [cocientes](cocientes.md) 5–62. Coinciden el transporte de los cobros, la torre en pasos adaptativos, el control por suma de derivadas y el uso a radio uno. La justificación de continuidad absoluta en la versión actual de 50.52 está incluida en §3. [Parada](parada.md) 125 ya observa la posibilidad de trasladar conos a consultas alejadas. En §8 la combinación convexa de errores evita toda unión en la lista y el cambio de entrada usa el tránsito centrado.

La fórmula de masa uno tras borrar una separación también figura en [la lectura de estabilidad](integral_estabilidad.md) 139 y [la alternativa de varianza estricta](../alternativas/estricta.md) 12–23. La posibilidad algebraica de $B=0$ con $I>0$ se ve en [la lectura de aristas](integral_aristas.md) 339. El §9 aporta una cota de probabilidad positiva uniforme bajo la ley de área y una familia infinita de átomos. La distinción entre una igualdad tras promediar y una condicional tras fracaso concuerda con O63. La necesidad de sumabilidad concuerda con O65.

Fecha de revisión en Santiago de Chile, 14–15 de diciembre de 2026. Identifico las versiones por modificación local y SHA-256 de sus bytes. Las rutas de la tabla parten de `avances/auditoria_kpz/`. Las fechas fijas del registro se usaron sólo para cotejar las claves.

| Clave | Ruta | Modificación | SHA-256 |
|---|---|---|---|
| N017 | `prueba/01_modelo.md` | 2026-12-14T18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | `prueba/03_equilibrio.md` | 2026-12-14T18:43:54-03:00 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N173 | `prueba/06_velocidad.md` | 2026-12-14T23:10:56-03:00 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| N031 | `prueba/07_encaje.md` | 2026-12-14T18:56:41-03:00 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N033 | `prueba/08_umbral.md` | 2026-12-14T19:01:49-03:00 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| N036 | `prueba/09_intercambio.md` | 2026-12-14T19:04:10-03:00 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N053 | `prueba/14_testigos.md` | 2026-12-14T19:27:32-03:00 | `32ed25d81821bcc72b45c3ccd773eb447c710c3ac0fad82fdf50969d22c76d31` |
| N058 | `prueba/15_aristas.md` | 2026-12-14T19:32:24-03:00 | `83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676` |
| N055 | `prueba/16_difusivo.md` | 2026-12-14T19:30:53-03:00 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N059 | `prueba/17_contactos.md` | 2026-12-14T20:30:07-03:00 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N063 | `prueba/19_replicas.md` | 2026-12-14T20:39:29-03:00 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| N068 | `prueba/22_escalas.md` | 2026-12-14T20:46:50-03:00 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N071 | `prueba/24_tramos.md` | 2026-12-14T20:50:43-03:00 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N086 | `prueba/29_ventanas.md` | 2026-12-14T21:08:21-03:00 | `d862fd27913b5f9c2ee6c4e200e4b464d3a3348791b3f7c16da050c59769bbed` |
| N111 | `prueba/34_palabra.md` | 2026-12-14T21:41:55-03:00 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N116 | `prueba/37_borrar.md` | 2026-12-14T21:46:18-03:00 | `f55a19d6ebc8a32fa7ce63dd97b7ac150c0a7d42195993a2a5c8e98f26e5c94b` |
| N122 | `prueba/41_coronas.md` | 2026-12-14T21:57:42-03:00 | `37a6de390ae7ee37c49e9c7d2c7df5a1673fec30e78b76f1d8339e291fa72d2f` |
| N126 | `prueba/42_cambio.md` | 2026-12-14T22:00:49-03:00 | `bef77e2c584dccfe4cd70768bba648f88320604b7739cf534d52c0b7cf3aaf2f` |
| N128 | `prueba/43_recuperar.md` | 2026-12-14T22:04:55-03:00 | `7c0974aa6037936780e10124a2ed88c67db18ee6dfd209f14cc50216302b6384` |
| N129 | `prueba/44_datos.md` | 2026-12-14T22:08:29-03:00 | `c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607` |
| N131 | `prueba/45_sustitucion.md` | 2026-12-14T22:12:13-03:00 | `e0e49d39dfbf6225bfeb841b8e96361457dcbf1054512730a22b3dce9be2fe6d` |
| N133 | `prueba/46_conectores.md` | 2026-12-14T22:15:16-03:00 | `56a738f6d3dae2844efdcfa7eef9c36cdabf96e7ffd69320cfa3256d75d3c5f2` |
| N134 | `prueba/47_hileras.md` | 2026-12-14T22:16:16-03:00 | `fb2469c572d3d46228a27c75de17a7ad7f8e6ccf04efb7ca584673eebc56973b` |
| N135 | `prueba/48_empalme.md` | 2026-12-14T22:16:43-03:00 | `e671d5d1fe6297008f62c0a82cf97a4945c1433e7e96a033718e65d6b46cdcb7` |
| N141 | `prueba/49_masas.md` | 2026-12-14T22:24:46-03:00 | `4b9bcdcc6c613f54b101b03b781770b6de39805a38b8e9c1236970bdb6b88fca` |
| N148 | `prueba/50_acoplar.md` | 2026-12-14T22:32:02-03:00 | `c89f0de35a31b25245aa13ee64848c0eb4e25995be6c50963f5717b42ab88af7` |
| N143 | `prueba/51_factorizar.md` | 2026-12-14T22:26:10-03:00 | `f89b4836e4b2742a46b23006268fffa1c1f0915b05d5ab1b6e7d0deebc1fd90b` |
| N144 | `prueba/52_abrir.md` | 2026-12-14T22:30:17-03:00 | `da6a27a6cc74151042307a23432ba12936991b6364111b8417c4a0317c387cc3` |
| N145 | `prueba/53_browniano.md` | 2026-12-14T22:30:50-03:00 | `b9b1539a47cf693ca2bb6f982d06dbbce9c5837c897bced17a2c7fa75c81dc47` |
| N149 | `prueba/54_curvatura.md` | 2026-12-14T22:34:49-03:00 | `0b4bcebb8463b280fb5f0c2c672e8ba449d8e81abb858033cfffd61bc5e3a5e7` |
| N151 | `prueba/55_cocientes.md` | 2026-12-14T22:39:09-03:00 | `a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359` |
| N152 | `alternativas/estricta.md` | 2026-12-14T22:41:07-03:00 | `9eb50cd2a2daa90b894844b21815df7dcff108fd8caefb2ab8ca2af4f3d7f443` |
| N139 | `lecturas/traslado.md` | 2026-12-14T22:23:58-03:00 | `3c87c8f9efbba787abf40c919fd53d7b0a9df9941c353006efe9951d9cf3024c` |
| N146 | `lecturas/parada.md` | 2026-12-14T22:31:23-03:00 | `031c7d588cc22c4feef78e7046798d534617eeb9fa10926c6a9577848860b06e` |
| N150 | `lecturas/browniano.md` | 2026-12-14T22:35:09-03:00 | `6d142f9c97972021511aa69519df00625a3b4c25ca53d781e4176106ec7c625f` |
| N154 | `lecturas/cocientes.md` | 2026-12-14T22:43:34-03:00 | `6a88110b15df7128bee47f65a28805ede52518ea41268025c69c9bedf1ac9205` |
| N183 | `lecturas/integral_estabilidad.md` | 2026-12-14T23:38:48-03:00 | `29b312096fdd41079d681962ab1f87717ef961414c2b89761bd1f079b4ee782a` |
| N176 | `lecturas/integral_aristas.md` | 2026-12-14T23:29:01-03:00 | `872c0e214d8329e4798b96fddbb6f0c2053fe846c291cf762497841686eb9335` |
