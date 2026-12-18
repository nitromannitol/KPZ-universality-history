# Revisión independiente de [288] · Compacidad de la semilla a dos escalas libres

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [288](288_compacidad_del_campo_con_escala_de_radio_finito.md), SHA-256 3b68188679ed1aadb534e82e2f7cc83c371404022acd38f3e59b4cd6742e2bef. Se sostienen (2), el ajuste local al divergir ambos parámetros y la cota exponencial de falta de acceso simultánea. No encontré una brecha matemática ni una reparación necesaria. En §6 preciso la lectura del ajuste y una interpretación más fuerte que fallaría.

## 1. Insumos, precios y umbrales

Los demás identificadores son prefijos SHA-256. Leí [282, (1), (2), (4)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, [285, §2](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00, [286, (1)–(4)](286_cotas_simultaneas_de_tramos_con_reloj_variable.md), e6572efdd3fd8256, y [287, (1) y §§2–5](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md), a4f395a2b61a147b. Cotejé sus interfaces con las revisiones de [282](revision_282.md), [285](revision_285.md), [286](revision_286.md) y [287](revision_287.md). Los dos últimos dictámenes identifican versiones previas. Los enunciados actuales explicitan el umbral de $M$ según el orden y en [287] el traslado común del par de ventanas. Verifiqué los usos con estas precisiones.

En la línea superior cotejé [01, Geometría y acceso, (Caminos)](../../avances/auditoria_kpz/prueba/01_modelo.md), 93ea5f5cd5d0db5a, [60, líneas 119–198](../../avances/auditoria_kpz/prueba/60_compacidad.md), 8d40c343c8410f87, y [la segunda lectura, Parte I, §§3–4](../../avances/auditoria_kpz/lecturas/compacidad.md), 61580b5457ffcc7d. La segunda lectura verifica la especialización de densidad fija con sus hipótesis y una vía de incrementos propia. Aquí revisé directamente la adaptación de los dos semiejes de 60. Ninguna constante de curvatura interior ni tasa de aquel campo pasa a [288].

Sea $\mathcal P\Subset(-\infty,0)$ el compacto de precios reducidos con ampliaciones fijas y sea $K$ un compacto determinista de $\mathcal D$. En un engrosamiento fijo de $K$ escribo $0<d\le t-s\le D$ y acoto todas las coordenadas por $D$. El precio $p\in\mathcal P$ puede variar determinísticamente con $M,T$. Por [208, (3)–(5)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, y [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb, se tiene $C_M(p)=p^{-2}+O(M^{-3})$, $0\le V_M(p)=M(j_p-1)\le C_{\mathcal P}$, también en la ampliación con constantes adaptadas. Para los precios auxiliares $Mz$ se usa la ley ordinaria de [211, §1](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104, con parámetro $M_z=M/\sqrt{C_M(z)}\asymp M$.

Con $\eta=1/12$, los exponentes de [285, (5)] satisfacen $12/37>8/25=\theta$ y $12/35<7/20=\Theta$. Por tanto
$$
 c T^\theta\le B\le C T^\Theta,\qquad R=B^2=o(T),\qquad
 c(u/T)^\Theta B\le B_p(u)\le C(u/T)^\theta B\quad(1\le u\le T).
$$
A duración $w=(t-s)T$ se tiene $B_p(w)\asymp_K B$ y $j-i=c'w+O_K(R)$, incluso con errores acotados de filas. En particular $j>i+1$ para $T$ grande. En [287, (1)] basta trasladar ambas ventanas por $i$ y el tiempo por $Ts$ para cada pareja determinista. Esto da la cota puntual de todos los órdenes finitos para el campo con piso. El factor dos espacial de (1) sólo aumenta la ventana. No se usa [285, (9)], un valor absoluto de la curvatura infinitesimal, ni $B\sim T^{1/3}$.

## 2. Semiejes y selección de la fila de corte

Si $T^{-1/10}\le\delta\le\delta_0<1$ y $a=\delta^{-1/4}$, entonces $a/B\le C T^{-59/200}$. Por ello $z_\pm=p\pm a/B$ están en el rango de [286, (2)] a duración $T$. A duración $w$ la distancia entre el centro de origen a precio $z$ y el de precio $p$ es $w|C_M(z)-c'|\ge c_K a^{1-\eta}R$. Como $C_M$ es creciente, el centro a $z_-$ se mueve a la derecha y el de $z_+$ a la izquierda. El error $O_K(R)$ al comparar con $i$ se absorbe eligiendo $\delta_0$ suficientemente pequeño.

El máximo desvío de origen en cada equilibrio hacia $j$ tiene norma $m$ acotada por $C_{m,K}B_z(w)^2\le C'_{m,K}a^{2\eta}R$. En efecto se usa [286, §2] a $w$ y luego [285, (5)] a $z$ y [286, (2)] a $T$. Para aplicar [282, (4)] se centra el radio en $z$ y se toma $h=1/(2B_z(w))$, de modo que $w\,w_h(z)\le4B_z(w)^2=h^{-2}$. La cola a un orden mayor que $m$ se integra para todos los óptimos. Markov al margen disponible cuesta
$$
 C_{K,m}a^{-m(1-3\eta)}=C_{K,m}\delta^{3m/16}.
$$
Para cualquier $l$ se toma $m>16l/3$. Los fallos de acceso a duración comparable con $T$ o al menos $T^{9/10}$ son $O_{K,l}(\delta^l)$ por [287]. Todos los órdenes se fijan antes de escoger umbrales de $M,T$.

En el evento bueno, para $k>j$ la trayectoria de semilla $i\to k$ y la del equilibrio desde un origen a la derecha de $i$ hacia $j$ tienen orden invertido. Para $k<j$ sirve un origen a la izquierda. El intercambio deja constante la suma de cobros, usando la fila posterior al salto de encuentro y contando la marca en los prefijos. Añadir la altura del origen de equilibrio y maximizar las dos nuevas conexiones da
$$
 H(i,k)+h^z_j(M^2Tt)\le H(i,j)+h^z_k(M^2Tt).
$$
La igualdad en $k=j$ y el valor $-\infty$ para $k$ inaccesible completan (4). Se requieren sólo dos orígenes hacia una punta. El evento cubre todos los $k$ sin pagar por la extensión del cono. El piso se retira en acceso antes del intercambio.

Para extender hasta $j'$ a tiempo $t+\delta$ se corta cualquier óptimo largo en su fila $k$. La cota de (4) más el premio del sufijo se domina por la evolución completa del mismo equilibrio del signo correspondiente. El máximo entre los dos incrementos de equilibrio es un mayorante que sirve para cualquier fila ganadora. Se puede muestrear cada entrada ordinaria independientemente de toda la losa futura y usar los mismos relojes hasta $t+\delta$. Las cotas de momentos se aplican sin condicionar en el éxito ni en la elección del signo. Cada comparación puede hacerse en una extensión auxiliar distinta porque las diferencias finales que se estiman son sólo de los relojes.

## 3. Costos de recentrar e invertir

En espacio, la comparación en ambos sentidos para $|k-j|\le C(1+\delta R)$ y [282, (2)] dan en unidades de campo un costo
$$
 C_q\big(B^{-1}+\delta^{1/2}+a/B^2+a\delta\big)=O_q(\delta^{1/2}).
$$
En efecto $B^{-1}\le C\delta^{16/5}$ y $a\delta=\delta^{3/4}$. La pendiente física es $Mz$ y la corrección por fila en las unidades finales es $(p-z)/B$.

En tiempo escribo $u=T\delta$ y $n=j'-j=c'u+O(1)$. Al centrar el incremento del equilibrio a precio $p$ en unidades de $M$ se obtiene el incremento de $Y_z$ más
$$
 u[V_M(z)-V_M(p)-(z-p)c']-(z-p)(n-c'u).
$$
Así se cancela exactamente la parte de orden $Mu$. Por [286, (2)] el módulo del costo restante es $\le C(\delta a^{2+\eta}B+a/B)$. El desfase respecto de $C_M(z)u$ es $O(1+\delta a^{1+\eta}R)$ y $B_z(u)\le C\delta^\theta a^\eta B$. Por [286, (3)] los términos principales una vez divididos por $B$ tienen exponentes en $\delta$
$$
 \theta-\eta/4=359/1200,\qquad
 (1-(1+\eta)/4)/2=35/96,\qquad
 1-(2+\eta)/4=23/48 ,
$$
todos mayores que $1/4$. El minorante por concatenación cuesta $O_q(\delta^\theta)$ por [287] con duración $u$ y traslado común por $j$. En las excepciones de ambas comparaciones, Hölder con la norma puntual $2q$ del campo con piso da $O_{K,q,l}(\delta^{l/(2q)})$, suficiente con $l\ge q$.

Para la entrada, una lista no vacía con primeras filas posibles $i,i+1$, últimas $j-1,j$ y pasos cero o uno se refleja exactamente en otra con primeras $-j,-j+1$ y últimas $-i-1,-i$. Puede realizarse completando cobros de permanencia, lo que sólo aumenta el valor en cada sentido. Al ser $j>i+1$, ambas alternativas viables exigen cobros. Si ninguna lista existe, los dos máximos crudos valen $-\infty$. Esto prueba la igualdad de máximos, también con piso. Se refleja conjuntamente el ambiente de los dos pares comparados, con épocas deterministas sin marcas. El cambio de una fila para aproximar cada máximo por su primera opción cuesta $O_q(\delta^{1/2})+|p|/B$ usando la cota espacial de salida. En las primeras opciones coinciden duración y avance. La imagen de cada piso difiere del piso reflejado en a lo sumo uno. Esto basta para (3) sin imponer simetría exacta de una semilla individual.

## 4. Tiempos reales y pérdida en las uniones

En la región ampliada hay $O_K(T)$ filas y $O_K(T)$ intervalos unitarios de tiempo reducido. Para cada fila $i$ y entero $b$ denoto por $A(v)$ el conteo en $(M^2 b,M^2(b+v)]$ menos $M^2v$, $0\le v\le1$. El máximo absoluto del conteo centrado en cualquier subintervalo de esa unidad se acota por $2\sup_v|A(v)|$. Doob para $q>1$ y el momento de Poisson de media $M^2$ dan norma $\le C_q M$, usando $q=2$ para cubrir $q=1$. El premio de permanecer entre $v_1$ y $v_2$, en las unidades de $\mathcal H_p$, es
$$
 (A(v_2)-A(v_1))/M-(v_2-v_1)V_M(p).
$$
El máximo del costo sobre todas las unidades y filas tiene norma $\le C_{K,q}T^{2/q}$. El control incluye tiempos elegidos mirando marcas, sin contar cuántas hubo en la unidad.

Para cada $P\in K$ se pasa a $[\lceil Ts\rceil,\lfloor Tt\rfloor]$ conservando $i,j$. Se consideran de antemano todas las cuádruplas enteras de la región con duración comparable con $T$ y desajuste $O_K(R)$. Las $O_K(T^4)$ probabilidades de [287, (1)] suman a lo sumo $C_K e^{-d_KM^2T}$ reduciendo el exponente. El acceso se preserva por permanencia en los extremos. Esta unión larga es la que da el exponente físico anunciado.

Para (5), el exceso positivo en acceso usa [286, (1)] en un marco desde tiempo reducido $b_0$ anterior al compacto, de duración comparable con $T$, trasladado en filas por $\lfloor c'b_0\rfloor$. Así la coordenada transversal ponderada queda acotada. En falta de acceso $p(j-i)-Mj_pT(t-s)$ es negativo. Para el déficit en el éxito de la unión larga bastan el máximo de los premios enteros con piso en módulo dividido por $B$ y los dos costos verticales divididos por $B$. Cuestan $O_{K,q}(T^{4/q}+T^{2/q})$. En el fallo, incluso para parejas que sí tuvieran acceso, el piso da un techo determinista del déficit $\le C_K(1+MT)$, cuyo producto con $C_{K,q}e^{-d_K M^2 T/q}$ es acotado. Esto justifica (5). Es importante pagar aquí el posible factor $M$ con la cola exponencial antes de usar un fallo de probabilidad polinómica.

## 5. Conectores, interpolación y exponente

El par de malla interior se obtiene retrasando el inicio y adelantando el fin, cada uno entre $\delta_*$ y $2\delta_*$. Para el exterior se invierten esos movimientos. Se redondean las coordenadas espaciales a los nodos más próximos y se calculan de nuevo los pisos de las filas. Para cada uno de los cuatro conectores de duración $u\asymp s_*=\delta_* T$, el avance es $c'u+O_K(1+\delta_*R)$. El recorte a enteros por dentro añade $O(1)$ al error. Para esas duraciones, incluidas las recortadas,
$$
 B_p(u)\le C\delta_*^\theta B,\qquad
 R_p(u)\ge c\delta_*^{2\Theta} R,\qquad
 1+\delta_*R\le C R_p(u).
$$
La última desigualdad usa $2\Theta<1$ y $s_*\ge T^{9/10}$. Así se puede aplicar [287] a una ventana de tamaño fijo en las unidades de cada conector, trasladando ambas puntas por la fila inicial. El término de tamaño $T\delta_*$ ya está incluido en $c'u$. Conservar la fila original al pasar al tiempo del nodo podría perder mucho más que el ancho $R$.

Para exigir acceso y pérdidas a lo sumo $C\delta_*^{1/4}B$ en todos los conectores, la unión y Markov de orden $m$ cuestan, además del fallo largo,
$$
 C_K T^4 e^{-d_K M^2 T^{9/10}}
  +C_{K,m}T^{4-7m/1000}
  +C_{K,m}T^{2-59m/200}.
$$
La segunda potencia viene de $(\theta-1/4)/10$ en el puente entero, la tercera de $\delta_*^{1/4}B\ge c T^{59/200}$ en cada unidad vertical. Basta tomar $m>\max\{1000(4+l)/7,200(2+l)/59\}$ para pagar $O_{K,l}(T^{-l})$. Son uniones sobre conjuntos deterministas, sin independencia entre los puentes. Con los intervalos $(a,b]$ una marca cobrada en un corte real pertenece sólo al primer tramo. En el éxito, por aditividad con las filas efectivas,
$$
 F_T(P_{\rm int})-C\delta_*^{1/4}\le F_T(P)
       \le F_T(P_{\rm ext})+C\delta_*^{1/4}
$$
simultáneamente. Sólo se necesitó un minorante de los conectores en ambas comparaciones.

A paso $\delta$, en la ampliación de $K$ hay $O_K(\delta^{-4})$ aristas. Por (3), su máximo de incrementos en módulo cuesta $C_{K,r}\delta^{1/4-4/r}$ en norma $r$. Cada vértice fino se conecta por a lo sumo ocho aristas finas a cualquiera de los dieciséis vértices de su celda gruesa. En una celda fina la diferencia de las interpolaciones es multilineal y se controla por sus vértices. La suma diádica converge si $r>16$. Los vértices interior y exterior de la comparación anterior distan un número acotado de aristas finales de los de la celda de $P$. Con $r\ge\max(80,q)$ el costo en norma $q$ es $O_{K,q}(\delta_*^{1/5})$. En el complemento basta (5), la primera cota de (2) a orden $2q$ y Hölder, de costo $O_{K,q,l}((1+T^5)T^{-l/(2q)})$. Por ejemplo $l=11q$ alcanza. Resulta $O_{K,q}(T^{-1/50})$. Los órdenes auxiliares pueden ser grandes y permanecen fijos una vez dados $K,q,\mathcal P$.

## 6. Topología, medibilidad y límites del dictamen

En cada compacto, las interpolaciones de nivel fijo son imágenes continuas de vectores finitos de leyes ajustadas. La cola de la suma diádica controla la distancia uniforme a estas aproximaciones, tendiendo a cero con el nivel. Para cualquier sucesión $M_n,T_n\to\infty$ esto da ajuste en cada compacto, absorbiendo los términos iniciales finitos. Una exhaustión numerable y la compatibilidad de restricciones dan ajuste en $C_{\rm loc}(\mathcal D)$. Los ceros de los vértices fuera del dominio quedan alejados de cada compacto a niveles suficientemente finos.

Este ajuste al divergir ambos parámetros conserva el orden de cuantificadores de [288]. Sería excesivo pedir ajuste en todo $C_{\rm loc}$ de la familia rectangular completa $M,T\ge L$ para un único $L$ finito. En efecto, a $T\ge L$ fijo y $M\to\infty$, un vértice $(0,0;-A,1)$ con $A$ entero suficientemente grande según $T$ tiene $j<i$ para todo $M$ grande. Allí $H^+=0$ y el término $-Mj_pT/B$ diverge en módulo. El enunciado sí permite $M$ arbitrariamente grande para cada compacto una vez superado el umbral de $T$ correspondiente.

Fijados $M,T,p$ y el compacto geométrico, hay casi seguramente una lista finita de marcas en una caja determinista que incluye todas las filas entre puntas. Al fijar pisos y marcas incluidas el premio crudo es constante, y el centro y la interpolación son continuos en los parámetros de la celda. Las restricciones estrictas se agotan mediante márgenes positivos $1/n$. Las restantes y un umbral cerrado para el error permiten decidir existencia minimizando el máximo de las violaciones sobre el compacto determinista. Este mínimo es medible por densidad numerable para funciones continuas. Lo mismo vale para el fallo de acceso. No hace falta tratar el campo discontinuo como variable boreliana en un espacio uniforme no separable.

La aproximación por el evento común sirve también al restringir a puntos escogidos con el ambiente dentro del compacto. El precio y los parámetros del marco son deterministas. Con $-\infty$ en ausencia de conexión queda la aproximación en probabilidad. Las normas corresponden a $H^+$ antes del centrado. Este paso da compacidad a escala $MB_p(T)$ y deja abierta la identificación de los límites y de la escala absoluta en todo el régimen.
