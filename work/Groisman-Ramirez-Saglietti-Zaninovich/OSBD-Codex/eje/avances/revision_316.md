# Revisión independiente de [316] · Preparación del cambio de destino

**15 de diciembre de 2026 UTC. Dictamen favorable.** Verifiqué [316](316_elegir_las_franjas_para_el_cambio_de_destino.md), SHA-256 cd13a810d7e39ede20c055d8b2ec9ae048495a162f28918fb50eaf2a523dbbc2. No encontré una brecha en (1)–(6) ni en la selección. Los ensayos se pagan en equilibrio ordinario para centros deterministas. En el centro de la separación las consecuencias de §§3–5 se aplican bajo (2), regularidad del índice y $D_j\le B_j$. Para cada rival admitido se obtiene una franja que puede depender de él. La cota de frecuencia anunciada como propósito en §1 queda para el argumento posterior.

## 1. Insumos y convenciones

Contrasté los enunciados y usos de [288, (1)–(2) y §4](288_compacidad_del_campo_con_escala_de_radio_finito.md), 3b68188679ed1aad, [306, §1](306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md), 0694ac8c487c7e4c, [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md), 06e004084e229077, [308, §2 y (6)](308_ramas_y_localizacion_uniforme_del_contacto.md), f0e7c89fde017d84, [309, §§1,3–4](309_probabilidad_de_casi_empate_en_una_franja.md), 86c7826cf9b6f1aa, [310, (1)–(2)](310_estabilidad_entre_dos_listas_en_un_corte.md), d9a164c0f2383a2e, [311, §§3–4](311_un_premio_local_y_el_cambio_de_perfil.md), 0f4f187dabbaba6e, [314, inicio](314_la_porcion_del_pasado_que_detecta_un_fallo.md), 02d39a8a2efe1004, y [315, §§1,4–5](315_controles_en_coronas_y_ventanas_laterales.md), b4788655da85b2b3. Los identificadores son prefijos SHA-256. En lectura cotejé [42, líneas 3–98](../../avances/auditoria_kpz/prueba/42_cambio.md), bef77e2c584dccfe, [43, líneas 3–18 y 84–88](../../avances/auditoria_kpz/prueba/43_recuperar.md), 7c0974aa60379367, y [su segunda lectura, §§1–5](../../avances/auditoria_kpz/lecturas/destino.md), ff0d689924ae974e. Coinciden las versiones. Las cotas uniformes se obtienen de las entradas locales, sin importar constantes de una dirección interior.

Escribo $j_p=v(Mp)$ para distinguir la corriente del índice. En tiempo reducido $t$ la altura es $h_i(M^2t)/M+pi-Mj_p t$ salvo una constante común. El premio es $H/M+p\Delta i-Mj_p\Delta t$. En particular la concatenación es exacta, la velocidad transversal de referencia es uno y el déficit se mide en unidades físicas de $M$. Las continuaciones sin acceso tienen valor $-\infty$. Usar el piso de [288] en la definición de $D$ alteraría esta propiedad.

## 2. Pérdida y empates

En cortes $t<t'$ la continuación que sigue a $Y$ hasta $t'$ da
$$
 P_t(Y_t)\ge h(t',Y_{t'})-h(t,Y_t)+P_{t'}(Y_{t'}).
$$
La resta da la monotonía de $D$, incluso si se pierde acceso. La maximización de la altura en cero da $D\ge0$, y $Y_0=n>0$ implica $D(0)=+\infty$. Se puede reanclar toda la cuenta antes de la separación. En particular al cortar en su cara posterior el eventual cobro de la marca de separación queda en la altura, una sola vez.

