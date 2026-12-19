# Segunda lectura de III.95 · Relleno, premios y encuentro

14 de diciembre de 2026, Santiago. Revisión independiente de N119 y N120. Se conceden los resultados de los capítulos 01–37 en su alcance declarado. La reconstrucción y los intentos de refutación precedieron al contraste con V002 y V003.

**Dictamen.** Verificados N119 y N120 sin (CU), incluida la sustitución en V188 §§1–5 y el alcance que requieren V150 y V165. En la última línea de N120 explicitaría que se sortea el interior común con ley ordinaria **dados ambos exteriores**. En §6 doy el motivo y la formulación suficiente. Los usos previstos respetan esa condición. La revisión cubre las aplicaciones de los dos lemas bajo las restantes premisas de esos capítulos, sin certificar por ello la frecuencia de las coronas, (CambioLibre) o (CoincidenciaLibre) en su totalidad.

## 1. Unidades y costos de una trayectoria

N119, líneas 3–45, y V188, líneas 3–36. Se usan N017, líneas 5–22 y 121–134, N068, líneas 5–11 y 31–45, N078, líneas 39–63, y N092, líneas 3–21 y 57–64. Ley ordinaria de Poisson, precio determinista $r$ en un compacto interior, $c=v'(r)$, $j=v(r)$. El premio efectivo es el número de marcas cobradas más $r\Delta i-jt$. Se conserva $-\infty$ en la maximización sin acceso. El piso $H^+$ sólo se usa para las normas de puentes, restando el evento de falta de acceso. El centro de la característica y su fase son deterministas. La uniformidad en estos parámetros significa una cota común de probabilidades.

Sean $t=\sigma S$, $B=B_S$, $R=B^2$, $X_l=B/b_l$. Para una lista finita de $l>0$ se elige $\sigma$ pequeña y después $S$ suficientemente grande según ella. En efecto
$$
 d l\sigma^{-\theta}\le lB/B_t\le C l\sigma^{-\Theta},
 \qquad lB/t\le C l S^{\Theta-1}/\sigma .
$$
La primera razón supera uno y la segunda entra en el dominio de (Derecha). De $N_t(B_t)=1$ y (Cociente-tasa) resulta
$$
 d_l\sigma^{-\theta(1+\omega)}\le N_l=lX_l
            \le C_l\sigma^{-\Theta(2-\omega)} .
$$
La comparación entre dos niveles usa directamente (Cociente-tasa) y por ello sus constantes son independientes de la lista.

En (Multiescala) la duración total es $t$ y la oscilación en las unidades de ese lema es $D R/R_t$. Con $D\ge\delta$ y $U\ge-C_0(1+D)$ el lado izquierdo del umbral es al menos
$$
 kDX_l^2-C_0(1+\delta^{-1})DX_l
 \ge (k/2)DX_l^2\ge C_*N_l+(k/4)\delta X_l^2
$$
para $\sigma$ pequeña, pues $X_l\to\infty$ y $N_l=lX_l$. Se cubre la banda de toque, incluidas las caras de un salto, por $O_{C_0}(1+\sigma^{-2\Theta})$ celdas. La última exponencial absorbe esta unión y $e^{M N_l}$ para todo $M$ fijo. Vale también para una punta en esa banda. Ningún paso identifica $w_h$ con $h$.

Para el piso de $p_l$ se usan filas enteras a distancia a lo sumo uno del centro, con desajuste en el desplazamiento a lo sumo uno eligiendo las más próximas. Escapar exige $D\ge r_0/2$. Se descuenta el escape de $e^{-C N_l}$, absorbiendo un factor dos en el exponente. Para $q_l$ se cubren las salidas por las celdas anteriores con $C_0=10$ y se aplica (Derecha-libre). Para $q_l/p_l$ el factor de la unión debe ser absoluto. Tras descontar $D\ge r_0/4$, bastan 40 intervalos de partida de longitud $r_0/2$ en la ventana de longitud $20r_0$. La trayectoria dista del punto medio de uno de ellos a lo sumo $r_0/2$. Redondear la traslación a un número entero de filas añade a lo sumo $1/R$ y conserva la ley de la banda inicial. El resto se absorbe en $p_l$. El umbral de $\sigma$ admite dependencia en $r_0,l$, las constantes finales en los exponentes y en $q_l/p_l$ son comunes.

## 2. Niveles, certificados y condición exterior

