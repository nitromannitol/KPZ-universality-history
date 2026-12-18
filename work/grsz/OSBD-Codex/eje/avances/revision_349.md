# Revisión independiente de [349] · La duración al cambiar la cara derecha

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [349, §§1–3](349_el_indicador_binario_y_la_duracion_del_prefijo.md), SHA-256 1dc9de85547a50669438b5ddaadaf0e1bf27112305b6d23d3977f06a8671b631. Considero demostradas (1)–(3), la reducción de $b^2$ a $b$ en [336, (5)] y el ejemplo con potencia $-7/6$ para la duración normalizada. No encontré una objeción que requiera modificar la prueba. La estimación es para el módulo de la esperanza en la ley ordinaria, uniforme en los parámetros deterministas de [336, §1].

## 1. Dependencias y márgenes

Usé [336, §§1–6](336_invertir_la_duracion_por_la_otra_cara_del_corte.md), versión 3ece84130f911ad8. La nueva prueba aprovecha sus dos lecturas de la diferencia mixta, la invariancia de $h$ y el argumento de las listas. La ganancia en [336, (5)] exige volver a estimar la prueba de esa desigualdad. El nuevo control de la duración sustituye el uso de su (6).

Cotejé además las siguientes versiones, con prefijos SHA-256.

* [124, §§1, 3 y 5](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) 1ad62b6c014b26ef, [125, §§1–3](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) 6071775aa29ce05a, [126, §§1–4](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) dcc64de5b6b66256, [136, §1](136_precio_de_dos_omisiones_en_la_malla.md) 5cefd1c4237c5d20 y [138, §1](138_margenes_mas_alla_de_tres_medios.md) b12ddea5a2ca3d20 para los topes, las fibras y las variaciones.
* [08, (2)](08_geometria_minima.md) e290b22afb1755c4, [119, (2)–(3)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) 7841aac02710d3de y [130, (1) y §6](130_dos_cadenas_disjuntas_con_una_salida_comun.md) 89ff194cf1a01285 para la regularidad de duraciones, la disjunción y los fallos de los nodos.
* [134, §2](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) ea0e4100e2c76963, [152, §§1–4](152_seleccionar_nodos_con_los_dos_exteriores.md) 6b748df8f1d58faf y [156, §§2–5](156_cambios_sucesivos_en_una_malla.md) f3a558366d172231 para las lecturas, la selección y la suma por distancias.
* [151, §1](151_costos_con_relojes_en_ambos_exteriores.md) fe22fac5798d5dff, [155, (1)](155_centrar_el_residuo_con_dos_exteriores.md) ebb068e2923cd977 y [03, (7), (13)](03_puente_todas_las_escalas.md) b8acf0e67e56bfe0 para el test exterior y su coeficiente.

La raíz es determinista, con $\ell^{1+c}\le M\le\ell^P$ y $\lambda/\ell$ en un compacto de $(0,\infty)$. Se conservan los márgenes de [152] en ambos sentidos, en particular $\ell^{c_1}\le m\le H/4$, $m\le\ell^{6/5}$ y $H\le\min(\ell^{2-\zeta},M\ell^{-c_2})$. Pongo $a_-=\min A$, $a_+=\max A$, $p=f+1-a_-$ y $k=f-a_+$. Entonces $p=k+|A|\asymp H$ y $k\ge m$. Todas las franjas de las últimas $l\le p$ filas anteriores a la frontera $f$ están entre fronteras con márgenes proporcionales a $M$. La misma condición se cumple para la franja de las primeras $m$ filas posteriores. Por los topes de [336],
$$
  1\le b\le B,\qquad
  b/\min(d,e)\le\ell^{-\eta},\qquad
  \max(d,e)/s_m\le\ell^{-\eta}.
$$
Los usos de [119] y [130] admiten una reducción del exponente fijo para absorber constantes. En particular $2/e\le2\ell^{-\eta}$ y $1\le e^2\le w_M$. Los cargos y la cota inferior en la frontera adicional de la cara de $A$ son los de [336], con [126, §4], [138, §1] o cargo nulo en el caso de [136, §1].

## 2. El corte de la malla derecha y la herencia del prefijo

