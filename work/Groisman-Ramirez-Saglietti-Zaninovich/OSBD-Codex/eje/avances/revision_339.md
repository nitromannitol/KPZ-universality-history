# Revisión independiente de [339] · Errores de punta y test exterior

**15 de diciembre de 2026. Dictamen favorable** para [339](339_errores_de_punta_con_un_test_exterior_separado.md), versión 7dfe99c5981b76f8. Verifiqué (1)–(4), incluida la precisión sobre $Q(u)$ en §1, y las potencias de §3. No encontré una brecha pendiente. La raíz, $A,J,f$ y las escalas son deterministas. El soporte es el del test en la ley ordinaria. La estimación es sobre el módulo de la esperanza y los cortes de las cadenas admiten elecciones simultáneas en los relojes.

Cotejé las entradas [249, §§1–3] ddaf3d3136cedcc1, [133, §§2–4] 8ce5392a19b997ad, [136, §§1–3] 5cefd1c4237c5d20, [151, §§1–3] fe22fac5798d5dff, [128, (3)] ee76f4540f1ee741, [152, §§1–4] 6b748df8f1d58faf y [250, §§2–3] bfe9a02ea9cba2c4. Para la geometría usé [07, (MC3)] 8ccef29692a96d46, [08, (2) y (6)] e290b22afb1755c4, [113, §1] 46a233703d175e83 y [119, (3)] 7841aac02710d3de. El precio de comparación es el de [253, §1] b70802f37078dbd2. Los identificadores son prefijos SHA-256.

## 1. Errores de punta

El radio logarítmico $n_0$ de [133] se fija antes de elegir las cadenas y es $o(r)$. El origen de un salto ensayado de longitud $j$ está en $J$ y la inserción de Mecke ocurre entre esa fila y esa fila más $n_0$. Por tanto la marca insertada sigue estrictamente entre $l$ y $g$, incluso para el último origen y el retardo mínimo. Se puede usar [249, (4)] para todo $J$ con la misma $P$.

En el acierto de duración las filas omitidas de $J$ son interiores a saltos positivos. Los intervalos estrictamente interiores a esos saltos son disjuntos. Una discrepancia con el recuento por predecesores sólo puede venir de un salto que entra o sale de $J$. La fila omitida puede estar **fuera** del intervalo. Es necesario cubrir ambos lados de cada punta. Por [133, §4] basta la distancia $n_0+1$.

Fijada cualquiera de esas filas $i$, pongo $a=\lfloor r/30\rfloor$. Se tiene $a\ge\ell^{c_1/2}$ eventualmente y $a/M$ decrece como una potencia por $r\le h\le\ell$ y $M\ge\ell^{1+c}$. La distancia de $i$ a cada exterior leído es al menos $r-n_0-1$, mayor que $9a$ para $\ell$ grande. La banda queda con márgenes de proporción fija en la raíz. La restricción de la canónica entre sus dos cortes en la banda es óptima y hereda los últimos cruces. Un reemplazo mejor, o uno óptimo con un cruce posterior, contradiría la elección de la cadena original. El argumento conserva el mismo lado en cada frontera, aun si una marca recogida fija el extremo de tiempo. Así $O_i$ implica $O_{i,a}(1)$ de [136].