N119, líneas 47–76, V188, líneas 38–59, V300, líneas 7–20 y 73–75. Con $N=N_{\lambda_0}$ y $x_l=-\log p_l$, si fallara en todos los pares la primera cota $q_J^2\le e^{-d'N}p_{\gamma J}$, la iteración exacta daría
$$
 x_{\gamma^m\lambda_0}>2^m x_{\lambda_0}-(2^m-1)(d'N+2\log C_1).
$$
Tomando $d'<d/4$, el paréntesis es $\le dN/2$ y el techo es $C'\gamma^{m(2-\omega)}N$. Como $\gamma^2=1.44<2$, un $m$ fijo da contradicción. Con $C_2=\gamma^m$ basta luego elegir $C_3>\gamma C_2$ con $d d_1 C_3^{1+\omega}>C C_1'(\gamma C_2)^{2-\omega}+d'$, donde $d_1,C_1'$ son los coeficientes de (Tasa-breve). Esto da el segundo término para toda la lista. Se fijan $m,C_3$ antes de reducir $\sigma$. Se admite elegir el primer $J$ válido según la ley, sin observar las marcas.

Los eventos de premio alto tienen certificados en un recinto finito cuando ambas puntas están restringidas, por monotonía de fila física. Todos los saltos se cobran y conservar la lista de cobros conserva la factibilidad. Agregar marcas sólo puede aumentar el valor de ese itinerario. La ocurrencia disjunta se estima en la ley ordinaria, antes de condicionar. El fallo de 3 implica $D\ge9r_0$, $|x|,|y|\le r_0+D$ y $U\ge-C'(1+D)$, luego se paga por excursiones. Para $p_0=p_{\gamma J}$ resulta
$$
 \mathbb P(2^c\cup3^c\cup4^c)\le C'e^{-d'N}p_0
$$
donde los números denotan los éxitos enumerados por N119. La excepción exterior al umbral condicional $p_0/4$ cuesta $4C'e^{-d'N}$. El único éxito que depende enteramente del núcleo es el primero, de probabilidad $p_0$.

Para 5, por cada sitio de salida se redondea la entrada de modo que siga en la ventana y su desplazamiento difiera del característico en a lo sumo uno. Para cada celda de llegada se piden puentes entre todas las parejas de dos ventanas propias de radio acotado. N076, líneas 51–60, da para el fallo
$$
 C_h(1+\sigma^{-2\Theta})
       [M^{-h}\sigma^{h\theta}+e^{-d\sigma S}] .
$$
Se toma $h\theta>a+2\Theta$ y se aumenta $S$ tras fijar $\sigma$. Markov al umbral $1/4$ da el segundo costo exterior. La asociación en el Poisson del núcleo con exterior fijo da $\mathbb P(1\cap5\mid\mathrm{ext})\ge3p_0/4$ y basta descontar $p_0/4$. Sería inválido restar directamente el fallo polinómico de 5 de una probabilidad exponencialmente pequeña. El mínimo de $p_0/2$ está separado de cero a $\sigma$ fija por §1. Los fallos 3 y 4 en el original cuestan menos que cualquier potencia prefijada de $\sigma$.

## 3. Comparación de perfiles y uso al cambiar de destino

N119, líneas 79–104, V188, línea 61, V300, líneas 53–75. Es crucial que $h_+$ sea la evolución original de $h_-$ y que se reste la misma ancla en ambos cortes. Con $w(z)=(1+|z|)^{3/4}$, la pérdida frente a $F+\gamma J$ para el candidato del núcleo es a lo sumo $1+C(1+2\cdot 2^{3/4})\le1+5C$. Para quien evita el núcleo el techo es $F+1$, pues la trayectoria sigue disponible con los mismos cobros. Una visita con punta exterior pierde al menos $9C(w(x)+w(y))$ frente a ese techo. Si ambas puntas están en $K_1$, la contribución ajena al premio de la losa es $\le F+1+2C\,11^{3/4}$. Así $U\ge\gamma J-19C-2\ge J$ para cada ganador y dos de ellos cobran una marca común. Las listas futuras pueden incluir valores $-\infty$ y se comparan todas las admisibles en el mismo éxito.

Con entrada original, 3 y 4 en la losa nueva limitan el aumento por $M+14C$. Para la disminución basta 5 si la llegada está en $K_1$. Fuera de ella, 3 en el original obliga a que todo ganador original evitara el núcleo. De ahí el control sobre **todas** las filas de salida. En una sucesión de reemplazos se compara primero con la evolución por los relojes nuevos desde la entrada original y se usa la contracción en supremo para la diferencia de entradas. Con espaciado $H$ el error físico acumulado antes de $j$ es a lo sumo
$$
 (M+14C) C B_j\,2^{-\theta H}/(1-2^{-\theta H})\le B_j
