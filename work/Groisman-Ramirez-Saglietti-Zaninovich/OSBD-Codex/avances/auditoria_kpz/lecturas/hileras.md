# Segunda lectura de III.99 · Conectores, hileras y empalme exacto

14 de diciembre de 2026, America/Santiago.

**Dictamen.** Verifico N133–N135 para la afirmación de N131, líneas 3–24, antes de (CU). Las hipótesis de (Valor-medio) se obtienen en la referencia con los costos indicados. Los dos rellenos finales conservan sendas leyes ordinarias dado el **par** de exteriores. La identificación exacta sobrevive a todos los reemplazos y palabras admitidos. No encontré una brecha en esta implicación. El resultado no incluye la iteración de la transición marcada de III.100.

## Alcance y datos previos

Fijo un compacto interior de $r$, $c=v'(r)$, y la banda de N129, líneas 3–32. A igual índice $j$ y precio, $cS=2^j$ y los anchos son enteros. Trasladar de centro a centro lleva filas a filas y conserva subdivisiones, empates de redondeo y el conteo por fila con Lebesgue en tiempo. Uso $R=B_S^2$, $U=(W_{\rm cobros}+r\Delta i-v(r)\Delta t)/B_S$. Los máximos componen con $-\infty$ sin acceso, como en N017, líneas 7–22. El piso de $H^+$ sólo interviene en la estimación de momentos que se combina con un control separado del acceso.

