# Revisión de las dos omisiones con visitas previas

**13 de diciembre de 2026. Dictamen favorable a ambas desigualdades de [127, (1)](127_dos_omisiones_de_optimos_con_visitas_previas.md), versión 1389e6ea8700092d.** No encontré una implicación inválida. Verifiqué la adaptación de la prueba de [01, §§2–4](01_dos_omisiones.md), versión c21cb3320a0ff2fc. Su proposición, con un solo presupuesto y sus restricciones sobre $h$, por sí sola no implica estas cotas.

La esperanza es en la ley de los $M$ relojes independientes de tasa uno con caja, $U,i,j$ deterministas. Las cotas son uniformes en esas elecciones. El máximo interior puede elegir las exigencias con todos los relojes. La primera cota admite un conjunto arbitrario en $U\setminus\{i,j\}$. Para la segunda conservo los dos intervalos exteriores, incluidos los vacíos. No se obtiene de la prueba una esperanza del máximo sobre pares al mismo precio.

## 1. Signos, extremos y presupuesto de las visitas

En viabilidad completa, si la diferencia de [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md) es positiva, todo óptimo de $S$ omite ambas filas. Si visitara $i$, la igualdad $L_S=L_{S\cup\{i\}}$ y la monotonía darían signo no positivo. Lo mismo vale para $j$. En el signo negativo un óptimo de $S\cup\{i\}$ omite $j$ y viceversa. En ambos signos la pareja del lado mayor de la desigualdad estricta entre sumas de longitudes es disjunta en marcas entre $i$ y $j$. Una marca común allí permite intercambiar las colas, conservando la suma de pesos y las visitas previas incluso en la fila del canje. Esto no exige unicidad.

Uso $D=\sqrt\lambda$, $n_0=\lceil\Lambda^{12}\rceil$ con $\Lambda=\log(2+MT)$ y $K$ para polilogaritmos deterministas que pueden cambiar. Tomo una ventana de grado mayor que $P+1$ para incluir $T=M\lambda$ en los insumos simultáneos. Los logaritmos de las distintas notas son comparables. Se elige el grado de fallo arbitrariamente alto antes de las uniones polinómicas y de integrar en las excepciones. Por [08, (2)](08_geometria_minima.md) con [113, (10)](113_colas_de_charlier_por_el_semigrupo.md), para toda cadena de déficit $\le2D$ y toda subfranja de altura $r\ge c_0 n_0$, el error relativo de pendiente es
$$
 O_A(\sqrt{\Lambda}\,r^{-1/3}+r^{-1/2})=o(1).
$$
Vale para cualquier constante fija $c_0>0$, con cortes completados y ambos lados temporales. Se emplea el mismo lado en los dos tramos contiguos.

El centro de [06, (3)](06_puntaje_y_campo.md) es el $v_2(\mu)=\kappa/\mu-b_P/\mu^{3/2}$ de [02, §1](02_induccion_cajas.md), con $|v_2'|\le C\ell^{-2}$ para $\mu\asymp\ell$. Verifiqué el uso de [10, (1)](10_cortes_canonicos.md) aun en una cara escogida de altura mucho mayor que $\ell^3$. En el rango aquí necesario se ve directamente. Para un intervalo no vacío de $r\le H$ filas en una caja de pendiente $\mu$ comparable, el signo alto se obtiene imponiendo las visitas entre cortes de la canónica de esa caja. Si $r<\ell$, se puede ampliar a $\max(r,n_0)$ filas dentro de la cara y el signo bajo cuesta una constante. Para $r\ge\ell$, el signo bajo sólo requiere estudiar un óptimo de déficit menor que $rv_2(\mu)\le Cq_r=o(D)$. En este rango, para ambos signos la pendiente en esas $r$ filas cambia en un relativo $\le K r^{-1/3}$. Para el signo bajo el óptimo ya visita todas esas filas y liberarlas gana al menos el costo completo entre sus cortes. Aplicando [06, (3)] allí, los errores adicionales caben porque
$$
 q_r\ell^{-5/6}=o(1),\qquad
 q_r r^{-1/3}/\sqrt{q_r}=r^{1/6}/\sqrt\ell\le\ell^{-1/4}.
$$
Así se usa el tamaño efectivo de la exigencia. Las estimaciones preceden a la selección de la cara y sus cortes.