Fijo $u\in[0,1]$ y $T=M\lambda$. La reflexión de un corte de tiempo $t$ es el de tiempo $T-t$ con el lado opuesto. El perfil a modificar en [125] es el reflejo de $F$. El último máximo de $C+Y$ en la orientación original es el **primer** máximo de la suma transportada. Para cada candidato $z$ se usa el prefijo en las filas originales $1,\ldots,f$ con horizonte $z$ y sus últimos cruces. En $Y=F$ el último corte en $f$ de la canónica completa es el último maximizador de $C+F$, porque todo maximizador se puede realizar por concatenación. Fijado ese corte, mejorar el valor del prefijo o demorar uno de sus cruces óptimos permitiría la misma mejora en la raíz. Así la lectura recupera la duración de la canónica original. El argumento incluye los extremos de mesetas por la convención de ambos lados, también si el máximo se realiza justo antes de una marca. Para un $Y$ auxiliar, basta la lectura del perfil y de los relojes reales de las primeras $f$ filas. Es medible por los cortes y huecos de listas finitas.

Para verificar la herencia ante una marca común, escribo $x_i$ para el corte tras la fila $i$ de un prefijo canónico. Si cobra la marca de fila $r$ y tiempo $\tau$, entonces
$$
                 x_{r-1}\le \tau^-<\tau^+\le x_r .
$$
La parte hasta el vértice $(r,\tau^-)$ maximiza el problema de las primeras $r$ filas con extremo $\tau^-$. Un competidor se puede concatenar con la arista de la marca y el resto del prefijo. El mismo argumento se aplica a cualquier cruce estrictamente anterior a la fila $r$ que se pudiera retrasar sin perder valor. Para extremos fijos los últimos cruces se alcanzan juntos, pues el máximo y el mínimo coordenados de dos particiones conservan la suma de sus cuentas y preservan el orden. Por tanto el vector hasta $x_{r-1}$ es el último del problema común, aunque los dos prefijos completos terminen en tiempos distintos. La marca se cobra exactamente una vez tras el corte en $\tau^-$. Las filas con duración nula se permiten.

Para $r=a_++1$ se fija ya $x_{a_+}$ además de $x_{a_--1}$. Una marca común en cualquier fila $r>a_+$ del prefijo da así la misma duración, incluso en ese caso adyacente. Para $a_-\le r\le a_+$ sólo se utiliza la coincidencia en $x_{r-1}$ y en la entrada $x_{a_--1}$. La salida de $A$ puede cambiar en este segundo caso.

## 3. Un cambio de reparto y el precio de (2)

Sea $U(Y)$ la lectura del prefijo centrada por $\lambda|A|$ y truncada a $K_0w_H$. Para la cara derecha, [336, §2] obtiene la lista de $h$ a partir de los cortes admisibles en $f+m$ y de las filas posteriores. El déficit de [124, §5] truncado a uno, con cargo cero en una sola entrada e infinito en las demás, reconoce la admisibilidad de cada corte físico. Se conservan a la vez esas respuestas y las filas originales estrictamente posteriores a $f+m$ en la fibra buena del nodo. Se escoge el último admisible en tiempo original. Esto justifica la invariancia requerida, aun si la frontera de entrada de $J$ es $f+m$. Los datos de $h$ y sus pesos siguen leyendo sólo la derecha. No se necesita reconstruir $h$ en un perfil auxiliar.

Denoto por $\sigma_j$ el selector derecho de [152] y por $\beta_j=\mathbf1_{\mathcal B_j}\psi(a_j)$ el factor de [125]. La partición que decide $\sigma_j$ sólo consulta la primera línea en puntos exteriores al intervalo del nodo, además de datos del prefijo independiente. Basta fijar el selector propio del nodo al desintegrar la fibra. Con los demás desplazamientos cero y el perfil modificado $Y_j$ devuelto a la orientación original, [125, (4)] aplicado a $U/(K_0w_H)$ da
$$
 \mathbb E[\sigma_j W_j(h_j)U(F)]
 =\mathbb E\!\left[\sigma_j\beta_j
       \{U(F)-\mathbb E_{\rm aux} U(Y_j)\}\right]+O_P(\ell^{-P}).
$$
Se puede recuperar la escala $K_0w_H$ y sumar en $j$ pidiendo antes una potencia de excepción mayor. La selección sigue evaluada en la realización inicial. El peso $W_j$ sólo necesita su propio desplazamiento. El resto de los relojes necesarios para $U$ es independiente de la cara derecha en la ley de partida y puede fijarse en la desintegración.

