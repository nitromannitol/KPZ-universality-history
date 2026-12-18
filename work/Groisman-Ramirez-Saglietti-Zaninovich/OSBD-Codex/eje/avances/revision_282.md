# Revisión independiente de [282] · Tránsitos y escala local

**15 de diciembre de 2026 UTC. Dictamen favorable a la versión corregida.** Revisé [282](282_transitos_en_unidades_del_eje_y_escala_local.md), primero 5b5be1584cc120a0 y luego 3d1fa026e6cc9e0e, SHA-256 abreviados. En la primera versión pedí precisar el dominio de $F_p$ porque la lista propagada sin restricción puede superar el diámetro de partida. Verifiqué en la segunda versión que $F_p$ se define para todo soporte finito no vacío, y el requisito de diámetro se aplica sólo a la lista inicial o de reinicio en la cota local. Se sostienen (2)–(5) con la ley ordinaria, las escalas y los cuantificadores de §1. No encontré otra objeción.

## 1. Insumos y unidades

Cotejé en sólo lectura [01, Geometría y acceso](../../avances/auditoria_kpz/prueba/01_modelo.md), 93ea5f5cd5d0db5a, [04, Masa, Martingala e inversión de la lista de cobros](../../avances/auditoria_kpz/prueba/04_listas.md), 8498e4198f10e151, y [06, Inversas](../../avances/auditoria_kpz/prueba/06_velocidad.md), 854da77aad4e8c0d. La [lectura común](../../avances/auditoria_kpz/lecturas/comun.md), e25ef6f25cfe027f, verifica 04 y 06 en sus hipótesis. Confronté la adaptación con [18, Franja](../../avances/auditoria_kpz/prueba/18_franja.md), f982a5dbf48a4990, [19, Radio hasta Escala-propia](../../avances/auditoria_kpz/prueba/19_replicas.md), fc1d77cac1e6a640, y [su segunda lectura](../../avances/auditoria_kpz/lecturas/franja.md), 7f3cfec2d04189d7. La última deducción de 19 suponiendo una constante de Lipschitz local no interviene. En particular se deben recalcular los costos que en esas fuentes usaban precios físicos acotados.

