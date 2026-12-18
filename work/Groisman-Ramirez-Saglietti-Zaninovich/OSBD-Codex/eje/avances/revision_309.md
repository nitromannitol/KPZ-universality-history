# Revisión independiente de [309] · Casi empate en una franja

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [309](309_probabilidad_de_casi_empate_en_una_franja.md), SHA-256 86c7826cf9b6f1aa3d2a2a4d593d18254fbbea12dce4903d4740e3dc85991baf. Se sostienen (1)–(5), incluido el costo $C_{D,\zeta}b^{3/7}$ para $b B_T\ge1$. No encontré una brecha. El resultado condicional es sobre la intersección con la existencia del testigo interior con pasos moderados. El costo de obtener esa moderación por (1) corresponde a la ley ordinaria.

## 1. Alcance y fuentes

Usé [307, §§1–2 y (5)–(6)](307_exceso_de_tramos_y_cola_derecha_uniformes.md), 06e004084e229077, con [dictamen favorable](revision_307.md), 0bcae3a08fa37ec0, y [287, (1)](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md), a4f395a2b61a147b. El [dictamen de 287](revision_287.md), e1f0f6b055ceb139, identifica la versión anterior 31cddc2155536e70. Comprobé en la actual las precisiones sobre desplazamiento común y umbral de $M$ según el momento. Aquí basta un orden fijo. Cotejé en sólo lectura [35, líneas 3–84](../../avances/auditoria_kpz/prueba/35_franja.md), ee89d1bd3f7bf513, y su [segunda lectura, §§1 y 3](../../avances/auditoria_kpz/lecturas/covarianza.md), f49d843d9751a4e1. Las versiones coinciden con [309]. Los costos cuantitativos se obtienen con los insumos del eje.