Para toda elección auxiliar regular $\|Y_j-F\|_\infty\le1$, y ambos perfiles coinciden fuera del intervalo físico reflejado $I_j$. Si $z,z'$ son los cortes elegidos con $F,Y_j$, respectivamente, entonces
$$
 C(z')+F(z')\ge C(z')+Y_j(z')-1
               \ge C(z)+Y_j(z)-1\ge L-2 .
$$
Si cambia la lectura hay algún corte de este presupuesto en $I_j$. En efecto, si no lo hay, ambos elegidos están fuera y los últimos máximos allí coinciden. Completar cada prefijo por un sufijo libre de los relojes originales da dos cadenas a déficit $\le2$ en la misma raíz. La ley del sufijo modificado queda fuera del ensayo de disjunción.

En las últimas $p$ filas del prefijo, sea $r$ la mayor fila con marca común, si existe. Para que cambie la lectura es necesario $k<t=f+1-r\le p$. Hay un único $l=m2^j$ con $l<t\le2l$. La disjunción en las últimas $l$ filas es exacta, pues $r=f+1-t\le f-l$. La desigualdad estricta en el extremo izquierdo cubre $t=2^j m$ sin cobrar la fila compartida. Escribo $x_i^{(a)}$ para los cortes de la cadena $a=1,2$. Por [08, (2)] simultánea en las subfranjas de la raíz,
$$
 x_f^{(a)}-x_{r-1}^{(a)}=t\lambda+O(Kw_l),\qquad
 x_f^{(a)}-x_{a_+}^{(a)}=k\lambda+O(Kw_l).
$$
Ambas alturas están entre $m$ y $2l$ y el presupuesto dos es admisible hasta la escala menor. La resta da
$$
 x_{a_+}^{(a)}-x_{r-1}^{(a)}
          =(t-k)\lambda+O(Kw_l).
$$
Coinciden $x_{r-1}^{(a)}$ y $x_{a_--1}^{(a)}$ entre ambas cadenas. Se deduce una diferencia de duración $\le K'w_l$ sin estimar por [08] una subfranja de sólo $t-k$ filas. El truncamiento es 1-Lipschitz. Sin marca común en las $p$ filas se usa el tope $2K_0w_H$.

Sea $E_l$ el evento de dos cadenas de déficit $\le2$ disjuntas en las últimas $l$ filas hasta $f$ y $N$ el número de intervalos $I_j$ que tocan un corte de déficit $\le2$. Las detecciones anteriores dan en la regularidad
$$
 \sum_j\sigma_j\beta_j\,
       \mathbb E_{\rm aux}|U(F)-U(Y_j)|
 \le N\left(K\sum_{l=m,2m,\ldots\le p}w_l\mathbf1_{E_l}
                     +2K_0w_H\mathbf1_{E_p}\right).
$$
Son eventos en los relojes originales, simultáneos para todas las elecciones auxiliares. Por [119, (3)] con ancho $e^2$, $N\le C_\alpha\ell^\alpha$ salvo excepción arbitraria, dado que cada celda de la partición toca sólo un número acotado de intervalos de nodo. Se retira el fallo por los topes polinómicos. Para cada $l$ determinista, también $p$, [119, (2)] con test seguro da $\Pr(E_l)\le K/s_l+O_P(\ell^{-P})$. No se necesita independencia de $N$ y $E_l$. Como $w_l/s_l=s_l$ y $s_p\asymp s_H$,
$$
 \sum_{l=m,2m,\ldots\le p}w_l/s_l+w_H/s_p
        \le C s_H=Cw_H/s_H .
$$
Esto prueba la cota para $U(F)$. El recorte se retira en la realización inicial por [08, (2)] a altura $|A|\asymp H$, con $K_0$ suficientemente grande y tope $T$ para la duración. El cambio de centrado se justifica por la media despreciable de $\widehat S_h$ de [336, §4]. Se obtiene (2) para cada $u$ determinista con constantes uniformes.

## 4. El test exterior y el costo de la variación

En la regularidad de [126, (2)], $D(g)=D_A-a$ con $a$ el cargo determinista. Para la identidad basta que el máximo del problema real y el del desplazamiento truncado usen cortes con $C+F\ge L-20B$, pues en éstos $C-g=C_A+a$. El primero tiene pérdida a lo sumo $a+b\le B$ probando en un óptimo libre y el segundo requiere déficit libre a lo sumo $2b$. Las excepciones se integran con el convenio de inviabilidad de [152] y los momentos polinómicos del número de marcas. Por la media de $\widehat S_h$ se resta $\mathbb E D_A-a$.

