# Revisión independiente de [235] · Cambios del antepasado

**14 de diciembre de 2026. Dictamen favorable a (1).** Revisé [235](235_cambios_del_antepasado_de_una_lista.md), versión 7756452e01d1e09e. No encontré una brecha. El mismo suceso de los relojes sirve para todas las entradas, con la cuenta hecha **por entrada** y para cada una de las dos reglas extremas. Los destinos se recorren en orden de columna. El centro y los parámetros de escala se fijan de antemano.

## 1. Óptimos de un dato y óptimos de semilla

Por [59, §2](59_transferencia_osbd.md), entre los índices extremos de las ventanas hay sólo un número finito de listas de cobros casi seguramente. Se descartan las partidas de precio infinito negativo. A todo estado de un óptimo, incluso justo antes o después de una marca, el prefijo maximiza incluyendo el precio de entrada. En efecto una mejora dejaría intacto el sufijo. En un encuentro de dos óptimos desde la misma entrada los dos prefijos tienen por ello el mismo premio total. Se puede cambiar de prefijo conservando la altura, asignando la marca al lado indicado por el corte. Para dos contactos se pueden intercambiar también los tramos intermedios.

Los avances unitarios y la ausencia de marcas simultáneas obligan a pasar por igualdad al invertir el orden. Entre óptimos a un destino común se realizan de este modo sus mínimos y máximos por tramos y después por iteración finita. El prefijo de un inferior es el inferior hasta el estado alcanzado. Si existiera otro prefijo óptimo estrictamente más bajo en alguna lectura, sustituirlo contradiría el mínimo puntual. Por tanto los inferiores hacia dos destinos ordenados no se invierten y compartir un estado posterior a $T-s$ obliga a compartir la posición en $T-s$. Esta conclusión vale incluso si el estado común es el inmediatamente posterior a cobrar una marca. Distintas posiciones en $T-s$ excluyen cualquier cobro común en la franja final. Se razona igual para superiores.

Toda restricción de un elegido maximiza entre sus propias puntas sin precio inicial y es la extrema del mismo signo para esas puntas, por sustitución. En particular en la franja final se puede usar la selección prescrita en [213, §1](213_dos_caminos_disjuntos_en_un_tubo.md), 36039550c9df71a6. La integral de la posición está determinada por la lista y su partida. Si otra posición óptima difiere del mínimo puntual, la desigualdad estricta persiste en un intervalo de longitud positiva. Aquí las puntas temporales son deterministas y no llevan marcas casi seguramente. Minimizar la integral realiza el mínimo, y análogamente para el máximo. El posterior desempate por lista es boreliano y el orden relativo de dos certificados no depende de marcas ajenas. Aun si se precisara cambiar de lista sin cambiar posiciones, el rival seguiría sin cobros comunes. La regla integral figura explícitamente en la [revisión de 233, §2](revision_233.md). El [texto de 233, §3](233_tres_caminos_en_una_franja.md) da la elección extrema y el desempate boreliano.

## 2. Posición a la entrada de la franja

Puse $Q=q^{-a}$ y tomé centros $x$ en la ventana de llegada para la partición en $O(q^{-2})$ intervalos de radio $\le W_*=q^2W$. Cada origen pertenece al radio $2C_0 Q W$ de $x-K$. La duración final es $s=\ell K_*$ con $K_*=q^3K\ge q^{-(A-3)}$. Verifiqué directamente la parte de [234, §2](234_tres_ramas_hasta_una_escala_variable.md), 3c79021eab564029, que se utiliza, para todo $q$ real en el rango.