$$
una vez elegido $H$.

V150, líneas 22–26 y 58–66, V072, líneas 35–57, 83–95 y 99–141. Bajo las premisas de entorno y estabilidad allí pedidas, se aumenta $C$ antes de fijar $r_0,\zeta$. El centro de la franja está a distancia acotada de la característica en unidades de $R_j$ y $Y$ queda en el tercio central. Esto permite trasladar la cota con ancla común y aplicar (Salida-cercana) en todo $K_0$. Los sufijos inferiores hacia cero desde $K_1$ evitan las prohibiciones posteriores y preservan el valor en esa ventana. El segundo destino usa el prefijo de $Y$ hasta $.9$ y queda antes de las modificaciones siguientes. Sólo se necesitan las dos listas futuras originales así restringidas. La marca de encuentro puede quedar fuera del núcleo, pero cae en la losa y las dos puntas están en $K_1$. Eso alcanza para contar comienzos y centros desde el último encuentro.

La prueba exterior se impone a la lista determinista completa antes de elegir la franja. Su cardinal por centro e índice no crece al reducir $\zeta$. Cada prueba sólo mira la losa correspondiente, compatible con V155, líneas 91–102. Para una lista fija de $k$ franjas temporalmente disjuntas el resorteo tiene éxito condicional $\ge p^k$ en los exteriores válidos. Si $e$ es la probabilidad condicional de la selección original y $q$ la de inclusión por la enumeración nueva, dos sorteos independientes dan $eq\ge ep^k$. Esto basta sobre $\{e>0\}$, sin aplicar una ley de Poisson después de condicionar por la selección.

## 4. Encuentro simultáneo

N120, líneas 3–24, V188, líneas 90–96, V110, líneas 80–91. A tiempo $aS\ge1$, con $\rho_a=B_{aS}/B\le1$, N071, líneas 3–19, da en la duración completa
$$
 U\le C V\rho_a(1+|x|/\rho_a^2)^\xi-kD/\rho_a
    \le C' V a^{\theta(1-2\xi)}(1+|x|)^\xi-k'a^{-\theta}D .
$$
El parámetro de subintervalo propio está entre uno y dos. Para los dos tramos exteriores de longitud comparable a $S$, N076 y N078, líneas 3–9 de este último, dan los puentes y el techo lineal uniformes en $\sigma$ por un número acotado de celdas. Para la losa central basta que el coeficiente positivo sea menor que $\min(1,k)$ con $k$ el descuento del tramo de entrada. La condición sobre caminos que evitan el núcleo depende sólo del exterior y tiene probabilidad próxima a uno. Se intersecta **antes** del nuevo sorteo con la admisibilidad exterior de §2.

Una vez relleno, el piso $\gamma J-2C$ excede en más de una unidad ambos techos $2C+1$ y $2C$. Se deduce $U\ge\gamma J-4C-1\ge J$ en el tramo central para todos los caminos a tolerancia uno. El encuentro de cada pareja es así simultáneo. Para pasar a un punto común de todos los óptimos exactos, se ordena cada trayectoria óptima con la mínima entre las puntas mínimas y luego con la máxima entre las máximas. En una marca el ordenamiento puntual conserva la validez de los saltos unitarios y el número de posiciones en la fila actualizada justo después, por ende la suma de premios. Las puntas ordenadas siguen siendo las mismas y cada trayectoria ordenada sigue siendo óptima. La extremalidad da el encierro, incluso con puntas repetidas. Los extremos cobran una marca común, por lo que la posición posterior de todos los óptimos coincide allí. No se extiende ese último cuantificador a los casi óptimos.

## 5. Dos centros y dos cálculos distintos de densidad