Fijo $0<\theta<\min(\epsilon/10,\zeta/4,1/20)$. Como $q_H\le\ell^{1/2-\zeta}$, resulta $D_S\le D_U\le Cq_H+C_\theta\ell^\theta B_H=o(D)$ para todo $S\subseteq U$. También $n_0^3 b_*=o(D)$ para $b_*=\lceil\ell^{2\theta}B_H\rceil$. En una banda de $n\asymp n_0$ filas de duración $V\asymp n\lambda$, los cortes modificados de [127, §2] conservan $0,V$, tienen diferencias al menos $2w$ y se mueven a lo sumo $2nw$. Se conservan los lados de ambos extremos. Los huecos máximos y las cuentas por fila uniformes dan una visita interior por fila y pérdida $O(n^2 w+n)$ respecto del libre local, incluso con cortes antiguos repetidos. Sustituir en un óptimo permite así acotar su déficit local por $K$ y el incremento por una visita adicional por $K$. La diferencia mixta es diferencia de dos de esos incrementos no negativos. Por ello $|\delta|\le K$ simultáneamente. En la excepción basta el total de marcas con momentos polinómicos y en inviabilidad rige el cero convenido.

## 2. Qué se recupera antes de pedir separación

Sean $a=|S_-|+|S_+|$ y $R$ cualquiera de los cuatro conjuntos de requisitos. Las caras hasta $i$ inclusive y desde $j$ inclusive tienen alturas de orden $M$. Tanto en la canónica como en el óptimo de $R$ sus pendientes difieren de $\lambda$ en un relativo $\le K M^{-1/3}$. El cambio de centro cuesta a lo sumo $K q_H M^{-1/3}\le K B_H$ por $H\le M$ y el cálculo anterior.

En la canónica imponer los dos intervalos en esas caras preserva el medio y suma sus costos. Luego cada requisito adicional en $i,j$ cuesta a lo sumo $K$ por el argumento local aplicado al óptimo correspondiente. En el óptimo de $R$ las dos caras ya cumplen los respectivos intervalos, de modo que liberarlas entre sus propios cortes gana por lo menos la suma de esos costos calculados ahora en las caras del óptimo. Si $G_R$ es la ganancia, quedan
$$
 D_R\le a v_2(\lambda)+C_\theta\ell^\theta B_H,\qquad
 G_R\ge a v_2(\lambda)-C_\theta\ell^\theta B_H,\qquad
 0\le D_R-G_R\le b_* .
$$
No se necesita aditividad de los costos sin fijar los cortes. Las omisiones pueden desaparecer en las caras liberadas. Se conservan para ellas los testigos originales y para la separación los liberados.

Si $h=j-i\ge\ell^\gamma$, una subfranja del tercio central tiene altura $r\asymp h$, en particular $r\ge\ell^{\gamma/2}$ para $\ell$ grande. Las dos restricciones liberadas siguen disjuntas en marcas, con déficit local $\le b_*$ por sustitución y pendiente comparable. Como $b_*\ll s_r/\Lambda$, [08, §3] da separación $\ge u=c'w_h/\Lambda^3$ en alguna de $O(\Lambda)$ fronteras deterministas. Aun los extremos de esta subfranja están a distancia $\gtrsim h>100n_0$ de ambas filas para $\ell$ grande. Cada frontera conserva márgenes de proporción fija en la raíz.

## 3. Listas y costo condicional de los ensayos

En [01, §2] las dos bandas de $2n_0+1$ filas son disjuntas si $h>4n_0$. En caso contrario caben ambas filas con márgenes $\ge3n_0$ en una banda de $12n_0$. Los márgenes exteriores son $\gtrsim M\gg\ell$. Llamo $B$ a la unión de las bandas y $\mathcal E$ a los relojes de su complemento. Se lista la entrada de la primera y la salida de la última. En una banda común esas dos listas todavía sirven cuando las dos omisiones pertenecen a cadenas distintas.

Verifiqué los dos ingredientes de la cobertura y los momentos.

* La sustitución de una banda de $n$ filas por la tangente $(1+1/D)v+nD$ cuesta $\le KD$ para toda duración permitida $v\le C n_0\lambda$. Se acota el libre inferiormente por una fila y superiormente sumando las desviaciones de las cuentas en una partición de $v$ en $n$ intervalos. La tangente dista de $v$ a lo sumo $K D$. Las restricciones deterministas de duración de las bandas y del primer prefijo y último sufijo admiten simultáneamente todos los testigos de déficit $\le2D$. Por concatenación el supremo sustituto está a lo sumo $KD$ sobre $L$ y su valor en los cortes de esos testigos al menos en $L-2D-KD$. El espacio entre bandas puede quedar libre.
* Al fijar la entrada $x$ la suma sustituta es $A(x)+F(x)$, con $A$ perfil del prefijo independiente de $F$. Las dos vecinas de cada celda relevante de largo $l=\lambda\Lambda^{K_0}$ caben en el dominio del perfil, pues $l\ll w_{\lfloor\ell/2\rfloor}$ y la entrada está en el corredor de duración. Por [07, (MC3)](07_tres_brazos.md) tienen total $\asymp l$ y diferencia $\le K_1\sqrt l$. Se fija $K_0$ después de $K_1$ y de la tolerancia $H_*=KD$ de las listas. Para celdas distintas en una clase módulo ocho se transfieren $\lceil2H_*\rceil+2$ saltos de la segunda vecina a la primera en sentido creciente. Se fijan las puntas, las líneas inferiores, los tiempos centrales sin altura de base y el total en las dos vecinas por terna. Con las listas auxiliares de uniformes el peso incluye el indicador de piso y el mismo normalizador para los repartos. El piso se conserva y el logaritmo del cociente binomial es $\ge-C(H_*K_1/\sqrt l+H_*^2/l)$. Los centros transferidos superan todos al antiguo máximo y las demás celdas de esa clase no cambian. Así se recuperan los índices como los de mayores supremos en su clase, leyendo sólo la suma sustituta de imagen. Esto permite sumar después de integrar los auxiliares de cada selección. Da todos los momentos fijos, también por inversión para la salida y con una sola banda para la entrada posterior a $f$.

