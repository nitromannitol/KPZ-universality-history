# Revisión independiente de [108] · Cambio de una franja intermedia

**13 de diciembre de 2026. Dictamen favorable.** Revisé [108, §§1–4](108_error_condicional_de_una_franja_intermedia.md), versión de prefijo SHA-256 d302358944ff1d25. Valen (1), la variante con umbral exterior, (2) para todos los cortes óptimos y la estimación del cambio al sustituir la pieza central en relojes independientes. La extensión de radio del §2 conserva los exponentes. No encontré una brecha en el uso de perfiles semicontinuos ni en la independencia de las copias.

La uniformidad de (1) es una cota con la misma constante para cada par determinista de perfiles de prueba. El valor absoluto se toma después de promediar en las filas centrales y luego se promedia en el exterior. La selección de ventanas admite datos de ambos extremos porque se estiman primero las probabilidades de actividad **dado el sufijo** y después se construyen las copias **dado todo el exterior**.

## 1. Dominios, centros y medibilidad

Para los desplazamientos de [108] la duración es $V=j\ell+v-u$. El centro $jg_D(\ell)+b_D(\ell)(v-u)$ es exactamente el de [74, §1](74_cortes_con_dos_leyes.md). Al unir piezas de la misma ley se suman los centros por el apoyo común. En las mezclas se conservan los términos dependientes del corte. La reflexión de los tiempos físicos respecto de $m\ell/2$ y de las etiquetas por $a\mapsto m+1-a$ invierte los desplazamientos a $(-v,-u)$ y preserva duraciones, pesos, puntas cerradas y centros. Intercambia prefijo y sufijo y transporta la información exterior, incluido un umbral medible en ella. Es lícito tomar $n\ge r$.

Los tiempos físicos de una lista admisible están en $[-Rw_m,m\ell+Rw_m]$. Las ampliaciones posteriores también caben en una ventana de grado fijo. En cada estrato de cuentas y orden temporal de las marcas, fuera del nulo de coincidencias, la lista de cadenas es finita. La admisibilidad de cada cadena da desigualdades cerradas en las marcas, puntas y cortes. Se incluye la cadena vacía en el libre y se exige la diagonal para la identidad. El máximo con los perfiles es semicontinuo superior en cada estrato por extracción de maximizadores en compactos, incluso si vale $-\infty$. Es el argumento de [79, §2](79_tasa_con_dos_perfiles.md). También vale restringiendo un corte a un intervalo cerrado. Estos máximos dan la medibilidad de los perfiles por hipógrafos como en [29, §1](29_varias_sustituciones.md), y de las decisiones de actividad y omisión. Las listas de grupos admiten sólo un número finito de valores una vez fijados los tamaños y los dominios.

Las alturas de los perfiles originales son $\le0$. La parte positiva de cada valor compuesto está dominada por las cuentas de la ventana más un polinomio determinista por los centros, usando [57, (2)](57_centro_de_forma.md) para el apoyo. Para la parte negativa de $U_D$ basta el piso final $-\ell^{3\nu+5}$. Así se obtienen los momentos polinómicos uniformes aun con perfiles arbitrariamente negativos fuera de sus máximos. El mismo control vale tras usar un número polinómico de copias y mantener el piso final.

## 2. Radio creciente en [74] y [77]

Fijo $J$ con $\gamma_J>\gamma$ y después $\eta$ como en [108, §2]. Con $\kappa=1/(30J)$, $m_b=\lfloor\ell^{1/(20J)}\rfloor$ y $p_0=10^6J$, [77, (1)](77_cuenta_de_salidas.md) permite
$$
 m_b/3\ge\ell^\kappa,\qquad
 \eta<\kappa/400,\qquad
 300\eta<\min(\kappa/3,1/(10000J)),\qquad
 \gamma_J-300p_0\eta>1/3
$$
para $\ell$ grande. Por tanto [74, (4)] se puede usar con umbral $\ell^{\kappa/4}$. En [77, (2)] se mantiene la ventana de [75, (4)](75_tasa_puntual.md) tras trasladar ambos tiempos por la misma constante.

Escribo $\lambda=\ell$ como en [108]. En el rango completo de [77, §1] se toma $t_0=a\lambda$ y se usan $s_j,w_j$ con $\lambda$ en las mismas cuentas, uniformes por $0.95\ell\le\lambda\le1.05\ell$.