N120, líneas 26–116, V188, líneas 64–87, V295, líneas 7–31 y 35–106. Sea $d=2m-1$. El $C_3$ uniforme de §2 permite fijar $H_0>20C_3+2$ antes de las alturas, y $l_*=\varepsilon/(100C_3)$ antes de $m$. Se fijan $m,\lambda,e,L'$ con las desigualdades de N120, luego $\sigma$, $b$, $\delta$ y finalmente $S$. En un componente designado $i$, sea $A_i$ el éxito del núcleo a nivel $\gamma J_i$, de probabilidad $p_i$. Las exclusiones por techo y certificados cuestan $o_\delta(1)p_i$. Se exigen sobre caminos contenidos en la banda de control. Partiendo el rango de $V_*$ desde $\gamma J_i$ en intervalos de longitud $\le\lambda$, se conserva una condición $E_i\subset A_i$ con
$$
 \mathbb P(E_i)\ge c_i p_i,\qquad
 c_i=[2(1+\lceil C_3\lambda_0/\lambda\rceil)]^{-1}.
$$
Se pueden cerrar los extremos del intervalo elegido. Los representantes se fijan por ley antes de seleccionar los prefijos de cada centro. No hay selección por valores observados. El primer representante supera $J_i$ en al menos cuatro y es inferior a $H_0$. El primer cruce del pedido por los representantes pequeños existe y el exceso es $\le\varepsilon/100$.

En los conectores $a\in[\sigma/(2m),\sigma]$, $bR/R_{aS}\le C$ por $b\le(\sigma/(2m))^{2\Theta}$. Se puede exigir para todas las parejas la pérdida $\le\lambda$ por (Puentes) y excluir simultáneamente el escape con $D\ge r_0/2$ por §1. Estas cotas son uniformes al variar $a$ en esa banda, aumentando $S$ por su mínimo. En los omitidos se necesita una sola pareja próxima al centro, con escape $D\ge b/2$ excluido ahora a $\delta$ suficientemente pequeña según $b$. Cada requisito cuesta a lo sumo un factor dos. Las conexiones se exigen por existencia de caminos confinados, de modo que las dos regiones espaciales son independientes. También lo son los trozos temporales. Así $E$ es local y su probabilidad tiene piso positivo a parámetros fijos. La concatenación pierde a lo sumo $d\lambda$.