Para el ensayo interno, una racha omitida de $\lfloor n_0/4\rfloor$ filas admitiría cortes de duración cero, en contradicción con [08, (2)]. Hay entonces una marca anterior y otra posterior a cada omisión dentro de la banda. Aplicando duración hasta antes y desde después de la fila de llegada se obtiene margen temporal $c_1n_0\lambda$ desde la llegada hasta ambas puntas de su banda. Una celda de entrada o salida fija deja una ventana de llegada de longitud $K\lambda$.

Si la llegada en $t$ salta de $p$ a $q$, los perfiles libres locales entre los cortes de ese testigo cumplen
$$
 A_q(t-)-A_p(t-)\le K,\qquad C_p(t)-C_q(t)\le K+1 .
$$
Se optimiza el prefijo reteniendo la llegada o el sufijo suprimiéndola. Es suficiente el déficit local respecto del libre entre esos cortes, aunque tales sustituciones pierdan visitas. La monotonía de [D, §9, (Par1)–(Par2)](../notas/OSBD_despues_de_3_4.md) permite reiniciar en cero más cerca. El ensayo se define sólo por las llegadas y las condiciones reiniciadas para pares de celdas presentes. El número de filas en (Par1) es $\asymp n_0$, por lo cual el resto exponencial es de potencia arbitraria.

Un salto de longitud al menos tres exige tres gradientes por lado y cuesta $K\lambda\ell^{-3}$ tras Mecke. Esto cubre una sola llegada común. Dos saltos de longitud dos en lecturas disjuntas cuestan $K\lambda^2\ell^{-4}$. Si son cercanos en una banda común, con $t<t'$ y $a=t'-t<c_1n_0\lambda/2$, se reinicia directamente en $t-c_1n_0\lambda/4$ y $t'+c_1n_0\lambda/4$. Ambas puntas caben para ambos testigos. Los pares de gradientes de las dos llegadas son distintos en cada orientación, aun si se solapan en un índice. Tras Mecke doble se aumentan los umbrales en dos. Para $a\le\lambda$ cada nivel usado crece en $a+O(K\sqrt{1+a})$ por su fila y la cota de particiones. Los niveles considerados excluyen el ficticio constante. Se transporta así un tercer gradiente distinto a cada exterior. El fallo se retira antes de multiplicar los precios en intervalos disjuntos.

Los dos exteriores cuestan juntos $K\ell^{-2}\min(1,(1+a)/\lambda)$ y cada tercio extremo interior, por reinicio en la orientación opuesta, $K/(1+a)$, usando uno para $a/3<256\cdot12n_0$. La integral es
$$
 \lambda\int_0^\infty \min(1,(1+a)/\lambda)(1+a)^{-2}\,da
       =1+\log\lambda .
$$
Las opciones de filas son polilogarítmicas. Los fallos del transporte tras Mecke se pagan por par de celdas fijas en la ley ordinaria de las bandas, aumentando el grado antes de integrar. Queda $\Pr(\mathcal B\mid\mathcal E)\le K Z_1 Z_2\ell^{-2}$, sin factor $D$ ni $b_*$. Por momentos de las listas y $|\delta|\le K$ se obtiene la primera cota.

## 4. Imágenes y copia independiente

Para una frontera candidata fija, la banda $V$ de $n_0$ filas posterior a $f$ es exterior a $B$. En todo el rango de la segunda cota
$$
 \frac{u}{n_0\lambda}\gtrsim \ell^{2\gamma/3}/\Lambda^{15}\longrightarrow\infty .
