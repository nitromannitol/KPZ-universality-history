# Revisión independiente de [335] · Respaldos, inversión y barrido de las bandas

**15 de diciembre de 2026 UTC. Dictamen favorable.** Verifiqué las dos desigualdades nuevas y sus presupuestos de fallo, las recetas de [332] y [334] implementadas y el verificador. Cotejé las versiones finales, posteriores a `8cd469cac0d39044` de la nota y `1c5de784f429bfb8` del programa. Se precisó el número de palabras distintas y se añadieron a la salida de confianza los extremos y puntos medios racionales. No encuentro una brecha pendiente.

## 1. Versiones y dependencias

| Objeto | SHA-256 |
|---|---|
| [335 · Dos cotas de respaldo](335_dos_cotas_de_respaldo_y_programas_para_los_centros.md) | `291f9dd49c873666278e770aaf96955d65961808a439ccfa35ebcda9b32f4bb6` |
| [Programa](centros_eje.py) | `647c58d8e7865bc73dc52094bf79695dc3bb4c087dc74731fa8a1884de55dcfc` |
| [Verificador](verificar_centros_eje.py) | `d994fffd3299aae7e2640706cff6aa7c91f24ca22d9a5c53a77b15ec12b4bd4a` |

Cotejé las siguientes interfaces con versiones dadas por prefijos SHA-256.

* [208, (1)–(3)](208_forma_dual_y_curvatura_media.md), `e6d08132f68154dd`, y [267, §§1–2](267_martingala_inversa_y_certificado_de_la_forma.md), `751f46097f96af2e`, para la dualidad, el precio de un apoyo y las bandas elementales.
* [330, (4)–(6)](330_inversion_de_una_sola_lista_con_probabilidad_de_error_prefijada.md), `7c8acf25d9961ddd`, y [332, §§1–4](332_el_sesgo_afin_depende_del_numero_efectivo_de_filas.md), `80c9c3dfcf17c8d9`, para las desigualdades simultáneas de precios, la cola unilateral a precio determinista, los apoyos y la calibración.
* [331, §§1–3](331_muestreo_de_la_lista_afin_con_un_numero_finito_de_bits.md), `32518826d66a21f0`, [forma_afin.py](forma_afin.py), `c1ff09090a19a81d`, y [cajas_forma.py](cajas_forma.py), `e3703ec270a445c1`, para el conteo, las letras, la envolvente y la aritmética.
* [334, (1)–(6) y §§2–4](334_tres_semillas_y_bandas_aleatorias_para_los_dos_centros.md), `a6910e4d48225d70`, para el estimador con niveles acoplados, la versión con cinta finita y sus garantías asintóticas. Uso las estimaciones de restricción y de momentos de esa nota como entradas.

## 2. La cota simultánea cuando falla la separación estricta

La ley de la lista es la ordinaria con tiempo y destino comunes, índices $0\le n<d$ y $-\infty$ en inaccesibilidad. En el acierto de [332], $l_s\le v(s)\le b_s$ para cada precio de malla. Escribo $f_x(s)=xv(s)-s$. Siempre $g(x)\le B(x)$. Para un apoyo de $g$ el precio minimizador $s_*=xb_x-g(x)$, donde $b_x$ aquí es la pendiente física, está en
$$
           [-2\sqrt x,\ 2\sqrt x/(x-1)]
             \subset [-4\lceil\sqrt A\rceil,\ 2\sqrt x/(x-1)] .
$$
Si $s_*\le z$, un precio de la malla a distancia $\le h$ por la izquierda y la monotonía de $v$ prueban $L(x)\le g(x)$, sin factor $x$ en el error de paso. Si $B<F$, en un minimizador del techo de malla se tiene $f_x(s)\le B<F\le f_x(z)$. La convexidad fuerza que todo minimizador verdadero sea anterior a $z$.

Para la otra posibilidad, si $s<z<r$,
$$
 \frac{v(r)-v(z)}{r-z}\ge
 \frac{v(z)-v(s)}{z-s}\ge\frac{l_z-b_s}{z-s}.