**Fondo sin visitas.** En un componente con conjunto $I$ de centros designados y $o$ omitidos, complétense todos los núcleos designados con Poisson fresco. Para todo funcional no negativo $f$ del ambiente completado $N'$,
$$
 \mathbb E[f(N')\mid E]\le
 \frac{\mathbb E[f(N')\prod_{i\in I}\mathbf1_{A_i}]}
 {2^{-o}\prod_{i\in I}c_i p_i}
 =2^o\prod_{i\in I} c_i^{-1}\,\mathbb E_{\rm ord} f .
$$
Los demás trozos cancelan por independencia. El numerador retiene sólo los núcleos viejos, independientes del exterior conjunto y de las muestras frescas. En particular, para dos designados se pierde $1/(c_1c_2)$, para uno y un omitido $2/c_1$, para dos omitidos o un conector a lo sumo cuatro. Estos factores son independientes de $b,\delta,\sigma,S$. Toda trayectoria que evita los núcleos tiene el mismo valor en la completación. Por §4 el techo (Fondo) falla con costo arbitrariamente pequeño tomando $\sigma$ pequeña para los conectores y después $\delta$ pequeña para los componentes.

**Visitas con excursión.** La completación anterior no conservaría el premio. Aquí se divide por la probabilidad de todo el evento del componente. Para $l=20C_3$ todos los niveles de núcleo usados son $\le l$, y $N_{\delta S}$ es creciente. Aun con dos centros el factor es $\le C\exp(2C' N_l)$ por §1 y las fracciones retenidas. Un fallo exige $U\ge-L'D$, toque de una banda y $D\ge b/2$. La unión de las dos excursiones cuesta $o_\delta(1)e^{-M N_l}$ para $M>2C'$ fijo, con $b$ ya fijado. Se pagan por separado los $d$ trozos, número fijado antes de los parámetros pequeños, para dejar $\mathbb P(G^c\mid E)\le\pi$. El argumento no exige independencia de los fallos condicionados.

**Suma.** Los ganadores de $V_*$ son localizados, pues el techo de fondo en un extremo acotado es menor que $\gamma l_*$. Todo activo sólo cobra localmente en su centro y el excedente sobre el pedido es a lo sumo $\varepsilon/100+d\lambda+de(3+A)^\xi\le3\varepsilon/100$. Para un activo a nivel $H_i-1$, perder el primer cobro o hacerlo debajo de $J_i$ descontaría al menos cuatro antes de esos errores. El primer componente queda enteramente en su banda de control y el certificado de intersección se verifica allí, incluso entre ambientes que comparten esa construcción. Para un inactivo sin cobro localizado, $D_b\ge D$. Con algún cobro, $D\ge r_0-b$ y $D_b\ge D-mb\ge3D/4$. Además $M_0$ cubre la suma de representantes y errores locales de **ambos** centros, aunque el recorrido cambie de centro. Las condiciones de N120, líneas 93–99, dan $2de\le\varepsilon$ y $(3L'/4-L-de)D\ge M_0$ en el segundo caso. Al usar $|x'|\le |x|+D$ para las puntas intermedias se deduce (Inactivo) en ambos sentidos.

## 6. Precisar la última frase y verificar el uso en el empalme

N120, línea 118, V295, línea 108, V158, líneas 9–13 y 63–67. Para la región determinista que contiene los radios y su exterior $\mathcal O$, la independencia de $E$ da
$$
 \mathbb E\big[\mathbb P(G^c\mid E,\mathcal O)\big]\le\pi .
$$
La excepción a costo condicional $\sqrt\pi$ tiene medida $\le\sqrt\pi$. Se suman las excepciones de la lista finita antes de seleccionar la opción. Para dos exteriores buenos fijados, **se usa la misma muestra interior ordinaria dada la pareja**, con el mismo $E$ y las mismas decisiones deterministas en ambos experimentos. Bajo $E$ los dos errores suman a lo sumo $2\sqrt\pi$.

La mera identidad de interiores en un acoplamiento arbitrario no implicaría esa estimación dada la pareja. Por ejemplo sean $A,B$ dos vectores exteriores independientes de cuatro bits equiprobables y tómese como vector interior común $A\oplus B$, suma módulo dos coordenada a coordenada. Tiene la ley correcta dado cada exterior por separado y queda determinado dados ambos. Se realiza con Poisson usando en cada región cuatro intervalos disjuntos de intensidad $\log 2$ y sus bits de vacío, completando después según la ley condicional. Como prueba de la inferencia probabilística aislada, tómese $E$ seguro y como fallo que el vector común sea cero. Con $\pi=1/16$ cada exterior pasa el test individual, pero para $A=B$ el fallo dado el par vale $1>2\sqrt\pi$. La formulación anterior excluye esa lectura de la última frase sin pérdida en el uso previsto.

V165, líneas 44–56 y 59–80, V138, líneas 64–98 y 109–165. El radio $2e_a$ cabe en dos unidades propias de la losa media. El $p_c$ de §4 se fija para ese radio propio y nivel uno antes de elegir $a$, dejando variar el umbral de $S$. Las dos primeras losas breves usan configuraciones canónicas idénticas por traslación entera, igual pedido $H$ y los mismos parámetros. Las hileras mantienen distancia $\ge d_1>10r_0$. Los pedidos corregidos posteriores se redondean dentro de un intervalo compacto de valores fijado antes de $\pi,\sigma$. Las consultas posibles son finitas por los puertos y la malla de alturas. Dadas las dos muestras exteriores y la referencia que decide qué pedir, los nuevos interiores ordinarios se sortean independientemente de esa referencia. Hay dos eventos locales comunes y $2m$ privados independientes. Por tanto el piso conjunto es
$$
 (p_c/2)p^{2m+2}[1-2(m+2)\sqrt\pi].
$$
No se condiciona el éxito común de la losa media por el nuevo sorteo. Los requisitos de referencia de los conectores sólo se usan en tramos conservados.

En el cálculo determinista, el supremo del costo de omitir una losa en V138, líneas 131–136, sigue siendo finito con $\xi<\theta/8$, por el término lineal negativo. Tras la cancelación de conectores, un cruce pierde al menos nueve y el primero absorbe además la diferencia de los $M^\nu$. El error $E_0=3\lambda+10(m+3)\varepsilon_0<d/100$ deja $2E_0<1$ y fuerza el umbral de cobro común en las dos losas compartidas. La hija y las inserciones están en la losa media, de modo que las dos pruebas de premio no se modifican. El intercambio sólo necesita los encuentros por parejas antes y después de la palabra. El punto simultáneo de §4 se usa en los originales para situar la separación. Las dos conclusiones tienen exactamente los cuantificadores necesarios.

## Versiones y contraste posterior

V002, líneas 127 y 139–141, y V003, líneas 169–179, concuerdan con las cuentas anteriores. Los exponentes fijos de V002 corresponden a su régimen bajo (CU). En esta lectura sólo se usaron las estimaciones variables indicadas. Fechas locales de modificación en Santiago, UTC−03. Identificadores de VERSIONES.tsv y huellas verificadas sobre los archivos.

| ID | Fuente | Fecha y hora | SHA256 |
|---|---|---|---|
| N119 | [prueba/38_relleno.md](../../../avances/auditoria_kpz/prueba/38_relleno.md) | 2026-12-14 21:52:10 | `6e75dfbf408a2af266dc81706338544a992492363928588d3bb0f439a7f325dc` |
| N120 | [prueba/39_premios.md](../../../avances/auditoria_kpz/prueba/39_premios.md) | 2026-12-14 21:54:01 | `174342d34adb23bb9cb91508012c3ab8b9829cb14d23042eb0e29a33ce429eaf` |
| N017 | [prueba/01_modelo.md](../../../avances/auditoria_kpz/prueba/01_modelo.md) | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N068 | [prueba/22_escalas.md](../../../avances/auditoria_kpz/prueba/22_escalas.md) | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [prueba/23_puentes.md](../../../avances/auditoria_kpz/prueba/23_puentes.md) | 2026-12-14 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | [prueba/24_tramos.md](../../../avances/auditoria_kpz/prueba/24_tramos.md) | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N078 | [prueba/25_excesos.md](../../../avances/auditoria_kpz/prueba/25_excesos.md) | 2026-12-14 20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N092 | [prueba/32_derecha.md](../../../avances/auditoria_kpz/prueba/32_derecha.md) | 2026-12-14 21:18:07 | `cebbca950e542dcb7bff46ada2d2c78e7fc7d38ab105af7a4bbcf4b228744bb9` |
| V188 | [forma/relleno.md](../../../avances/objetivo_2/forma/relleno.md) | 2026-12-13 23:17:24 | `35a538d88fdc4ae93e57544c523271a227594da367cb53df29647c9d7f6a3a9e` |
| V300 | [objetivo_2/relleno.md](../../../avances/objetivo_2/relleno.md) | 2026-12-13 18:22:14 | `686a39c4fa109101f568cfa24f61b70cbf1e04736de2b507241f01e0590dcbae` |
| V295 | [objetivo_2/premios_locales.md](../../../avances/objetivo_2/premios_locales.md) | 2026-12-13 18:33:24 | `a3ccb369c6856656298500c311a4965466eab4223bc143a11019999fd1f633d8` |
| V110 | [objetivo_2/coalescencia.md](../../../avances/objetivo_2/coalescencia.md) | 2026-12-13 17:51:49 | `ac834cc15cdfcb10ec8a0f3b5bb040213bcfa8f755574729e61d9af975c4644c` |
| V150 | [forma/cambio.md](../../../avances/objetivo_2/forma/cambio.md) | 2026-12-13 23:42:17 | `715ea81cce729e5f52511ee7f9b7f073b924f23b0523cf87e569d6d1253f854e` |
| V072 | [objetivo_2/cambio_destino.md](../../../avances/objetivo_2/cambio_destino.md) | 2026-12-13 19:05:51 | `715753f6115f66fe34e9d1676ebf77a70601ea5097726c2292e61dd6819279ff` |
| V155 | [forma/coronas.md](../../../avances/objetivo_2/forma/coronas.md) | 2026-12-13 23:17:24 | `50c22f822cb8a8019fb855456b24131be227f10034ff64cff84b4cb15744092a` |
| V165 | [forma/empalme.md](../../../avances/objetivo_2/forma/empalme.md) | 2026-12-13 23:19:59 | `717e672781d807be286d75e30be9f2cc15319a97cc07a3e5b6e4748e92ccab57` |
| V138 | [objetivo_2/empalme.md](../../../avances/objetivo_2/empalme.md) | 2026-12-13 18:46:39 | `ee0986baa84dfd514e3db40a563b6f0be0ce5b49e33a4a872966f28568e90f43` |
| V158 | [forma/datos.md](../../../avances/objetivo_2/forma/datos.md) | 2026-12-13 23:18:14 | `65c9dce21ba3c3c408cc331a5bda09c38c0f8649fefaadab363462e49cf644f8` |
| V002 | [control/equilibrio.md](../../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md) | 2026-12-14 17:20:07 | `edcb723099e1a33349a00d6872d73fecdcfe1bbdd8d4abf27e2c97d99d1f59e7` |
| V003 | [control/forma.md](../../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md) | 2026-12-14 17:19:15 | `ccadfc8c44ba228af0475fd7231001cfd19b8e5b9beabaaef385eecb286b078d` |