En la versión inicial 8dd3b6cc430481eb convenía precisar el papel del óptimo auxiliar. La versión final exige, si se usa una testigo, una cadena cualquiera de déficit $\le u$ sin otra condición. Entonces $Q(u)=\{Y\ne0\}$ para todo $u\ge0$ porque siempre hay algún óptimo. En [136, (3)] se cumple $1\le K s_a$ y el remuestreo conserva exactamente ese dato exterior. No se requiere que la testigo transportada siga siendo óptima. El presupuesto ampliado deja $\Pr(Q(K's_a))=P$. Esto prueba (2), con el error aditivo de potencia arbitraria aun si $P$ es muy pequeño. La unión sobre los $O(n_0)$ índices se absorbe en la pérdida de potencia.

Sea $L_J$ el libre local entre los cortes de la canónica. Con los dos lados compatibles de cada tiempo, éste es el número de marcas recogidas allí por sustitución. La suma de longitudes de salto por predecesores es $h+O(n_0)$ y el número de saltos difiere de $L_J$ en a lo sumo dos. Al expandir $g_p$ de [133, §2] se obtiene así
$$
 N_J-2ph+p^2(h+L_J)
$$
con costo en el producto con $Y$ de orden $\ell^{-1+\epsilon}P$ más error arbitrario. Los dos errores deterministas en el acierto llevan los factores $-2p+p^2$ y $p^2$. El error aleatorio del conteo se paga con (2). Usando $\mu=1+1/D$, $p^2(1+\lambda+2D)=p$ y $p'=-\mu p^2$, la sustitución de $L_J$ por su aproximación afín da $N_J-ph-p'(V_J-\lambda h)$ con error $Kp^2s_h$. Se tiene
$$
 p^2s_h\lesssim q_h/s_h\le q_h/s_r,\qquad
 \ell^{-1}P=q_hP/h,\qquad \ell^{-5/6}\le 1/s_r.
$$
Esto cubre [151, (3)] tras sumar, y [128, (3)] para la pérdida colectiva, en su rango $h\le\ell$. La inviabilidad completa es excepcional de potencia arbitraria, reservando un intervalo de longitud $\lambda$ para cada fila. Las excepciones se integran con momentos del total de marcas y las escalas polinómicas. Para centrar se usa el cálculo con test uno multiplicado por $|\mathbb E Y|\le P$, suficiente también para el término $P/h$. Se obtiene (1) en las dos versiones.

## 2. Retirar más filas sólo para la selección

Con $p_0=\max J-f+m$ y $M'=M-p_0$, se mantiene $M'\sim M$ con dos márgenes macroscópicos en $f$. En las primeras $f$ filas se conservan los tiempos en $[0,M'\lambda]$. En las filas desde $f+p_0+1$ se usa $[p_0\lambda,M\lambda]$ y se resta $p_0\lambda$. Son recortes deterministas de Poisson independientes. El corredor de $f\lambda$ y su ampliación caben porque $K w_M=o(M\ell)$. El perfil de comparación es
$$
 R(x)=C(x)+F^{\rm ext}(x+p_0\lambda).
$$
Para un corte relevante del libre completo, la duración en las $p_0$ filas es $p_0\lambda+v$ con $|v|\le K w_H$ por [08, (2)], pues $p_0\asymp H$ y $b=o(s_m)$. El premio libre en ellas es $p_0(\lambda+2D)+\mu v+O(Ks_H)$. El resto de Taylor es $O(v^2/(H\ell^{3/2}))=O(Ks_H)$. El incremento en la cara externa aporta $-\mu v+O(Ks_H)$ por [07, (MC3)], invirtiendo los lados al invertir el tiempo. Para el sentido contrario se intercala en un máximo reducido el tramo retirado a duración $p_0\lambda$. Se pueden excluir sus dos puntas, a costo a lo sumo dos, manteniendo las marcas de los exteriores en sus propios lados. De aquí sale [152, (2)] para esta raíz.

En particular se preservan los tres usos de la lista. Los intervalos con corte relevante están seleccionados. Los puntos de división seleccionados están a déficit $\le K s_H$ del máximo reducido por el módulo en celdas de ancho $w_H$, lo que controla su número por [119, (3)]. Finalmente cada selector propio se lee fuera del intervalo del nodo porque $d^2/w_H\le\ell^{-2\eta}$ y se ha usado la mitad central de la celda. El peso de la malla usa el prefijo original y el selector sólo añade las filas desde $\max J+m+1$. No se agrega al test la viabilidad de la raíz ni su regularidad.

## 3. Soporte bajo presupuesto aumentado

Si $\widehat S_N\ne0$, algún nodo seleccionado tiene $W_j\ne0$. Con cargo cero esto implica que la canónica del prefijo omite alguna $i\in A$ por [125, (3)] y la definición de $g$ en [126, §2]. Se completa con el sufijo reducido a déficit $\le K_0s_H$. El radio $a=r_i$ de [339] es al menos $m/30$ para $\ell$ grande y $9a<(f-i)/2$. La banda queda en el prefijo. Por herencia sus cortes dan una canónica privada con esa omisión. En este paso $K_0s_H$ puede exceder $K s_a$, por lo que se necesita la prueba ampliada de [250, §2].

Con $B_a=(H/a)^{1/3}$, [08, (2)] admite este presupuesto pues
$$
 a^{-1/3}\sqrt{\Lambda+K_0 B_a}
 \le K H^{1/6}/\sqrt a\le K'\ell^{-\omega/6}.
$$
Los radios y las alturas de banda siguen creciendo como potencia. Para la testigo vieja y el óptimo nuevo la duración está en $9a\lambda\pm K w_a\sqrt{B_a}$. A cortes iguales, con sus lados, los libres privados difieren en $\le K s_a$ por [113, §1] con centro a la duración efectiva. Al reoptimizar en la banda cambiada se conserva el déficit a escala $K's_H$ y ambos cortes. Si alguno deja de coincidir con una marca sigue siendo un corte válido.

Para $0<\delta<2c_2/3$ el ancho $w_H\ell^\delta$ cabe en $w_{M'}$ eventualmente y el presupuesto dividido por la raíz del ancho es $K'\ell^{-\delta/2}$. Por [119, (3)] hay a lo sumo $\ell^\delta$ celdas de entrada salvo fallo arbitrario. Cada una exige $O(\ell^\delta B_a^2)$ subdivisiones y cada entrada fina, $\le K\sqrt{B_a}$ salidas. La lista se trunca y se lee sólo en la raíz nueva. Después de retirar los aciertos conjuntos, la banda antigua es independiente de esa raíz. Para [08, (6)] se toma por pendiente la diferencia de centros de cada par dividida por $9a$, comparable con $\lambda$ por la cota anterior. El precio $K/\ell$ cubre todos los cortes de ese par. El costo por fila queda $\le K\ell^{-1+2\delta}(H/a)^{5/6}$ más excepción. La suma de $(H/r_i)^{5/6}$ en $i\in A$ es $O(H)$ pues $H^{5/6}\sum_{j=1}^H j^{-5/6}=O(H)$ y $r_i=\lfloor H/20\rfloor$ para distancias mayores. Se toma $2\delta<\alpha$ con margen. Esto prueba (4) sin unir sobre nodos y sin necesitar $T_d\le1$.

## 4. Cierre y exponente

Para (3) se mantienen los márgenes de [152, §1], incluido $D\ell^\eta\le d$ de [136]. En [152, §§3–4] siguen siendo los premios de la raíz completa los que detectan disjunción y activación. El selector está fijo para el cambio de un nodo. Los dos precios de [136, (4)] se conservan, con dos activaciones para las lecturas y sólo una al probar la duración. En este último caso se multiplica $w_Hq_H b/s_m$ por $O(\ell^{-2})$. Para el residuo, el recorte escalar del peso lleva cero a cero. En (1) se tiene $f+m<\min J$, $g-m=\max J+1$, $m\le H/4\le h$ y $m=o(M)$. Así $\sqrt P\le C_\alpha\ell^{\alpha/2}\sqrt{q_H}$ y $P/h\le C_\alpha\ell^\alpha/\ell$. Multiplicar por el tope de la suma seleccionada da exactamente la primera línea de (3) tras repartir las pérdidas.

Con $H\asymp m\asymp\ell^{1/2}$, los exponentes de $s_m,q_H,T_d,L_H,P_H$ son $2/3,-1/2,-2/3+2\theta+\xi,-5/3+2\xi,-5/3$. Omitiendo $\xi$ y las pérdidas, al dividir por $P_H$ obtuve
$$
 -1/12+2\theta,\quad -1/6+2\theta,\quad -1/2+2\theta,\quad -1/6+2\theta,
 \qquad -4\theta,\quad -2/3+2\theta,\quad -1/6 .
$$
Hay margen para $0<\theta<1/24$ con $\eta,\xi$ y pérdidas suficientemente pequeñas. Aquí $\Gamma=1/3$ sirve para evaluar el precio de referencia. La prueba global de [253] emplea $\Gamma<1/3$ y quedan otros costos por controlar.

Como contraste finito en memoria verifiqué el recuento de las puntas en 1142280 pares de lista e intervalo. Usé listas no decrecientes de nueve etiquetas entre 1 y 12, saltos y tramos extremos de longitud a lo sumo tres, y filas inicial y final del intervalo en $4\le i\le7$, $i\le j\le9$. Comprobé las siete potencias también por aritmética racional. Las justificaciones para longitudes arbitrarias son las de §§1–4.
