# Revisión independiente de [307] · Exceso de tramos y cola derecha

**Dictamen favorable a (1)–(7).** Revisé [307](307_exceso_de_tramos_y_cola_derecha_uniformes.md), SHA-256 06e004084e229077850b6ddbb78afd4c17308f6a1f1af03d8dd29b0a2fdb96e2. No encuentro una brecha. El argumento de BK funciona para el premio más la oscilación de una misma trayectoria. La cota inferior se obtiene del paisaje con el reloj de radio finito a cada precio normalizado, sin presuponer [305, (1)] ni el equivalente absoluto de la curvatura en radios arbitrariamente pequeños.

La ley es la de los relojes de Poisson ordinarios. La celda, el marco, el horizonte y el precio son deterministas. En (2) los extremos temporales del camino son libres. En (3), (4) y la segunda línea de (5) son esenciales la duración completa y el toque de una celda prescrita. Sin la última condición las verticales de infinitas filas independientes darían un supremo infinito a duración fija.

## 1. Cambio de unidades

Los identificadores breves son prefijos SHA-256. Para $r=M_0 z$ con $z$ en un compacto negativo, sea $\alpha=M/M_0=C_{M_0}(z)^{-1/2}$. Por [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb, y [282, (1)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, $\alpha=|z|+o(1)$ uniformemente, $p=z/\alpha\to-1$ y $C_M(p)=1$. La inversión de la velocidad da $p=p_M$. El cambio sirve para toda sucesión determinista de esos precios.

A duración física fija las duraciones reducidas satisfacen $T=T_0/\alpha^2$. La característica física es la misma y el premio corregido en las nuevas unidades es el anterior dividido por $\alpha$. Distinguiendo los dos relojes por superíndices,
$$
 w_{1/b}^{M}(p)=\alpha^2 w_{\alpha/b}^{M_0}(z),\qquad
 t_p^{M}(b)=t_z^{M_0}(b/\alpha)
$$
cuando ambos radios están en su dominio. A tiempos grandes se obtiene $B_p^M(T)=\alpha B_z^{M_0}(T_0/\alpha^2)\asymp B_z^{M_0}(T_0)$ por [285, (5)](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00. A tiempos acotados se absorben las mesetas en las constantes. Para [305, (1)] el factor $M\sqrt D$ es comparable con $M_0\sqrt D$ y basta pedir, por ejemplo, $D\ge M_0^{P_0+1}$ para asegurar $D\ge M^{P_0}$ con $M_0$ grande. A un mismo precio físico el cambio es idéntico en las dos longitudes.

En [285, (5)] tomar $\eta=1/12$ da $12/37>8/25$ y $12/35<7/20$. Resultan (1), $B_T\ge dT^\theta$, $B_T\le CT^\Theta$ y $R_T/T\to0$ uniformemente. Se puede escoger $B_0$ grande con $t(B_0)\ge1$ y $\sup_M t(B_0)<\infty$ usando las cotas a radio fijo de [271].

## 2. BK con el puntaje conjunto

Escribo $A(\pi)=Z(\pi)/B_T+k_0\mathcal D(\pi)/R_T$. En [286, (1)](286_cotas_simultaneas_de_tramos_con_reloj_variable.md), e6572efdd3fd8256, se usa la versión para trayectorias con descuento sobre la oscilación. Fijando la primera celda o la última, se centra allí el marco del peso. Como $\delta\le2$, basta $0<k_0<d_0 2^{-\theta}$ con el $d_0$ de esa versión para conservar un descuento $d_1\mathcal D/R_T$. El suceso de enlace $a\to a'$ con $A\ge l$ obliga a que el control de [286] multiplicado por una constante sea al menos $l+d_1(|a-a'|-1)_+$. Un solo orden fijo $q>1$ basta para hacer que la matriz de probabilidades $P_{aa'}$ a umbral $l_0$ tenga ambas sumas, por filas y por columnas, a lo sumo $1/2$. El umbral de $M$ puede fijarse para ese orden.

En un corte se asigna cada marca a una sola parte. Se suman exactamente cobros, avances y duraciones. Los dos conjuntos de posiciones transversales comparten el valor del mismo lado del corte, luego la oscilación del conjunto unido es a lo sumo la suma de las dos. Así $A$ es subaditivo, aunque la parte $Z$ pueda ser negativa. Al explorar en cualquiera de los dos sentidos, la oscilación del fragmento crece en una marca en a lo sumo una fila. Entre marcas crece como máximo a razón uno por unidad de tiempo reducido. El exceso en el primer cruce queda acotado por $C_0$ como en §2. Se puede tomar $l_0>C_0$ para excluir éxitos de duración cero. Con $r<m$ fragmentos completados y un resto sin nuevo cruce, el total es a lo sumo
$$
 r(l_0+C_0)+l_0<m(l_0+C_0).
$$
Esto fuerza los $m$ éxitos requeridos. Hacia adelante se corta después de cobrar la marca de cruce y hacia atrás justo antes en tiempo cronológico. La siguiente parte se inicia en el mismo lado y con la misma fila, sin duplicar el cobro.

Para cada lista fija de índices de celdas se pide sólo la existencia de tramos con ese puntaje y esos extremos espaciales por celdas, sin imponer el primer cruce. Por [59, §§1–2](59_transferencia_osbd.md), ee11e302642973a4, todo avance se certifica por una marca de llegada cobrada. Conservar los cobros de cada parte conserva también su trayectoria geométrica, incluidas las dos caras de cada salto, y por tanto su oscilación. Si al suprimir otras marcas desaparece una marca excluida en una punta, queda un corte ordinario a la misma época y fila. Las marcas añadidas permiten conservar los avances y cobrar las permanencias adicionales. Las condiciones siguen siendo crecientes. La monotonía de la fila física y los extremos en dos celdas fijas acotan el recinto necesario. En él hay una lista finita de marcas casi seguramente. Para cada elección de saltos y cobros, los extremos de la oscilación se buscan entre puntas y lados de saltos. Las desigualdades en los tiempos libres quedan afines tras esa enumeración, también con los bordes estrictos de las celdas.

En la inducción de BK el coeficiente $1-2p_0$ es no negativo y la diferencia final es $p_0^2(a_1-a_0)(b_1-b_0)\ge0$. En el paso a Poisson, si el recinto tiene masa $\Lambda$, reponer la parte común de dos retenciones con dos copias independientes cuesta a lo sumo $3\Lambda/m_0$. Se anula la varianza de cada probabilidad condicional y se pasa al producto para cada lista finita, antes de sumar listas. Se obtiene $(P^m\mathbf1)_a\le2^{-m}$ o el análogo con la transpuesta. El entero $m=\lfloor l/(l_0+C_0)\rfloor$ y un prefactor para los niveles pequeños dan (2). Si se admite indistintamente uno u otro extremo prescrito se paga a lo sumo un factor dos. La selección de cortes con los relojes no se ha tratado como independencia.

## 3. Subdivisión y tasa

En una losa de duración $s$, la cola de (2) controla el momento exponencial del supremo a entrada prescrita para $0<\lambda<d$. Para usar el supremo basta integrar probabilidades de desigualdad estricta. Reservando $k_1=k_0/3$ se dispone de otros dos tercios para pagar $|a-a'|-1$ y, en la losa del toque, $\operatorname{dist}(a,J)-1$, ambos en unidades $R_s$. Para el segundo se restringe el supremo a tramos con ese toque. La independencia de las losas vale por cortes deterministas, casi seguramente libres de marcas. Los índices se toman en la misma coordenada transversal global. Con el índice de entrada en la losa del toque fijado, las sumas a izquierda y derecha cuestan $C^m$ por series geométricas. El factor restante es
$$
 C m(1+R_T/R_s)\le C' m(1+m^{2\Theta}).
$$
Lo absorbe Markov exponencial con $C_1$ grande. Esto verifica (3) incluso si el toque se produce en un corte o al lado de un salto.

Poniendo $N=T/t(b)\ge1$ se tiene $N/2\le m=\lfloor N\rfloor\le N$, $t(b)\le s\le2t(b)$ y $1\le Q=B_s/b\le C_3$. Tras dividir el evento de (4) por $Q$, el coeficiente de $\mathcal D/R_s$ es $k_2Q\le k_1$ y el umbral es al menos $C_1m+u/C_3$. La probabilidad de (3) da (4) para cualquier signo de $Z$.

La ecuación $x/T=b/t(b)=w_{1/b}(p)/(4b)$ conserva el factor cuatro y decrece estrictamente en $b$. El extremo $b=B_T$ da $x=B_T$ y tasa uno para $T$ grande. Para $b'\le b$ que produce $\lambda x$, [285, (3)] encierra $\lambda$ entre constantes por $(b/b')^{2-\eta}$ y $(b/b')^{2+\eta}$. Por tanto $\lambda b/b'$ queda entre constantes por $\lambda^{1+12/25}$ y $\lambda^{1+12/23}$ para $\eta=1/12$. En (6) sirve por ejemplo $\omega=2/5$.

Para la cota superior libre se elige $C_*\ge\max(1,2C_2)$. Con $b'=C_*b\le B_T$,
$$
 C_2 T/t(b')\le C_2 C_*^{-2}N\le N/(2C_*)=x/(2b').
$$
El mismo valor para $u$ da el exponente pedido. Si $b'>B_T$, entonces $N=t(B_T)/t(b)\le C C_*^{3+\eta}$ y se absorbe en el prefactor. La pareja fija toca la celda determinista que contiene su inicio.

## 4. Ganancia positiva y concatenación independiente

En [290, (1)](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md), 4fbb368284592d60, se usa la versión cruda con acceso en compactos. Para $T=s$ y las puntas $(0,0;y,1)$, con $y=(a-s)/(2R_s)$, se obtiene exactamente la llegada entera $a$ y el valor $\mathcal H_s(0,a)/B_s$. La escala física de altura es $M B_s$, la de duración $M^2s$. La condición $p\to-1$ se verifica por §1, uniformemente en el precio reducido original.

La marginal en cero de [291, §3](291_tres_cartas_y_tracy_widom_en_un_regimen_superpolinomico.md), 7986eed44eba5379, tiene probabilidad positiva de superar dos. Cotejé [Tracy y Widom, Airy Kernel and Painlevé II, p. 7, (22) y (24)](https://arxiv.org/pdf/solv-int/9901004v2#page=7). La solución es asintótica a $\operatorname{Ai}$ al infinito y la integral de $(x-2)q(x)^2$ sobre $[2,\infty)$ es positiva, de modo que $F_2(2)<1$. La continuidad da probabilidad positiva de que el ínfimo en $|y|\le\eta_0/2$ supere $3/2$ para algún $\eta_0>0$. Basta tomar una sucesión numerable de radios tendientes a cero. En el acoplamiento de [290], el acceso y un error uniforme menor que $1/2$ dan (7). Si no existieran umbrales comunes en $M,s$, se elegirían ambos tendiendo a infinito con fallos de esa cota, contradicción. No se usa un límite a $M$ fijo ni la identificación de $B_s$ con $s^{1/3}$.

Para $N=N_T(x)$, $m=\lceil C_4N\rceil$, $C_4\ge1$, vale $C_4\le m/N\le C_4+1$ y
$$
 \frac{t(b)}{C_4+1}\le s=\frac{T}{m}\le t(b).
$$
Cada diferencia de pisos difiere de $n/m$ en menos de uno. Al dividir por $R_s$ se paga $C D m^{2\Theta-1}+1/R_s$. Por (1), $b/B_s=B_{t(b)}/B_s\le C(m/N)^\Theta$, que da $mB_s\ge C^{-1}(m/N)^{1-\Theta}x$. Se elige primero $C_4$ para que el primer costo sea menor que $\eta_0/2$ y se alcance el premio. Después se toma $s_0$ para (7) y $1/R_s\le\eta_0/2$ cuando $s\ge s_0$. Basta elegir $b_0$ fijo con $\inf_M t(b_0)\ge (C_4+1)s_0$ y $a_0$ menor que el ínfimo de $w_{1/b_0}(p)/(4b_0)$ para $M$ grande, positivo por [271]. Así $s\ge s_0$ incluso a $x=a_0T$. Finalmente se toma $T$ grande para que el intervalo sea no vacío y $n\ge0$. La concatenación en filas y épocas deterministas suma exactamente los centros y cuesta al menos $p_0^m\ge e^{-CN}$ sin acoplar entre sí los paisajes usados para estimar (7).

## 5. Falta de acceso y eliminación del prefactor

Sea $Y$ el premio con piso antes de centrar. Por [287, (1)](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md), a4f395a2b61a147b, $\|Y\|_2\le C_D B_T$. Con entrada de equilibrio ordinaria anclada en cero e independiente de la losa, el incremento corregido hacia $n$ tiene media cero. Con acceso la opción desde cero domina $Y$. Sin acceso la opción desde $n$ tiene, tras promediar sólo la entrada, valor al menos $-MjT$ por la media $-rn$ de la altura inicial y el premio vertical no negativo. En ese caso $Y=pn-MjT\le-MjT$. Resulta $\mathbb E Y\le0$ sin restringir la ley de entrada por un suceso dependiente de ella.

La cota inferior en $x=B_T$ implica $\mathbb E Y^-\ge\mathbb E Y^+\ge d B_T$. Por Cauchy–Schwarz, $\Pr(Y<0)\ge d'>0$. Luego la cola superior de la pareja fija está acotada por $\min(1-d',C e^{-dN})$, que es $\le e^{-d''N}$ separando $1\le N\le N_0$ y $N>N_0$ con $N_0$ fijo grande. Se conserva el prefactor en la versión libre.

Cotejé sólo en lectura las fuentes de densidad fija de [307, §1]. Coinciden los prefijos SHA-256 de 01, 25 y 32 y de las tres lecturas. La lectura de 25 corresponde a la versión anterior allí indicada. La prueba local vuelve a justificar el paso modificado con el puntaje conjunto y conserva las condiciones de duración y toque. La identificación previa de [290] usa la compacidad de [286]–[289] y el reloj de [285, §2]. No requiere la comparación de contactos de [305].