$$
La primera razón es también no negativa. Por tanto a la derecha de $z$ se tiene $f_x(r)\ge F(x)+(xd_*-1)(r-z)$. Al evaluar en $s_*$, el peor costo es cero si el coeficiente es no negativo y se alcanza en la mayor distancia permitida si es negativo. En este último caso redondear hacia arriba la raíz de la distancia sólo disminuye la cota inferior. Se obtiene $J(x)$. Desconociendo la posición del minimizador hay que tomar el **mínimo** de $L$ y $J$ como en (1). En particular $B=F$ se trata por la rama de respaldo. Toda esta comparación utiliza el mismo evento finito de precios, incluso para argumentos escogidos con la lista.

Las secantes se calculan tras intersecar los valores con sus bandas. Para el apoyo se resta el techo central al piso derecho y el piso izquierdo al techo central, en ese orden, y se divide por $y>0$. Se interseca siempre con la banda de apoyos. Si alguna de las tres intersecciones de valor o la de pendiente es vacía, `secante` devuelve ambas bandas centrales elementales y marca la contradicción. Esto conserva el control de errores en el fallo de [332, §4].

## 3. Interpolación en una terna fijada antes de la muestra

Para cada $x$ de la terna, $s_x$ se puede fijar determinísticamente por dualidad aun sin computarlo. La primera cola de [330, (5)] cubre todo precio real, incluido uno situado fuera de la malla negativa. Como $v(s_x)\ge1$ y $W^d\le W_t$, la desigualdad $W^d(s_x)\le Q_0v(s_x)$ sigue siendo cierta en el acierto con $Q_0$ redondeado por exceso. Si una combinación convexa de puntos finitos tiene abscisa media $Q_0/x$ y ordenada media $P_0$,
$$
             P_0+(Q_0/x)s_x\le W^d(s_x)\le Q_0v(s_x).
$$
Multiplicar por $x/Q_0$ cancela exactamente el término de precio al restar $s_x$. Debe usarse el mismo $Q_0$ redondeado en el argumento de la interpolación y en el divisor. La desigualdad cubre todas las combinaciones a ese argumento, así que maximizar después de observar la palabra no tiene costo adicional. Se obtiene (2) y se toma su **máximo** con la cota inferior ya válida.

El cruce de las rectas de índices $i<j$ vale $(H_i-H_j)/(j-i)$, el negativo de la pendiente de la cuerda. Los cruces retenidos por `porciones` crecen estrictamente. Una recta eliminada al cruzarse antes o al comienzo de su tramo corresponde a un punto por debajo o sobre la cuerda de sus vecinos. Al recuperar la envolvente superior se mantienen las dos puntas, incluso en empates colineales. La vertical asegura el extremo de índice cero. `interpolar` devuelve la ordenada de la cuerda apropiada, el valor del índice cero si se consulta allí y ninguna cota fuera del dominio. Esto incluye el caso de un único índice accesible. El indicador $-1$ nunca se interpola como premio.

Sea $S=|\mathcal S|\ge2$, $b_0\ge1$. Se tiene $u\ge5$, $e^{-1}\le3/8$ y $(3/4)^u\le1/2$. Por tanto
$$
 (2S+1)e^{-u}
 \le\frac{2S+1}{2(S+1)}2^{-b_0-2}\le2^{-b_0-2},
 \qquad 3e^{-u_0}\le3(3/8)^{u_0}\le2^{-b_0-2}.
$$
Se cuentan ambos signos en los $S$ precios y un signo en $-a$. La suma deja la mitad del presupuesto para la variación total de la palabra de [331]. Sólo hay que pagar esta última una vez, pues las dos cotas se calculan con la misma lista. El modo `prefijada=True` exige que el usuario haya fijado la terna antes del muestreo. La interfaz de órdenes con `--K` cumple esta condición. El valor simple y las secantes con `prefijada=False` conservan la simultaneidad. Varias ternas con refuerzo solicitado después de ver los premios no quedan cubiertas por el argumento de tres precios.

## 4. Redondeos y resultados del modo de confianza