La lista derecha seleccionada retira las filas desde $a_-$ hasta $f$, ambas incluidas. $\widehat S_h$ sólo necesita relojes hasta $a_--1$ y desde $f+1$, también al usar el selector. Éstos son dos exteriores permitidos por [151, §1]. Al tomar $|A|$ como altura en [155, (1)] subsisten todos los márgenes, reduciendo si hace falta el exponente fijo de la cota inferior. Con $R_A=D_A-\mathbb E D_A-\kappa_{\sqrt\lambda}p'(\lambda)(V_A-\mathbb E V_A)$, se trunca $\widehat S_h$ al tope $C_\alpha\ell^\alpha T'_e$ y se divide por ese tope para probar $R_A$. Por [336, (4)] el truncamiento sólo cuesta una excepción de potencia arbitraria. Se obtiene
$$
 |\mathbb E[\widehat S_h R_A]|
 \le C_\epsilon\ell^\epsilon T'_e q_H(H^{-2/3}+1/s_H).
$$
Para la parte lineal se mantiene el peso original y se aplica directamente (2). En efecto $p'(\lambda)=-1/(\sqrt\lambda(1+\sqrt\lambda)^3)$ y $\kappa_{\sqrt\lambda}=O(1)$, de modo que
$$
 \ell^{-2} w_H/s_H
   =q_H H^{-1/3}/s_H.
$$
Así resulta (3) con la normalización indicada y sin multiplicar nuevamente el término de duración por $T'_e$.

Para la mejora de [336, (5)] distingo los dos usos del tope de la lectura.

* Al variar $C$, el otro desplazamiento es $h\in\{0,1\}$, por lo cual $0\le\Phi_h(Y)\le1$ para todo argumento utilizado. Las diferencias se acotan por uno.
* Al variar $F$, el otro desplazamiento es $g$, con $|g|\le b$. Cada vector parcial o completo en [125] tiene todas sus coordenadas en $\{0,1\}$. En cada intervalo el borrado o agregado monotónico mantiene el desplazamiento entre los de sus dos extremos. Por tanto cada perfil auxiliar $Y$ está a distancia $\le1$ de $F$, al igual que $F-h$. Tanto $\max(C+Y)$ como $\max(C+Y-g)$ son 1-Lipschitz en $Y$ para la norma uniforme. Luego $|\Phi_g(Y)-\Phi_g(F)|\le2$ y dos lecturas cualesquiera de esa familia difieren a lo sumo en cuatro. Esto incluye las medias auxiliares y el cotejo final. Para [125, (4)] se conserva el tope absoluto $b$ del funcional o se divide por él y se recupera el factor al final. El peso sigue usando un desplazamiento de módulo uno.

Se mantienen los sucesos necesarios de [336, §§3–4]. Un cambio de lectura implica disjunción en la banda opuesta a presupuesto $20b$. Para $\Phi_h$ se comparan los dos valores del indicador y se usa la herencia del sufijo. Para $\Phi_g$ se aplica la detección reflejada de [126, §2], que recupera el cargo de $A$ reoptimizando antes de la banda a partir de la cota inferior en $f-m$. Este paso permite conservar $20b$ en la detección aun con $B$ mayor. El precio es $K b/s_m$ por [119, (2)]. El cotejo final erróneo o el descarte de un cambio no nulo en nodo malo exige además una testigo en intervalo malo. Por [130, (1) y §6] ese último ensayo cuesta $K(d_0/s_m)^4$ y [119, (2)] conserva la testigo al cobrar la disjunción en la otra cara. Aquí $d_0=d$ o $e$, respectivamente. No se multiplican probabilidades por independencia.

Con la cota de [119, (3)] a presupuesto $20b$ y ancho $d_0^2$, la variación total de lecturas se acota por $4C_\rho\ell^\rho$ en el acierto, y sólo puede contribuir en el suceso de disjunción. En la suma por partes de [152, §3], las colas seleccionadas se acotan por dos veces el máximo parcial de [336, (4)], de costo $C_\rho\ell^\rho T_0$ con $T_0=T_d,T_e'$ respectivamente. Así el precio de sustituir las lecturas intermedias por la inicial es $\le C_\epsilon\ell^\epsilon T_0 b/s_m$. El cotejo y los cambios descartados cuestan $\le C_\epsilon\ell^\epsilon (b/s_m)(d_0/s_m)^4$. Las magnitudes fuera de la regularidad conservan topes polinómicos. Esto verifica la mejora de [336, (5)] en ambos sentidos.

