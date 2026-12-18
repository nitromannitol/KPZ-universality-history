# Revisión adversarial de [319] · Sustitución e inserciones

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [319](319_sustitucion_en_una_celda_y_dos_inserciones.md), SHA-256 651f97611050334e041338c96d4a902485852b2ec0f913b2a8393d267e01298e. Verifiqué que los únicos cambios respecto de 0302fa7eb6fa5e2e son las precisiones de las líneas 40 y 70. Es correcto reducir $q$ según $L$ al absorber los errores por excursiones. El ganador nuevo queda en $|x|<1/8$ y su prefijo y sufijo fuera de la losa corta usan relojes comunes, que es cuanto requiere el argumento inverso. Se sostienen (1)–(5) en sus respectivos alcances. No encontré una brecha pendiente.

## 1. Premisas, unidades y geometría

Tomo como insumo [318, §§1,4](318_las_celdas_y_sus_datos_exteriores.md), 32f6ab8406b10f66, con la geometría de la descendencia y la condición (7) y sus enlaces en el ambiente original. La hipótesis aquí es su cumplimiento efectivo en la losa media. La cota de probabilidad condicional [318, (6)] por sí sola no asegura ese cumplimiento.

Cotejé [254, §1](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), 5e8145f894c93269, [282, (1)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, [307, §§1–2](307_exceso_de_tramos_y_cola_derecha_uniformes.md), 06e004084e229077, y [313, (1)–(2) y §3](313_conexiones_desde_cualquiera_de_las_puntas.md), 30c2058adeddd99b. En lectura contrasté [01, geometría y acceso](../../avances/auditoria_kpz/prueba/01_modelo.md), 93ea5f5cd5d0db5a, [45, líneas 26–98](../../avances/auditoria_kpz/prueba/45_sustitucion.md), e0e49d39dfbf6225, y [su dictamen sobre la sustitución](../../avances/auditoria_kpz/lecturas/hija.md), 2f21842414f66c4a. Las huellas breves son prefijos SHA-256. Las constantes uniformes en $M$ salen de los controles locales de la línea del eje.

Para la madre, $R=B^2$, $x=(i-t-x_C)/R$ y $t=t_C+sS$ es tiempo reducido. Con $p=r/M\to-1$ y $j_p=v(r)$,
$$
       U=\frac{H/M+p\Delta i-Mj_p S\Delta s}{B}.
$$
Los saltos transversales miden $1/R$. La deriva entre marcas también puede producir un cruce de los bordes. El máximo entre dos sitios usa $H$ con $-\infty$ sin acceso. La aditividad incluye el centro afín, aun al variar una fila intermedia.

Todo punto de $U_{C'}$ queda respecto del punto de referencia a distancia temporal $\le 5q/2$ y transversal $\le(W+1/2)R_{qS}/R$. Por [307, (1)], $R_{qS}/R\le Cq^{2\theta}$ y $1/R\le C S^{-2\theta}\le Cq^{2\theta}$ para $qS\ge1$. Se puede imponer $5q/2\le\beta/2$ y
$$
      1/8+(W+1/2)R_{qS}/R+2/R<1/2.
$$
Asimismo los sitios vecinos de una marca de ensayo en la celda hija están en el recinto hijo, puesto que su semiancho en filas es $\le R_{qS}/2$ para la celda y $W R_{qS}$ para el recinto. Esto cubre las posiciones inmediatamente anterior, intermedia y posterior al par de inserciones.

## 2. Probabilidad y medibilidad de las pruebas locales

Para una hija determinista se puede tomar en [313] una losa determinista de duración reducida exactamente $S$ que cubra la de la hija, con la misma recta transversal. Para cada subintervalo de ésta se tiene $\delta\le4q+1/S\le5q$. En $W_S\le q^{-\theta/4}$, con la punta prescrita en radio dos, el término positivo de [313] está acotado por
$$
     C q^{1/4-\theta/4}=Cq^{17/100}\le C q^{\theta/2},
        \qquad \theta/2=16/100,\quad \theta/4=8/100.
$$
Se obtiene (1) para $k_2\le k5^{-\theta}$ y $q$ pequeño. Para cada salida de radio $1/2$ se toma el camino de [313, (2)]. Sumando [313, (1)] en ese mismo camino y con el peso en la misma punta, queda $D'\le Cq^{3\theta/2}$. La contención en radio dos se deduce después de la suma. El piso y la oscilación satisfacen (2) al reducir $q$. El fallo cuesta $C_h q^h$ por Markov con orden al menos $4h/\theta$ y el umbral correspondiente de $M$. La afirmación es uniforme para cada hija prefijada en ambiente Poisson ordinario.

Aunque el control $W_S$ pueda leer una región mayor, los ensayos (1)–(2) sólo miran la losa corta en $|x|\le2$. En un camino contenido allí cada salto y cada cobro de permanencia se deciden por la fila posterior, necesariamente dentro de la banda. Una marca exterior no puede forzar la salida. En esta región hay finitas filas y marcas a parámetros fijos. Para (2) basta enumerar las listas en la losa completa y las salidas, incluyendo la lista vacía. Para (1) se separan los cortes en intervalos abiertos entre épocas, caras de marca y bordes deterministas. Se enumeran los cobros, saltos y posiciones que dan los dos extremos de la oscilación. Entre marcas la posición es afín y basta verificar la banda en los extremos de cada parte. En cada elección, la existencia de un exceso estricto en (1) se decide por desigualdades afines en las dos épocas libres, con coeficientes medibles. Agotando las estrictas por márgenes cerrados $1/m$ y minimizando la máxima violación en el cuadrado compacto de tiempos por densidad numerable se incluyen los bordes y las duraciones nulas. Así se justifica la medibilidad sin exigir una selección medible conjunta de enlaces.

Este costo ordinario se conserva dado el exterior de la madre determinista si $W\ge2$, por inclusión de la banda inspeccionada. No se obtiene en general dado el exterior de la hija, una separación elegida o el éxito de una operación previa. La parte determinista que sigue sólo usa los resultados de las pruebas.

## 3. Excursiones, inserciones y dos órdenes

En una trayectoria entre filas dadas hay finitos avances por monotonía. Entre avances la variación transversal por deriva es finita a duración fija. Por tanto la alternancia de umbrales $1,3/2$ genera finitos tramos. En los contactos por deriva se corta en el instante de contacto, admitiendo una cara anterior si la alcanza justo antes de un salto. En los cruces por salto se cuenta éste en el tramo que termina y se parte después desde el mismo sitio posterior. Con $1/R<1/12$ los tramos interiores quedan en radio dos y los exteriores tienen $|x|>1/2$ en ambas caras. En cada exterior se conservan exactamente la viabilidad y todos los cobros del original, incluso si el cambio dentro del recinto hubiera modificado alturas de otras filas.

Sean $m$ los tramos y $D_l$ sus oscilaciones. Salvo los dos de borde, cada uno cubre una distancia de al menos $1/3$ entre los umbrales. Por tanto
$$
     \sum_l D_l\ge D',\qquad
     \sum_l D_l\ge (m-2)^+/3 .
$$
Si hubo cambios, cada pieza tiene una punta de cambio acotada y, antes de insertar, por (1) y [318, (7)] se tiene
$$
     U\le C_L m q^{\theta/4}-k_*q^{-\theta}\sum_l D_l,\qquad
          k_*=\min(k_2,5^{-\theta}k_1).
$$
Basta $C_L q^{\theta/4}\le(k_*/6)q^{-\theta}$ para absorber $m-2$ términos y conservar la mitad del descuento. Se verifica así la precisión de la línea 40. Si no hay cambios basta el peso de cualquiera de las dos puntas en el tramo único. Descontar sólo con la oscilación total desde el principio podría perder el control de oscilaciones repetidas.

En una inserción de fila $i$ un camino cobra exactamente cuando su posición posterior es $i$. En ese caso su posición anterior es $i$ o $i-1$. En cada cara se usa el orden de proceso, también en una pareja a la misma época. En el orden $i,i+1$ puede haber dos avances consecutivos y en el inverso un camino que cobró ya en $i+1$ no puede volver a $i$. Para todas las opciones se procede marca por marca. Una marca no cobrada deja la fila intacta y se puede omitir al estudiar ese camino. Una cobrada se aísla entre sus dos caras. La contribución al premio más la penalización con $k_3\le k_*/2$ vale
$$
      \frac{M^{-1}+p\,b}{B}+k_3q^{-\theta}\frac bR
          \le C\left(S^{-\theta}+q^{-\theta}S^{-2\theta}\right)
          \le C' q^\theta,\qquad b\in\{0,1\},
$$
donde $b$ indica avance. El precio reducido es acotado y la duración de esta pieza es cero. Los demás trozos, a lo sumo tres, usan el fondo reemplazado y cada uno tiene una punta acotada si hubo algún cobro insertado. Esto permite aplicar la cota anterior incluso para cortes entre las dos marcas. La suma de oscilaciones domina la global y $q^\theta\le q^{\theta/4}$. Se deduce (3). Se preserva la posibilidad de que un salto insertado sea indispensable para el acceso.

En sentido directo, añadir marcas a un ambiente siempre deja realizable un camino previo al elegir permanencia en cada nueva época, con el eventual cobro adicional. En el inverso se construye un enlace nuevo. Eliminar un avance de un camino ganador sin reemplazarlo sería inválido. Las épocas excluidas del fondo forman un conjunto de medida de Lebesgue nula para cada configuración admitida. La verificación de (3) es simultánea en todas las demás épocas y en ambos órdenes de proceso.

## 4. Losa media y comparación de máximos

Se pide $q\le a^2$, equivalente a $q^{\theta/4}\le a^{\theta/2}$, y $S^{-1}\le q$. Las duraciones redondeadas de los dos complementos son $\le3a$. Sumando [318, (7)] en éstos y (3) en la losa corta se obtiene un descuento $\ge k' a^{-\theta}D'$ y un término positivo a lo sumo
$$
 C_L a^{\theta/2}\big((1+|x|)^\xi+(D')^\xi\big).
$$
Como $\xi<1$, se puede usar $C_L z^\xi\le (k'/2)z+C'_L$ y $a^{\theta/2}\le a^{-\theta}$. Esto prueba (4) con $k_4>0$ fijo. En el original sirve la cota directa de [318]. La desigualdad $e_a\le R_{2aS}/R$ se obtiene invirtiendo el mayorante de [307, (1)] para $2aS\ge1$. Se fija $d_2$ antes de reducir $a$. La condición estricta de §4 de [319] asegura el confinamiento de todo camino de premio $\ge-1$ entre las puntas indicadas.

Sea $[v_-,v_+]$ la losa corta. En un ganador original el premio total es $\ge0$ y los dos complementos cuestan a lo sumo una constante por arriba. Por tanto la porción corta tiene piso $-C_L$. Aplicando allí [318, (7)] se deducen la oscilación $\le C_Lq^\theta$ y el techo $C_L q^{\theta/2}$. Se mantiene la fila en $v_+$ y se llega a ella por (2) con premio $\ge-q^{\theta/4}$, aún válido tras insertar. La nueva fila en $v_-$ está a distancia transversal $\le C_L q^\theta+q^{\theta/2}$ de la previa, por referencia común a la posición en $v_+$. Ambas quedan en $[-1,1]$ y su distancia es $<\rho_0$ para $q$ pequeño. La duración del prefijo es $\ge\beta/2$. Su valor previo es a lo sumo el máximo auxiliar a la antigua fila y se puede realizar el máximo auxiliar hacia la nueva en los relojes comunes, por la hipótesis de confinamiento auxiliar. El sufijo es el mismo. Se concluye
$$
 U_{\rm original}^*-U_{\rm nuevo}^*
      \le \varepsilon_0+q^{\theta/4}+C_L q^{\theta/2}.
$$
Los controles son de premios ya centrados. El cambio de fila intermedia se cancela al concatenar.

El nuevo máximo es entonces $\ge-1$ para $q$ suficientemente pequeño. Por (4) su ganador permanece en $|x|<1/8$. La línea 70 precisa correctamente dónde se usan relojes comunes. Son los del prefijo hasta $v_-$ y del sufijo desde $v_+$, sin exigir coincidencia dentro de la zona modificada. Descontando esos complementos el tramo corto tiene piso $-C_L$. Por (3) tiene oscilación $\le C'_L q^\theta$ y techo $C'_L q^{\theta/4}$. Se mantiene de nuevo la salida superior. En el original, sumando los dos signos de [318, (7)] con esa salida prescrita se consigue un enlace de premio $\ge-C_Lq^{\theta/2}$ y oscilación $\le C_L q^{3\theta/2}$. El cambio inferior cuesta en posición $\le C'_Lq^\theta+C_Lq^{3\theta/2}<\rho_0$ y se usa el mismo módulo auxiliar del prefijo. Resulta
$$
 U_{\rm nuevo}^*-U_{\rm original}^*
       \le \varepsilon_0+C'_L q^{\theta/4}+C_L q^{\theta/2}.
$$
Reducir $q$ tras fijar $W,L,a,\beta,\rho_0,\varepsilon_0$ hace ambas pérdidas $\le3\varepsilon_0$, uniformemente en los pares y versiones permitidos. El argumento sólo requiere un enlace corto hacia una salida dada. A dos puntas fijadas incluso dos filas muy cercanas en unidades de la madre podrían tener orden incompatible con el acceso.

**Alcance.** (5) es una comparación determinista de valores en un ambiente con su reemplazo bajo las hipótesis auxiliares del §4. El error corresponde a $3\varepsilon_0 MB$ en altura física entre puntas fijas. La igualdad exacta de los efectos de inserción en dos ambientes y la construcción probabilística del auxiliar requieren pasos adicionales.
