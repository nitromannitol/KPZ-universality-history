# Revisión independiente de [279] · Transporte y perfil sin grado fijo

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [279](279_viaje_uniforme_y_perfil_browniano_sin_grado.md), SHA-256 abreviado 4f5f067faf61517a. Se prueban (1)–(4), la ampliación de [274, (2)] y las mejoras de §4. No encontré una brecha. Preciso en §4 de este dictamen cómo se cambia de orientación si además se quiere comparar con la corriente. El límite para toda sucesión se refiere al equilibrio ordinario a una pendiente por vez. La afirmación sobre $\chi$ en esta nota usa sólo la existencia del límite a cada precio considerado.

## 1. Entradas y orden de la prueba

* Uso la ley ordinaria de [211, §1](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104, con los equilibrios ordenados de [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md), 56b885fad598cf51, y [216, (2)](216_momentos_uniformes_del_equilibrio.md), 3cf4a1d695351cec. La entrada de [217, (1)](217_origen_corriente_y_varianza_en_ventanas.md), 6fa2a83e64696512, incluye su estimación de semilla en un grado fijo y admite $K$ real y traslación determinista.
* Para extender [274, §§2–3](274_dos_bandas_y_ahorro_uniforme_en_tiempos_largos.md), 3bbf6149e69bcee1, se necesitan [208, (3)–(5), (7)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, [223, (3)](223_desviaciones_en_distancias_arbitrarias.md), f4464f9da82fc0ba, [267, (1)](267_martingala_inversa_y_certificado_de_la_forma.md), 751f46097f96af2e, [268, §1](268_modulo_estirado_uniforme_de_la_velocidad.md), b426b9325e78f91f, [269, (1)](269_momentos_temporales_con_perdida_logaritmica_uniforme.md), cbc8c04d04311e8d, y [270, (1)](270_dos_signos_espaciales_por_entrada_desde_una_fila.md), cb8d5c8ffd249c16. Se recalculan aquí los márgenes de la [prueba ordinaria revisada](revision_274.md).
* Tomé [277, (4)](277_capas_enteras_para_una_lista_espaciotemporal.md), 7a8765dc3f5fc850, y [278, (1)–(2), §4](278_corriente_browniana_en_toda_duracion_divergente.md), 5fa9c61ca189ef26, con los dictámenes de [277](revision_277.md) y [278](revision_278.md). Su $\epsilon_M=\exp(-d\log M/\log\log M)$ es común tras disminuir $d$.
* En [272, §4](272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md), d2013a5779e9764c, la inversa de [271, (3)](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb, se usa con exponente $1/3$, disponible con $\epsilon=1$ en la [prueba inicial](revision_271.md). [275, §§2–7](275_contacto_exponencial_uniforme_a_todas_las_edades.md), 8cf7e13da53c7a22, emplea las bandas de [274] en su rango original. De [276](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md), 98a3861602aec07f, basta el control de contactos anterior a su §4. Por ello se llega a [277]–[278] antes de mejorar [271]. Se evita todo uso de (VarianzaLibre) o de la existencia de $\chi$ en la prueba de (1)–(4).

## 2. Potencia fija en la localización

Sean $A\ge8$ fijo, $P=4096A$, $s\ge M^P$. En los cortes $t=s$ y $t\in[\sqrt s,s]\cap\mathbb Z$ se cumple $M\le t^{2/P}$. El cono excede $3t$ con probabilidad exponencialmente pequeña en $t$ por [208, §1]. En [223, (3)] se usa directamente la erosión uniforme anterior a sus restricciones sobre distancias. Con $z=t^{1/10}$ el recorte $a$ es $O(t^{11/20})$. Para $m_t=\lfloor ct\rfloor$,
$$
 \frac{1+a}{ct}=O(t^{4/P-9/20}),\qquad
 \frac{M(1+a)}{t^{2/3}}=O(t^{2/P-7/60}).
$$
Ambos cocientes tienden uniformemente a cero. La dirección erosionada queda en $[c/2,2c]$, con apoyos de módulo $O(M)$ por [208]. Volver a $tG(c)$ cuesta $O(M(1+a))$ incluyendo el piso. Como $G(c)=j-rc$ y $r(m_t-ct)\ge0$, hay acceso y vale [274, (5)].

Para $0\le l\le3t$ entero se prueba la cota de [274, (6)] sobre el error
$$
 e_l(t)=h_{y-l}(v-t)-h_{y-m_t}(v-t)-r(l-m_t)
$$
con $v$ la época terminal. Basta trasladar [270, (1)] al extremo izquierdo de cada intervalo de longitud $|l-m_t|$, tomando el signo pertinente. A orden $q=\lceil(\log s)^{B+2}\rceil$ la norma dividida por $t^{2/3}$ es $O(t^{4/P-1/6}(\log s)^{D_B})=o(1)$. Markov da fallo $\le e^{-q}$ al crecer $s$. Las $O(s^2)$ pruebas y las dos elecciones de precio se hacen antes de seleccionar cualquier ganador. La unión conserva la noción de fallo de [274], para cada $B>0$ fijo.

Por composición el segmento final de cada óptimo del perfil tiene $H_t+rl\ge jt-2t^{2/3}$. Con $r'=r\pm t^{-1/8}$, $v(r')\le2$, [267, (1)] a parámetro $\alpha=t^{-1/3}/(4\mathrm e^2)$ da un fallo $\le e^{-d' t^{1/3}}$ en la cota superior afín con error $t^{2/3}$. Eligiendo el signo de $l-ct$ resulta
$$
 t^{-1/8}|l-ct|\le3t^{2/3}+t\big(v(r')-v(r)-c(r'-r)\big).
$$
Para un ganador afín de $W_y$ basta la prueba de $t=s$ con la cota de semilla.

Con $\delta=3c/2$, $c_\pm=c\pm M^{-32A}$ pertenecen a $[\delta/2,\delta]$. Para el exponente de [208, (7)] basta $16A$, pues $\delta^{1+16A}/M^{-32A}=(3/2)^{1+16A}M^{-2}\to0$ a $A$ fijo. Las diferencias de los precios tienen los respectivos signos y superan en módulo
$$
 d_3 M^{3-32A}>M^{-256A}\ge s^{-1/16}\ge t^{-1/8}.
$$
La inversión exacta de [268, §1] sitúa todas las velocidades intermedias entre $c_-$ y $c_+$. Fijando una sola cota interior superior para los precios, el módulo absoluto de [268, (1)] da a la vez $C\exp(-d_4\sqrt{\log s})$ para la diferencia respecto de $c$, pues $\log(2+t^{1/8})\ge(\log s)/16$. La media geométrica de las dos cotas, dividida por $L_s^{-8}$, es a lo sumo
$$
 C M^{-8A}\exp\big(-(d_4/2-8\kappa)\sqrt{\log s}\big)=o(1)
$$
con $\kappa$ absoluto suficientemente pequeño. Integrando la diferencia de velocidades y dividiendo por $t^{-1/8}$ se obtiene $|l-ct|\le 3s^{19/24}+o(R_s)$. Aquí $L_s\le s^{1/2048}$ eventualmente, así $R_s\ge s^{255/256}$ y $b_s\ge s^{1/2-3/2048}$. Por monotonía se agrega a lo sumo $c$ entre cortes y $c\lceil\sqrt s\rceil$ en el primer tramo. Se cubren ambos lados de cada salto para todos los óptimos del perfil. De los ganadores de $W_y$ se usa sólo la posición inicial.

## 3. Comparación de las dos bandas y signo del transporte

En las dos caras se prueban las listas deterministas de [274, §3] con el mismo orden creciente. El cociente de las normas con $b_s$ queda acotado por
$$
 CM^2 L_s^{-1}(\log s)^{D_B}
   = C M^{2-A} e^{-\kappa\sqrt{\log s}}(\log s)^{D_B}=o(1).
$$
Se incluyen todos los orígenes posibles de la banda inicial y la separación $\lceil4R_s\rceil$ en ambas caras. Vale
$$
 X_y+js=\max_\pi \{H(\pi)+r\Delta i+e_{\Delta i}(s)\}.
$$
El óptimo del perfil está en la banda completa y su premio sin entrada es positivo por la semilla y $b_s=o(s)$. El piso en $V_y$ queda inactivo. Los ganadores de $V_y,W_y$ parten en la banda inicial, de modo que cada máximo dista a lo sumo $b_s$ de $X_y+js$. Entre $y$ e $y'=y+\lceil4R_s\rceil$ se cancelan los centros de las dos caras y $|X_y-X_{y'}|\le2b_s$.

Por lo tanto $|V_y-V_{y'}|\le4b_s$ salvo fallo pequeño. Son variables independientes de la misma ley antes de imponer los controles, pues cada banda determinista lee sólo sus relojes y las bandas se separan aun con una fila de margen. Para cualquier mediana $d_s$ se tiene
$$
 \Pr(|V_y-d_s|>4b_s)\le2\Pr(|V_y-V_{y'}|>4b_s)
$$
cruzando con el semieje cerrado opuesto. La cuenta de palabras de [208, §1] y $r<0$ dan $0\le d_s\le Cs$. Tomando $v=s$ y $m=\lfloor cs\rfloor$, se tiene exactamente
$$
 X_y=h_y(s)-h_{y-m}(0)+rm-js=Y_s-S_m,\qquad \mathbb E X_y=0 .
$$
Por [269] y [270], a cada orden fijo $2p$,
$$
 \|X_y\|_{2p}\le C_p\left(\sqrt s(\log s)^{3/2}
                    +M^2\sqrt m(\log s)^{12}\right)\le C_p s .
$$
El aporte al centrar en la media sobre el fallo es $o(1)$ y $|d_s-js|\le5b_s+o(1)$. Se recuperan los cuatro errores de [274, (2)] incluyendo el premio de cada óptimo. Para (4), el aporte del fallo a la norma $p$ de $X_y$ se acota por $C_p s\Pr(\mathrm{fallo})^{1/(2p)}=o(1)$ usando por ejemplo $B=2$. Esta ampliación se refiere a [274, (2)] en la ley ordinaria a parámetros deterministas. La transferencia integrada de [274, (4)] queda fuera de lo que se invoca.

## 4. Empalme, supremo y sentido de la inversión

Con $A=8$, $P=32768$, para $s=M^2n\ge M^P$ basta (4) y $m=\lfloor n\rfloor$. En el rango restante $1\le n\le M^{P-2}$ vale [217, (1)] a $K=n$, $\ell=M^2$, $\nu=16383$ fijo, desde el ancla $y-\lfloor n\rfloor$. La variable de esa nota es
$$
 h_y(M^2 n)-h_{y-\lfloor n\rfloor}(0)-jM^2 n+r\lfloor n\rfloor
   =Y_{M^2 n}-S_{\lfloor n\rfloor}.
$$
La pérdida normalizada $n^{-1/6}$ es $\le C e^{-d_5\sqrt{\log(2+n)}}$ para cada $d_5>0$ fijo. El otro rango admite por ejemplo $d_5=\kappa$ con una constante absoluta. El grado se fija antes de los límites, incluso si se necesitan los órdenes superiores auxiliares de [217].

Para enteros $n\ge1$, la desigualdad triangular y [278, (1)] dan $\|S_n\|_p\le C_p M\sqrt n$. Los incrementos enteros con cualquier base tienen esta misma cota por estacionariedad. Para una distancia real $d<1$ se suman a lo sumo dos partes de celdas con costo total $C_pMd$, y para $d\ge1$ se agregan los dos extremos al tramo entero. Así la cota es $C_p M\sqrt d$. A orden $q=\max(p,4)$, el máximo de los incrementos diádicos del nivel $k$ en un tramo de longitud $n$ tiene norma $\le C_q M\sqrt n\,2^{-k(1/2-1/q)}$. La suma es finita y la interpolación es continua. Se obtiene (1) con umbral de $M$ dependiente del orden fijo.

Con $T=M^2n$, en el intervalo físico $[0,T]$ el supremo de $|Y-\bar Y|$ es medible por continuidad por la derecha y lectura del extremo. Lo domina el máximo de los incrementos sin centrar de $\lceil T\rceil$ unidades, de norma cuarta $\le C T^{1/4}$ por [278, (1)]. A tiempo individual se paga $O(1)$ por esa interpolación y $O(M)$ por la espacial. Si $u\ge\sqrt n$ se usa el empalme con piso y $\log(2+u)\ge\frac12\log(2+n)$. Para $u<\sqrt n$ las normas cuestan $O(M n^{1/4})$ por separado. En consecuencia, poniendo $D=\sqrt{\log(2+n)}$ y $0<d_6\le d_5/\sqrt 2$, el error puntual normalizado es $\le C e^{-d_6 D}$.

La cota de incrementos de [278, §4] para $\bar Y_{M^2u}$ es $CM\sqrt{|u-u'|}$ a orden cuatro. El mismo encadenamiento para ambos procesos en $m=\lceil e^{d_6D}\rceil$ intervalos da para el supremo normalizado de la diferencia con la corriente real el costo
$$
 C\left((m+1)^{1/4}e^{-d_6D}+m^{-1/4}+T^{-1/4}\right).
$$
Los dos primeros términos usan respectivamente los nodos y el máximo de las oscilaciones entre nodos. Basta $0<d_2\le d_6/4$. Para el transporte de leyes en $C([0,1])$ se omite el último término y se agrega [278, (2)], con costo $\le C(\epsilon_M^{1/8}+T^{-1/16})$. Como $T\ge n$, el último sumando se absorbe en $C a(n)$. La normalización de las dos trayectorias coincide, $\sqrt T=M\sqrt n$.

Para mantener al par perfil y browniano independiente de los relojes posteriores a cero, se desintegra un acoplamiento en ley según el perfil interpolado y se muestrea su segunda coordenada con aleatoriedad independiente del ambiente. Los espacios de caminos son separables y completos. Se conserva así el costo del par y la ley conjunta original de perfil y corriente. El transporte de la corriente real usa los relojes futuros. La tasa no exige que el acoplamiento condicional de esa corriente con el browniano coincida con el de [278].

**Precisión de orientación.** Interpreto las «versiones espaciales» como afirmaciones sobre el perfil. Escribiendo la fila base como superíndice, para $0\le k\le n$ vale
$$
 h_{y+k}(0)-h_y(0)+rk=S^{y+n}_{n-k}-S^{y+n}_n .
$$
La transformación es $2$-Lipschitz en norma uniforme y preserva la ley browniana después de invertir y reanclar. Sobre un intervalo bilateral fijo se puede tomar un intervalo mayor de longitud $Dn$ con $D$ entero fijo, extremo derecho entero y origen entre los extremos, y luego recortar. El cambio de escala cuesta $\sqrt D$ y los incrementos brownianos a ambos lados del ancla son independientes. Para transportar el perfil de la identidad precedente se usa
$$
 Y^{y+n}_{M^2(n-k)}-Y^{y+n}_{M^2 n}.
$$
Conservar $Y^y_{M^2k}$ al cambiar de semieje sería falso. Para $k=n$ los dos incrementos espaciales normalizados tienen límite conjunto de normales independientes por la versión bilateral, lo cual impide aproximarlos por una misma variable con error tendiente a cero. La afirmación de [279] es válida con la lectura espacial indicada. La simultaneidad en el principio de invariancia se refiere a toda sucesión determinista con $M,n\to\infty$. El acoplamiento se elige para cada escala.

## 5. Segundo momento y secantes

La continuidad de $V$ en cero también se sigue de [269, (1)]. Integrando [277, (4)] se obtiene $j\le V(T)/T\le j+C\epsilon_M$. Por Cauchy–Schwarz,
$$
 \frac{|\mathbb E S_n^2-V(T)|}{T}
 \le\frac{\|S_n-Y_T\|_2(\|S_n\|_2+\|Y_T\|_2)}{T}\le C a(n).
$$
Así la pérdida de potencia de $\epsilon_M$ en el acoplamiento no aparece en la varianza. Al fijar $M$ y enviar $n$ a infinito se obtiene (3), que por sí sola deja un intervalo entre los límites inferior y superior. Bajo la existencia de $\chi(r)$ se usa $M^{-2}=c$ y $j=1+O(1/M)$ para las dos conclusiones correspondientes.

En [271], sea $p$ un precio reducido en $[-b,-a]$ con $0<a<b$ fijos. Por [208, (5)] y la inversión exacta, $M_p=v'(Mp)^{-1/2}\asymp M$ y $r(M_p^{-2})=Mp$. Aplicamos (1) a cada marginal del acoplamiento estacionario ordenado de [271, §2]. Para $0\le l\le m$ se usa
$$
 h_0-h_l-Mpl=S^m_m-S^m_{m-l}.
$$
Así [271, (4)] vale a $\delta=0$ a todo orden fijo, uniformemente en el compacto. A orden cuatro y con $w=M\sqrt m$, la suma de las raíces de las varianzas de los indicadores de umbral está acotada por $C\sum_l(1+|l-Mpm|/w)^{-2}\le C'w$. Por la desigualdad anterior a [271, (5)], para la misma regla extrema a ambos destinos y $\tau=t/(M^2m^2)\ge1$, se toma $R=\lceil m\tau^{1/3}\rceil$ y se obtiene
$$
 \lambda_m(t)\le m/R+C M\sqrt{mR/t}\le C'\tau^{-1/3}.
$$
Para $\tau<1$ basta uno.

La identidad de flujo de [271, §3] permanece exacta. Para la terna fija, los promedios de Cesàro de los bloques centrados tienen norma segunda $O(M/\sqrt N)$ al crecer la longitud $N$. Se toma el límite antes de dividir por $\alpha\beta$. Con $h=\min(1,p_2-p_1,p_3-p_2)$, $n=\lceil C_0h^{-2}\rceil$, $T=C_1 M^2 n^2$, el error de los cuatro bloques en [271, (6)] cuesta a lo sumo $C h^{-4}n^{-2}\le C C_0^{-2}$ y la falta de un origen común cuesta a lo sumo $C(4/C_1)^{1/3}$. Se eligen sucesivamente $C_0,C_1$ para que cada probabilidad sea $\le1/4$. En la intersección el producto es al menos $\alpha\beta n^2/4$. Deducimos
$$
 M^2(u_{23}-u_{12})\ge \frac{M^2 n}{8T}
       =\frac1{8 C_1 n}\ge\frac{h^2}{8 C_1(C_0+1)} .
$$
Se quita el tope uno a costo del diámetro fijo del compacto. La convexidad y la elección del punto medio dan la cota cuadrática de velocidad, y despejar en los inversos exactos da la superior de exponente $1/2$ para $P_M$. Estas desigualdades deterministas admiten separaciones arbitrariamente pequeñas. No dan una cota lineal uniforme ni un equivalente de la segunda derivada.
