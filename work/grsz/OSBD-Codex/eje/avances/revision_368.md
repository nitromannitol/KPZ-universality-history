# Revisión adversarial independiente de [368] · Dos grupos izquierdos y una sola selección

**15 de diciembre de 2026 UTC. Dictamen favorable como implicación desde [367, (1)–(2)].** Revisé [368, §§1–4](368_dos_grupos_izquierdos_en_una_malla_comun.md), SHA-256 `6df5a29fb6ca161ed7bb9e13bc420c97a2a67638e6801d38dd14e2a2f3998d5c`. Se sostienen (1) y los dos controles de (2), con los cuantificadores indicados. No encontré una objeción que requiera modificar la prueba. El ahorro de amplitud se justifica para la suma simple. La estimación retiene el error cuadrático de los pesos, el costo de los órdenes superiores y el término de duración.

## 1. Versiones e hipótesis

Los identificadores abreviados son prefijos SHA-256. Tomé [367, (1)–(2)](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) `56116961474f6135` como entrada. Su [revisión separada favorable](revision_367.md) `3bd5bef1e240516e` corresponde al mismo texto. (1) cubre la unión sobre los nodos seleccionados de las particiones prefijadas y (2) cubre todos los nodos en el corredor, con fallo de potencia arbitraria.

* [114, §1](114_segundo_termino_de_la_forma_y_centrados.md) `6b4723de1a1b8ab8`, [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [126, §§1–4](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256` y [138, §1](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20` fijan centro, signo, recuperación de cargos y control en ambas caras.
* [119, (2)–(3)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`, [130, (1) y §6](130_dos_cadenas_disjuntas_con_una_salida_comun.md) `89ff194cf1a01285`, [136, §§1 y 3–4](136_precio_de_dos_omisiones_en_la_malla.md) `5cefd1c4237c5d20` y [134, §2](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) `ea0e4100e2c76963` dan los precios de detección, la cuenta de intervalos y la lectura de duración.
* [124, (3), (6) y §5](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`, [125, §§1–3](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [152, §§1–3](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf` y [156, §§2–6](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231` fijan las fibras, el cambio binomial, la selección y la expansión.
* [250, §3](250_probabilidad_de_activar_los_nodos_seleccionados.md) `bfe9a02ea9cba2c4`, [339, §2](339_errores_de_punta_con_un_test_exterior_separado.md) `7dfe99c5981b76f8`, [337, §1](337_contar_brechas_pequenas_en_tiempos_separados.md) `adc9cc1f1bbfd91c`, [338, §§1–5](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782` y [346, (6)](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da` dan las condiciones de soporte y el alcance del ahorro en la suma simple.
* [151, §1](151_costos_con_relojes_en_ambos_exteriores.md) `fe22fac5798d5dff`, [155, (1)](155_centrar_el_residuo_con_dos_exteriores.md) `ebb068e2923cd977`, [336, §§1–5](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`, [348, (1) y §5](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) `3ff07266e9b43b22`, [349, (1)–(3)](349_el_indicador_binario_y_la_duracion_del_prefijo.md) `1dc9de85547a5066` y [350, §§1 y 3](350_tres_correcciones_hasta_orden_227_sobre_102.md) `8d4c35545cb0d157` dan los márgenes de los tests, el precio recíproco de duración y la referencia para el balance.

La ley es la ordinaria de $M=\lceil\ell^{120}\rceil$ filas independientes de Poisson a tasa uno y tiempo $M\lambda$, con $\lambda/\ell$ en un compacto de $(0,\infty)$. Se toma un grado de ventana mayor que 121. Los intervalos $A,A^-,J$, la frontera $f$, los radios, los pasos y las particiones son deterministas. Se usan últimos cruces con los dos lados de las marcas y costo cero conjunto en inviabilidad. El signo se obtiene directamente al restar
$$
 \delta(A,J)-\delta(A^-,J)
  =D_A-D_{A^-}+D_{A^-\cup J}-D_{A\cup J}
  =\delta(A\setminus A^-,J\mid A^-).
$$
La barra de [117] indica visitas exigidas. La esperanza se calcula sin condicionar la ley en esas visitas.

En el rango de [367] se tiene
$$
 H\le\ell^{23/20}<\ell^{3/2},\qquad
 m\le H/4<\ell^{6/5},\qquad
 m^3/H\ge\ell^{9/5-23/20}=\ell^{13/20}.
$$
Los tres intervalos tienen longitudes entre $H/4$ y $H$ y márgenes macroscópicos. Las dos distancias hasta sus extremos más lejanos en cada problema están acotadas por $C H$ y son al menos $H/4$. Estas propiedades dan [152] y la versión recíproca de [336], incluida la separación de las visitas de las $m$ filas de cada lado. El margen inferior en $d,e$ implica el de [136] con $D=\sqrt\lambda$ al disminuir $\eta$. Además $b\le C\ell^{\xi+3/40}$, $s_H\le\ell^{53/60}$, y por tanto $T_d\le C\ell^{\xi-1/24-2\eta}<1$ para $\ell$ grande. No se necesita hacer depender $\xi$ de la pérdida de (1).

## 2. Cargos, fibras y regla auxiliar

Para $H>\ell$, $v_2(\lambda)=\kappa/\lambda-b_P/\lambda^{3/2}$ es positivo para $\ell$ grande y está acotado por $C/\ell$. Al redondear con la longitud de $A^-$, la modificación respecto del redondeo con $|A|$ es a lo sumo $1+C R/\ell=O(1)$. Ambos cargos, el común y el de $J$, están en $[0,B-b]$ eligiendo grande la constante de $B$. En [138, (1)] se usa una pérdida estrictamente menor que $\xi$. El cambio de pendiente de cada cara en cortes de déficit $\le20B$ cuesta $\le K q_H M^{-1/3}$ en el centro y se absorbe junto con el redondeo y esa modificación. Se verifican [126, (2)] y la cota inferior de la cara derecha tras $f+m$. Al invertir el cálculo se necesita también el costo de $A$ o $A^-$ en la cara hasta $f-m$, cubierto de la misma forma. Incluso si la última exigencia está en $f-m$, [138, (1)] acepta ese intervalo. Para $H\le\ell$ sirven los cargos nulos de [136]. Los conjuntos vacíos tienen desplazamiento cero.

Escribo $D^\pm(z)=C(z)-C^\pm(z)$ con valor $+\infty$ en inviabilidad. Puesto que $a\le B-b$,
$$
  g^\pm(z)=[\min(B,D^\pm(z))-a]_b,\qquad
  g^\circ(z)=[g^+(z)-g^-(z)]_{b_0}.
$$
Son funciones enteras de los dos déficits truncados sobre el mismo prefijo de entrada $f-m$. En particular $g^\circ$ tiene módulo $\le b_0$ incluso en los fallos. Al variar la primera línea en un tubo bueno de [125], en cada nivel de paso temporal $a_*^2$ de [338] se tiene $a_*\ge d$ y la brecha en el intervalo supera $3\cdot1000 Q a_*>B+2$. [124, (3)] conserva los dos déficits truncados en **todos** los cortes, también en el exterior del tubo. Su (6) da constancia en cada intervalo donde $C-B_f>B$. Las dos propiedades pasan a $g^\circ$. Se pueden alinear las listas de tiempos y añadir cortes sin marca. La regla no usa la lista auxiliar de tiempos, la selección ni el acierto de [367, (2)].

Cuando $B\le2b_0$ basta la hipótesis ordinaria de [338]. Si $B>2b_0$, se usa su variante con el tope de déficit $B\le d\ell^{-\eta}$ y amplitud $b_0$. El precio de amplitud y el tope de déficit desempeñan funciones distintas. Se prolonga la regla interior al corredor ampliado, también para los vecinos requeridos al duplicar el paso. Los ceros auxiliares en las puntas de [125] no se prolongan como si fueran la regla interior. El peso en cada nodo interior sólo usa su propio desplazamiento. En los momentos de [338, §4] se conserva también el indicador de malla doble definido sin el control interior de la cuerda. Su coincidencia en regularidad con la bondad completa sólo se usa al comparar sumas.

## 3. Particiones comunes, cuenta y soporte

Al retirar $p_0=\max J-f+m$ filas para calcular la lista queda una raíz de $M-p_0$ filas de la misma pendiente, con $H/4\le p_0\le (C+1)H$. El perfil reducido se evalúa como $C(x)+F^{\rm ext}(x+p_0\lambda)$. En [152, §2] los cortes relevantes tienen duración $p_0\lambda+O(Kw_H)$ en esas filas y los incrementos lineales en la duración se cancelan con la cara restante. Aquí $b=o(s_m)$ y $p_0\asymp H$ también para $H>\ell$. El error es $O(Ks_H)$, válido en el corredor de ambas caras. Por tanto la lista retiene los intervalos con corte relevante. El argumento de [119, (3)] en la raíz reducida usa ancho $w_H\ell^\omega\le w_{M-p_0}$ y umbral $Ks_H$, con $\omega>0$ arbitrariamente pequeño. Da a lo sumo $\ell^\alpha$ celdas seleccionadas para cada $\alpha>0$, salvo fallo arbitrario, cubriendo todas las particiones a orden fijo. En la raíz original se usa [119, (3)] a ancho $d^2$ con $20b/d$ pequeño como potencia.

En el orden $r\le n$ hay $r+1$ particiones y $2d^2<w_H/(r+1)$ para $\ell$ grande. Cada intervalo cerrado de nodo contiene puntos de división de a lo sumo una partición, de modo que queda una común a los $r$ índices. Para la partición $a$, si $I_v$ indica admisibilidad de la tupla entera en la partición $v$, la asignación a la primera admisible equivale a
$$
 I_a\prod_{v<a}(1-I_v)
   =\sum_{V\subseteq\{v:v<a\}}(-1)^{|V|}I_a\prod_{v\in V}I_v .
$$
Después de expandir, las restricciones adicionales son deterministas por índice. Los selectores aleatorios de ese sumando sólo usan la partición $a$. Cada punto de división que interviene en cualquiera de ellos es exterior al intervalo del nodo cuya fibra se modifica. El resto de la información de la lista está en los relojes desde $\max J+m+1$. Quedan fijos simultáneamente todos esos indicadores al desintegrar la fibra de cualquiera de los índices admitidos. Los otros pesos a distancia al menos dos permanecen invariantes por [125, §3].

Así se conserva [156, (4)]. Para insertar el selector se aplica el cambio en un índice con factor $1-e_i^a$ a la lectura original o a las dos bases del incremento de otro nodo anterior. En la regularidad, la falta de selección descarta los cortes relevantes en el intervalo y el cambio allí no afecta a la lectura. En la última línea de [156, (4)] sólo se filtra $S_r(k+3:)$, lo que mantiene la distancia dos al peso $W_{k+1}$. No se exige conservar los filtros bajo una modificación simultánea de todos los nodos.

Para la suma simple, si $C^-(x_j)=C^+(x_j)$ entonces $W_j(g^+)=W_j(g^-)$ exactamente por el cargo, tope, malla e indicador comunes. La desigualdad contraria sólo puede tener el signo $C^->C^+$ por inclusión de exigencias. De [367, (1)] y el tope uno de probabilidad resulta
$$
 \Pr(U\ne0)\le C_\alpha\ell^\alpha P_R .
$$
Es una cota para el peso original. Las igualdades con ambos costos infinitos también cancelan. No se suma una probabilidad por nodo. Para cada orden mayor, una suma seleccionada no nula exige al menos un peso no nulo. Cuando $H\le\ell$, los cargos nulos permiten [348, §5] con [339, §2] por $m^3/H\ge\ell^{13/20}$, incluso en el reducido ampliado. Sale $C_\alpha\ell^\alpha q_H$. Para $H>\ell$ basta uno. Es el factor $Q_H$ de los órdenes mayores.

## 4. Amplitud de la diferencia de pesos

Por [367, (2)] en regularidad,
$$
 0\le g^+(x_j)-g^-(x_j)\le C^-(x_j)-C^+(x_j)\le\ell^\xi\le b_0 .
$$
En los nodos originales $g^\circ$ realiza por tanto la diferencia exacta de desplazamientos. En [338, (3)] el factor de la parte lineal es el mismo en los tres pesos. El error de la resta es $O(K b^2/d^2)$ por nodo. Es necesario mantener un resto. Por ejemplo en el reparto binomial de total $2v$ y centro $v$, con las evaluaciones de $\psi$ iguales a uno y nodo bueno, la fórmula da
$$
 W_j(2)-2W_j(1)=\frac{2(v-1)}{(v+1)(v+2)} .
$$
Para $v>1$ esto impide identificar sin error la diferencia de los pesos de desplazamientos dos y uno con el peso de uno.

Cada celda contiene a lo sumo $2+w_H/d^2$ nodos y $w_H/d^2\ge1$. Al sumar el resto se paga $O_\alpha(\ell^\alpha b^2 w_H/d^4)=O_\alpha(\ell^\alpha T_d^2)$, tomando pérdidas menores en las celdas. Cada partición del filtro quita en la celda los entornos de un número acotado de divisiones. Quedan $O_n(1)$ intervalos consecutivos, incluso al cortar por otro intervalo. Aplicamos [346, (6)] para $g^\circ$ simultáneamente a todos los segmentos antes de usar la selección. Con $T_0=b_0s_H/d^2=(b_0/b)T_d$ su precio es $C_\alpha\ell^\alpha T_0(d/s_m+T_0)$. Como $T_0\le T_d$ se obtiene (2). Para órdenes mayores se mantiene [156, (2)] con los módulos anteriores y con su cota de cuadrados. No se eleva a potencia $r$ el ahorro de la suma simple.

## 5. Resta, recorte y duración

Denoto por $S_j^\pm$ las sumas originales y por $\delta^\pm$ las interacciones con $A$ y $A^-$. Para cada una se itera [156, (5)–(6)]. Con $R_r$ de esa nota el término principal de $R_r$ es $\mathbb E[S_{r+1}\Psi_0]-R_{r+1}$. Por tanto
$$
  \mathbb E\delta^\pm
    =2\sum_{j=1}^n(-1)^{j-1}\mathbb E[S_j^\pm\Psi_0]
       +O_{\alpha,n}\!\left(\ell^\alpha L_H
                 \big((d/s_m)^4+b/d+T_d^n\big)\right).
$$
El cotejo inicial y cada error por nodo malo usan [136, (4)] para $H\le\ell$ y [130, §6] para $H>\ell$. En el primer rango se conserva la intersección $Z_1(20b)\cap\mathcal E\cap Z_R$ de [136] para los errores por nodo malo y se cambia $Z_1$ por $Z_0$ en los otros cambios. Esto mantiene los dos factores $q_H$ al estimar la lectura de costo. En el segundo rango se conserva la testigo del nodo malo al pagar la disjunción derecha. La probabilidad del suceso que cubre los errores por nodo malo cuesta a pérdidas arbitrarias $(b/s_m) Q_H^2(d/s_m)^4$. Los cambios cuestan $O(b)$ con $\ell^\alpha$ intervalos relevantes. En la suma de vecinos se paga el módulo $K b/d$ del peso adyacente y el precio de detección sin fallo de nodo. Los demás pesos aportan $O_\alpha(\ell^\alpha T_d^r)$ en ambas cuentas. Con $T_d\le1$ y $n$ fijo, el último resto $R_n$ da $L_H T_d^n$. Estas estimaciones se hacen por separado y no piden soporte por las últimas $R$ filas.

La lectura inicial es común, con $2\Psi_0=D_J-e_1$ en regularidad. Las medias de los productos de orden positivo son de potencia arbitraria por [156, (3)–(4)] con lectura constante, tanto en la suma original como en cada sumando seleccionado. Al retirar las constantes se puede usar la descomposición
$$
 D_J-\mathbb E D_J
  = Z_J+\kappa_{\sqrt\lambda}p'(\lambda)(V_J-\mathbb E V_J)
$$
con $Z_J$ la lectura de [348, (1)]. El coeficiente de orden uno es $+1$ para el producto con $D_J$ en ambos problemas, pues se cancela el factor dos. Para sustituir por los selectores en el producto con $Z_J$ se aplica [156, (4)] por linealidad a $\Psi_0$, a la duración truncada $\Theta(C)$ y a constantes, pagando las excepciones por momentos. Se resta con las mismas particiones y signos deterministas, lo que produce exactamente los $U$ de §3.

Sea $A_*=C_\alpha\ell^\alpha(T_0d/s_m+T_d^2)>0$ el tope determinista de (2). El test $Y=[U]_{A_*}/A_*$ conserva el soporte de $U$, tiene módulo a lo sumo uno y se lee hasta $l=f$ y desde $g=\max J+m+1$ inclusive. Se tiene $l+m\le\min J$ y $g-m=\max J+1$. Se satisfacen las condiciones de [348, §1] con $|J|\asymp H$ y retardo $m\ge\ell^{3/5}$. El recorte se hace directamente en $U$. No se intersecta con la regularidad ni se centra el test, operaciones que podrían introducir relojes interiores o perder el soporte. El precio de volver de $A_*Y$ a $U$ en el producto con $Z_J$ es de potencia arbitraria por Cauchy–Schwarz, los topes polinómicos de los pesos y los momentos polinómicos de las marcas y las duraciones. La cota de (2) es simultánea en los intervalos de índices. Para conservar esta medibilidad al usar [348] bastan los intervalos deterministas de la expansión.

Por [348, (1)] el precio de ese producto es, salvo pérdidas arbitrarias,
$$
 q_H(T_0d/s_m+T_d^2)(P_R H^{-2/3}+1/s_H).
$$
En efecto $q_{|J|}|J|^{-2/3}\le q_H H^{-2/3}$ y $q_{|J|}/s_{|J|}\le q_H/s_H$. Para $T_d^2$ basta $P_R\le Q_H$. En los órdenes $j\ge2$ el mismo recorte por separado con tope $C_\alpha\ell^\alpha T_d^j$ y soporte de §3 cuesta a lo sumo $q_H T_d^2(Q_H H^{-2/3}+1/s_H)$ a pérdidas arbitrarias. El término con $1/s_H$ no recibe la ganancia de soporte.

En la duración se vuelve a la canónica original de [134, §2]. La diferencia entre centrar por la media y por $\lambda|J|$ se anula a error arbitrario, al igual que el recorte de la duración. Se tiene
$$
 |\kappa_{\sqrt\lambda}p'(\lambda)|\,w_H
 \le C \ell^{-2} w_H=C q_H H^{-1/3},
 \qquad p'(\lambda)=-\frac{1}{\sqrt\lambda(1+\sqrt\lambda)^3}.
$$
En primer orden se usa [349, (1)] en cada $S_1^\pm$ **antes** de seleccionar. Esto admite sus propias listas para las dos caras de [336]. Allí la perturbación de la derecha es un indicador de módulo uno, se conserva el último corte original, que es primero al reflejar, y el precio en [336, (5)] baja de $b^2$ a $b$ por [349, §3]. Al cambiar el cargo común no cambia la cota de la perturbación ni la detección tras recuperar el costo en $f-m$. En la esperanza del producto de [349, §3], el pago $D(g^\pm)=D_{A^\pm}-a$ en regularidad se reemplaza por $D_{A^\pm}-\mathbb E D_{A^\pm}$ con error arbitrario gracias a la media despreciable de la suma del indicador, con $A^+=A$. El test sobre $A^\pm$ usa los exteriores permitidos por [155, (1)]. Así resulta el corchete completo de $\mathcal W$ multiplicado por $q_H H^{-1/3}$. En orden $j\ge2$, [156, (7)] da $T_d^{j-1}Q_H b/s_H$ al dividir por $w_H$, de modo que basta $W_H T_d$. Se reproduce [350, (4)] y se cierra (1).

**Control adicional y límites.** Comprobé en memoria la identidad [156, (6)] con 112 elecciones de longitud y orden sobre pesos enteros de signos alternos, la asignación por inclusión y exclusión en 6571 tuplas separadas de hasta seis índices y la fórmula binomial anterior para $2\le v\le400$. Las justificaciones uniformes son las de §§2–5. Para $n$ fijo hay un número acotado en función de $n$ de particiones y filtros y un número polinómico de nodos y tuplas. Se fijan pérdidas auxiliares menores antes de sumar y potencias de fallo mayores que los grados de los momentos y uniones. La conclusión controla el módulo de la media para los datos deterministas indicados. No extiende el precio a una elección de los grupos con los relojes, a $\mathbb E|\delta^+-\delta^-|$ ni a órdenes $n$ crecientes.