$$
Por duración los dos cruces de $V$ duran entre $n_0\lambda/2$ y $2n_0\lambda$. Si una entrada está en $I=[z,z+n_0\lambda)$, su cruce entero está dentro de $J_I=[z-n_0\lambda,z+4n_0\lambda]$ y el otro enteramente fuera. Los márgenes y la duración de las caras aseguran $J_I\subset[0,T]$.

Para $I$ fija, dado el exterior de $V\times J_I$ se genera una lista infinita de puntos uniformes independientes y se leen los primeros $n$, con $n$ de Poisson independiente de la lista. Los dos cruces obligan a $|P_n-P_*|\le b_*$ para los máximos restringidos de [01, §3]. El segundo es fijo y el primero monótono en $n$ a lista común. Para cada $n$ regular, antes de leer los siguientes $l_*=\lceil n_0^3 b_*\rceil$ puntos se elige un óptimo de $P_n$ con cortes. Cada punto acierta con probabilidad al menos $1/(10n_0)$ y todos los aciertos caben juntos. Chernoff y unión en $|n-\xi|\le C\Lambda\sqrt\xi$, $\xi=5n_0^2\lambda$, dan $P_{n+l_*}>P_n+2b_*$ salvo fallo arbitrario. En cada lista que cumple esas desigualdades simultáneas quedan a lo sumo $l_*$ índices fuente regulares por monotonía. Para $1\le d\le\lfloor D\rfloor$ el cociente de masas de Poisson en $n+d,n$ es al menos $\exp[-C(D\Lambda/\sqrt\xi+D^2/\xi)]$, acotado inferiormente por una constante positiva.

De cada índice fuente se usan las $\lfloor D\rfloor$ imágenes $n+d$. Las inserciones dejan disponibles las cadenas antiguas con sus cortes y aumentan $L$ a lo sumo en $d$. Los testigos originales de omisión pasan de déficit $\le D$ a $\le2D$ y los de separación de $\le b_*$ a $\le2D$. Los ensayos reiniciados de las omisiones conservan exactamente sus umbrales porque no se modificó $B$. Se pide la cobertura de los cortes por las listas **de imagen**. Para cada $I$ se restaura primero la ley ordinaria al sumar por índice imagen, con multiplicidad inversa $\le l_*$. Se pagan en esa ley los fallos de cobertura y luego se suman las celdas $I$. Cada intervalo de la lista de entrada a $V$ intersecta a lo sumo $K$ de ellas, de modo que su cuenta $Z$ tiene momentos polilogarítmicos. Cada índice fuente posible determina $d$ desde un destino dado. Se obtiene el factor $K b_*/D$ delante de la esperanza de [127, §3].

En esa esperanza se renuevan sólo las bandas $B$. Para ambas muestras se tiene $|L_{\rm banda}-v|\le KD$ en todas las duraciones $v\le C n_0\lambda$. Llevar la nueva canónica a la muestra vieja da $\widetilde L\le L+KD$. Llevar los dos testigos viejos a la nueva conserva los tiempos en $f$ y pierde a lo sumo $KD$ de peso. Se requiere duración en las bandas sólo para déficit $2D$ en la vieja y cero en la nueva. Así $T_f(2D)$ implica $\widetilde T_f(KD)$ tras aumentar $K$, salvo fallo en la ley conjunta.

Se truncan $Z,Z_1,Z_2$ en $R=\ell^\theta$ usando momentos de orden suficientemente alto. Se paga $R$ y se retira la restricción de $Z$, que puede leer $B$, antes de condicionar en $\mathcal E$. Al retirar también la regularidad conjunta queda como mayorante, salvo error arbitrario,
$$
 R\,\mathbb E\left[\mathbf1_{\{Z_1,Z_2\le R\}}
 \Pr(\mathcal B\mid\mathcal E)
 \Pr(\widetilde T_f(KD)\mid\mathcal E)\right]
 \le K R^3\ell^{-2}\Pr(\widetilde T_f(KD)).
$$
La última ley es ordinaria. En [119, (1)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) con test seguro se cumple $1\le u\le w_M$ por $h\le M$ y $KD/\sqrt u\le K h^{-1/3}\le\ell^{-\gamma/4}$. El costo es $\le K D/s_h$ más fallo arbitrario. Esto usa los márgenes de proporción fija aun si $h>\ell$. Para $\ell^\gamma\le h<\ell^{1/8}$ alcanzan el margen de potencia anterior y la holgura en $u/(n_0\lambda)$.

Multiplicando por $K b_*/D$, sumando la malla y pagando el tamaño de la diferencia mixta queda $K\ell^{-2+5\theta}B_H/s_h$, absorbible en (1). El ensayo de §3 usó directamente un umbral polilogarítmico. En ningún paso se suma sobre las exigencias ni se condiciona en su elección.