Sea $n$ tal que $2q^3\le2^{-n}<4q^3$. En los cortes $T(1-2^{-l})$, $0\le l\le n$, los centros son $x-K_l$ con $K_l=2^{-l}K$ y $W_l=2K_l^{2/3}$. En cada tramo hasta $T$ usamos [226, (1)](226_puentes_y_localizacion_condicionada.md), 31a8734cf948851f, con radios $B Q W_l,W_*$ y $D=Q$. La diferencia dividida por $K_l$ es $O_B(q^{(A-3)/3-a})=o(1)$. El radio obtenido a la mitad dividido por $Q W_{l+1}$ es a lo sumo
$$
                    2^{-1/3}(B+1)+2^{2/3}C .
$$
Se toma $B\ge2C_0$ suficientemente grande antes de disminuir $q$. La expresión queda $\le B$. Al final, $K_n\in[2K_*,4K_*)$ y $W_n\asymp W_*$. En el tramo de duración $2^{-n}T$ la fracción $1-s/(2^{-n}T)$ está en $[1/2,3/4]$ y el centro en ese corte es $x-K_*$. La misma prueba da el radio $C Q W_*$. Todos los tiempos usados son deterministas. Sólo se pagan $O(1+\log(1/q))$ pruebas por ventana, simultáneas en todas las semillas. No interviene la estimación de tres ramas.

## 3. Todas las posiciones en la franja final

Sea $z(u)=x-K_*+K_*u$. Se inicia con el mismo radio $B_0=C Q W_*$ en ambos extremos. En cada intervalo diádico de nivel $j$ con $k_j=2^{-j}K_*\ge8$, se colocan radios deterministas iguales $B_j$ en torno a los valores de $z$ en sus extremos. La distancia entre centros es $k_j$ y la duración $\ell k_j$. [226, (1)] sólo restringe la **diferencia** de los radios. Se puede usar incluso si $B_j$ excede $k_j$, pues las direcciones auxiliares de esa prueba mantienen aquí el avance $k_j$ y [217, (1)](217_origen_corriente_y_varianza_en_ventanas.md) permite cualquier traslación determinista con avance nominal al menos uno. Tampoco se exige $D W\le K/8$ en [226, (1)]. Esa condición aparece en su §2.

Con $D_j=Q2^{j/3}$, basta tomar
$$
 B_{j+1}=B_j+C Q 2^{-j/3}W_* .
$$
El radio anterior sirve en los nodos viejos. En el nuevo nodo se usa la optimalidad de la restricción entre sus dos puntas y el acierto simultáneo del puente. La suma de los incrementos es $\le C' Q W_*$. En cada intervalo terminal el centro aumenta en menos de ocho columnas. Como la posición no decrece, ambas lecturas de cualquier corte interior están entre las posiciones de esos dos nodos, por lo que el exceso sobre el radio acumulado es $\le8$. El argumento da todos los cortes sin una unión sobre los $J+1$ tiempos del tercio medio.

Al sumar los fallos de estas dos etapas sobre las ventanas se obtiene, para $h>3$,
$$
 C_h q^{-2+ah}\left(1+\log(1/q)+\sum_{j\ge0}2^{j(1-h/3)}\right).
$$
Basta $ah>p+2$. La construcción usa ventanas y radios deterministas en todos los niveles. Se intersectan los aciertos sin condicionar en la localización ni en los precios.

## 4. Premio y separación de representantes

Elegidos $0<a<\min(1/10,3\epsilon/23)$ y los exponentes $\rho,\delta$ de [209, (2)](209_campo_en_tiempos_fisicos.md), a5a137f18955c4ec, y [213, §1], sirve $A\ge10$ con $(A-3)\min(\rho,\delta)>p+10$. En la última franja $K_*\le\ell^\nu$ y $\ell\ge q^{-A/\nu}$. Al sustraer $m_x=\lfloor x-K_*\rfloor$, la discrepancia de cada posición con $K_*u$ es $\le C Q W_*+9=o(K_*)$. Esto coloca las puntas en $[-K_*^2,K_*^2]$. Los argumentos exactos
$$
              y_i=\frac{\pi(T-s+s u_i)-m_x-K_*u_i}{W_*}
