# Revisión adversarial de [134] · Duración del sufijo y peso de la malla

**13 de diciembre de 2026. Dictamen favorable bajo [133, (1)].** Revisé [134](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md), SHA-256 con prefijo ea0e4100e2c76963. Tomo [133, (1)](133_correlacion_del_conteo_con_duracion_y_relojes_anteriores.md), versión 8ce5392a19b997ad, como entrada pendiente de su propio control. La estimación por fila (2) y la de duración (3) son independientes de esa entrada. La necesitan (1) y el reemplazo (4). No encontré una implicación inválida en esos pasos dentro de los alcances que detallo abajo.

Conviene explicitar en §2 que para aplicar (1) en §3 se mantienen **todas** las hipótesis de la raíz de §1, en particular $M\ge\ell^{1+c}$. La referencia de §2 a [126, §§1 y 4] por sí sola permitiría raíces de altura menor. La frase final se entiende como una limitación del método. No se demuestra la imposibilidad de otra estimación contra tests generales.

## 1. Datos deterministas y alcance de [20]

Uso relojes de Poisson independientes de tasa uno en $[0,M\lambda]$, $\ell^{1+c}\le M\le\ell^P$, $\lambda/\ell$ en un compacto positivo y márgenes $c_0M$. Los intervalos, la frontera y la malla son deterministas. Todas las cotas de esperanza son uniformes para esos parámetros, con exponentes y márgenes fijos. La duración y las omisiones se miden en la canónica inferior con los cruces más tardíos. Uso $D=\sqrt\lambda$ en $\mu,p,p',\kappa_D$ y $s_h=\sqrt\ell\,h^{1/3}$, $w_h=s_h^2$, $q_h=h/\ell$ en las cotas. La sustitución de $\sqrt\lambda$ por $\sqrt\ell$ en las escalas de [04] sólo introduce factores acotados. Denoto por $K$ factores polilogarítmicos que pueden cambiar.

El enunciado de [20, (3)](20_pisos_y_costos.md), versión ebd67293dde34abb, empieza en $m\ge\ell$ y da $q_M/s_m$ salvo pérdidas. Aplicarlo al conjunto $\{i\}$ conservaría $q_M$. Por eso comprobé directamente la prueba de [20, §§1–2] con $u=\lfloor r/2\rfloor$ filas de retardo y radios **temporales** $t,W$. La verificación por fila de [21, §5](21_sumas_con_duracion.md) y el uso en [123, §3](123_transferencia_de_la_diferencia_de_medias_a_la_forma.md) corresponden a retardos grandes.

* Para $i\in J$, $i-1-u\ge l$ y $u\le c_0M/40$. Se tiene $u\ge\ell^{c_1/2}$ para $\ell$ grande. Se usa la inversión de [04, §3](04_costos_y_omision.md) desde $i-1$ hasta $i-1-u$. En el acierto de (F) con regularidad, cambiar el interior del perfil por las cuerdas cuesta $\le B_t=K\sqrt t$ para el perfil y a lo sumo $2B_t$ para la brecha. El margen $4B_t$ excluye los candidatos interiores en el ínfimo de inversión. Con los terminales y expulsados se recuperan por tanto los relojes hasta $i-1-u$ en **todo** el horizonte. Si falla (F), la duplicación y Greene producen en la ley restringida a la omisión dos cadenas de déficit $\le K\sqrt t$ disjuntas en una banda fija de altura comparable con $u$. La pérdida al completar hasta la raíz usa la cancelación de las pendientes en ambas caras junto al máximo privado.
* Elijo $0<\rho<\min(1/10,c_1/10,\epsilon/10)$, $\sqrt{t_{\min}}=\ell^\rho$, $\sqrt{t_{\max}}=s_u\ell^{-\rho}$. Hay espacio entre ambos extremos incluso para $u<\ell$, porque $s_u\ge\sqrt\ell$. Las raíces sucesivas pueden tener cociente $\le\ell^{2\rho}$ con un número acotado de radios según $\rho,P$. Se cumple $t_{\max}\le w_M\ell^{-2\rho}$ y $K\sqrt{t_{\max}}/s_u\le\ell^{-\rho/2}$ para $\ell$ grande. Los tamaños $a=t,t/2$ y del orden de $t/(10\Lambda^{C_2})$ usados en los retornos exceden $\ell^\rho$ y están por debajo de $w_u$ con margen de potencia. La falta de espacio físico alrededor de la última caída privada se descarta por [08, (2)](08_geometria_minima.md) en las $M-1$ filas.
* El corredor del máximo privado cambia de centro respecto de las caras en $O(\lambda)$, absorbible en $K w_M$. Ambos perfiles tienen alturas proporcionales a $M$. [07, (MC3)](07_tres_brazos.md) cubre los incrementos tanto del perfil como del piso aun a longitudes $<\ell$. Con el módulo del reloj privado da [04, (T)], incluida $I(t)\le K\min(\sqrt t,D)$ al maximizar $-v/D+K(1+\sqrt v)$ para $0\le v\le t$. Así [03, §3, (8) y «Pisos y tiempos»](03_puente_todas_las_escalas.md) cubre todos los radios. El tercer total sigue libre.
* En la medida restringida por $\mathbf1_{O_i}$ se marca la caída del perfil derecho en el último máximo privado. Se fijan los datos $\mathcal D_t$ de [04, §3], en particular los dos estados $I(t)$ y sólo las marcas exteriores de la fila omitida. Para $W\ge t$, $\mathcal D_W\subseteq\mathcal D_t$ por propagación de los estados. Se elige el mayor radio con (F) y separación de pisos. El test se extiende en cada fibra desde las realizaciones regulares donde su valor es común. La masa irregular se paga en la ley original. La regularidad de las trayectorias interiores queda fuera del condicionamiento que da los dos puentes de [03]. La independencia condicional de las mitades y [04, (V)] dan los umbrales $R$ pasado y $R-1$ futuro, luego el centro $\sum_{R\ge1}q_R^\mu q_{R-1}^\mu=\kappa_D$ de [03, (7)].