El sufijo de $X$ es inferior desde $X_t$ al destino izquierdo. El de $Y$ lo es desde $Y_t$ al derecho. Comparar primero los orígenes al mismo destino y luego los destinos desde $Y_t$ da $X\le W(t)\le Y$. El mismo orden desde las dos filas $W(t)_{t'}\le Y_{t'}$ hacia cero da el orden de las continuaciones cuando $D(t')$ es finito. Estos órdenes incluyen los empates por mínimo y máximo de [308, §2].

Si un óptimo desde $Y_t$ a cero toca a $Y$ desde la cara posterior de $t'$ en adelante, ambos tramos hasta el contacto maximizan entre las mismas puntas. Intercambiarlos da acceso por $Y_{t'}$ sin pérdida. En una cara anterior estrictamente posterior a $t'$ se deja el cobro del contacto en el segundo tramo. Resulta $D(t')\le D(t)$, contradicción para un aumento estricto, incluso si $D(t')=+\infty$. En particular cada $W(t)$ admitido en §4 está estrictamente a la izquierda en toda la ventana. Para $X$ lo da la consistencia de prefijos tras la separación ordinaria de [306].

## 3. Alcance simultáneo y condiciones de pago

Por [307, (1)] y $B_{T_n}=\sqrt n$, se tiene
$$
 d n^{10/7}\le T_n\le C n^{25/16},\qquad
 4S_{J_*}/|u|\le4n^{-\epsilon/2}\quad\text{en (2)}.
$$
Así $J_*>bN$ para $n$ grande y el redondeo hacia abajo de $u$ conserva los márgenes. La tolerancia espacial crece a lo sumo en uno al cambiar $u$ por $u_0$. Basta en [315] un $A_0>1+25/16+2\epsilon$, un extremo superior $a_2>25/16$ y $H=2$. Las cotas de los centros y los índices son independientes del orden relativo de crecimiento de $M,n$. El fallo de (2) se paga aparte con [308, (6)] bajo la ley ordinaria.

Pueden fijarse seis grupos laterales. Todos sus intervalos son $I_j=[u_0+0.2S,u_0+0.9S]$ desde el principio, aunque las pruebas consulten sólo parte de cada intervalo.

| Prueba bruta para centro e índice fijos | Datos sobre los que se condiciona |
|---|---|
| Puentes a $0.9$ | Sólo necesita relojes de $I_j$ |
| Exclusión de rival próximo | Historia hasta $0.2$ |
| Estabilidad de prefijos | Historia hasta $0.2$ |
| Estabilidad de sufijos, dos parejas de listas | Relojes desde $0.9$ |
| Requisitos originales y prueba exterior del reemplazo | Sólo necesita relojes de $I_j$ |
| Pasos moderados de todos los niveles | Sólo necesita relojes de $I_j$ |

En la tabla los cortes fraccionarios se refieren a $u_0+sS$. Al fijar el centro son deterministas. En cada clase módulo tres los intervalos son disjuntos porque $8\cdot0.2>0.9$. Para un grupo que usa la historia se retira el último en tiempo físico por la torre. Para el grupo de sufijos se retira el primero. De ahí el producto de cotas de fallo para ensayos prefijados de un mismo grupo y la cuenta de [315, §4]. Entre grupos basta la unión. Se reparte $\epsilon N$ antes de elegir sus umbrales y se toma la probabilidad de fallo exigida por grupo suficientemente pequeña para cubrir la unión de centros.

Los sucesos a pagar aquí son los ensayos de la tabla aplicados a ventanas prefijadas. En particular las alturas de [315], la identidad del centro de la separación, el valor de $D_j$ y la fila real de $Y$ no se añaden a los condicionamientos. Se usan después como premisas de implicaciones. Esta distinción permite tanto que cada centro tenga sus propios índices irregulares como que las selecciones posteriores dependan de otras escalas.

## 4. Puentes, déficits y recortes

Sean $\tau_s=u_0+sS$. En la caja de $(i,u_0)$ las transversales iniciales de $X,Y$ en $u$ son $-(u-u_0)$ y $1-(u-u_0)$. Para $u\le t\le\tau_{0.7}$ se tiene $D(t)\le D_j$ pues $\tau_{0.7}<u+S$. Seguir $Y$ y después $W(t)$ cuesta en déficit exactamente $D(t)$ hasta el destino cero. Cada parte cuesta a lo sumo ese valor por aditividad y no negatividad. Para el control de caja de [315, §5] basta la parte hasta $\tau_{0.9}$. Así se dispone del compacto, del módulo y del piso de premio efectivo en todo subtramo, simultáneamente en $t$, antes de fijar la franja.

En [288] se toma como duración $0.7S$, con las dos escalas comparables a $B,R$ por [307, (1)]. Los puentes pedidos tienen separación temporal de al menos $0.25S$. El compacto aumentado una unidad espacial incluye los dos extremos originales y todos los $z$ con $|z-Y_t|\le R$. Una traslación entera del marco con error acotado y la coordenada espacial dividida por $2R_{0.7S}$ los incluyen en un compacto fijo de [288, (1)]. Se exige acceso y cota para los puentes sin interpolar. La aproximación por el campo interpolado sólo sirve para estimar la probabilidad. Luego el ensayo es medible en $I_j$, incluso si el acotamiento de la ley usa una ampliación. Se pueden mantener filas fijas y aproximar lateralmente los cortes en una ampliación compacta. La frontera determinista $0.9$ carece de marcas casi seguramente.

Conservando la llegada de $W(t)$ en $0.9$ y su continuación, la pérdida adicional al cambiar el origen en $t$ se acota por $2C''B+|h(t,z)-h(t,Y_t)|$. La última diferencia es $O(B)$ por [315, (2)] en el compacto. Se añade $D(t)\le B$ para la primera línea de (4). Para la segunda se usa $Y$ con déficit cero. Un destino posterior cuyo elegido comparta ese prefijo sólo cambia el tramo conservado desde $0.9$ y el valor final. Esto último da (4) para ese destino, sin atribuirle la estabilidad de sufijos que se exige hacia $n$.

Por (4) todo óptimo desde $z$ al destino respectivo tiene déficit total $\le CB$. En la parte hasta $0.9$ el control de caja da un compacto determinista mayor. Para los elegidos de equilibrio hacia $z$ y hacia $Y_{\tau_{0.9}}$ se usa déficit cero con la punta final acotada. Pueden por tanto fijarse recortes en $0.9$ y $0.2$ que retienen las elecciones reales, incluyendo ambos extremos del segmento de $Y$. El inferior irrestricto sigue siendo inferior al recortar si se lo retiene. A su vez [315, (2)] da [311, (6)] en las dos puntas con una misma ancla dividida por $B$, pues el cambio de centro transversal en unidades de $R$ es acotado. Se fija $C$ después de estos ajustes y antes de los radios pequeños.

## 5. Cortes de estabilidad y elección de la franja

En la historia hasta $0.2$ la entrada truncada de equilibrio, reanclada en una fila determinista de ese corte, es medible por [306, §1]. Los relojes siguientes son frescos. [310, (2)] se aplica al intervalo interior de fracciones $[0.27/0.7,0.34/0.7]$ respecto de $I_j$. El piso de los rivales es $-C'B$, comparable con un piso fijo en unidades de $B_{0.7S}$. Como la prueba excluye cualquier trayectoria de ese tipo cerca de cualquier elegido del ensayo, da un instante de separación de al menos $dR$ para cada rival. No hace falta enumerarlos ni pagar por la elección de $t$ en $W(t)$.

En [310, (1)] se toma $\beta'=0.1/0.7$. Hacia adelante $\beta=(t_--\tau_{0.2})/(0.7S)$ y hacia atrás $\beta=(\tau_{0.9}-t_+)/(0.7S)$. Ambas están en $[0.2/0.7,0.5/0.7]$. Son admisibles uniformemente. El radio $20r_0R$ cabe en $\rho R_{0.7S}$ eligiendo primero $\rho$ para el costo y luego $r_0$ pequeño.

- Hacia adelante se repite la misma entrada. Se usa la salida $Y_{\tau_{0.9}}$ y se compara cada consulta con la de $Y_{t_-}$.
- Hacia atrás las listas $Q,P$ recortadas en $0.9$ son **conjuntamente** funciones de los relojes desde ese corte. No requieren independencia entre sí. En ambas pruebas la referencia con $Q$ usa la salida de lectura $Y_{\tau_{0.2}}$, para la que el segmento inferior pasa por $Y_{t_+}$. La consulta central de la segunda lista da $W(t_+)$ con $P$ y $Y$ con $Q$. Se conserva el premio físico en esta lectura. La lista vacía se puede ignorar en el ensayo porque en la aplicación existen candidatos retenidos.

Las salidas y consultas se identifican tras el éxito simultáneo. La igualdad en $0.3$ o $0.8$ da el prefijo o sufijo completo por sustitución entre inferiores en el problema original. El número de instantes por centro e índice es $\le2+0.25/\omega$, uniforme en $\zeta$. Se usa la uniformidad en las fracciones para elegir $r_0$ y se prueba sólo la malla de la duración fijada.

Para la ventana inmediatamente anterior al instante de separación, todo punto de ella queda a distancia temporal $\le\omega S$ de ese instante si $\zeta<\omega$. El módulo de [315, (4)] controla el cambio en la diferencia por $2C_A R(\omega+S^{-1})^\theta$. Se elige $\omega<0.07$ para los márgenes y suficientemente pequeño para conservar $>dR/2$ a $S$ grande. El redondeo espacial cuesta $\le r_0R/40$. Eligiendo luego $\zeta$ para que $C_A(\zeta+S^{-1})^\theta<r_0/4$, $Y$ queda en el tercio central y la separación excluye al rival y todo camino a su izquierda, en ambas caras. Los radios de estabilidad y de (4) bastan por $(10+1/3)r_0<20r_0<1$. La lista de franjas es finita por centro e índice, de cardinal acotado independientemente de $\zeta$. La primera opción válida para un rival dado es medible por inspección de los caminos en los conos finitos.

## 6. Renovación y último nivel

En cada franja se usan los requisitos 3 y 4 de [311, §3] sobre la duración completa y la condición exterior para una muestra fresca. La probabilidad condicional de los cinco éxitos es función del exterior del núcleo en su propia losa, por independencia y porque los cinco requisitos sólo consultan esa losa. La prueba de que esa probabilidad alcanza $p_*$ cabe en $I_j$. Su costo y el de los dos requisitos originales se reducen con $\zeta$ después de fijar el número máximo de franjas. Los niveles de [311] pueden depender de la ley, con un umbral positivo común a $\zeta$ fijo. Para la franja finalmente elegida se garantiza el éxito de un **nuevo** muestreo ordinario en el núcleo con el exterior conservado. Estimar de ese modo la ley del interior original condicionada en haberlo elegido sería injustificado y no se usa aquí.

Fijados $\zeta,r_0$, para $2^{-w}B\ge1$ se tiene $m_w\le c_* B^{1/\Theta}\le c_* C_0^{1/\Theta}S$. Con $c_*$ suficientemente pequeño se logra a la vez
$$
 s_w\ge s_0,\qquad B_{s_w}/B\ge d(\zeta/m_w)^\Theta>2^{-w},
 \qquad m_w B_{s_w}/B\ge d\zeta^\Theta m_w^{1-\Theta}.
$$
Se aumenta $w_0$ para absorber $C$, el redondeo inferior de $m_w$ y el umbral de cajas de [309, §3]. Las celdas de partida del tercio central en una misma malla prefijada son a lo sumo $C_{\zeta,r_0}(1+m_w^{2\Theta})$ por [307, (1)]. La suma de [309, (1)] en $w\ge w_0$ tiende a cero uniformemente, aun extendida numéricamente a todos los niveles. La unidad mínima es $M$ en altura física y el último paso conserva duración reducida suficiente. La moderación se exige en la ley ordinaria. La aplicación condicional de [309, (4)] requerirá conservar la existencia de un testigo con esos pasos en el suceso que se estime.

El orden de elección de las constantes cierra sin circularidad. Bastan umbrales de $M,n$ después de fijar los grupos, el costo pedido a cada uno, los compactos y constantes de caja, $d,\omega,r_0,\zeta,c_*,w_0$ en ese orden. La selección posterior con los relojes sólo usa las implicaciones simultáneas verificadas.