$$
son de módulo $\le C'Q$ y recuperan las columnas enteras con la convención de [209]. Para los tiempos $u_0=1/3,u_J=2/3$ se cumple la separación temporal de $\mathcal D_{R/2}$ con $R=K_*^\rho$. En todos los cortes se cumple la banda de [213]. Además
$$
 q^{-4a}=o(K_*^\delta),\qquad
 \log K_* \le\log K\le(1+3/(A-3))\log K_* .
$$
Así $\log^2K_*\le J\le K_*^\delta$ incluso con el techo y $K_*^{-\delta}\le1/3$.

La consulta de [209] se hace con semilla entre las columnas efectivas del tramo. Al dividir por $S_*=\sqrt\ell K_*^{1/3}$ el premio centrado $\#\pi-sv(r)/3+r(\pi(T-s+s u_J)-\pi(T-s+s u_0))$, con cobros sólo del tercio medio, su piso es
$$
   -3(y_J-y_0)^2-CQ\log^{2/3}(2+Q)-2R^{-4}
                       \ge -C_2 Q^2
$$
por [183, (2)](183_curvas_de_accion_casi_maxima_en_el_paisaje.md) con $M\le Q$. El costo adicional total de este piso y de [213] para las dos elecciones es a lo sumo
$$
       C q^{-2}\big(K_*^{-100\rho}+e^{-c Q^{3/2}}+K_*^{-20\delta}\big)
       \le C' q^p .
$$
Basta cada acoplamiento marginal porque la violación del piso uniforme entre columnas se formula en los relojes de la franja.

En [213] el paso relativo es $1/(3J)$. El premio superior forzado para el rival cercano sin marca común sería estrictamente menor que $-d_0 3^{-1/3}J^{2/3}S_*$. Como $J^{2/3}/Q^2\ge q^{-2a/3}\to\infty$, contradice el piso. Se usa la versión simultánea de §1 y no se aplica la variante de entrada independiente de §5. Las puntas efectivas de la primera cadena se pueden determinar con todos los relojes.

## 5. Cuenta y alcance

Para una entrada y una de las ventanas de llegada, los $m$ representantes ordenados por destino tienen diferencias consecutivas no negativas en todo corte. Cuando $m\ge2$, cada pareja consecutiva supera $\lambda_0 W_*(3J)^{-2/3}$ en al menos un corte. Al sumar en los dos índices, el ancho por corte es $\le2C''QW_*+16$ por telescopado. Por ello $m\le C Q J^{5/3}$, incluyendo $m=0,1$. Al sumar ventanas se obtiene
$$
 C q^{-2} Q J^{5/3}\le
 C' q^{-2-23a/3}(1+q^{4a}\log^2 K)^{5/3}.
$$
Esto implica (1). Si $K\le q^{-B}$ con $B$ fijo, $q^{4a}\log^2 K\le B^2 q^{4a}\log^2(1/q)$ está acotado. Para $q$ separado de cero la cota de probabilidad puede cubrir el espacio entero como se especifica en §2.

En el acierto se puede aplicar la cuenta a cada dato de una lista arbitraria elegida con la muestra. El orden y la disjunción usados en la suma exigen una misma entrada al comparar dos destinos. No se deduce de esta prueba una cota independiente del número de entradas para la unión de sus posiciones. Para una misma entrada y cualquier sublista ordenada no vacía, el número de cambios es el número de posiciones distintas menos uno.

Cotejé el [tomo IX, cap. 190 §4](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7, y los [dictámenes §§2 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, favorables bajo las hipótesis interiores de aquella línea. En [235] sólo se retiene su partición en ventanas. Las cotas simultáneas de [226], [209] y [213] permiten comparar extremos elegidos sin usar el control de esperanza condicional de esa otra prueba. La suma determinista es la del tipo de [227, §4](227_bloque_corto_en_el_eje.md), sin dependencia de su absorción de probabilidades.