En `precios`, $a=\lfloor\sqrt A\rfloor/3$ y $z=-2a$. La progresión tiene $\lceil(z+4\lceil\sqrt A\rceil)/h\rceil$ entradas antes de $z$, al que se añade una sola vez incluso si el paso divide el intervalo. Los precios son racionales y $p=-s\ge4/3$. La fórmula de `log_techo` coincide con $\lceil\log_2 x\rceil$ para $x\ge1$, incluidos uno y todas las potencias de dos. El techo logarítmico binario en $D$ domina el logaritmo natural de [332]. Los factores $5(1+2/p)/2$, $1+1/p$, el término $5D/2$ y el descuento de $(-a-s)d$ son los de esa nota. La raíz se reconoce exactamente si numerador y denominador reducidos son cuadrados. Para las demás, a precisión $B=48+2\operatorname{bits}(t+u)$ el costo en $E$ es $\le3\cdot2^{-B}$ y en cada uno de $Q,Q_0$ es $\le2^{-B}$. La búsqueda de $u_0$ multiplica enteros y se detiene en el primero que cumple la desigualdad. La variable local llamada `Q0` corresponde a $Q$ en la nota. El denominador de la terna es `q_fijo`.

`plan_precios` usa $j=\lceil\log_2K\rceil$, $J=2^{\lceil j/3\rceil}$ y los $m,t,d,b_0,y$ de [332, (5)] con $\ell$ y $K$ racionales. Su muestreo tiene la ley de [331] bajo bits uniformes independientes. Los nuevos intervalos están contenidos en los de [332] en el acierto, y en todo caso los puntos medios están en las bandas elementales. Por ello mantiene las cotas de [332, (6)]. En la versión revisada `confianza` proporciona `g_racional`, `apoyo_racional`, `punto_g` y `punto_apoyo` en cadenas de fracciones. Los doce decimales son exteriores y preservan la cobertura. Para la tasa en escalas arbitrarias se deben usar los puntos racionales, pues una precisión decimal fija añade un error que puede dominar el orden asintótico. Los indicadores calculados distinguen la separación estricta y la ausencia de contradicción. Ninguno certifica por sí mismo que se produjo el evento de cobertura.

## 5. El modo de tres semillas

La búsqueda entera de `anchos` impone
$$
 h^3\le8m^2<(h+1)^3,\qquad (w/2)^3<512m^2\le w^3,
 \qquad k_*=\min\{k\ge0:2^kw\ge m+h+2\},
$$
con $w$ potencia de dos. Esto da $h=\lfloor2m^{2/3}\rfloor<w$. Con $t=\lceil m\ell\rceil$ entero se generan en cada bloque las longitudes de tiempo $\lfloor(j+1)t/m\rfloor-\lfloor jt/m\rfloor$. Son positivas, suman $t$ y la media Poisson ideal es esa duración por $2w_L$. El presupuesto por bloque es $\lceil\log_2(2+t)\rceil^2$. El nivel se decide con un byte por ensayo, aceptando subir si los dos bits bajos son cero. En bits independientes el costo de usar prefijos de longitud aleatoria no altera la ley del resto de la cinta. Así $\Pr(L\ge k)=4^{-k}$ hasta el tope.

En el bloque $j$, una fila física $i$ tiene índice $j+a-1-i$ en la banda de semiancho $a$. En $j=m-1$ el destino $m$ tiene índice $a-2$. En $j=0$ la semilla $-eh$ tiene índice $a-1+eh$. Una letra de índice $x$ en el radio $w_L$ tiene índice local $x-(w_L-a)$. `Barrido.leer` filtra esa misma letra en todos los niveles menores. Si el destino local es accesible, le suma uno y transmite el nuevo valor a la entrada de índice siguiente, la fila de origen inmediatamente anterior, sólo si permanece en la banda. El estado previo de esta última entrada queda disponible.

Al pasar al bloque $j-1$ la fila superior del bloque anterior sale del conjunto y entra una fila inferior. En las filas comunes el nuevo índice es el viejo menos uno. `corte` descarta el estado de índice cero y agrega una inaccesibilidad al final. Así no se permite esperar a través del corte fuera de la intersección. No se crea un camino por asignar un piso cero a un estado intermedio. El piso se aplica al leer las tres entradas del último vector en el barrido inverso, por separado en cada nivel.