En [74, §3] llamo $a$ a la altura larga y $j$ a la siguiente, con $a\ge j/2$, $j\ge\ell^{\kappa/4}$. Para $|x|\le C\ell^{\eta/8}w_{a+j}$, el cambio relativo de pendiente hacia $t_0=a\ell$ es $O(\ell^{\eta/8}a^{-1/3})=o(1)$. La penalización a $t_0$ es $O(\ell^{\eta/4}s_a)$. Con $t=t_0+w_j z$ y $L=\lceil j(1+|z|)^{3/2}\rceil$ se distinguen dos casos.

* Si $L\ge a/10$, se tiene $s_a\le C s_j(1+|z|)^{1/2}$. El costo hacia $t_0$ cabe en $C\ell^\eta s_a$, y para $t$ sirve [74, (1)] en toda duración admisible.
* Si $L<a/10$, entonces $|t-t_0|\le w_L$ y la pendiente hacia $t$ es comparable a $\ell$. La corrección de interpolación en las últimas $L$ filas es
$$
       (|x|+|t-t_0|)L/a\le C\ell^{\eta/8}w_L
$$
  porque $w_a L/a\le w_L$. Con [74, (4)] los dos errores de duración de la reparación son $O(\ell^{\eta/2}w_L)$. Ambas pendientes finales son comparables, pues $\ell^{\eta/2} L^{-1/3}=o(1)$. Se conserva el prefijo hasta el corte elegido y se usa [74, (2)] en el nuevo final. El prefijo se cancela exactamente en la tangente fijada y el costo es $O(\ell^\eta s_L)$.

Queda [74, (5)] uniformemente en la razón de alturas. El aumento de la composición respecto de $t_0$, dividido por $s_j$, se acota por
$$
       C\ell^{2\eta}\sqrt{1+|z|}+C\ell^\eta-c z^2/(1+|z|).
$$
Es negativo para $|z|\ge\ell^{6\eta}$ y su supremo es $O(\ell^{4\eta})$. Con la prueba inferior en $t_0$ se conservan [74, (7)] y [77, (6)]. Las traslaciones por la salida se hacen en las desigualdades simultáneas sobre la ventana polinómica, válidas incluso para una salida elegida con los procesos.

## 3. Cuenta y separación en el dominio ampliado

