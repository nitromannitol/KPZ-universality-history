# Revisión adversarial independiente de [359] · El exceso de contacto

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [359, §§1–4](359_el_exceso_de_contacto_a_una_potencia_de_logaritmo_del_flujo.md), SHA-256 `f4823a18f9148d94bae59d5cee4b4a523646c33f0056b2b633ca6c1a0c153d06`. Considero justificadas (1)–(5) en las unidades y bajo la ley ordinaria indicadas. No encontré una brecha que requiera cambiar el argumento. Los dos pasos que podrían dejar un error no integrable son la exclusión de salidas escasas y el descarte de relojes malos entre las llegadas. El primero se cobra en la medida de candidatos original. En el segundo se conserva una fracción fija de cada átomo de llegada utilizado.

## 1. Fuentes y alcance

Las versiones de los insumos se indican por prefijos SHA-256.

* **Dinámica, flujo y equilibrio**. [59, §1](59_transferencia_osbd.md) `ee11e302642973a4`, [208, §§1–2](208_forma_dual_y_curvatura_media.md) `e6d08132f68154dd`, [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md) `87629ecc0263d104`, [268, §1](268_modulo_estirado_uniforme_de_la_velocidad.md) `b426b9325e78f91f`, [269, §§1–2](269_momentos_temporales_con_perdida_logaritmica_uniforme.md) `cbc8c04d04311e8d`.
* **Contactos y amplificación**. [254, §§1–2](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md) `5e8145f894c93269`, [255, §3](255_rareza_relativa_uniforme_para_gradientes_positivos.md) `f770f6d51e20defc`, [256, (1)](256_amplificar_un_optimo_entrante_en_la_arista.md) `373005e0fdd0e632`, [257, §§3–4](257_losas_aptas_para_amplificar_y_comparadores_lejanos.md) `dc4190d0722cda0d`, [276, §§1–3](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md) `98a3861602aec07f`, [327, §1](327_reemplazo_en_cuatro_filas_y_exceso_de_contacto_de_potencia.md) `5f2058952b8c71c4`.
* **Peso relativo y cierre**. [272, (1)–(4)](272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md) `d2013a5779e9764c`, [273, §§1–4](273_aristas_de_deficit_moderado_sin_termino_de_horizonte.md) `a82066016d1b5d79`, [274, §1](274_dos_bandas_y_ahorro_uniforme_en_tiempos_largos.md) `3bbf6149e69bcee1`, [275, §§1–7](275_contacto_exponencial_uniforme_a_todas_las_edades.md) `8cf7e13da53c7a22`.
* **Consecuencia para la varianza**. [304, §1](304_transporte_de_ventanas_a_precios_reducidos.md) `570a3d53be911229`, [325, (1)](325_varianza_y_curvatura_con_errores_sumables_hasta_radio_cero.md) `9c3bed007210d13f`.
* **Comparación y aislamiento**. [329, (3)](329_maximo_afin_con_constantes_explicitas_uniformes_a_la_izquierda.md) `be71d8d7d0e40c51`, [357, §§1–4](357_comparar_perfiles_finales_por_el_nucleo_traspuesto_del_libre.md) `82b5d0addb09062d`, [358, §§1–3](358_dos_barreras_de_entrada_bajo_la_medida_de_candidatos.md) `5215593d4ea21e90`.

Tomé los resultados anteriores en su alcance demostrado y comprobé sus interfaces. Para (3)–(4) basta el par determinista de [273], con época mínima cero y sin restricción de orden. Para (1) usé las puntas distintas $a=(x,t),b=(y,0)$ con $x\le y,t\ge0$ de [276] y [327]. Las cotas son uniformes en la elección determinista de las puntas y en $N>0$. No se estima la esperanza del supremo al cambiar las puntas en un mismo ambiente. El tiempo es físico y los incrementos son enteros. Se ancla el perfil a más tardar en la entrada a cada cálculo. Para consultar el pasado previo a esa ancla se usan los gradientes.

## 2. Medida relativa y masa del umbral ampliado

En $-N<u<0$ se exige el candidato $C_i(z)$ de [273], con $j=i+1$, premio cruzado controlado por $e_i=(P_j-P_i)^+$ y
$$
 d_i(h)=\max(F-P_i,G-Q_j)-h_i
        =\max_k(h_k+b_{i,k})-h_i .
$$
En $J_i$ los dos precios base son finitos y $b_{i,i}\ge0$. La lista tiene soporte finito por los conos de acceso. En cada corte el número de aristas en $J_i$ se acota por el número de orígenes del destino de época cero, trasladando un sitio si lo necesita el segundo premio. Su integral esperada es a lo sumo $N+N^2/2$. Este hecho permite definir el supremo $A$ a horizonte fijo, pero su valor uniforme procede de [275, (1)].