Bajo [307, §1], $M=c^{-1/2}$, $p=r/M$ corresponde a velocidad reducida uno. En los dos sentidos de lectura la posición transversal es $i-u$ a tiempo reducido $u$ y se cobra, según [282, (1)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e,
$$
 Z=H/M+p\,\Delta i-Mj\,\Delta u
$$
con las diferencias orientadas hacia adelante en tiempo físico. Las épocas de corte son deterministas, casi seguramente sin marcas. El cobro se suma exactamente al concatenar. La malla debe tener una misma traslación en todos los cortes. Los parámetros, centros y $N$ celdas prescritas en (1) son deterministas. Las cotas uniformes así obtenidas no representan un único evento de éxito simultáneo en todas las traslaciones.

## 2. Itinerarios y pasos efectivos

Escribo $h=|a'-a|$ y $k_0$ para el descuento de [307, (2)]. La oscilación transversal entre esas celdas es al menos $(h-1)R_s$, incluidos desplazamientos negativos de la coordenada transversal. Tomando $0<2k\le k_0$, en $V>u>0$ algún camino tiene
$$
 Z/B_s+k_0\mathcal D/R_s>u-k_0 .
$$
La cola exponencial da el momento de $V$ uniformemente a $\lambda>0$ pequeño, absorbiendo los niveles $u<1+k_0$. La convención sin acceso es $U=-\infty$, $V=0$.

Un itinerario determinista consulta intervalos disjuntos de los relojes. Es válido multiplicar los momentos para ese itinerario aunque los máximos de sus pasos no sean concatenables. Sumar en todos los incrementos enteros da el costo de las líneas 24–29. Se toma $C_0$ para que la base sea menor que uno. En el éxito, cualquier camino efectivo con piso $-m B_s$ cumple
$$
 -m\le\sum Z_j/B_s\le\sum(V_j-2k h_j)
        \le C_0m-k\sum h_j,\qquad
 \sum V_j\le(2C_0+1)m .
$$
La cantidad de pasos con $h_j>J$ o $Z_j>J B_s$ es a lo sumo $m((C_0+1)/k+2C_0+1)/J$. Basta tomar $J$ entero mayor que el doble del paréntesis. Así se admiten caminos escogidos después de ver los relojes. El piso se exige para el tramo de la losa, antes de sumar precios externos.

## 3. Caja de ganancia

Sea $\sigma=s/3$ y sea $x$ el centro transversal de la celda. En cada corte interior $u$ se redondea $x+u$ al entero más cercano, resolviendo los empates de modo determinista. En cada tercio exterior, tras una sola traslación entera común de filas, las puntas se encuentran en ventanas de radio a lo sumo $(J+1)R_s+2\le C_J R_\sigma$ alrededor de $0,\sigma$. Se usa $R_s/R_\sigma\le C3^{2\Theta}$. Todos los avances requeridos son positivos para $s$ grande porque $R_s=O(s^{2\Theta})=o(s)$. En [287, (1)] la norma se refiere al premio con piso antes de centrar. Se suma expresamente la falta de acceso de alguna pareja, de probabilidad $O_J(e^{-d M^2\sigma})$, para pasar al premio crudo. Por Markov y unión se consigue que los dos tercios exteriores simultáneamente den los pisos $-K B_s$ con probabilidad al menos $1/2$ a $K,s_0$ grandes. No se necesita unión adicional por sitio.

En el tercio medio el avance entero difiere de $\sigma$ en a lo sumo uno. Por monotonía del reloj de [285, §2](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00, y [307, (1)], para $x_*=(2K+J+1)B_s$ se cumple
$$
 1\le x_*/B_\sigma\le C_{K,J},\qquad x_*\le a_0\sigma
$$
al aumentar $s_0$. Como $N_\sigma(B_\sigma)=1$, [307, (6)] da una cota superior fija para $N_\sigma(x_*)$. La primera línea de [307, (5)] da ganancia con probabilidad $\ge p_1>0$ uniforme. Las pruebas exteriores usan tercios temporales disjuntos del central. Por independencia y concatenación se obtienen todas las parejas con probabilidad $\ge p_1/2$, aún sin exigir la caja.

Un camino desde $a$ que salga de la caja tiene oscilación en unidades $R_s$ al menos $D_0-1/2$. Por [307, (2)] la existencia de cualquiera de esos caminos con el premio requerido cuesta $\le C e^{-dD_0}$. Al final se toma $D_0$ suficientemente grande para perder a lo sumo $p_1/4$, incluyendo las celdas terminales en la caja. Esto deja (3) con $p_0=p_1/4$. Los auxiliares que sirvan para probar [287] no forman parte de $E_Q$. Una conexión confinada, incluidas las dos caras de los saltos, sólo cobra marcas de su fila física posterior dentro de la caja. Al añadir marcas puede mantener los mismos avances y cobrar las permanencias. Por ello $E_Q$ es local y creciente.

## 4. Condicionamientos y reemplazo

Dado el exterior de la franja determinista, incluida en su caso aleatoriedad conjuntamente independiente de los relojes, el interior conserva su ley de Poisson. Las restricciones y pagos exteriores están fijados. Entre los mismos sitios se acepta todo enlace en la franja con su premio aditivo $Z$. Por tanto $F=\{L>z\}$ es creciente al agregar marcas interiores. En particular se permite que la trayectoria modificada salga del tercio central. Con $L=-\infty$ no hay testigo.

Las cajas para las celdas que tocan el tercio central quedan en la franja en cuanto
$$
 (D_0+1/2)R_s\le (2D/3)R_T .
$$
Basta $m$ grande, pues $R_s/R_T\le C(\zeta/m)^{2\theta}$. Para una de esas cajas, en $A_Q$ se descarta todo el paso del testigo, incluso la parte que pudo salir de la caja. La nueva conexión respeta exactamente las filas y épocas en sus dos cortes. Los otros pasos conservan sus marcas. La ganancia es al menos $(J+1-J)B_s=B_s$. Como el valor original supera estrictamente $z-B_s$, se llega a $F$ aun con igualdad en la ganancia, sin hipótesis de continuidad de los premios.

Fijados además los demás relojes de la franja, escribo $P_\eta$ para la probabilidad en la caja. Dos sorteos independientes de su contenido y el reemplazo dan
$$
 P_\eta(A_Q)P_\eta(E_Q\cap F^c)=0
$$
para casi todo resto $\eta$. No hace falta que $A_Q$ sea creciente. Si el primer factor es positivo, usando $P_\eta(E_Q)=p_Q=\Pr(E_Q)$,
$$
 E_\eta[\mathbf1_F W_Q]=1-P_\eta(F)\ge P_\eta(A_Q).
$$
Si es nulo, la esperanza es no negativa por asociación de $F,E_Q$. En efecto, dada la nube de intensidad multiplicada por $k$, la retención con parámetros $1/k$ permite usar asociación de bits. Dos retenciones condicionalmente independientes tienen parte común de intensidad original dividida por $k$. Para masa original $\Lambda_Q<\infty$, sustituirla por copias privadas cuesta a lo sumo $3\Lambda_Q/k$. De ahí la convergencia en segunda norma de las probabilidades condicionales al tomar $k\to\infty$. El límite se toma para cada caja fija y deja una desigualdad exacta, sin dependencia de su volumen.

Volviendo al primer condicionamiento, $W_Q$ es centrada y tiene varianza $p_Q^{-1}-1\le p_0^{-1}$. Hay a lo sumo $2\lceil2D_0+2\rceil$ vecinos de posible solapamiento por caja y las de pasos distintos sólo pueden compartir cortes deterministas nulos. Por independencia en regiones disjuntas y Cauchy–Schwarz, la varianza de la suma es $\le C\#\mathcal Q$. Centrar $\mathbf1_F$ prueba la desigualdad de la línea 67, también si $F$ es seguro o imposible.

Cada testigo aporta al menos $m/2$ distintas cajas, y $\#\mathcal Q\le Cm(1+D R_T/R_s)$. Dividiendo por $m/2$ y usando $R_T/R_s\le C(m/\zeta)^{2\Theta}$ se obtiene (4). No se ha condicionado en los sucesos de (1), ni en una elección de franja hecha con sus relojes.

## 5. Escala mínima y límite del resultado

Fijo $\zeta_*>0$ cota inferior de las fracciones. Si $B_T\le C_B T^\Theta$ y $B_T/B_s\le C_R(m/\zeta)^\Theta$, basta elegir $c_*$ tal que
$$
 c_* C_B^{1/\Theta}\le\zeta_*/s_0,\qquad
 C_R^{-1}(\zeta_*/c_*)^\Theta>1.
$$
Por $b^{-1}\le B_T$ la primera desigualdad asegura $s\ge s_0$. La segunda da $B_s>b B_T$ y se tiene además $m B_s/B_T\ge C_R^{-1}\zeta_*^\Theta m^{1-\Theta}$. Se reduce luego $b_0$ para que $m$ supere el umbral de contención y sea al menos $c_* b^{-1/\Theta}/2$. Con $\Theta=7/20$ se obtiene $m^{-3/20}\le C b^{3/7}$. Para $b=1/B_T$ el margen reducido uno corresponde a $M$ de altura física. La ley condicional no paga por sí sola un margen físico de una marca.

Como prueba de la necesidad de la hipótesis sobre $z$, tómense $\zeta=1$, $T=ms$ con $s$ fijo grande, una pareja de filas $0,\lfloor T\rfloor$ y una franja centrada en cero. Por [287, (1)] con probabilidad al menos $3/4$ hay acceso y el óptimo irrestricto alcanza $-K B_T$ para $K$ grande fijo. [307, (2)] excluye con costo menor que $1/4$ a $D$ grande fijo cualquier camino de ese premio que salga del tercio central. Como $m B_s/B_T\to\infty$, salvo el error de (1) hay entonces un óptimo interior moderado en al menos la mitad de los pasos. Si se dejara tomar $z=L$ conociendo los relojes interiores, usando cero en el vacío, el casi empate tendría probabilidad separada de cero frente a una cota que tiende a cero. La línea 46 excluye precisamente esa elección. La prueba tampoco transfiere por sí sola la probabilidad condicional a una ley sesgada por contacto.
