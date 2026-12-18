# Las dos hileras y la identidad de contactos

**14 de diciembre de 2026. Objetivo B.** Se logra un empalme exacto a un mismo precio físico para dos distancias $n\le n'\le2n$. El éxito se reconoce en un sorteo inicial de la madre. Después se pueden sustituir recintos interiores sin exigir que la separación siga en la misma celda.

## 1. Enunciado

Para cada tolerancia fijada hay una condición exterior de la frecuencia de [318] y un número $p_*>0$ uniforme en $M,n,n'$ e índices comunes, tales que para dos exteriores regulares que la satisfacen al mismo índice y precio se pueden acoplar las dos muestras ordinarias de los recintos con estas propiedades.

- En un intervalo que contiene en su interior la losa media de [319] se comparten los relojes de $|x|\le W$ por traslación. Sus fechas pueden elegirse con los exteriores.
- Con probabilidad al menos $p_*$, las dos separaciones ordinarias de los elegidos inferiores son la misma en las coordenadas de sus celdas, con $|x|<1/8$ en la fila inferior y a distancia temporal al menos $\beta>0$ de ambos bordes de la losa media. En particular son interiores a las celdas.
- En ese éxito tomamos **cualquier descendiente** de las celdas identificadas que contenga la separación, con razón temporal $q$ suficientemente chica y $qS$ suficientemente grande. Para todas las sustituciones comunes de su recinto que pasen [319, (1)–(2)] y todo punto de ensayo de la hija en las condiciones de [319, §1], se cumple en alturas enteras
$$
 \boxed{\displaystyle
         I_{0n}^{(1)}=I_{0n'}^{(2)},\qquad
         B_{0n}^{(1)}=B_{0n'}^{(2)} .}                             \tag{1}
$$
Se usan versiones por integración fuera de nulos de los exteriores para cada celda. El éxito se reconoce en el sorteo completo de la madre, incluidos referencia, auxiliares y segundo sorteo. Los símbolos son de [254, §1] con los destinos relativos de cada problema. Las épocas de las marcas del fondo forman un conjunto de medida de Lebesgue nula. La probabilidad del éxito de la madre no presupone el éxito de ninguna sustitución.

Se adaptan los capítulos `47_hileras.md`, fb2469c572d3d462, líneas 2–77, y `48_empalme.md`, e671d5d1fe629700, líneas 2–19, de `../avances/auditoria_kpz/prueba/`, con el enunciado de `45_sustitucion.md`, versión de [319], líneas 3–24. Se consultaron el 14 de diciembre junto con la verificación de `lecturas/hileras.md`, 2ef81756731b3174, líneas 50–95. Aquí se usan [312] y [318]–[320] y la identidad algebraica de [254]. Se construye el acoplamiento condicionalmente en la pareja de exteriores. Los cuantificadores de todo el enunciado son uniformes a $M,n$ suficientemente grandes.

## 2. Pedidos del segundo sorteo

Tomemos $D,d,\lambda,\zeta$ y las posiciones $T^\nu$ de [320]. Para cada ambiente pongamos
$$
  Z^+=0,\qquad
       Z^-=\tfrac12(P(T^+)+Q(T^+)-P(T^-)-Q(T^-)).
$$
Se tiene $|Z^-|\le2D$. Entre $Z^\nu+P(T^\nu)$ gana el signo menos y entre $Z^\nu+Q(T^\nu)$ el más, con ventaja en ambos casos de al menos $d/2$ por [318, (4)].

Se elige una altura $H$ grande como en §3, antes de $\pi,\sigma$ de [318, §4]. Se usarán [312, (2)–(3)] con tolerancia $\varepsilon_0$ de [320, §4], penalización al menos uno y radio geométrico $r_0/2$, de modo que las puntas de los activos estén dentro de los radios $r_0$ de [320] aun con el redondeo de una fila. Para la primera losa breve pedimos $H$ en el centro único y para la segunda $H$ en los dos centros. Para $1\le l\le m$ pedimos en cada uno de los dos centros $z_l^\nu$ los valores
$$
             H-U_l^\nu-\mathbf1_{\{l=1\}} M^\nu
                                  +\mathbf1_{\{l=m\}} Z^\nu          \tag{2}
$$
redondeados a una malla fija con error $\le\varepsilon_0$. $U_l^\nu,M^\nu$ son los valores de los conectores de [320]. En el éxito de la referencia todos los pedidos difieren de $H$ a lo sumo en $C_0=A_0+2D+3$. Se toma $H\ge H_0+C_0$, $H_{\max}=H+C_0$ con $H_0$ de [312].

Enumeramos anticipadamente todas las consultas por opción de fechas, sobre niveles, parejas de posiciones de salida y alturas redondeadas admisibles. Es una lista finita acotada. En las dos primeras losas se escogen exactamente los mismos requisitos y decisiones locales para ambos ambientes por traslación desde una celda canónica. Las fechas, mallas y todas las listas de consultas se fijan en común para las dos distancias.

Usamos [318, (8)] una vez con esta lista. Tomamos $\pi$ suficientemente pequeño para su frecuencia y $2(m+2)\sqrt\pi<1/2$, después $\sigma$ suficientemente pequeña para [312] y las restricciones anteriores. Como condición exterior se toman las de [318, §§3–4] con estos parámetros y los de [320]. Se elige la primera opción de fechas admisible para ambos **antes** de generar la referencia. Existe porque cada uno admite al menos dos de las tres.

Dada la pareja de exteriores y toda la referencia de [320] se vuelven a sortear con Poisson ordinario las partes de las losas breves dentro de los recintos. En las dos primeras el sorteo es común, en las demás independiente entre ambientes. Hay independencia entre losas. Con los pedidos ya determinados en la referencia los eventos $E$ de [312] tienen probabilidad $\ge p_{\rm loc}>0$ uniforme. Son dos compartidos y $2m$ independientes. Condicionalmente en todos esos éxitos, los costos de fallo de $G$ suman a lo sumo $2(m+2)\sqrt\pi$ por [318, (8)] y la independencia respecto de las otras losas. En cada losa compartida hay un solo $E$ y se pagan ambos fallos. Con [320, (3)] el costo en probabilidad del éxito conjunto se minora por
$$
              p_*=(p_c/2)p_{\rm loc}^{2m+2}(1-2(m+2)\sqrt\pi)>0.             \tag{3}
$$
Se vuelve a sortear también si falló la referencia y en ese caso no se reclama éxito. Los pedidos definen eventos a verificar en la muestra nueva. El sorteo se hace sin condicionar en dichos eventos. Cada recinto final conserva su ley ordinaria dada la pareja de exteriores.

## 3. Obligar a pasar por todos los centros de una hilera

Tomamos en una realización final un destino con precio de salida $P_e=P$ o $Q$. Se calcula el máximo de $f$ más premio en toda la caja más precio de salida. Consideramos el éxito de (3) y permitimos además cualquiera de los reemplazos y ensayos de [319]. Basta por ahora que la modificación quede en $|x|\le1/2$ y a distancia al menos $\beta/2$ de los bordes de la losa media, con las pruebas y escalas de esa nota. Se localizará primero la separación sin reemplazo.

Por cada hilera $\nu$ se consigue valor al menos $A_\nu-E_0$ con
$$
 \begin{aligned}
       A_\nu&=V+(m+2)H+Z^\nu+P_e(T^\nu),\\
       E_0&=3\lambda+10(m+3)\varepsilon_0<d/100 .                   \tag{4}
 \end{aligned}
$$
Se elige en cada losa breve un activo del centro correspondiente con premio al menos el pedido menos $\varepsilon_0$. Se enlazan sus puntas por óptimos de los conectores. La entrada aporta $V$ con error $\le\varepsilon_0$ y la losa media $M^\nu$ con error $\le4\varepsilon_0$ por el módulo y [319, (5)]. Los conectores entre centros dan los $U_l^\nu$ con error $\le\varepsilon_0$ cada uno y la salida da el precio del punto correspondiente con error $\le3\lambda$ por [320, (1)]. Se cancelan los $U_l^\nu$ y $M^\nu$ con los ajustes de (2). El error aparte de la salida es $\le(1+4+m+(m+2)+m)\varepsilon_0$, incluyendo el redondeo.

Un camino que evita $U_C$ da a lo sumo $D$ por [318, §3], incluso bajo cambios interiores. Para todo otro camino sea $Z_0$ el máximo de $|x|$ a lo largo de la caja y sea $b_*$ la cantidad de losas breves en que es activo. Su valor es a lo sumo
$$
 \begin{aligned}
  b_*(H+C_0+1)&+2D(1+Z_0)^{3/4}+C'(1+Z_0)^\xi\\
                &-k'[Z_0-W-2(m+2)]^+ .                            \tag{5}
 \end{aligned}
$$
Los dos datos de borde dan los términos de potencia $3/4$. En las losas breves inactivas se usa [312, (3)] y en los conectores [318, (7)] o [319, (4)]. Así fuera de los tramos activos se conserva una penalización por unidad de oscilación de coeficiente $\ge k'>0$. Por tocar $|x|\le W$ la suma de las oscilaciones domina $Z_0-W$. En cada tramo activo se gastan a lo sumo $2r_0\le2$ de oscilación. Las constantes $C',k'$ son independientes de $H,\pi,\sigma$ y del $q$ suficientemente pequeño.

El supremo en $Z_0\ge0$ de los últimos tres términos es un número finito $C''$. Tomamos $H$ grande con
$$
       (m+2)H-A_0-3D-E_0>
                 \max\{D,(m+1)(H+C_0+1)+C''\}.
$$
Esta condición se puede aplicar antes de enumerar los pedidos y fijar $\pi,\sigma$, y por (4)–(5) obliga a todo ganador a ser activo en todas las losas breves.

Escribamos $\nu_0,\ldots,\nu_m$ para los signos utilizados en las losas breves de dos centros y $J$ para la cantidad de cambios de signo. Sea $\Lambda$ la suma en todas las losas breves, incluida la de centro único, de la altura pedida más $\varepsilon_0$ menos el premio efectivo. Cada sumando es no negativo. Para un camino activo en todas, el cálculo de (4) por arriba da a lo sumo
$$
       A_{\nu_m}+E_0-\Lambda-9J+
          M^{\nu_0}-M^{\nu_1}-2A_0\mathbf1_{\{\nu_0\ne\nu_1\}} .    \tag{6}
$$
En efecto en cada paso $l$ se descuenta en (2) el premio del conector hacia el centro de **llegada** desde su propia hilera. Si hubo cruce, el conector efectivo da a lo sumo $-10-2A_0$ por [320, (2)], frente a $U_l^{\nu_l}\ge-1$. Se pierden al menos $9+2A_0$, reteniendo $2A_0$ sólo para el primer cruce si ocurre en el paso uno. La losa media da $M^{\nu_0}$ salvo el error ya contado y el ajuste en $l=1$ descuenta $M^{\nu_1}$. Su diferencia se absorbe aun con un cruce en ese paso.

Por (4) para el mismo signo terminal, todo ganador tiene $J=0$ y $\Lambda\le2E_0$. Por la ventaja $d/2>2E_0$ gana siempre la hilera menos hacia el primer destino y la más hacia el segundo. En cada losa breve cada ganador supera la altura pedida menos uno. Hasta aquí no se requirió desempate.

## 4. La separación y los incrementos

Sin reemplazar aún ninguna hija, dentro de cada ambiente consideremos los dos ganadores inferiores de equilibrio. Sus segmentos en la losa media son óptimos entre sus puntas, todas de radio $\le2e_a$ por actividad en las dos losas breves adyacentes. Por [320, §2] pasan por un mismo punto del tercio medio y están separados en las últimas $2\beta$ unidades, pues sus salidas tienen signos distintos. Al coincidir comparten todo el pasado por la regla inferior. Por tanto su separación queda en la losa media con margen temporal al menos $\beta$ de ambos extremos, y la posición de la fila inferior allí verifica $|x|<1/8$ por [319, §4].

Ahora comparamos para un mismo destino relativo a los elegidos de los **dos ambientes**. Por (6) y [312, §2] hay un cobro común en la primera losa breve y otro en la segunda. En ambas usan el mismo centro, alcanzan al menos el pedido menos uno y comparten relojes y decisiones locales. Cortamos en las caras posteriores de los dos cobros. Los segmentos entre cortes están en los relojes compartidos por actividad en las losas breves y confinamiento en la media. Cada uno es realizable en el otro ambiente, así que tienen el mismo premio por optimalidad. Cada uno era el óptimo inferior entre sus puntas en su ambiente, por sustitución. El camino del otro es también una opción óptima, dando la comparación en ambas direcciones. Luego coinciden como caminos por traslación en toda la losa media. Aplicando esto a los dos destinos se identifican las separaciones, incluida la fila inferior. Como $w>1/2$ y $|s_0|+a<1/2$ son interiores a las celdas respectivas.

Para una hija que contenga esta separación se aplican [319] y §3 con las sustituciones comunes admitidas. Tomemos una palabra de prueba $\omega$ consistente en una marca en $i$, una en $i+1$ o ambas en cualquiera de los dos órdenes, trasladando también las filas y la época de la palabra. Para un mismo destino relativo sea $F_j(\omega)$ el valor en el ambiente $j=1,2$, con $\varnothing$ para el fondo ya sustituido. Comparemos un ganador de $F_1(\varnothing)$ y uno de $F_2(\omega)$. Por (6) y [312] siguen teniendo los dos cobros comunes a los lados de la losa media y entre ellos se quedan en la región común. Para el confinamiento en la media usamos el piso de [320] para los pares de radio $2e_a$ y [319, (4)–(5)], pues cada segmento de un ganador es óptimo entre sus puntas.

Intercambiamos los tramos entre las caras posteriores de los dos cobros comunes **trasladando con ellos la palabra**. Se conservan las entradas y salidas de cada ambiente, y los tramos intercambiados son admisibles en los ambientes de llegada con la palabra correspondiente. La suma de valores no cambia, pues las marcas en la región usada entre ambos encuentros coinciden con esa asignación y los premios son aditivos. Resulta
$$
                  F_1(\varnothing)+F_2(\omega)
                           \le F_1(\omega)+F_2(\varnothing).
$$
El intercambio desde palabras opuestas prueba la desigualdad inversa. Así los incrementos son idénticos. En altura física se multiplican por el mismo $MB$ y los centrados y anclas se cancelan en cada diferencia. No se exigió coincidencia de las trayectorias con palabras distintas.

Con $l=i+1$, para cada destino el incremento por $li$ menos el de $l$ es el argumento $X$ de [254, §1], y el incremento de $il$ menos el de $li$ es el argumento $d$ de allí. Esto identifica los datos en los dos destinos, dando (1) por las fórmulas de $I,B$ de esa nota. Se aplica a todos los ensayos permitidos con las mismas pruebas de la hija.

El orden de elección ha sido el de [320] hasta $W$ inclusive, luego $H$, los pedidos posibles, $\pi,\sigma$, y por último el margen para $q$ y los umbrales de $S,qS,M$. La separación reconocida es la de la madre antes de la sustitución. La identidad de los incrementos después del cambio no requiere que una nueva separación se mantenga dentro de la hija. $\square$