El peso es el de [272], con $\log w(z)=210\log(1+z)+\log^{100}(2+z)$. En [275, §§2 y 7] se emplean [274, (2)–(4)] en el rango $z>M^{1/20}$ con la escala auxiliar $h=(2+z)^{100}$, $M\le h^{1/5}$. La duración menor $P$ ya permite $M\le L_P^{1/8}$, pues $\log L_P\ge\kappa\log^2 h$. El precio $CSZ^2$ de esa prueba tiene logaritmo de orden a lo sumo $\log^{64}(2+z)$ y el error proporcional a $A/h$ permite la absorción junto a [273, (1)]. Queda $A\le C$ con el mismo evento, peso y horizonte. No se exige [274, (1)] a la duración corta de renovación de [359]. Tampoco entra aquí una cota previa para el exceso a la escala que se busca.

Para $z=K^7$ la mera cota $Cw(z)$ no da el exponente de (4). Recalculé la cuenta con $r_*=r_0(1+z)$, $S_*=r_*^{200}$ y $m_*=4(z+1)$. Se tiene $z\le M^{1/20}$, $r_*\le M^{1/10}$ eventualmente para $r_0$ entero grande fijo. Con corte de cono $r_*$ y tolerancia $1/r_*$ en [256, (1)], extendido a ambas épocas en [273, §2], el término principal cuesta
$$
 C(r_*+1) S_*(z+1)^2
 \exp\{C m_*/r_*+C m_*(m_*+1)/S_*\}
 \le C r_*^{203}.
$$
La cuenta por nivel utiliza un único cambio en el sentido de la arista, suficiente aunque las clases no estén ordenadas en ambos sentidos. El factor $S_*$ ya incluye la cobertura temporal.

Para los errores se conserva [273, §3] antes de pasar a $r_*^{-q}$. El cono reciente cuesta $Cw(z)e^{-d r_*}$ por la cola ordinaria de [255, §3] y [272, (2)] a duración uno. En los conteos de [257, §4] el costo es $Cw(z)\exp(C\log^{100}(2+S_*)-d\sqrt{r_*})$. Por distancia inicial $r_*^{196}\le D_0\le4S_*$ la suma de fallos de las semillas cuesta $Cw(z)e^{-d D_0^{1/20}}$. En el último paso $M^{24}\le D_J\le 2M^{144/5}$, $S_*\le M^{20}$. La tolerancia de [272, (4)] a $s=n=D_J$, $b_0=102$, es $o(MD_J)$ y deja el costo $Cw(z)e^{-(\log M)^{101}}$ por distancia. Así se evita el término en $N$ de la versión anterior [257, (1)]. Aun tras multiplicar los errores por $4S_*$ sus factores positivos tienen logaritmo $O((\log K)^{100})$, absorbido por cada exponente negativo. La suma sobre las distancias afecta sólo los errores. Resulta $\mu_{K^7}(1)\le C K^{7\cdot203}=C K^{1421}$.

## 3. Qué se fija al renovar y qué se retira al inicio

Escribo $\mathcal H=\mathcal F_{u-S}\vee\mathcal G_u$ en la convención de [272]. A $i,u$ fijos, los extremos $p,q$ son funciones de la entrada. Cuando falta una barrera se puede usar $[i-1,i+1]$ para definir las pruebas. Para cada elección se agrega a $\mathcal H$ la información de las filas exteriores de la losa, obteniendo $\mathcal F$. Al descomponer según las elecciones finitas se ve que, dada $\mathcal F$, los relojes interiores tienen la ley producto ordinaria. La misma afirmación vale al exponer sólo la entrada en vez de todo el pasado. El argumento con el pasado completo verifica la hipótesis exacta de [272, (2)]. En general no bastaría una cota condicionada en una información menor.

Llamo $L$ al éxito de los puntos 1 y 2 de [358, §1]. Es medible con $\mathcal F$, pues la fila $p-1$ sólo usa relojes a su izquierda y los propios, y en $q+1$ se pide un conteo. No se fija el éxito de todos los ensayos auxiliares usados para probar esas dos propiedades. El costo de $L^c$ bajo $\mu_K$ es $\le\mathcal E$ por [358], aplicable puesto que $K\le K^{12}$. En $L$, para cualquier juego interior que cumpla [358, (3)], el margen a izquierda es al menos $b/2-3\Delta$ y el de la derecha al menos $b/2-4K^2-(8K+1)\Delta-8K$. Ambos son positivos por $b=M/K$, $\Delta=M/K^6$. Se conservan las alturas exteriores hasta $u$, suficiente aunque cambie el gradiente que atraviesa la frontera.

