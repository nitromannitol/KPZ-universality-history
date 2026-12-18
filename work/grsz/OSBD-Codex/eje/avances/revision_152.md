# Revisión independiente de [152] · Selección con ambos exteriores

**Dictamen favorable bajo [151, (1)].** Revisé [152](152_seleccionar_nodos_con_los_dos_exteriores.md), SHA-256 con prefijo bf102c8bbec4ad4a. Tomo [151, (1)](151_costos_con_relojes_en_ambos_exteriores.md) como entrada para el residuo final. La selección, la reducción de $s_M$ a $s_H$ en (3) y el ensayo de duración (4) se justifican independientemente de esa entrada. No encontré una implicación inválida en la prueba de (1). La conclusión es para el módulo de la esperanza en una raíz determinista.

## 1. Dominio de la reducción

Las filas del lado derecho que se eliminan son $f+1,\ldots,\max J$. Así $p\asymp H$, $M-p\asymp M$ y $f,M-f-p\ge c_0M$ por los márgenes de $A,J$. En las filas conservadas se usan los relojes del prefijo en $[0,T-p\lambda]$ y los del sufijo en $[p\lambda,T]$ trasladados hacia atrás. Se obtiene exactamente la ley de una raíz determinista de $M-p$ filas y pendiente $\lambda$, aunque se compare después con la original.

Elijo una cadena que realice $C(x)+F(x)\ge L-20b$ en un corte fijado con su lado. Por $20b/s_m\le20\ell^{-2\eta}$ y $p\ge H/4\ge m\ge\ell^{c_1}$ se puede aplicar [08, (2)](08_geometria_minima.md) tanto a las $p$ filas como a las caras macroscópicas. Para la duración $p\lambda+u$ resulta $|u|\le K w_H=o(p\lambda)$. En el desarrollo del libre de las $p$ filas, el resto cuadrático es
$$
 O\!\left(\frac{u^2}{p\lambda^{3/2}}\right)=O_{\log}(s_H).
$$
El error aleatorio tiene el mismo orden por las colas simultáneas de [113, (10)]. En el perfil invertido de $n=M-f-p$ filas los dos tiempos están a distancia $\le K w_M$ de $n\lambda$ y su separación es $o(w_n)$ por $H/M\le\ell^{-c_2}$. [07, (MC3)](07_tres_brazos.md) cancela el incremento lineal, para ambos signos de $u$. Así
$$
 L-20b\le C(x)+F(x)\le R(x)+p(\lambda+2D)+K s_H .
$$
Insertando a duración $p\lambda$ las filas retiradas en un máximo de la raíz reducida se obtiene $L\ge\bar L+p(\lambda+2D)-K s_H$. Los extremos abiertos del tramo insertado permiten conservar los dos lados elegidos fuera. Como $b=o(s_H)$ queda (2).

## 2. Dos particiones y ley en la fibra

En unidades $w_H$, las mitades centrales son $[i+1/4,i+3/4]$ y $[i+3/4,i+5/4]$ salvo traslación. Con todos los empates adjudicados a la primera, cada celda recibe un segmento de índices. La distancia de $x_j$ al borde de la celda asignada es al menos $w_H/4>d^2$. Ningún punto de división de esa partición pertenece a $I_j$, incluso en un empate. El máximo **sobre los puntos de la misma partición** es esencial. Un máximo común a ambas podría leer el interior de $I_j$.

La oscilación de $R$ en una celda es $O_{\log}(s_H)$ por cancelación de pendientes. Se aplica en la celda de un corte relevante y, por separado, en la del máximo reducido. Esto da la cobertura y que todo extremo seleccionado está a distancia $\le K_2s_H$ en valor de $\bar L$. Para el recuento grueso de [119, (3)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) con ancho $v=w_H\ell^\omega$ se tiene
$$
 v/w_{M-p}\le C\ell^{\omega-2c_2/3},\qquad
 K_2s_H/\sqrt v=K_2\ell^{-\omega/2}.
$$
Ambos ganan una potencia. Los momentos de cualquier orden permiten limitar a $\ell^{\alpha/2}$ las celdas gruesas, y cada una contiene $O(\ell^\omega)$ extremos de las dos particiones juntas.