`telescopio` incorpora la diferencia de niveles consecutivos con peso $4^k$, inverso de la probabilidad de inclusión. El acoplamiento por filtración conserva el argumento de [334, (6)] en las palabras ideales. Con las tablas aproximadas se aplican las cotas de [334, §3]. El insesgamiento condicional exacto pertenece a la versión ideal. Si $X_-,X_0,X_+$ son las tres entradas telescopadas, `tres_semillas` devuelve $G=X_0/m$ y
$$
        B=\frac{2hX_0-m(X_+-X_-)}{2ht}.
$$
El signo positivo de $e$ indica más avances. Se vuelve a redondear el tiempo en $8m$ y se combina $(4G_{8m}-G_m)/3$ con $B_m$. No se reutiliza el redondeo pequeño ni se promedian las dos pendientes.

El plan calcula $\mathbb E2^L=1+\sum_{k=1}^{k_*}2^{k-1}4^{-k}=3/2-2^{-k_*-1}$, de modo que la media ideal generada es $2wt\,\mathbb E2^L$. El cálculo se mantiene en $k_*=0$. Corresponde a las letras antes del filtrado. Las repeticiones en niveles menores tienen costo medio del mismo orden por la serie de [334, §2]. La salida de `--m` es una realización de la pareja. Para aplicar el límite con $m=\lceil K\rceil$ mediante simulación se requiere el promedio de copias independientes de [334, §4], o bien el régimen alternativo $m/K\to\infty$ para una sola realización. Esta salida carece de intervalo de confianza a tamaño dado.

## 6. Controles reproducidos e independientes

Ejecuté `python3 -B verificar_centros_eje.py` desde `eje/avances`, también después del cambio en `confianza`. Pasaron los controles de ambas ramas. Son $\sum_{n=0}^4 8^n=4681$ palabras distintas y $\sum_{n=0}^4 8^n\binom{n+2}2=66969$ pares de palabra y partición. En 3435 cambió la terna al ensanchar. Se verificaron las probabilidades y el telescopado hasta seis niveles y las 8750 consultas de la envolvente.

Con la [lista de 331](muestra_afin_64.json), `aef3ca8dc75766c2`, confirmé los 236 precios, $u=22$, $u_0=12$ y la separación estricta sólo en 88. Se reprodujeron las dos parejas de intervalos de [335, §4]. El refuerzo es retrospectivo en este ejemplo. No aporta una garantía adicional para una selección posterior de métodos.

Hice además los siguientes controles en memoria, sin editar el programa ni los datos.

* Recalculé la malla y los precios con máximos por búsqueda directa, raíces por desigualdades enteras y todas las cuerdas admisibles para la interpolación. Usé 130 palabras con listas calculadas desde cada semilla, 12 casos extremos y 18 listas artificiales adicionales. Para cuatro argumentos y las dos opciones de refuerzo por caso hubo 1280 comparaciones exactas, incluidas 64 contradicciones, la rama de separación estricta, el respaldo y pendientes mínimas positivas.
* En 150 muestras cortas de bandas anidadas contrasté cada premio con la enumeración de todos los subconjuntos de marcas cobrables, comprobando la permanencia física en los cortes. Coincidieron 1173 entradas. Para forzar cambios de nivel suministré luego palabras de prueba con los cobros concentrados en el último bloque, en $m=64,65,256,512,513,4096$ y $\ell=4,16/3$. En $m=4096$ aparecieron sucesivamente $(0,0,0)$, $(3585,4097,0)$ y $(3585,4097,4608)$. Se verificaron los contrastes exactos, las medias enteras solicitadas y los parámetros de cada bloque. También probé la lectura de $2^{16}+5$ letras con siete anchuras de índice entre 1 y 33 bits.
* En la interfaz de órdenes con semillas de prueba para $K=2$, $\ell=12,9,25/3$ reconstruí los extremos y puntos medios racionales, y comprobé el redondeo de ambas bandas decimales. En `--m 64`, $\ell=4$, semilla determinista `test335`, rehice desde las ternas guardadas la combinación de tamaños y la pendiente, con resultados $373/48$ y $193/128$.

Los ensayos comprueban operaciones finitas. La confianza procede de las desigualdades y de la ley de bits declarada. La semilla de prueba sólo sirve para reproducción determinista. El bucle opcional en C pertenece a la entrada de [331] y no fue necesario para estos controles.