Sea $B_*$ el éxito de las tres pruebas interiores de [359, §3]. Dada $\mathcal F$, Chernoff en enteros y extremo final con tolerancia $\Delta-1$ basta para la primera por monotonía, con exponente de orden $\Delta^2/S=K^4$. Para $H=K^3$, cada hueco prohibido contiene una celda completa de paso $H/3$ y cada intervalo de longitud $\le H$ se cubre con dos celdas de paso $H$, salvo extremos de malla sin marcas casi seguramente. Los fallos cuestan $Ce^{-dH}$ por celda o pareja. Como $m\le4K$, $\log S\le\sqrt K$, queda
$$
 \Pr(B_*^c\mid\mathcal F)\le C e^{-dK^3}.
$$
Con ancla entera en la entrada, $x_j=\max_{p\le l\le j}h_l^0$ pertenece a $\mathcal W_m$. La salida libre $Y$ usa las mismas filas. Escribo $p_y=P_S(x,y)$ y $T=\{p_Y\ge e^{-K^2}\}$. Por [357, (2)] la masa condicional de $T^c$ es $\le C e^{-K^2/2}$, pues $S\ge K^{20}$ y $m\log(2mS+1)=O(K^{3/2})$. La cuenta de salidas se hace respecto del propio $x$, sin acotar su rango.

Las dos probabilidades tienen las mismas cotas dadas $\mathcal H$ por la torre. Con $D=S$ determinista en [272, (2)], el costo de estos descartes bajo $\mu_K$ es a lo sumo
$$
 C w(K)\exp\!\left[C\log^{100}(2+S)\right]
       \big(e^{-dK^3/2}+e^{-K^2/4}\big)
 \le\mathcal E .
$$
Aquí $\log S=O(\log M)$ y $K^2\ge(\log M)^{1000}$. El candidato y el signo del gradiente no se incorporan a la información condicionante. En particular no se atribuye ley producto a la muestra bajo el peso.

## 4. Paso del libre al proceso físico

En $L\cap B_*$ el proceso físico interior está aislado, con vertical en $p$. La regla $U_i$ de [357] realiza el máximo sobre caminos que pueden avanzar en el instante, incluso al comienzo y al final. Por inducción sobre marcas, al cobrar en $k$ la mejor altura disponible es la anterior en $k$ y el incremento puede propagarse a cada índice posterior. El máximo de prefijo en la entrada permite partir de un nivel original $h_l^0$. Así queda incluida toda trayectoria física.