Sea $m'$ la altura de [108, §2], con $1\le R'\le\ell^{\eta/8}$. En [77, §3] los niveles $l,h$ satisfacen $2l\le h\le\min(m'/2,\ell^{1/10}l)$. La altura que se revela es $j=h-l\ge l$. Dado que $m'-h\ge m'/2$, la comparación del §2 anterior cubre $|x-y|\le 2R'w_{m'}$. En [77, (7)] se pasa del prefijo a la composición pura en crudo por la viabilidad simultánea. Se conserva la actividad de la celda gruesa que contiene al testigo, pues $s_l/s_h\le2^{-1/3}$ y $2C\ell^{4\eta}s_h$ cabe en $T(s_h-s_l)$ con $T=\ell^{10\eta}$.

Para separar las últimas $j$ filas de la banda pura de altura $m'-l$, la interpolación añade a lo sumo
$$
       2R'w_{m'}\,j/(m'-l)\le C\ell^{\eta/8} w_j .
$$
Junto con [74, (4)] sigue bastando ampliar por $\ell^{2\eta}w_j$. La pendiente del prefijo en todo el rectángulo cambia relativamente en $O(\ell^{2\eta}(m')^{-1/3})=o(1)$ y la de la pieza nueva en $O(\ell^{2\eta}j^{-1/3})=o(1)$. En unidades $w_j$, la salida de una celda gruesa centrada queda en $[-2,2]$ porque $w_h/w_j\le2^{2/3}$ y la entrada en $[-\ell^{4\eta},\ell^{4\eta}]$. El paso de las celdas finas es $(l/j)^{2/3}\in[\ell^{-1/15},1]$. Así se usa [77, (5)] sin cambiar su dominio. Dadas las primeras $m'-h$ filas ya se conoce la actividad gruesa y se ensaya la ley de las siguientes $j$ con los perfiles fijados, sin condicionar en la localización.

La recurrencia de [77, §3] comienza con $N_l\le C\ell^{\eta/8}$ para $l>m'/4$. En a lo sumo $\lceil11\nu\rceil+1$ pasos se paga la potencia $[40(\lceil11\nu\rceil+1)+1/8]\eta<600\nu\eta$. Las excepciones conservan potencia arbitraria por el número polinómico de celdas. Esto verifica el cambio en [77, (4)].

En [78, §3](78_separacion_de_salidas.md), si la longitud del dominio permite el fallo, entonces
$$
     m'/l>2^{-3/2}\ell^{(128-1/8)3\eta/2}\ge\ell^{190\eta}.
$$
Por ello $b'=\lceil l\ell^{90\eta}\rceil$ deja $m'-l-b'\ge m'/2$. La corrección de interpolación anterior con $j=b'$ cabe en la misma ampliación. Como $w_{b'}\asymp\ell^{60\eta}w_l$, las ventanas para las copias tienen longitud $\le\ell^{3\eta}w_{b'}$ y las ampliaciones cuestan $O(\ell^{62\eta}w_l)$ frente a la separación $\ell^{70\eta}w_l/2$. Se mantienen las condiciones de [63, (1)](63_densidad_uniforme.md) y [77, (2)] en estas ventanas. La longitud $2T s_l/s_{b'}\le 2\ell^{-20\eta}$ y la densidad de referencia $\le C\ell^{6\eta}$ dejan, con [29, (4)], el mismo costo
$$
     C\ell^{-14\eta}+C(1+\ell^{6\eta})\ell^{-1/6}
                           \le\ell^{-12\eta}.
$$
Al condicionar en el prefijo restante y en el primer máximo de copia, las otras copias conservan sus leyes dadas las primeras filas. El acierto de los reemplazos se paga por separado. La unión final en [78, §4] cuesta $O(\ell^{2\nu/3+\eta/8})$ y el margen uno de los exponentes allí elegidos la cubre. Así [78, (1)] conserva su uniformidad en $R'$.

## 4. Restricción determinista y actividad de los cortes óptimos

En el acierto de [74, (1)–(2)] con exponente $\eta/100$ se eligen $x_*,y_*$ con $f(x_*)=g_0(y_*)=0$. En una pieza de altura $j\ge m/3$, colocar todo el cambio $y_*-x_*$ cuesta una desviación relativa $O_R(m^{-1/3})$, y la penalización es $O_R(s_m)$. En las demás se usa la duración nominal o la identidad. Esto da $U_D^{\rm raw}\ge-C_R\ell^{\eta/100}s_m>-\ell^{3\nu+5}$. Como ambos perfiles son no positivos, el costo cuadrático de cada pieza de altura $j>0$ de cualquier óptimo es $\le C_R\ell^{\eta/100}s_m$. Con $a=\sqrt{V/(j\ell)}-1$ se tiene $|V-j\ell|\le j\ell(2|a|+a^2)$, que da exactamente la cota de [108, §3]. Así $|u|,|v|\le\ell^{\eta/20}w_m$ incluso con piezas exteriores nulas.

Para $d>n\ge r$ la ventana de los cortes mide $\le 2\cdot 3^{2/3}\ell^{\eta/20} w_d\le\ell^\eta w_d$. Para $n\ge d$ se tiene $m'=n+d\ge m/2$ y el intervalo $I'$ de [108] contiene la ventana y $I_m$. Para todo $x\in I_m$, $v\in I'$ el §2 de este informe se aplica con entrada $x-v$. Todo óptimo global finito debe realizar el máximo de esas dos primeras bandas a $x,v$ fijos. Por tanto $|u-v|\le\ell^{6\eta}w_d$. En ambos casos la duración central es $d\ell(1+O(\ell^{6\eta}d^{-1/3}))$. Por [74, (1)–(2)] para cualquiera de las dos leyes, aun en otra copia, el valor central centrado en esos cortes es de módulo $\le C\ell^{12\eta}s_d$. Al evaluar en cada producto los cortes óptimos del otro se conservan todos los términos exteriores. Con $100\eta<\alpha$ quedan (2) y la estimación de sustitución, incluidos los empates.

Para $n\ge d$, dado el sufijo, el perfil $G$ sobre $I'$ es fijo y semicontinuo superior. Para $r=0$ es la extensión de $g_0$ por $-\infty$. Para $r>0$, la evaluación en $v=y_*$ es viable salvo fallo de potencia arbitraria. La sustitución de $G\equiv-\infty$ por cero se usa sólo al formar las celdas. En el prefijo $n$, las duraciones son comparables para todo $x\in I_m,v\in I'$, y en el acierto se puede calcular $F_n$ con el piso de [77]. Al sumar $f$ y maximizar en $x$, [77, (6)] deja un error $\le C\ell^{4\eta}s_d$ a cada salida fija, simultáneamente en todas ellas. En los puntos con $G(v)$ finito el error se conserva y los demás se excluyen. Comparando en el maximizador global y en el de $F_n+G$ se pagan dos errores, menores que $T s_d$. Así todo $v$ óptimo está en una celda activa común a las dos alternativas.

En la cuenta y la separación, el prefijo conserva su ley dado el sufijo, incluso si $G$ toma valores muy negativos. Las cotas del §3 son uniformes para cada perfil así fijado. Al integrar se obtienen $\mathbb E N_d\le C\ell^{600\nu\eta}$ y el fallo de potencia arbitraria para las longitudes. Los grupos son medibles respecto de $\mathcal F$ y su definición no usa la franja central.

## 5. Copias y umbrales condicionados

Fijemos $\mathcal F$ en que se cumple la cota de longitudes. El número de grupos es determinísticamente polinómico. En $n\ge d$ cada intervalo $I_a$ tiene longitud $\le(\ell^{128\eta}+2\ell^{7\eta})w_d\le\ell^{130\eta}w_d$. Las regiones de [78, (2)] son disjuntas entre grupos en cada fila porque $2(\ell^{7\eta}+\ell^{2\eta})<\ell^{12\eta}$. En $d>n$ basta la única ventana determinista. En todos los cuadrados, $\ell^{130\eta}d^{-1/3}=o(1)$ da duraciones comparables.

En cada fila central se conserva para la copia $a$ el reloj original en su región y se completa por un reloj auxiliar independiente en el complemento, con auxiliares independientes por fila y grupo. Dado el exterior, la independencia en regiones disjuntas da ley producto de las copias completas. En cada copia se calculan juntos libre y visitas, funciones de los mismos relojes. Esto da independencia entre las **parejas** de grupos distintos. La localización y la viabilidad de [78, §2] en original y copias garantizan la igualdad de núcleos en cada cuadrado salvo fallo de potencia arbitraria. El piso cero en crudo de la pieza central es legítimo allí. Las piezas exteriores permanecen crudas. Sólo se omiten grupos con un perfil exterior idénticamente $-\infty$. Para los demás, los dos perfiles tienen máximos reales, aun tras la extensión del segundo por $-\infty$ desde el cerrado $J_a$.

Sea $\Delta$ la diferencia de [108, (1)] con o sin máximo adicional con $b$, y $\widehat\Delta$ la versión con grupos y copias, cero en el fallo exterior de longitudes. Con el piso final aun cuando no haya grupos utilizables, los momentos del §1 y la contracción por $x\mapsto\max(b,x)$ dan
$$
  \mathbb E|\mathbb E[\Delta\mid\mathcal F]|
   \le \mathbb E|\mathbb E[\widehat\Delta\mid\mathcal F]|
                    +\mathbb E|\Delta-\widehat\Delta|,
       \qquad \mathbb E|\Delta-\widehat\Delta|=O_A(\ell^{-A}).
$$
En el último paso se usó Cauchy–Schwarz en la excepción total, pidiendo un exponente suficientemente grande. La localización global se paga sin condicionar en el exterior.

En el telescopado, dados $\mathcal F$ y todas las demás parejas de copias, escribamos $Y_L,Y_V$ para los valores del grupo que se cambia. El umbral $B$ es el máximo del piso final, de $b$ si se usa y de los otros grupos en el paso correspondiente. Es finito y fijo tras el condicionamiento. El incremento es
$$
      (Y_L-B)_+-(Y_V-B)_+ .
$$
Cada parte positiva es integrable porque $B\ge-\ell^{3\nu+5}$, incluso si $b$ carece de momentos. En este cálculo se usan las leyes completas de las copias sin condicionar en el acierto. Tras trasladar al centro de $I_a$ y dividir posiciones por $w_d$, alturas y umbral por $s_d$, se aplica [29, (1)] en un cuadrado de lado $\max(1,|I_a|/w_d)\le\ell^{130\eta}$, extendiendo por $-\infty$ cuando corresponde. El núcleo central con piso es real en el cuadrado. Por [77, (2)] contra la misma referencia para ambas leyes, la esperanza condicional del incremento tiene módulo $\le C s_d\ell^{-\gamma_J+130p_0\eta}$.

Al promediar y sumar se paga sólo el número medio de grupos, a lo sumo $1+C\ell^{600\nu\eta}$. Como $(130p_0+600\nu)\eta<\gamma_J-\gamma$, queda (1) en las unidades de la franja central. Para su constante independiente de $\alpha$ basta hacer esta prueba con una elección fija, por ejemplo $\alpha=1$, y para (2) elegir $\eta$ según el $\alpha$ solicitado. No se requiere una estimación de la esperanza condicional uniforme en cada exterior.
