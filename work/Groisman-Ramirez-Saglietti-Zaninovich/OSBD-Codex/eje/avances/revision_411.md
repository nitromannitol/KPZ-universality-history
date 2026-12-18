# Revisión adversarial de [411] · Soporte de las sumas parciales

**15 de diciembre de 2026. Dictamen favorable.** Verifiqué (2)–(4) y su uso en las dos contribuciones con $U_d$ en (1). No encuentro una laguna pendiente en [411](411_soporte_de_las_sumas_parciales_al_elevar_el_sufijo.md) `b22e285a9d5760638ae3c5d1a7c1358d4b76f9351e105155989fe45cde7efecc`.

El control es del módulo de la media en la ley ordinaria con caja, grupos, frontera y mallas deterministas. Los cortes de las cadenas y los nodos seleccionados se eligen con los relojes. El argumento conjuga la rareza $q_H$ de una omisión con el precio $b/s_m$ de la disjunción. La prueba de la intersección permite cortes distintos.

**Versiones de los insumos.** Prefijos SHA-256 de las notas locales.

- [07](07_tres_brazos.md) `8ccef29692a96d46`, [08](08_geometria_minima.md) `e290b22afb1755c4`, [100](100_listas_de_cortes_y_casi_empates.md) `da5bd5be6fc2d9a9`, [113](113_colas_de_charlier_por_el_semigrupo.md) `46a233703d175e83`, [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`, [408](408_omision_y_nodo_malo_con_testigos_distintas.md) `1f62bd42e40e41ca`.
- [125](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [134](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) `ea0e4100e2c76963`, [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [250](250_probabilidad_de_activar_los_nodos_seleccionados.md) `bfe9a02ea9cba2c4`, [339](339_errores_de_punta_con_un_test_exterior_separado.md) `7dfe99c5981b76f8`.
- [336](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`, [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`, [346](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da`, [349](349_el_indicador_binario_y_la_duracion_del_prefijo.md) `1dc9de85547a5066`, [391](391_precio_de_la_duracion_en_las_dos_sumas_parciales.md) `00309d75ff44922f`, [404](404_una_omision_en_la_cara_opuesta_a_la_malla_de_duracion.md) `a776d5c2203386fe`.

## 1. Márgenes y regreso a la raíz original

Por [404, §1], [391, §1] y [336, §1] se conservan los márgenes de [152, §1]. En particular $M\in[\ell^{1+c},\ell^P]$, $\lambda\asymp\ell$, $\ell^{c_1}\le m\le H/4$, $H\le\min(\ell,M\ell^{-c_2})$, con los grupos interiores a distancia proporcional a $M$ de las puntas. Se tiene $m\ge\ell^{6\eta}$ por las dos desigualdades para $d$. El número $p'$ de filas retiradas puede ser $p$ o $p+m$, donde $p=\max J-f$. En ambas opciones $H/4\le p'\le(C_0+1)H$, $M-p'\sim M$ y las caras de la raíz reducida son macroscópicas.

Sea $R(x)=C(x)+F^{\rm ext}(x+p'\lambda)$ en $[0,(M-p')\lambda]$, ahora con filas exteriores posteriores a $f+p'$. La operación recorta dominios deterministas en filas independientes y conserva la ley de Poisson de la raíz reducida. Los datos de prefijo hasta $x$ son los físicos originales. Todo el corredor y sus celdas están dentro del dominio por $K w_M=o(M\lambda)$. La pendiente de $C$ se cancela con la de $F^{\rm ext}$ en el módulo de [07, (MC3)], así que $R$ oscila a lo sumo $K s_H$ en cada celda de ancho $w_H$. El máximo global $\bar L$ de la raíz reducida se halla en el corredor auxiliar en la regularidad. Para **cada** partición hay por tanto un extremo de celda de valor $\ge\bar L-Ks_H$. El extremo izquierdo de una celda seleccionada en esa partición y luego cada nodo asignado a ella tienen valor $\ge\bar L-K_1s_H$. Ésta es la dirección de [152, §2, propiedad 2] que se necesita, independiente de que el nodo contenga un corte relevante en la raíz completa.

Pongo $a=\lambda+2\sqrt\lambda$, $\mu=1+\lambda^{-1/2}$. Para un óptimo completo con corte $t$ en $f$, las filas retiradas duran $p'\lambda+v$, $|v|\le K w_H$ por [08, (2)]. Esta duración es comparable a $p'\ell$. El centro del libre en ellas es la función cóncava $u+2\sqrt{p'u}$ con tangente $p'a+\mu v$ en $u=p'\lambda+v$. La cota superior a error $K s_H$ por [113, §1] es simultánea por redondeo y unión polinómica. Para $v$ de cualquiera de los signos,
$$
 F^{\rm ext}(t+p'\lambda+v)-F^{\rm ext}(t+p'\lambda)
       =-\mu v+O(K's_H).
$$
Se aplica [07, (MC3)] desde la punta final, pues ambos tiempos quedan en el corredor ampliado y $K w_H=o(w_{M-f-p'})$. Así $L\le R(t)+p'a+K''s_H\le\bar L+p'a+K''s_H$. Al revés, por el nodo seleccionado $x_j$ la inserción a duración exacta permite peso $\ge R(x_j)+p'a-K'''s_H$. Se puede excluir en la franja insertada toda marca de las dos puntas, a costo $\le2$. Ambos argumentos admiten tiempos elegidos y los dos lados.

En [125, (3)] el desplazamiento cero da peso cero exactamente. Con cargos nulos y $C_A\le C$, un peso no nulo en el nodo exige $g(x_j)>0$, incluso con la convención de inviabilidad de [126, §2]. Las comparaciones anteriores prueban $\mathcal B\subset Z(K_0s_H)$ fuera de la excepción arbitraria. La condición $g(t)>0$ se lee hasta $f$ y se conserva aunque cambie el exterior de la selección.

## 2. Ensayo de omisión en la caja completa

En $Z(Ks_H)$ a través del mismo $t$ se usan el prefijo libre de últimos cruces y un sufijo libre. El déficit no aumenta. El prefijo omite alguna fila $i\in A$ pues un óptimo con las visitas daría $g(t)=0$. La restricción entre sus cortes de entrada y salida en la banda privada es a su vez canónica por sustitución. Una mejora del peso o un cruce óptimo posterior allí se extendería al prefijo con los mismos dos extremos. Para $r=\lfloor\min(H,f-i)/20\rfloor$ queda $m/30\le r\le H/20$ para $\ell$ grande. La banda de $9r$ filas mantiene márgenes macroscópicos y acaba antes de $f$ incluso para la fila elegible más próxima.

Sea $B_r=s_H/s_r=(H/r)^{1/3}$. La extensión de [250, (3)] en [339, §2] usa
$$
 r^{-1/3}\sqrt{B_r}=\frac{H^{1/6}}{\sqrt r}\le C\ell^{-\omega/6}.
$$
Ésta es la verificación necesaria si $m<\sqrt\ell$. Por [08, (2)] la duración de cada testigo y del óptimo de la caja con copia es $9r\lambda+O(Kw_r\sqrt{B_r})$. A esos mismos cortes los dos libres privados difieren en $\le K's_r$ por [113, §1] a la duración efectiva, simultáneamente por redondeo. Reoptimizar en la banda y transferir el óptimo nuevo en sentido inverso permite conservar los cortes a déficit $K''s_H$.

Para $0<\delta<\min(2c_2/3,\alpha/2)$, el ancho $w_H\ell^\delta$ cabe en $w_M$ y $K''s_H/\sqrt{w_H\ell^\delta}\le\ell^{-\delta/3}$. [119, (3)] en la copia y Markov de orden alto permiten truncar a $\ell^\delta$ entradas gruesas salvo fallo arbitrario. Cada una admite $O(\ell^\delta B_r^2)$ entradas finas de ancho $w_r$, cada una con $O(K\sqrt{B_r})$ salidas para cubrir todo el rango de duraciones. Los pares se construyen sólo con la copia y su exterior. Retiradas las regularidades conjuntas, la banda vieja es independiente de ellos.

Para [08, (6)] importa tomar la pendiente dada por la diferencia de centros dividida por $9r$, como en [250, §2]. El error relativo respecto de $\lambda$ es $\le K H^{1/6}/\sqrt r=o(1)$, aunque la diferencia de centros pueda apartarse de $9r\lambda$ en mucho más que $K w_r$. El precio uniforme es $K'/\ell$ por par. El factor de lista $B_r^{5/2}=(H/r)^{5/6}$ se suma en las filas con costo $\le C(H+H^{5/6}\sum_{l\le H}l^{-5/6})\le C'H$. Resulta (3) con holgura para los logaritmos. Aquí se usó el ensayo de [250, §2], que no necesita la condición $T_H\le1$ de su expansión.

## 3. Dos presupuestos y precio de la intersección

En $\mathcal E$ se restringen las cadenas al tercio central de las $m$ filas posteriores a $f$, conservando déficit local $\le20b$. Por [08, (2)] la duración es comparable y $20b\ll s_m/\log(2+\ell)$. [08, §3] da separación $U$ en una de $K$ fronteras deterministas interiores como en [408, §2]. Para (4) no serviría cobrar la separación directamente mediante [119, (1)] a presupuesto $Ks_H$. Se verifica el cambio de reparto de [119, §2] con el par separado a presupuesto pequeño.

La celda de largo $l=U/10$ de uno de esos dos cortes tiene vecinas completas por los márgenes y [08, (2)], con el otro corte fuera de la terna. En la orientación creciente del sufijo desde $k$, [07, (MC3)] da para el total y primer reparto de las dos vecinas $n\asymp l$ y $|2j-n|\le K\sqrt l$. Se fija el prefijo entero y se usa [100, §2] para condicionar en el sufijo la inserción terminal, las longitudes inferiores, la primera longitud exterior, los saltos centrales sin base y $n$. Se usan los primeros $j,n-j$ de las dos listas auxiliares ordenándolos después. El peso binomial lleva indicador de piso con un normalizador común.

Para $d_*=\lfloor\sqrt l/\log^{C_1}(2+\ell)\rfloor$ y aumentos enteros $a\in[d_*/2,d_*]$, el logaritmo de la razón de masas tiene módulo $O(K d_*/\sqrt l+d_*^2/l)=O(1)$ con $C_1$ suficientemente grande. La primera longitud sube en $a$ en la central y entre cero y $a$ en el resto, sin variar fuera de la terna. El piso persiste. El máximo aumenta entre $a-20b$ y $a$, estrictamente pues $b/d_*$ decrece como potencia. La cadena testigo de $Z$ conserva su corte con lado en $f$, $g(t)$ y su prefijo hasta $k$. Reoptimizar en la nueva cara desde su corte en $k$ conserva al menos el peso anterior, aun si ese corte queda fuera de la terna. El déficit queda $\le (K_0+1)s_H$ por $d_*\le s_m\le s_H$. El selector original puede perderse en la imagen.

A listas fijas el supremo central menos el exterior es $j$ más una constante. El módulo inicial es $\le20b$, por lo que hay $\le40b+3$ preimágenes para cada imagen, determinado también el aumento. Cada origen tiene $\gtrsim d_*$ imágenes. Tras integrar las listas, todas las óptimas de cada imagen pasan en su terna, de modo que un solo corte óptimo acota el solapamiento por cuatro. Resulta (4) con factor $K b/s_m$. Se usa (3) en la ley ordinaria recuperada. Sumando en las fronteras y absorbiendo errores se obtiene (2) sin condicionar en la selección.

## 4. Dos gastos sobre el mismo soporte

Fijado el nivel auxiliar de $h$, en la izquierda [336, §§3–4] sólo introduce en la identidad de [125, (4)] el selector del nodo ensayado. Ese selector es fijo en su fibra por [152, §2, propiedad 3]. Tras la identidad, la suma por partes queda acotada por
$$
 2\max_l|\widehat S_l|\sum_{j<N}|\Psi_j-\Psi_{j-1}|.
$$
El máximo parcial es cero sin $\mathcal B$ y cuesta $\le C_\alpha\ell^\alpha U_d$ en la regularidad por [391, (2)]. Se aplicó [346, (6)] antes de la selección a segmentos consecutivos por celda. La variación sólo suma cambios de módulo $\le1$ pues $\Phi_h\in[0,1]$. Al acoplar las modificaciones fuera de $I_j$ todo cambio exige allí un corte relevante. [119, (3)] con $20b/d$ pequeño como potencia limita el número a $C_\alpha\ell^\alpha$ salvo fallo arbitrario. Si $h$ varía en los cortes relevantes, dos sufijos canónicos dan duraciones distintas en $J$ y no pueden compartir una marca en las primeras $m$ filas. Por [134, §2] esa marca fijaría ambas fronteras de $J$, aun si $J$ comenzara justo después de la banda. Así la variación requiere $\mathcal E$ en el ambiente original.

Para el segundo gasto, $D(h)=\min_z\{L-C(z)-F(z)+h(z)\}$ vale cero o uno por integralidad. Difiere de $h(z_*)$ sólo si $h(z_*)=1$ y otro maximizador libre da cero. Se tiene otra vez $\mathcal E$, incluso en ese empate exacto. La suma entera seleccionada requiere $\mathcal B$ para ser no nula. Así ambos gastos cuestan, a pérdidas arbitrarias, $(b/s_m)q_H U_d$ por (2).

Como comprobación determinista enumeré en memoria las $5^6$ palabras de seis marcas con cinco filas, $f=2$, banda de la fila 3, duración en la fila 4 y ranuras entre marcas como unidades. Elegí los últimos cortes de los sufijos y probé indicadores de duración $\ge r$ para $r=1,\ldots,6$. En los 70 699 pares de sufijos de distintos cortes iniciales que compartían una marca en la fila 3 coincidieron las duraciones. Los 131 casos de diferencia entre $D(h)$ y $h(z_*)$ tuvieron el empate y la disjunción anteriores. El ensayo ilustra el argumento de herencia sin intervenir en las cotas asintóticas.

Se conserva el precio del nodo malo izquierdo de [391, §3], el error derecho completo de [404, §3] y la estimación del prefijo de [349, (3)]. Los controles son uniformes para cada nivel auxiliar fijo. Al integrar, el promedio de $h(z_*)$ es $1/2+\Theta(C)/(2K_0w_H)$ con el $K_0$ del recorte de duración. La media despreciable de $\widehat S_g$ retira la constante. Para regresar a $S_1$ en esperanza se usa el complemento del selector propio en el cambio de un nodo, como en [336, §5]. En la regularidad un nodo sin selección carece de cortes relevantes en su intervalo y modificarlo no altera el último máximo ni su lectura. Los topes polinómicos absorben las excepciones. Así se mantiene cada otro sumando de [404, (1)] y $q_H$ queda común a toda la expresión.