A la inversa, en una trayectoria libre óptima hacia $j$ se desdoblan todos los avances en $d=j-l<m$ pasos unitarios, permitiendo tiempos iguales. Para el paso $a$ a tiempo $s_a$ se busca una marca estrictamente posterior a $\max(s'_{a-1},(s_a-mH)^+)$ en la fila de llegada. Si $s'_{a-1}\le(s_{a-1}-mH)^++(a-1)H$, ese umbral está a lo sumo en $(s_a-mH)^++(a-1)H\le S-H$ por $mH\le S$. Vale también para el primer paso con $s'_0=0$. Así $s'_a\le(s_a-mH)^++aH$ y $|s'_a-s_a|\le mH$. Los tiempos nuevos crecen estrictamente. Si $d=0$ basta la vertical.

Una marca perdida en una fila estaba en su intervalo original de permanencia y quedó fuera del nuevo, o justo en un extremo. Se cubre por el intervalo cerrado entre el corte antiguo y el nuevo de entrada o salida de esa fila, también para cortes repetidos. Por cruce se cuentan las dos filas contiguas y por fila a lo sumo $m+1$ intervalos de longitud $\le H$. El costo resulta $\le8m(m+1)H\le K^6$ para $K$ grande. Se sale de la misma altura $h_l^0$ incluso cuando el libre había adelantado varios pasos a tiempo cero. No hay costo proporcional a un salto del dato inicial. En los cortes deterministas no hay marcas casi seguramente y las excepciones son nulas para la integral por Tonelli. Queda (5) para ambas muestras buenas.

## 5. Comparación de las dos muestras y multiplicidad

En $L$, dada $\mathcal F$, sea $\nu$ la ley de los relojes interiores y
$$
 \mathcal A=\{y:p_y\ge e^{-K^2},\
    \nu(B_*,C_i(K),\eta_i(u)\ge1,Y=y)>0\}.
$$
Por numerabilidad se puede usar este conjunto sin escoger un testigo medible para cada salida. La masa de partida tras los descartes es a lo sumo $\sum_{\mathcal A}p_y$. En una realización testigo, (5) y $h_{i-1}-h_i\ge1$ dan $0\le y_i-y_{i-1}\le K^6-1$.

Se baja el prefijo hasta $i-1$ en $l$ unidades, $0\le l\le R=\lfloor\sqrt S/K^6\rfloor$. La frontera $i-1,i$ está dentro del intervalo y su salto aumenta en $l$. Se cumplen el orden y la dirección requerida en [357, (1)]. En esa comparación la trasposición cambia una subida de meseta en una bajada desde su último índice. El proceso que recibe propuestas extra parte de la salida mayor $y$. Con $p=K^3$, $\lambda=2mR/S$ se tiene $Sp^2\lambda^2\le64 K^{-4}$ y $R\ge K^4-1$. La pérdida del cambio de ley en el exponente es $O(1/K)$ al umbral de partida y el fallo $m e^{-dR}=o(e^{-K^2})$. De ahí la dirección $p_{y'}\ge p_y/2$ para la salida desplazada.

La llegada se integra contra la misma ley $\nu$, pudiendo usar otra copia independiente dada $\mathcal F$. En esa copia $p,q,x$ son los mismos y el precio de una salida vuelve a ser $p_{y'}$. Para **cada** salida utilizada,
$$
 \nu(B_*,Y=y')\ge p_{y'}-C e^{-dK^3}\ge p_{y'}/2\ge p_y/4 .
$$
Este es un cálculo de masa conjunta. El fallo pequeño se absorbe usando $p_{y'}\ge e^{-K^2}/2$ antes de sumar. No se postula la misma cota de fallo tras condicionar en el valor de $Y$.

En cualquier llegada buena de esa salida, los premios futuros, $J_i$ y $e_i$ son los del testigo y las alturas exteriores en $u$ son comunes. Para cada sitio interior $k$ se tiene $h'_k\le y'_k\le y_k\le h_k+K^6$, mientras $h'_i\ge y_i-K^6\ge h_i-K^6$. Luego $d_i(h')\le d_i(h)+2K^6\le K^7$, aun si cambia el ganador o algún premio cruzado vale $-\infty$.

Dada $y'$ y la brecha original en $i-1,i$, queda determinado $l$ y luego $y$. La multiplicidad de pares $(y,l)$ por llegada es $\le K^6+1$. Sumando,
$$
 (R+1)\sum_{y\in\mathcal A}p_y
 \le4(K^6+1)\nu(C_i(K^7)).
$$
Como $R+1>\sqrt S/K^6=M/K^{14}$, el factor es $\le C K^{20}/M$. Al promediar se puede suprimir $\mathbf1_L$ a derecha por positividad y recuperar la probabilidad ordinaria por la torre. Esta operación se hace a $i,u$ fijos, antes de integrar. No se pagan uniones en las posibles posiciones de la arista, elecciones de barreras ni valores de salida. Con los descartes de §3, Tonelli da (3) con error total $\mathcal E$ independiente de $N$.

## 6. Contacto y límite

En $D>0$ se tiene $X_a>0$ y $d_b>d_a$. Con $H_i=h_i+f_i$, $J=1+\max(h_i,h_j)$, [254, (4)] da $d_a=(1+P_j-P_i)^+$ y $d_b\le\min(1+Q_j-Q_i,H_i+1-J)\le f_i$. En particular $J_i$ es estricto y $e_i\le f_i$. Se tiene $F-P_i\le H_i-1$ y $G-Q_j\le H_i$, luego $d_i(h)\le f_i$. Si $f_i=1$, resultan $d_b=1,d_a=0,J=H_i,X_b=0$, incompatible con $D>0$. Así $\eta_i\ge1$ y $D\le f_i^2$ por $X_a\le f_i$. La argumentación es válida en dos épocas y admite los precios cruzados ausentes.

Para $f_i>K$ se usa $f_i^2\mathbf1_{\{f_i>K\}}\le C e^{-d_0K/2}e^{d_0 f_i}$ sobre el soporte de [275, (2)], ya integrado sobre todas las edades. Para $f_i\le K$ se usa (3). En total, uniformemente en $N$,
$$
 \int_{-N}^0\mathbb E\sum_i D(i,u)\,du
 \le C e^{-dK}+K^2\mathcal E+C K^{1421+20+2}/M
 \le C K^{1500}/M.
$$
La convergencia monótona prueba (1) y $K^{1500}=M^{o(1)}$. El exceso de flujo es $v(r(c))-1\sim1/M$ por [208, (4)]. Esta escala de comparación no da un equivalente para $\int D$.

Sólo para (2) se necesitan las dos puntas simultáneas a distancia $n\ge1$. Ahí el término de borde $R$ de [276] es cero y $\int B\,d\lambda=v$. Por [304, §1], $2\mathfrak m_n=v+2\int D\,d\lambda$. En [325, (1)] se toma el precio reducido $r(c)/M\to-1$ en un compacto negativo, con $v'(r(c))=c$ por la identificación de precios de [268, §1]. Primero se hace $n\to\infty$ a precio fijo. La uniformidad en $n$ de (1) y $c\chi=2\mathfrak m_\infty$ dan (2). No se utiliza esa identidad de varianza en la comparación de masas ni se traslada la normalización simultánea al borde temporal con $x=y$.