En la ley de [211, §1](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104, los gradientes en un corte determinista son independientes del futuro, con media $Mp$ y corriente media $j_p$ por unidad física. Por [208, (3)–(5)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, y la inversión de [268, §1](268_modulo_estirado_uniforme_de_la_velocidad.md), b426b9325e78f91f, tal como se usa en [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb,
$$
 C_M(p)=M^2v'(Mp)=p^{-2}+O(M^{-3}),\qquad
 M_p=v'(Mp)^{-1/2}=M/\sqrt{C_M(p)},\qquad r(M_p^{-2})=Mp.
$$
El error y la comparación $M_p\asymp M$ son uniformes en el compacto ampliado de precios reducidos negativos. Se usa el precio exacto al centrar, incluso en intervalos muy largos. Se tiene $1\le j_p\le2$ para $M$ suficientemente grande.

Por [279, (1)](279_viaje_uniforme_y_perfil_browniano_sin_grado.md), 4f5f067faf61517a, con la [precisión de orientación del dictamen, §4](revision_279.md), el máximo centrado espacial dividido por $M$ cuesta $C_q(M_p/M)\sqrt n$. En el semieje positivo se reancla el perfil desde el extremo derecho, con factor a lo sumo dos. Para la parte temporal [278, (1)](278_corriente_browniana_en_toda_duracion_divergente.md), 5fa9c61ca189ef26, cuesta $C_q\sqrt{1+M^2t}/M$. En efecto
$$
 X_p(t)=S_p(m_t,t)+\frac{h_0(M^2t)-h_0(0)-M^2t j_p}{M}.
$$
Se usa $m_t\le Ct$, con término espacial cero si $m_t=0$. Las dos medias son cero. Para $1\le q<2$ basta la segunda norma. Esto da (2) y la cota inicial de $U_p(T)$, sin hipótesis de curvatura puntual, de varianza límite ni de convergencia de la semilla fuera de un grado fijo.

## 2. Martingala e inspección de la franja

Para una lista $A$ con entradas reales en el soporte, $F_p(A)=V_{Mp}(MA)/M$ en la notación de 04 para el funcional de listas. La identidad de masa vale para cada $M,p$ fijos por compensación del máximo en el soporte finito. El aumento de cada fila es no negativo y dominado por su actividad, de media finita. Al no reanclar la altura en el tiempo, la esperanza del máximo crece exactamente a tasa $j_p$ en unidades físicas por estacionariedad de las diferencias. Así la suma de los saltos de $F_p$ sobre las filas es $j_p/M$ en cada estado de la lista. Cada fila tiene tasa $M^2$ en el tiempo reducido. La deriva total es $Mj_p$ y la tasa de variación cuadrática predecible está acotada por $M^2(j_p/M)^2=j_p^2$. Se puede localizar en la cantidad de marcas activas y retirar la parada usando esta cota y el cono finito. Esto justifica la martingala de §2 aunque $Mp$ diverja a lo largo de la familia.

Fijados los relojes de la propagación inversa, $F_p(A_s)$ se obtiene promediando el máximo de
$$
 A_i+H_i^p(s)+Ms
$$
contra una entrada independiente. El sumando $Ms$ recupera el tiempo descontado en la altura. La media del máximo de $A_i+H_{i-m_s}^p(0)$ es $F_p(A)+pm_s$ por traslación y anclaje en $-m_s$. Al restar $Mj_ps$, queda la comparación entre máximos con diferencia por fila
$$
 H_i^p(s)-H_{i-m_s}^p(0)+pm_s-sV_M(p).
$$
Una fila fija del soporte cuesta a lo sumo $U_p(T)$ en primera norma. En las demás bastan los máximos centrados de las dos caras a distancia $\le2R_0+6$ de la referencia por (2). La cota es independiente de los valores de la lista, los huecos y su posición.

Al iniciar con $A_i=pi$, el peso de cada camino de origen $i$ y fin $k$ es $pk+H(\pi)/M$. Restar $pi+Mj_ps$ da $Z_p$. Como $\mathbb E H_i^p(0)=-pi$, Jensen domina estos premios simultáneamente por el proceso recortado de §2. Su valor inicial se controla en la esperanza por la oscilación respecto de una fila fija con altura corregida de media cero. El recorte a radio $R_0+2$ preserva los caminos del radio original. En un horizonte finito y a parámetros fijos hay sólo finitas filas relevantes, marcas y cambios de sección. Los supremos son medibles usando sus tramos y límites laterales. Un ingreso vacío deja el funcional igual, una eliminación sólo lo reduce y un salto positivo cuesta a lo sumo $j_p/M$. Perdido todo el soporte no puede reaparecer.

En una parada viable, con toda la información ya leída, el diámetro del soporte es $\le2R_0+4$. Por monotonía, el incremento ulterior del proceso recortado queda dominado por el de la martingala libre iniciada en la lista de parada. Por Markov fuerte en la lectura inversa, la duración restante y la lista se tratan como datos y se aplica la cota anterior a los relojes frescos. Con $L=U_p(T)+\sqrt{R_0}$, Doob sobre la parte positiva da probabilidad condicional $\le1/2$ de subir $2CL$. Completan $k$ subidas con probabilidad $\le2^{-k}$ y cada cruce excede el nivel a lo sumo en $j_p/M\le 2L$. Esto da (5), con constantes independientes del número de cortes y de la velocidad de la franja.

## 3. Inversión y descuento en el corte de mayor desvío

Para el inicio fijo en cero y llegada en $t\le T$, de $i$ a $y$, si hay cobros en filas $p_1,\ldots,p_n$, entonces $p_1=i+\delta$, $\delta\in\{0,1\}$, $p_n=y$ y los pasos de la lista son cero o uno. En $(u,x)\mapsto(T-u,-x)$ la lista $-p_n,\ldots,-p_1$ se realiza de $-y$ a $-p_1$ y las permanencias extra sólo aumentan el premio. El avance nuevo es $y-i-\delta$, con variación del término de precio $-p\delta$, de módulo $\le |p|$. Sin cobros se conserva la vertical. La franja reflejada tiene ordenada $-b-c'T$ y velocidad $c'$. En cada estancia la fila reflejada dista a lo sumo una de la imagen de la original.

Si la última marca coincide con la llegada variable, su imagen queda en el inicio abierto. Se inicia por permanencia en $T-t-\rho$ con $0<\rho<\min(t,M^{-2})$, y se envía $\rho$ a cero para cada $M$ fijo. La recta se desplaza a lo sumo $M^2\rho\le1$ y la pérdida adicional $Mj_p\rho$ desaparece. El margen de dos filas alcanza y $\sqrt{R_0+2}\le\sqrt{3R_0}$. Los extremos deterministas están libres de marcas casi seguramente, incluido el caso $t=0$. Se conserva (5) en la otra orientación.

Para el radio provisional $D=U/h$, se cumplen $D\ge1$, $\sqrt D\le U$ y $T w_h(p)\le D$. Hacia $y$ a duración $t$, $Z_p+S(i)$ tiene término afín $p m_t$ y su máximo es el tránsito reanclado en $y-m_t$. A duración de sufijo $u$ el desvío firmado de su avance es
$$
 e=y-\pi(t-u)-C_M(p)u.
$$
Con $z=p+h\,\operatorname{sgn}(e)$ en el sufijo,
$$
 Z_p^{\rm suf}=Z_z^{\rm suf}-h|e|
        +u\big[V_M(z)-V_M(p)-(z-p)C_M(p)\big].
$$
El corchete está entre cero y $h w_h(p)$ por convexidad. Es aquí donde $M(j_z-j_p)=V_M(z)-V_M(p)$ evita un factor físico adicional. Si el desvío máximo está entre $lD$ y $2lD$, el descuento neto es al menos $(l-1)U$. En el límite izquierdo de un salto se aproxima por cortes desde la izquierda, dejando la marca al sufijo. En el derecho la marca queda en el prefijo. Valen también prefijos vacíos. El máximo de desvío puede depender de todos los relojes porque (5) cubre de antemano ambos supremos, el inicial fijo del prefijo y el final fijo del sufijo, a los precios requeridos. Las franjas tienen eje $y-C_M(p)(t-s)$ en época $s$ y $0<C_M(p)\le M^2$.

Los dos supremos positivos se controlan en unidades $\le C\sqrt l\,U$. Para el perfil inicial se toma radio $2lD+1$ respecto de $y-m_t$, incluido el redondeo. Si $l\ge8a$, con los tres aportes menores que $lU/8$ queda $3lU/8-(l-1)U<-aU$. Las dos probabilidades de franja son $\le Ce^{-d\sqrt l}$ y a orden $r$ la del perfil es $\le C_r l^{-r/2}$. Sumando sobre $l=C_0a2^k$, $k\ge0$, con $r>2q$ se obtiene el fallo de salida. En la franja central de radio $C_0aD$ se comparan directamente los máximos con el umbral $aU$, en unidades $O(\sqrt a\,U)$. Esto completa la cola superior. Al omitir la entrada queda el costo $Ce^{-d'\sqrt a}$ para ambos sucesos.

## 4. Déficit, réplicas y momentos

Por la primera norma, $\Pr(X<-aU/4)\le4/a$. Fuera de ese evento y del fallo de salida, un óptimo del perfil está en la franja. Si la oscilación inicial $O$ allí es $\le aU/4$, su puntaje sin entrada es al menos $-aU/2$. Así $\Pr(W_y(a)<-aU/2)\le C/a$, incluyendo el caso vacío. Las $k>q$ copias a separación $\lceil4C_0aD\rceil$ leen conjuntos deterministas disjuntos de fila y tiempo, pues todo cobro se hace en la fila ocupada después de la marca. Una fila común en tiempos disjuntos mantiene independientes esos incrementos. Las traslaciones enteras conservan la ley.

En un único equilibrio, las diferencias $X_i-X_1$ son restas de dos incrementos centrados a distancia $\le C_k aD$. Conjuntamente con los $O_i$, cada norma de orden $r$ es $\le C_{k,r}\sqrt{aD}$. Se exige módulo $\le aU/8$ para todos, con costo $\le C_q a^{-q}$ por (2) y Markov a orden suficiente. Entonces
$$
 X_1<-aU\quad\Longrightarrow\quad
 W_i(a)\le X_i+O_i<-3aU/4\qquad(1\le i\le k).
$$
Se paga la intersección de los déficits de los restringidos con su probabilidad incondicional $\le(C/a)^k$. No se condiciona el producto en las oscilaciones ni se suponen independientes los tránsitos. Esto mejora la cola inferior de $X$ a todo orden fijo. Repitiendo el primer paso con esa cola en $a/4$, absorbiendo $1\le a<4$ en la constante, se obtiene el mismo tipo de cota para el déficit del restringido. El máximo afín sin restricción es finito por el cono y la vertical y domina al restringido. Se integran las dos colas con exponente estrictamente mayor que el orden de norma solicitado. En ningún paso se toma el momento del restringido que puede valer $-\infty$. El déficit del tránsito y la salida de cualquier camino competitivo cubren todos los empates.

## 5. Contracción y escala propia

Sea $T_a$ el recorte de §4, con $T_a(-\infty)=-aU$. Si hay un óptimo en la franja, $|T_a(X_i)-V_i|\le O_i$ por comparación en ambos sentidos. En el resto se paga $2aU$ con fallo de exponente $q+1$, y retirar el recorte de $X_i$ cuesta a lo sumo $\mathbb E|X_i|^{q+1}/(aU)^q$. Con $E_0=\mathbb E|X_1-V_1|$ esto da
$$
 E_0\le C\sqrt{aD}+C_q a^{-q}U,\qquad
 \mathbb E|X_1|\le 2E_0+\mathbb E|V_1-V_2|
        \le 4E_0+\mathbb E|X_1-X_2|.
$$
La segunda desigualdad usa $\mathbb E X_1=0$ y Jensen condicional a $V_1$ para las dos copias truncadas independientes. Se fija un orden suficiente para esta primera norma, luego $a$ grande para pagar una fracción pequeña de $U$, y se usa $C\sqrt{aU/h}\le\epsilon U+C^2a/(4\epsilon h)$. Tras sumar uno y tomar el supremo de las medias queda $U_p(T)\le C/h+\eta U$ con $\eta\le1/5$. De $U\le b+U_p(T)+\max(U_{p-h}(T),U_{p+h}(T))$ resulta el factor $1/4$ de la nota.

En la rama elegida la distancia al borde disminuye a lo sumo por un factor dos en cada paso, y el paso de índice $k$ es al menos $2^{-k-2}h$. La variación de velocidad queda acotada por $w_h(p)$ en cada subintervalo. La serie con pesos $4^{-k}$ converge y el resto a profundidad $N$ es $\le C4^{-N}\sqrt{1+T}$ por (2). Se envía $N$ a infinito con $M,T,h$ fijos. El umbral en $M$ es común a todos los pasos, pues se usan órdenes fijos en un mismo compacto. Esto prueba (3).

Con $|z-p|\le h/4$ y paso $h/4$ los tres precios están en el radio $h/2$. Si $T w_h(p)\le B^2$, la nueva unidad de altura cumple $U'\le C B$ por (3), y $D'=4U'/h\le C'B^2$. Para el radio de (4) se aplica la salida a $a/(C_0 C')$ si es al menos uno y se amplía la constante en el resto. Los dos momentos de (4) siguen con $C_qB$. La duración cero es inmediata.

**Alcance.** Las constantes son uniformes en los parámetros deterministas indicados. (5) controla conjuntamente los tramos de una franja prescrita con un extremo temporal fijo. En (4) el destino y la duración están fijados y se incluyen todas las trayectorias óptimas de ese problema. El supremo de medias en (3) no controla la media del supremo temporal. La escala local se formula mediante $w_h(p)$ y no presupone comparabilidad uniforme con $h$.