## 2. Costo tras seleccionar el radio

Pongo $\pi_i=\Pr(O_i)\le K/\ell$ por [01, §5](01_dos_omisiones.md). La cota se usa para una fila con márgenes de proporción fija en la raíz de $M$ filas. La prueba por inserción del mismo apartado permite truncar el costo a un polilogaritmo. Quedan las siguientes verificaciones para retardos inferiores a $\ell$.

1. En [04, (R1)] y [20, (5)] el desplazamiento en las vecinas de la celda de longitud $a/4$ usa sólo el módulo de las caras grandes. La última caída y la omisión se conservan. En una visita futura se mueve el perfil derecho y se toma la última marca lejana de la fila privada. En el pasado se mueve el izquierdo y se toma la primera lejana. También se admiten los cruces privados exteriores sin visita. El valor de la mejor rival alejada queda fijo y el máximo en la celda varía con pendiente uno. La multiplicidad para tolerancia $v$ es $O(1+v)$ y hay $\gtrsim\sqrt a/K$ imágenes de masas comparables. En el ensayo con brecha, en el propio corte privado se aumenta la primera línea a lo sumo en $\sqrt a\le\sqrt W$, conservando el piso. Se puede aplicar [20, (4)] con el umbral ampliado.
2. Para $W<\ell$, [04, (P)] basta en (4) de [20] porque $(\sqrt W/s_M)^4\le M^{-4/3}\le\ell^{-1}$. Para $W\ge\ell$ se emplea [20, §1]. Las últimas filas cambiadas son de cantidad polilogarítmica y $h_0\le K(1+\sqrt W/D)=o(M)$. El ensayo condicional de omisión de [01, §§2 y 5] y la brecha en la copia sólo usan los márgenes de la madre. La ampliación por la copia cuesta $K(D+\sqrt{D\sqrt W})\le K'\sqrt W$. En particular (4) y (5) de [20] se mantienen con el factor $\ell^{-1}$ en este rango.
3. En [04, (R2)] la banda del tercio central y en (R3) una subbanda a distancias entre $u/300$ y $u/200$ del lado de un ancla ausente tienen altura de potencia, aun redondeadas. Para tolerancias $b_W=K\sqrt W$, $v+1\le K\sqrt t$ sus cocientes por la escala de la subbanda pierden una potencia. Aplican [08, (2), §3 y (4)]. La separación de las dos cadenas implica separación de alguna respecto de la canónica por al menos la mitad del umbral. Cuando falta un ancla basta cobrar la omisión en la cara conservada. Con las dos anclas próximas, la primera marca canónica superior a $i$ da el corte privado y se ve en el vecindario de radio $u/100$. La sustitución entre las anclas atestigua el retorno y la canónica lo completa. Este test entero queda del lado de $i$ al pagar la disjunción en el tercio central. Así se usa (R1) para su media. Se conservan los precios de (R2) y (R3) con $\pi_i$.