## 5. Combinación y ejemplo

Las dos diferencias tienen el mismo signo. Con $L_a=\max(C+F-a)$ son $L-L_g-L_h+L_{g+h}$. Se comparan por ello las esperanzas de $\widehat S_gD(h)$ y $\widehat S_hD(g)$ sumando los dos errores de §4. Por [336, (3)] y $0\le D(h),h(z_*)\le1$ se sustituye $D(h)$ por $h(z_*)$ al precio $C_\epsilon\ell^\epsilon T_d b/s_m$. El peso izquierdo $\widehat S_g$ es independiente de la elección de $u$ en el sentido de que su definición no la utiliza. Las estimaciones para cada $u$ tienen las mismas constantes, y basta integrar en $u$ por Fubini. La identidad
$$
 \int_0^1 h(z_*)\,du
       =\frac12+\frac{\Theta(C)}{2K_0w_H}
$$
y la media despreciable de $\widehat S_g$ dan la cota para la duración truncada. Como en [336, §5], en el producto con $\Theta(C)$ se pasa de $\widehat S_g$ a $S_1$ en esperanza. Se aplica [125, (4)] a un solo nodo con el complemento del selector. En el acierto, la falta de selección excluye todo corte relevante en su intervalo, luego el último máximo y la lectura del sufijo permanecen iguales. Se absorben $2K_0$ y las pérdidas previas en $\ell^\epsilon$. Queda (1).

En el ejemplo, $M\asymp\ell^{19/10}$, $H\asymp\ell$, $m\asymp\ell^{4/5}$ y $d=e=\ell^{2/3}$. Se pueden tomar $\eta<1/10$ y $\xi>0$ suficientemente pequeño en los topes de [152], tanto por debajo como por encima de $H=\ell$. Los dos pasos dominan $\sqrt\lambda\,\ell^\eta$. Se tiene
$$
 q_H\asymp1,\quad s_H\asymp\ell^{5/6},\quad
 s_m\asymp\ell^{23/30},\quad
 d/s_m=e/s_m\asymp\ell^{-1/10},\quad
 T'_e\asymp\ell^{-1/2},\quad T_d=bT'_e .
$$
La potencia de la parte de cuartas potencias es $-23/30-2/5=-7/6$ sin contar $b$. La de $(b/s_m)(T_d+T'_e)$ es $-19/15$ sin los factores de $b$. La parte del test exterior da $-1/2-2/3=-7/6$ y $-1/2-5/6=-4/3$. La duración restante da $-1/3-5/6=-7/6$. Eligiendo $\xi$ y las pérdidas de la prueba suficientemente pequeñas según $\epsilon$, el ejemplo proporciona $O_\epsilon(\ell^{-7/6+\epsilon})$ para $|\mathbb E[S_1\Theta(C)]|/w_H$. No se deduce aquí una estimación análoga para la esperanza del módulo o para la interacción completa.

## 6. Contraste de palabras cortas

Como prueba auxiliar de índices y empates recorrí en memoria las $7^5=16807$ palabras de cinco posiciones con símbolo vacío o una de seis filas, $f=4$. Usé tiempos de corte $(i+1)(i+2)$ para $0\le i\le5$. Calculé por programación dinámica el libre de cada prefijo en cada corte usando el mayor predecesor óptimo, el libre de sufijos y las marcas cobradas. Entre los 352947 pares de horizontes ordenados, con igualdad permitida, las 250962 incidencias de marca común preservaron los cortes estrictamente anteriores a su fila. Para $A$ igual a $[1,3]$, $[2,3]$, $[2,2]$ o $[3,3]$, hubo 153305 casos de duración distinta con marca común en las últimas $p$ filas. En todos se verificaron $k<t\le p$, la disjunción al radio diádico con $m=1$ y la identidad de resta de §3.

En esas palabras hubo 9661 empates en la elección del corte de la raíz. Ensayé restar una unidad al perfil derecho en cada intervalo de índices de corte. Hubo 71359 cambios del último máximo, incluidos 12281 con una marca común en la fila cuatro. En estos últimos se conservó siempre el corte tras la fila tres. Se comprobó también la inversión al primer máximo reflejado y la detección de un corte relevante. Este contraste prueba casos finitos de la geometría con perturbaciones acotadas. Las afirmaciones de medida y de escala se justifican en §§2–5.