Para [125, §3](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) fijo los terminales y expulsadas, el exterior de $C$ con las alturas en las puntas de $I_j$ y **todos los relojes posteriores a $f$**, independientes de la izquierda. El selector $e_j^\circ$ es medible en esos datos, incluso fuera de la regularidad. En la prueba condicional de (4) de [125] se puede sacar como factor tanto en la comparación de las lecturas como al estimar la media de $W_j$. Los errores son de potencia arbitraria tras sumar el número polinómico de nodos. No se fija la lista de seleccionados ni se supone que un movimiento deje invariantes los selectores ajenos.

Para (3) se aplica [125, (5)] sin selectores a todos los segmentos deterministas de hasta $2+w_H/d^2$ índices. La escala es $\sqrt{2+w_H/d^2}\,b/d\le Cb s_H/d^2$. Markov y unión polinómica permiten la pérdida $\ell^{\alpha/3}$. En el acierto anterior con exponente $\alpha/3$ basta sumar esos módulos sobre las celdas seleccionadas, recortando el último segmento si corresponde. Así se usa la prueba por paridades de [125] sin fijar los indicadores de ninguna de las dos particiones.

## 3. Los tres pagos de errores

Rigen los presupuestos y cargos de [126, §§1 y 4](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) con [138, §1](138_margenes_mas_alla_de_tres_medios.md), y los cargos nulos de [136](136_precio_de_dos_omisiones_en_la_malla.md) si $H\le\ell$. Puede reducirse $\eta$ para incluir $m\ge\ell^\eta$. En [119, (3)] a ancho $d^2$ basta $20b/d\le\ell^{-\eta/2}$. El número de $I_j$ con corte relevante tiene por tanto cota $\ell^\alpha$ salvo fallo arbitrario, incluyendo los extremos por multiplicidad acotada.

* Al insertar $e_j^\circ$ en [126, (6)] no se pierde ningún cambio no nulo en la regularidad. La comparación del perfil final con $C-g_1$ sigue siendo la original. Para nodos malos se paga $2b$ veces uno más el número anterior. La probabilidad que multiplica esa cota es, salvo pérdidas, $(b/s_m)Q_H^2(d/s_m)^4$ por [130, §6](130_dos_cadenas_disjuntas_con_una_salida_comun.md) o por la primera línea de [136, (4)] con $\iota=1$.
* La identidad de suma por partes de §3 es exacta. Cada diferencia cuesta $\le2b$, cada cola de pesos $\le2\max_u|\widehat S_u|$. La existencia de una diferencia cuesta $(b/s_m)Q_H^2$ por [119, (2)] o por la primera línea de [136, (4)] con $\iota=0$. Se descarta la selección antes de estimar probabilidades. Así se obtiene el segundo término entre llaves de (1).
* En [134, §2](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) el cambio de un único nodo conserva su peso y admite el mismo factor exterior $e_j^\circ$. La duración sólo cambia ante un corte relevante en $I_j$ y disjunción posterior. Para $H\le\ell$ se requiere además $g_1(x_j)>0$, por lo que basta la segunda línea de [136, (4)] con $\iota=0$. Aquí no se dispone de $Z_R$. Tras sumar, el precio es $O_\alpha(\ell^\alpha w_H Q_H b/s_m)$, también en el rango ampliado de [138, §1]. Multiplicar por $|\kappa_Dp'|\le C\ell^{-2}$ da el último término de (1).

## 4. Residuo y precisión de lectura

Como $2\Psi_0=D_J-e_1$ en la regularidad y la suma seleccionada tiene media de error arbitrario, queda ensayar el residuo de [151, (1)] con esa suma recortada y dividida por el tope de (3). El test usa $l=f$ y $g=f+p+1=\max J+1$, admisible incluso sin margen posterior adicional. Se conserva la escala por $|J|\in[H/4,H]$. El recorte es escalar, sin multiplicar por un indicador de regularidad o viabilidad de la raíz que lea $J$. Las excepciones se pagan por momentos polinómicos. Esto verifica el primer término de (1).

Como precisión editorial, distinguiría el $K_0$ del corredor auxiliar en la línea 49 del usado para construir la malla en [126, §2]. Basta tomar el primero mayor para incorporar también los nodos adicionales de borde. Conviene fijar explícitamente los dos orígenes antes de observar los relojes.