Para el radio elegido $t$ con sucesor $W$, el término $K/\sqrt t$ de [03, (8)] se multiplica por la masa del fallo de (F) a $W$ o por la de la brecha pequeña en la caída, tras quitar las excepciones. Sus precios son respectivamente $\le K\pi_i\sqrt{W/t}/s_u$ y $\le C_\alpha K\ell^\alpha\sqrt{W/t}/(\ell s_M)$. Para el término $K/(1+j)$, $j=J(t)$ de [03], se toma un nivel diádico $v\le1+j<2v$ hasta $\sqrt t$. Hay retorno a distancia $t/2$ con tolerancia $O(v)$ por [04, §5], salvo ausencia de marcas en la segunda mitad, de costo $\le e^{-t/2}$ antes de restringir a la omisión. Dividiendo por $v$ en (R3) de [04] y (5) de [20] resultan, por nivel,
$$
 K\frac{\pi_i}{s_u}(1+\sqrt{W/t}),\qquad
 C_\alpha K\ell^\alpha\frac{\sqrt{W/t}}{\ell s_M}.
$$
Por encima de $\sqrt t$ sirve la primera cuenta. Los prefijos largos y el cambio de cola al prolongar al horizonte físico exigen retornos con tolerancia polilogarítmica y distancia $\gtrsim t/\Lambda^{C_2}$. Se pagan con las mismas dos cotas aumentando $K$, después de reponer los pisos. En el máximo se usan $\pi_i$ y (R1), a costo $K\pi_i/\sqrt{t_{\max}}$. Sin radio admisible se usan (R2) o [20, (4)] al mínimo, a costo $\le C_\alpha K\ell^{\alpha+\rho}/(\ell s_u)$.

Como $s_u\asymp s_r\le s_M$, escogiendo también $\alpha<\epsilon/4$ se obtiene (2) de [134]. Esta cuenta evita tanto extrapolar el rango agregado de [04, (CI)] como aplicar los radios locales de [20, §3] por debajo de su mínimo.

## 3. Paso de (2) a (1)

En [128, (3)](128_cortes_y_costos_interiores_uniformes_en_la_altura_madre.md) rige $1\le H\le\ell^{3/2}$ con la separación $H\le M\ell^{-c_2}$ y los márgenes de §1. La restricción inferior de [128, (1)] no pasa a (3). La convención de pérdida cero en inviabilidad es compatible con usar $c_i$ de [02, §1](02_induccion_cajas.md) en (2). Pedir una marca de cada fila en su propio intervalo sucesivo de longitud $\lambda$ da fallo $\le M e^{-\lambda}$ y el total de marcas tiene momentos polinómicos.