Para $n\le n'\le 2n$ tomo las pruebas de N129 en índices comunes. Puedo dividir el presupuesto $\eta$ por un factor fijo para la conjunción de condiciones y ambas copias, porque $\log_2 n'\le \log_2 n+1$. Se conservan los dos enunciados de frecuencia de N129, líneas 43–48 y 121, en la separación ordinaria y en la marca bajo $\nu_n$ o $\nu_{n'}$. Las integraciones que siguen siempre son con Poisson ordinario fresco. Las constantes son uniformes en el compacto y los exteriores admitidos.

Se pueden excluir de los exteriores las excepciones nulas de simplicidad, cono finito y marcas en los cortes deterministas consultados. Se exige aparte el acceso a los destinos desde el anclaje como parte de la condición de alta frecuencia. Para cada precio y tamaños fijos hay sólo una familia numerable de celdas, opciones y cortes de hijas. Una modificación localmente finita del recinto acotado cambia finitas marcas. Para propagar desde su base al destino basta agregar a los conos originales los de las predecesoras de las nuevas marcas. El control simultáneo por prolongación de N017, línea 22, cubre tiempos de prueba variables. Los cortes en las marcas comunes se harán en su cara posterior.

## Referencia condicional y orden de elección

En N133, líneas 4–19, primero fijo $D,d$ con $0<d<1$, luego $0<\lambda<d/1000$, malla y $\zeta$, por N129, líneas 51–66. Elijo $d_2$ con holgura por N068, líneas 31–45, de modo que $2e_a R\le R_{2aS}$ para $e_a=d_2a^{2\Theta}$. El margen absorbe incluso un corrimiento de una fila al centrar la losa en su escala propia. N125, líneas 12–24, con radio dos y nivel uno da un $p_c>0$ **antes** de $a$. Al reescalar, el piso positivo puede ser pequeño. Sólo se usará que es no negativo. La reunión simultánea de los óptimos exactos está en ese enunciado.

Por N129, líneas 88–111, elijo $L$ para $p_0<p_c/100$ independientemente de $W$. Aumento $L$ y reduzco, si hace falta, el coeficiente de descuento para que el mismo fondo y enlaces rijan en el auxiliar medio salvo $p_c/100$. Para ello extiendo ese auxiliar en tiempo hasta un intervalo de duración $4S$ y uso N071, líneas 3–19, en las unidades de la madre. La comparación de escalas usa un factor fijo y $\Delta+1/S\le5$, por lo que se puede bajar la potencia $3\theta/4$ a $\theta/2$. Así se fija $L$ sin mirar $a$. Ahora tomo $a<1/20$ por N131, líneas 73–82. En la reunión con los tres fondos, todos los óptimos auxiliares de los pares pedidos quedan en $|x|<1/8$. Cada uno da un competidor en ambos ambientes efectivos. Sus ganadores alcanzan por ello el mismo piso, quedan en la misma banda y son también admisibles en el auxiliar. Hay igualdad de los conjuntos de óptimos. Para las salidas cerca de $\pm e_a$ la distancia es $>e_a$ con $r_0<e_a/10$. El premio del tramo final de longitud $2\beta$ está acotado inferiormente descontando el techo del complemento al piso cero. Basta tomar $\beta<a/10$ y luego $S$ grande con $2C_L(2\beta+1/S)^\theta<e_a$ para separar esas parejas en todo ese tramo.

En N133, líneas 21–30, el conector inicial tiene duración comparable a uno. Hacia $|x|\le1$, el enlace y el techo aplicados en dicha punta dan una entrada compacta y un piso uniforme para el máximo desde $f$. Una entrada de módulo $z$ da a lo sumo
$$
 D(1+z)^{3/4}+C_L-k(z-1)^+ .
$$
Se descartan todas las entradas fuera de un mismo compacto. Queda fijado $A_0$ para $|V|$ y $0\le M^\nu\le A_0$ antes de $m$. En el último conector el tiempo es $b-\sigma\in[b/2,b]$. Para $h=|z-y|\ge\zeta/2$ y $|z|\le D+1$, el valor con precio de salida es a lo sumo
$$
 C_{D,L} b^{\theta/2}+D(2+D+h)^{3/4}-k b^{-\theta}h .
$$
El cociente de los términos positivos más $D+1$ por $h$ está acotado en ese rango. Esto permite trabajar en un intervalo compacto de $b>0$ pequeños. Para $h\le\zeta/2$, $r_0<\zeta/4$ deja margen hasta el borde del puerto. El techo da error $\le\lambda$ y el precio varía $\le\lambda$. El enlace hacia adelante pierde $\le\lambda$ y oscila $\le C_{D,L} b^{3\theta/2}<\zeta/2$ por los dos signos en la misma punta. Queda margen dentro de $3\lambda$.

En N133, líneas 34–54, la separación de centros de un nivel es $\ge d_1=\min(2e_a,d)$. Un cruce paga un desplazamiento de al menos $d_1-2r_0-C_D/m-O(1/R)>d_1/2$ con $r_0<d_1/20$. El techo es $\le C_{D,L} m^{-\theta/2}-k m^\theta d_1/2$ para $\sigma$ suficientemente pequeña y $S$ grande. Puedo llevarlo por debajo de $-10-2A_0$. Para el mismo signo la duración física $t$ satisface $t\asymp S/m$ y el desplazamiento en unidades de $R_t$ es
$$
 O_D((m^{-1}+R^{-1})m^{2\Theta}) .
$$
Está en un compacto independiente de $m$ por $2\Theta<1$, tomando $S$ grande después de $m$. En cada completación ordinaria, N076, líneas 53–60, y N068 dan para el fallo del acceso o del tope de módulo uno en unidades de $B$
$$
 C_D e^{-d_D t}+C_{D,h}(B_t/B)^h
 \le C'_{D,h}m^{-h\theta}.
$$
Con $h\theta>2$ hago $4m$ veces este costo menor que $p_c/100$. Las fechas y los puertos están fijados por los exteriores antes de muestrear. Ninguna unión aquí se toma sobre una lista elegida con los puentes. A $\sigma=0$ cada fecha es afín no constante en $(s_0,b)$. Evitar las rectas de coincidencia da tres opciones con una separación positiva entre fechas de opciones distintas, de la que se guarda al menos la mitad para $\sigma$ pequeña.

En N133, líneas 59–70, fijo $\varepsilon_0<\lambda/[100(m+3)]$. Las duraciones requeridas están en un compacto separado de cero, incluidos los prefijos de largo $\ge\beta/2$. N073, líneas 12–27, permite exigir para cada auxiliar acceso, piso uniforme y módulo $\varepsilon_0$ simultáneo en ambas puntas. Puedo tomar el radio de la prueba mayor que $2r_0+2/R$ reduciendo $r_0$ y aumentando $S$. El máximo inicial sobre la lista compacta de entradas conserva ese módulo en la salida porque cada sumando lo posee. N071 y los pisos confinan todos los óptimos auxiliares. Tomo estos costos adicionales con suma $<p_c/10$ y luego $W$ mayor que los radios obtenidos, $D+4$, cuatro y el mínimo de (Hijas). Agrando $W$ para que todo camino entre las puntas consideradas que salga del recinto tenga, por el fondo efectivo, un techo estrictamente inferior al piso auxiliar. Así se transfieren los valores y módulos. En particular se satisfacen N131, líneas 84–87.

Para justificar el cálculo, dados los dos exteriores se sortean sus interiores ordinarios compartiendo la franja de N133, línea 8. Para cada conector se reemplaza provisionalmente el exterior espacial con Poisson independiente, con una sola completación central. Cada auxiliar tiene la ley ordinaria dado el par. Cada fondo efectivo usa la integral ordinaria del exterior respectivo. Descontando fallos sin condicionar en la reunión queda al menos
$$
 p_c-2p_0-p_c/100-p_c/100-p_c/10\ge p_c/2 .
$$
Al sustituir las losas breves retengo sólo las conclusiones en conectores. Sería inválido conservar el techo global a través de las losas de premio alto.

## Segundo sorteo y prueba determinista de las hileras

En N134, líneas 4–27, $|Z^-|\le 2D$ y las ventajas para $P$ del signo menos y para $Q$ del signo más valen ambas $[(P-Q)(p)-(P-Q)(q')]/2\ge d/2$. Los pedidos redondeados difieren de $H$ en a lo sumo $C_0=A_0+2D+3$. Uso N125, líneas 26–47 y 118, con descuento uno, tolerancia $\varepsilon_0$, centros sin redondear para las bandas y filas más próximas para evaluar los conectores. Se puede reducir el radio a la mitad para absorber el redondeo en ambas caras.

Verifico primero que $H$ se pueda elegir antes de $\pi,\sigma$. Trabajo en los éxitos de los eventos de premios y también en las versiones con sustitución de N131. Para cada signo tomo los activos testigos y conecto sus extremos por máximos. En N134, líneas 31–42, los errores en unidades de $\varepsilon_0$ son uno para la entrada, $1+3$ para el medio por el módulo y (Valor-medio), $m$ para los conectores restantes de la hilera, $m+2$ por los activos y $m$ por sus redondeos. Por tanto se consigue
$$
 A_\nu-E_0,\qquad A_\nu=V+(m+2)H+Z^\nu+P_e(T^\nu),\qquad
 (3m+7)\varepsilon_0+3\lambda\le E_0=10(m+3)\varepsilon_0+3\lambda<d/100 .
$$
He usado que el descuento de $M^\nu$ se hace exactamente una vez y que cada $U_l^\nu$ se resta en el pedido del nivel de llegada.

Un camino sin visita al recinto, contando ambas caras, conserva el techo exterior $D$. Para los demás, sea $Z$ el máximo del módulo transversal. Si hay $b_*$ losas activas su suma de oscilaciones es a lo sumo $2(m+2)$. La suma de las oscilaciones de los tramos restantes es al menos $[Z-W-2(m+2)]^+$. Cada uno conserva descuento $\ge k'>0$ por (Inactivo), el fondo de conectores o N131, líneas 62–68. Esto da en N134, líneas 47–62, el mayorante $b_*(H+C_0+1)+C''$, donde
$$
 C''=\sup_{Z\ge0}\left[2D(1+Z)^{3/4}+C'(1+Z)^\xi-k'[Z-W-2(m+2)]^+\right]<\infty .
$$
$C',k'$ usan sólo datos ya fijos. Tomo $H\ge H_0+C_0$ con $(m+2)H-A_0-3D-E_0$ mayor que $D$ y que $(m+1)(H+C_0+1)+C''$. Todo ganador debe ser activo en las $m+2$ losas.

Para N134, líneas 66–77, pongo $\chi_l=\mathbf1_{\nu_{l-1}\ne\nu_l}$ y $J=\sum_l\chi_l$. El premio efectivo del conector $l$ menos $U_l^{\nu_l}$ es a lo sumo $\varepsilon_0$ si $\chi_l=0$ y a lo sumo $-9-2A_0$ si $\chi_l=1$. Para $\Lambda$ la suma de los descuentos desde los pedidos redondeados más $\varepsilon_0$, todos no negativos, obtengo
$$
 \mathrm{valor}\le A_{\nu_m}+E_0-\Lambda-(9+2A_0)J
                         +M^{\nu_0}-M^{\nu_1}.
$$
La diferencia de $M$ es $\le A_0\chi_1$. Cobrar sólo nueve por cruce antes de tratar ese término dejaría abierta una ganancia si $A_0>9$. Se conserva la pérdida adicional al cambiar **en el paso uno**. Si el primer cambio llega después, el término ya vale cero. Comparar con el candidato del mismo signo terminal da $\Lambda+9J\le2E_0$ en todo ganador. Así $J=0$ y cada premio supera su pedido menos uno. La ventaja $d/2>2E_0$ impone la hilera correcta incluso en las pruebas con palabra.

Fijado $H$, enumero por opción todos los niveles, pares admisibles de puertos y pares de pedidos redondeados en $[H-C_0,H+C_0]$. El número está acotado antes de $\pi,\sigma$. En las dos primeras losas uso idénticas elecciones de construcción de N125 transportadas de la celda canónica. Pido N129, líneas 113–119, para toda la lista de una sola vez, tomando $\pi$ pequeño también para $2(m+2)\sqrt\pi<1/2$, y después $\sigma$ pequeño fijo. Cada exterior admite al menos dos de las tres opciones. La primera común se conoce antes de sortear la referencia.

Condiciono en ambos exteriores y toda la referencia con auxiliares. En el éxito de referencia los pedidos de la lista están fijados. Se sortean las losas breves frescas con ley ordinaria incluso al fallar la referencia. En las dos primeras hay un solo $E$ por losa y en las demás dos independientes, uno por ambiente. Hay independencia entre losas. Resulta probabilidad $\ge p^{2m+2}$ para todos los $E$. Al imponerlos, cada fallo de $G$ cuesta a lo sumo $\sqrt\pi$ porque el resto de los $E$ pertenece a sorteos independientes y los relojes exteriores de la losa están fijos. En los sorteos compartidos se pagan ambos fallos de $G$. En consecuencia
$$
 p_*=(p_c/2)p^{2m+2}\big(1-2(m+2)\sqrt\pi\big)>0 .
$$
Las consultas sólo deciden qué evento verificar. El sorteo fresco es independiente de la referencia dado el par y se conserva también al fallar. Por producto con los conectores, cada relleno final tiene la ley ordinaria dado el par. Una ley marginalmente correcta dado cada exterior por separado sería insuficiente para este cálculo.

## Dos empalmes exactos

En N135, líneas 4–6, cada segmento medio de un ganador original es óptimo entre sus puntas, de radio $\le2e_a$ por actividad. Dentro de cada ambiente los dos elegidos inferiores coinciden en el tercio medio. Por N107, línea 50, y N111, líneas 15–19, comparten el pasado hasta cada encuentro. Al estar separados en las últimas $2\beta$ unidades, la separación tiene margen al menos $\min(2a/3,2\beta)>\beta$. El techo medio confina ambas caras al radio $1/8<w/2$.

Entre ambientes, para el mismo destino relativo, los dos elegidos cobran una marca común en cada una de las dos primeras losas breves por N125, línea 42. Se corta en la cara posterior de cada una. Los segmentos son trasladables en ambos sentidos por actividad y confinamiento. Una diferencia estricta de premios mejoraría al menor. Con premios iguales, cualquier desigualdad de posiciones en alguna cara contradice la minimalidad puntual de uno de los elegidos al sustituir su segmento. Así coinciden los caminos en la losa media para cada destino relativo y por tanto coinciden la fecha y la fila inferior de la separación.

Para N135, líneas 8–17, reduzco $q$ al final. El margen temporal $5q/2<\beta/2$ y el radio adicional $(W+1/2)R_{qS}/R+2/R<1/2-1/8$ bastan junto con las cotas de N131, líneas 26–98. En particular $B^{-1}+q^{-\theta}/R=O(q^\theta)$ a $qS\ge1$. Para cada reemplazo admisible **común**, el vacío y todas las palabras conservan la hilera y el confinamiento. Comparo para cada destino un ganador en el fondo nuevo de la primera copia y uno con palabra $\omega$ en la segunda. Los cobros comunes vuelven a encerrar la palabra. Traslado el segmento abierto a izquierda y cerrado a derecha entre caras posteriores, **incluida la palabra con su orden**. Este intercambio conserva la suma de premios y deja intactos los extremos y los datos de borde. Da
$$
 F_1(\varnothing)+F_2(\omega)\le F_1(\omega)+F_2(\varnothing).
$$
La inversa usa ganadores de los dos problemas de la derecha y puede usar otros encuentros. Se cancelan las anclas al restar y se multiplica por el mismo $B$. Si $F$ se mide en unidades de la madre, para $l=i+1$ N036, líneas 19–33, identifica $X=B[F(li)-F(l)]$ y $d=B[F(il)-F(li)]$ en unidades originales. Coinciden en ambos destinos. Aplicando N036, líneas 51–57, y N059, líneas 3–18, coinciden $I_{ab}$ y $B_{ab}$. Todo es determinista en el éxito para cada ensayo admisible, excluidos los tiempos de marcas del fondo. No se condicionó en que la separación persista ni en las pruebas de la hija.

**Intento de refutación.** Un error de una unidad entera bastaría para romper la conclusión si sólo se usara (Valor-medio). Con destinos $0,1$, sin marcas futuras relevantes y alturas de filas $-1,0,1$ iguales a $(0,0,0)$ o $(0,0,1)$, los incrementos entre ambos experimentos difieren a lo sumo en una unidad para cada palabra. En ambos $X=(1,0)$, pero $d=(0,1)$ o $(0,0)$ respectivamente. Los pesos $(I,B_{01})$ son $(1/2,1)$ o $(0,0)$. Esta objeción a usar una aproximación desaparece por el doble intercambio.

## Contraste y versiones

Tras la reconstrucción contrasté V165, líneas 3–80, V138, líneas 85–165, N136, líneas 5–48, V002, líneas 139–145, y V003, línea 179. Las escalas de las versiones bajo (CU) no se usan. Los insumos de esta lectura son las estimaciones anteriores en los alcances citados y N131 para la sustitución. El paso de la referencia al segundo sorteo, el costo del cruce inicial y la recuperación exacta se verificaron directamente.

Fechas de modificación en America/Santiago, UTC−03. Los códigos remiten a VERSIONES.tsv.

| Código | Archivo | Fecha local | SHA-256 |
|---|---|---|---|
| N131 | 45_sustitucion.md | 2026-12-14 22:12:13 | e0e49d39dfbf6225bfeb841b8e96361457dcbf1054512730a22b3dce9be2fe6d |
| N133 | 46_conectores.md | 2026-12-14 22:15:16 | 56a738f6d3dae2844efdcfa7eef9c36cdabf96e7ffd69320cfa3256d75d3c5f2 |
| N134 | 47_hileras.md | 2026-12-14 22:16:16 | fb2469c572d3d46228a27c75de17a7ad7f8e6ccf04efb7ca584673eebc56973b |
| N135 | 48_empalme.md | 2026-12-14 22:16:43 | e671d5d1fe6297008f62c0a82cf97a4945c1433e7e96a033718e65d6b46cdcb7 |
| N017 | 01_modelo.md | 2026-12-14 18:43:33 | 93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9 |
| N036 | 09_intercambio.md | 2026-12-14 19:04:10 | e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb |
| N059 | 17_contactos.md | 2026-12-14 20:30:07 | 054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6 |
| N068 | 22_escalas.md | 2026-12-14 20:46:50 | c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae |
| N076 | 23_puentes.md | 2026-12-14 20:56:07 | adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099 |
| N071 | 24_tramos.md | 2026-12-14 20:50:43 | 8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a |
| N073 | 26_cuatro.md | 2026-12-14 20:54:22 | cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9 |
| N107 | 33_ramas.md | 2026-12-14 21:39:00 | bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3 |
| N111 | 34_palabra.md | 2026-12-14 21:41:55 | ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6 |
| N125 | 39_premios.md | 2026-12-14 21:58:39 | 9fd6dc7502382f2aef056436c35d594eb9e71b94fb06e3d3294b36aac0695862 |
| N129 | 44_datos.md | 2026-12-14 22:08:29 | c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607 |
| V165 | avances/objetivo_2/forma/empalme.md | 2026-12-13 23:19:59 | 717e672781d807be286d75e30be9f2cc15319a97cc07a3e5b6e4748e92ccab57 |
| V138 | avances/objetivo_2/empalme.md | 2026-12-13 18:46:39 | ee0986baa84dfd514e3db40a563b6f0be0ce5b49e33a4a872966f28568e90f43 |
| N136 | avances/auditoria_kpz/lecturas/hija.md | 2026-12-14 22:17:40 | 2f21842414f66c4ab1c5303cae125c50746adead0106ecae4c88bf96b552f771 |
| V002 | CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md | 2026-12-14 17:20:07 | edcb723099e1a33349a00d6872d73fecdcfe1bbdd8d4abf27e2c97d99d1f59e7 |
| V003 | CONSOLIDADO_DENSIDAD_FIJA/control/forma.md | 2026-12-14 17:19:15 | ccadfc8c44ba228af0475fd7231001cfd19b8e5b9beabaaef385eecb286b078d |