Escribiendo $X=V_J-\lambda H$ se tiene exactamente
$$
 D_J-\kappa_D pH-\kappa_D p'X
 =D_J-\sum_{i\in J}c_i+
   \sum_{i\in J}(c_i-\kappa_D\mathbf1_{O_i})
       +\kappa_D(N_J-pH-p'X).
$$
Se ensaya con el mismo $Y$ de los relojes hasta $l$. El primer término admite primera media de módulo. La suma intermedia cuesta $C_\epsilon\ell^\epsilon q_H/s_r$ en módulo de la esperanza con el test, y $1/s_r\le r^{-2/3}$ por $r\le\ell^{3/2}$. Para el último se usa exactamente [133, (1)] y la acotación de $\kappa_D$ de [03, (7)]. El signo es el de $p'=-1/(D(1+D)^3)=-p^2\mu$. No se deriva $\kappa_D$. Esto prueba (1) bajo la entrada indicada.

## 4. La duración como funcional y los encuentros

Tomo los datos de [126, §§1, 2 y 4](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md), versión dcc64de5b6b66256, con las exigencias previas vacías. Para el control (3) uso la geometría de [119, §1](119_anticoncentracion_con_testigo_de_un_solo_lado.md) y el alcance de la malla de [125, §§1–3](125_desplazamientos_en_una_malla_y_momentos_del_peso.md), versión 6071775aa29ce05a. La frontera $f$ y las $m$ filas posteriores son interiores. Las alturas de las dos caras son proporcionales a $M$. En el corredor prefijado, [07, (MC3)] da [125, (1)] porque $d\ge\ell^\eta$, $d^2\le w_m\ell^{-2\eta}$ y $\mu\to1$. Se elige $Q$ determinista común para todos los nodos.

Escribo $J=[a,b']$ en filas. En un perfil escalonado $Y_0$ se determina el último corte $z$ que maximiza $Y_0+F$, con un mismo lado en ambas funciones. En la cara posterior desde ese corte, sean $t_i$ las salidas de la canónica, $t_f=z$, $t_M=T$. La lectura es
$$
 \Theta(Y_0)=
     [t_{b'}-t_{a-1}-\lambda |J|]_{L_H},\qquad L_H=K_0 w_H.
$$
Se usan los tiempos físicos al restar. Las dos copias laterales de un instante ordenan las decisiones de corte. Se calculan los máximos en la lista ordenada de saltos del argumento y de las marcas de la derecha, con sus extremos y ambos lados. Los tramos constantes admiten su extremo final en el lado correspondiente. Esto da selectores medibles con los datos independientes de la derecha y el argumento, incluso cuando éste proviene de borrados y adiciones de [125]. Los instantes introducidos por adición evitan casi seguramente las marcas originales. Las coincidencias entre instantes del perfil original y de la derecha también son nulas. En los datos de cuentas inválidas se puede extender por cero.

Para comprobar la herencia, a cortes ordenados en una lista común el peso del sufijo es suma de diferencias de contadores en cortes consecutivos. El mínimo y el máximo coordenados de dos vectores admisibles con las mismas puntas conservan la suma de los dos pesos. En particular existe un máximo coordenado de los óptimos, que realiza el último cruce en todas las fronteras a la vez. Esto se aplica primero a la caja original para $Y_0=C$, y después a la cara posterior con $z$ fijo. Toda prolongación óptima desde $z$ se puede concatenar con un prefijo óptimo hasta $z$. Por tanto $\Theta(C)$ es la versión truncada de la duración centrada de [133].

Si los dos sufijos seleccionados comparten una marca de tiempo $v$ en la fila $k\in[f+1,f+m]$, se mantiene todo hasta esa marca inclusive. El problema restante empieza justo después de $v$ **en la misma fila $k$**, permitiendo más marcas de $k$. Ambas colas lo optimizan por sustitución y ambas realizan la elección de últimos cruces, pues reemplazar por la cola máxima coordenada preservaría la optimalidad con cada entrada fija. Tienen entonces iguales todos los $t_i$ para $i\ge k$. Como $a-1\ge f+m$, se conservan ambos extremos de la duración, también si $k=a-1$ o se saltan filas completas.

## 5. Ensayo de un único nodo

Para $k_0=f-m$ se tiene $A\subset[1,k_0]$. Designo el centro $a_1$ del grupo de [126] por $a_A$ y el desplazamiento del nodo $j$ por $\gamma_j$. Cada $\gamma_j=[C(x_j)-C_A(x_j)-a_A]_b$ es función del déficit a tope $B$ por $0\le a_A\le B-b$. Vale aun en inviabilidad. Así es un dato admitido en [125, §1] por [124, (3)](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md). Se usa el vector con ese único $\gamma_j$ y los demás ceros, manteniendo fijos $Q,B,b,d$ y la malla. En [125, (3)] el indicador de nodo bueno y las cantidades binomiales sólo usan la realización original. El peso $W_j$ coincide exactamente con el de la aplicación con todos los desplazamientos activos.

Aplico [125, (4)] a $\Theta/L_H$, acotado por $1\le b$. Entonces $\Psi_{j-1}=\Theta(C)/L_H$. En [125, (1)] el cambio auxiliar en $\Psi_j$ añade o quita a lo sumo $b$ saltos por mitad y sólo modifica $I_j$. El desvío en altura se mantiene entre $0$ y $-\gamma_j$ en ambas mitades, incluidos los límites laterales. Para cualquier perfil resultante $\widetilde C$ y su corte ganador $\widetilde z$,
$$
 C(\widetilde z)+F(\widetilde z)
   \ge \sup(\widetilde C+F)-b\ge L-2b.
$$
Llamo relevante a un corte con $C+F\ge L-20b$. Sin corte relevante en $I_j$ los dos conjuntos de ganadores coinciden fuera de $I_j$ y ambos carecen de ganadores dentro. La lectura coincide. Si cambia, la falta de marca común demostrada en §4 permite certificar $\mathcal E$ de [126, §2] en la raíz. Se anteponen prefijos **originales** de valores $C(z),C(\widetilde z)$ a los dos sufijos libres. Los déficits resultantes son $0$ y a lo sumo $2b$. Por ello el argumento también sirve cuando $\widetilde C$ sólo es un perfil auxiliar.

Esta implicación rige para casi toda elección auxiliar en la regularidad de la fuente. Al tomar la media auxiliar y usar $0\le\mathbf1_{\mathcal B_j}\psi(a_j)\le1$ se obtiene, con $R_j$ el suceso de corte relevante en $I_j$,
$$
 \left|\mathbb E[W_j\Theta(C)]\right|
 \le 2L_H\Pr(\mathcal E\cap R_j)+O_A(\ell^{-A}).
$$
La fórmula de cambio se empleó antes de imponer las condiciones geométricas. El error incluye el fallo de regularidad de la fuente, con el umbral de fallo elegido para absorber $L_H$ y el número polinómico de nodos.

Con $l=d^2$ y presupuesto $20b$ en [119, (3)] se tiene $1\le l\le w_M$, $20b/\sqrt l\le\ell^{-\eta/2}$ para $\ell$ grande. Se prolonga la partición a todo el horizonte. Cada $I_j$ consta de dos celdas y la multiplicidad por celda sigue acotada incluyendo las puntas. Por momentos de orden arbitrario, $\sum_j\mathbf1_{R_j}\le\ell^{\epsilon'}$ salvo fallo arbitrario, ajustando la pérdida. En [119, (2)] con test seguro y la banda posterior, $20b/s_m\le20\ell^{-2\eta}$ y $\Pr(\mathcal E)\le K b/s_m$. La suma de las probabilidades conjuntas cuesta entonces $\le K\ell^{\epsilon'} b/s_m$ salvo errores arbitrarios. No se usó independencia entre los sucesos ni estimación condicional de los pesos.

Finalmente $|J|\ge H/4$ crece como potencia y [08, (2)] con déficit cero da $\big|V_J-\lambda\,|J|\big|\le K_0w_H$ salvo fallo arbitrario. Para retirar el recorte basta $0\le V_J\le T$ y $|S_N|\le K N b/d$ de [125, (4)]. Resulta (3).

## 6. Signo y precio del reemplazo

Pongo $h=|J|$, $X=V_J-\lambda h$, $R=D_J-\kappa_D p h-\kappa_D p'X$. Con $a_0=e_0=0$ se anulan $g_0,h_0$ de [126, §2]. En la regularidad de esa nota,
$$
 \delta_*=2(\Phi(C)-\Phi(C-g_1)),\qquad
 2\Phi(C)=D_J-e_1.
$$
El signo coincide con $D_A+D_J-D_{A\cup J}$ de [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md). Después del telescopado y la sustitución de $\Psi_{j-1}$ por $\Psi_0$ en [126, §3], el producto a estimar es $2\mathbb E[S_N\Phi(C)]$. Salvo error arbitrario vale
$$
 \mathbb E[S_NR]+\kappa_D p'\mathbb E[S_N X]
            +(\kappa_D p h-e_1)\mathbb E S_N .
$$
Los factores constantes son deterministas de tamaño polinómico y [125, (4)] permite descartar el último sumando tras sumar $N$ errores. Los fallos en la identidad para $\Phi(C)$ se pagan por momentos del total de marcas y el tope polinómico de los pesos.

En el sumando de duración aplico (3) **sin truncar** $S_N$. El precio es $\le C_\epsilon\ell^\epsilon q_H H^{-1/3}b/s_m$ por $|\kappa_D p'|\le C\ell^{-2}$ y $\ell^{-2}w_H=q_H H^{-1/3}$. Para el residuo uso $T_*=\ell^{\epsilon'}\sqrt N\,b/d$ y el test $[S_N]_{T_*}/T_*$. Si no hubiera nodos la suma sería cero. El test sólo lee las primeras $f$ filas. [125, (6)] y los momentos polinómicos permiten retirar el exceso, sin multiplicar el test por un evento que mire la cara derecha. En (1) se toma $l=f$, $r=\lfloor m/2\rfloor$, con $r\asymp m$, $r\le h$, $l+r\le\min J$ y $r\le c_0M/20$ para $\ell$ grande por $m\le H/4\le M\ell^{-c_2}/4$. Se puede reducir el exponente inferior de $r$. Por $\sqrt N\le K s_M/d$ y $q_h\le q_H$ el precio es
$$
 C_\epsilon\ell^\epsilon
     (b s_M/d^2)q_H(m^{-2/3}+\ell^{-5/6})
$$
escogiendo las pérdidas internas suficientemente pequeñas. Los dos precios dan (4). En [130, §6, (9)](130_dos_cadenas_disjuntas_con_una_salida_comun.md) la mejora afecta al error de nodos malos y el producto final es el mismo. Las condiciones de [126, (1)] implican $d\ge\ell^\eta$ y los demás márgenes de [130, §1] se conservan.

En conclusión, se sustituye el término en la **cota final de la interacción con signo** para los dos intervalos y las exigencias previas vacías. Esto no implica una cota término a término sobre $\mathcal D$ de [126]. Tampoco autoriza a absorber $\ell^{-5/6}$ en $m^{-2/3}$ uniformemente por encima de $\ell^{5/4}$ hasta orden $\ell^{3/2}$, a omitir la corrección de duración para tests generales o a seleccionar los intervalos con los relojes.
