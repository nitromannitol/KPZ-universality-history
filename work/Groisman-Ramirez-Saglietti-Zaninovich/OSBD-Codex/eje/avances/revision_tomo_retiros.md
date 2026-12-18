# Revisión de la integración del tomo XXIII

**15 de diciembre de 2026. Dictamen favorable.** La versión recompilada de *La frontera de dos grupos de visitas* incorpora las dos precisiones solicitadas para la portada. La pareja son dos filas consecutivas, una a cada lado del corte. El resultado con centro exacto presupone crecimiento determinista de ambas escalas hacia infinito. Verifiqué las dos precisiones en las fuentes y en las páginas 1–2 del PDF. No encontré una objeción pendiente a la integración.

## 1. Versiones cotejadas

Huellas SHA-256 de los entregables y sus fuentes.

* [manuscrito_retiros.md](manuscrito_retiros.md) `30492a9238df3f74e46b97188e66fb88099e3333bed7fd241ec9abe191f76afd`
* [manuscrito_retiros.tex](manuscrito_retiros.tex) `d041590e3dec4d1927bf0e5c440bbb0cf8f56d655107ac2dc8d30a4c262a18a2`
* [manuscrito_retiros.pdf](manuscrito_retiros.pdf) `63597d302284e2a6ec9a97a2d0f281b4ba50b44d80f213fb4b212637d29ada1c`
* [portada_retiros.md](portada_retiros.md) `9118487f78a3f5e62d6308b0ee16df620b5e939714801b6be915f74073105b15`
* [tomos_eje.py](tomos_eje.py) `7f837d67c89cd32f530caa611b6ebe1d91e11e071bbd436af9510fa0c4baf858`
* [consolidar_general.py](consolidar_general.py) `205f35b3774ac917112dde9b832382cbecb13c4f8a2d623f51602c61adb76904`
* [balance_405.py](balance_405.py) `1725834542b186965ef80e048c5746f06d5d5db6a5c33b36655bd2eadf4193a5`

La huella completa de cada nota coincide con la indicada en el dictamen respectivo, y la del programa con la recogida en la revisión de [405]. En la tabla doy los primeros 16 dígitos de cada huella.

| Nota | Revisión | Inicio en PDF |
|---|---|---:|
| [400](400_pareja_del_corte_con_las_exigencias_exteriores.md) `d9c2b565480d9355` | [Dictamen](revision_400.md) `2a06219175e0eab8` | 5 |
| [401](401_centrar_la_duracion_en_un_perfil_exterior_al_nodo.md) `a9859d51dae53c01` | [Dictamen](revision_401.md) `99ba7f78249912ea` | 7 |
| [402](402_inversion_de_la_duracion_con_pago_en_la_entrada.md) `68f174f12f7a4373` | [Dictamen](revision_402.md) `9e1d9a40f4394322` | 10 |
| [403](403_bandas_a_la_distancia_de_las_dos_omisiones.md) `fd5250c84aa14519` | [Dictamen](revision_403.md) `afd39ba5c655f715` | 13 |
| [404](404_una_omision_en_la_cara_opuesta_a_la_malla_de_duracion.md) `a776d5c2203386fe` | [Dictamen](revision_404.md) `d0d0a3b8d851ded5` | 15 |
| [405](405_tres_correcciones_hasta_orden_79_sobre_34.md) `a3b76872b2ca2177` | [Dictamen](revision_405.md) `f0c951cad0c37702` | 17 |

Revisé la fidelidad a esas versiones y el alcance de las remisiones. Tomé como entradas las demostraciones con dictamen favorable. Repetí por separado la verificación racional del balance.

## 2. Portada, signos y dominios

La afirmación del resumen es [405, (1)] con la pérdida arbitraria $\epsilon>0$. En [265, (1)], $T$ es el opuesto de la suma normalizada de medias de las interacciones entre filas no consecutivas con las intermedias exigidas. Se controla $|T|$, sin sumar los valores absolutos de esas interacciones. La raíz ordinaria tiene $M=\lceil\ell^{120}\rceil$ filas independientes de Poisson de tasa uno y duración $M\ell$. La uniformidad corresponde a intervalos deterministas $U$ de $\lceil\ell^{60}\rceil$ filas con márgenes al menos $M/5$. El bloque diádico de orden $\ell^5$ que usa [405] es auxiliar.

La interacción se resta al reunir las pérdidas y la pérdida se resta del libre al recuperar la forma. Resultan los signos $-\kappa/\ell$, $+b_P/\ell^{3/2}$ y $-c_{\rm fis}/\ell^2$. La remisión en *Dependencias* a [161, §1] y [149, (1)] justifica $c_{\rm fis}=c_{\rm ind}-J_*>0$. Queda abierto el término total de orden $5/2$, incluido el efecto del logaritmo en [265, (2)] al retirar las contribuciones que aún contiene aquel centro.

La pendiente $\widehat b_\ell=1+\ell^{-1/2}+\kappa\ell^{-2}$ se obtiene de [115, (2)] por separado. De $79/34+1/2=48/17$ se recupera el término $k^{2/3}\ell^{-48/17+\epsilon}$ en la distancia de Kolmogórov de [405, §5] por [75, (1)] y [63, (1)]. En el campo se añade $K^{1/3}\ell^{-2+\epsilon}$ al término análogo con $K$. En la carta física se usa $j-i$ efectivo en ambos centros, de modo que el multiplicador de la diferencia de pendientes es $T(t-s)-\ell(j-i)=O_{\mathcal C}(\ell K^{2/3})$. Las condiciones son $2\nu/3<48/17$ y $\nu/3<2$. Así $\nu<72/17$ da el rango $0<a<72/89$ fijo para $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$. La igualdad queda abierta.

Se preserva la convergencia en probabilidad uniforme en compactos de $s<t$ del acoplamiento de [87] con las opciones de [375, §5]. El paisaje aparece sin reflejar en perfiles y visitas, con ambos argumentos espaciales reflejados en tiempos físicos. La afirmación sin restricción de grado corresponde a [326, §§1–3] con centro exacto y el reemplazo de la identificación en [376]–[377]. La tasa citada del tomo XXII corresponde a la semilla en unidades de la dirección, con piso en [399, (2)] y control del fallo de acceso para el crudo. La portada mantiene separados estos alcances.

## 3. Pasos que conectan los capítulos

* [400] controla la esquina baja con conjuntos previos deterministas. Su (4) era una condición para la suma. [405, (2)] la satisface para $\Gamma=25/51$, con $q=11/6+\Gamma=79/34$. Cada pareja se cuenta en su hoja o en el único corte que la divide, dentro de cada bloque de altura $R_{\rm alto}$. La pérdida de fronteras entre bloques subsiste.
* [401] conserva $b_0/b$ en la diferencia de interacciones, con $R\ge\ell$ y las hipótesis de [373]. El perfil exterior se emplea en la lectura de duración. [402] trata la inversión para $H>\ell$ con pago de entrada, mallas deterministas y duración en $J$. En ambos pasos se acota el módulo de una media. Se mantienen las restricciones específicas de cada inversión.
* [403] aplica a dos intervalos previos exteriores deterministas. Con $\rho=3/4$, $\eta=1/1000$, el máximo $1+x=42/17$ es menor que $2+2\rho/3-\eta$. [404] usa $H\le\ell$ y cargos nulos. Los dos nuevos factores $q_H$ de la primera línea de (1) acompañan a $(e/s_m)^4$ y a $U'_e$. Se trasladan a [405, (6)] mediante $Q_H$, sin extenderlos a $U_d$.
* La precisión de *Dependencias* sobre [374, (2)] evita trasladar las antiguas restricciones de $x,y$ a todo el nuevo intervalo de etapas. La referencia da la identidad telescópica. Los márgenes para las estimaciones se verifican en [405, §§2–4], incluida la extensión de [389] en §3.

## 4. Fidelidad textual, tabla y PDF

Comparé directamente cada capítulo con su nota. Tras ajustar títulos, niveles, fecha, viñetas y delimitadores de capítulo, sólo cambian la ubicación de tres etiquetas fuera del entorno alineado, en [401, (2), (4)] y [405, (4)], y las dos líneas largas. En la página 7 se corta la fórmula después de $q_h=h/\ell$ y se conservan los techos de $b,b_0$, $\theta=b_0/b$ y $T_d\le1$. En la página 21 las pendientes de $D,z,J,E,z_e$ siguen siendo $5/12,-5/6,-3/4,-1/3,-2/3$ en ese orden. El resto coincide. La portada coincide con el inicio del Markdown. Pasan la verificación de las fuentes y el control de PDF de `python3 -B avances/tomos_eje.py retiros --verificar --pdf`. Cotejé las 62 fórmulas separadas, las 691 en línea y las 28 etiquetas entre Markdown y TeX.

Las 27 ternas de uso, potencia relativa y máximo de [405, §4] son idénticas en Markdown y TeX. Comparé los máximos extraídos del PDF con la tabla y con el cálculo independiente a partir de los productos del §3, usando racionales en 34 casos de vértice y 472 evaluaciones de costos. Coinciden también con el programa. Los ceros son las filas 2, 3, 9, 10, 16 y 17, contando desde *Paso de malla*. Se conservan $\max z=-1/51$ y el margen estrecho $-7/40800$ de la alejada de las etapas.

Inspeccioné la representación de las 22 páginas. La tabla queda entera en la página 21, sin cortes ni solapamientos. El índice de la página 4, los seis enlaces del índice Markdown y los marcadores del PDF conducen a los capítulos correctos. Verifiqué los 343 rectángulos de enlace y sus destinos. Las 240 citas numéricas cubren 52 capítulos distintos. Las 19 citas internas van a los capítulos de este tomo, las 221 anteriores a la ficha del tomo correspondiente en la página 3. Siete citas divididas en dos líneas generan un segundo rectángulo al mismo destino. Los otros 96 rectángulos corresponden al índice y a la navegación. Las 13 fuentes están incrustadas. La extracción automática de texto con pdfplumber representa ciertos símbolos extensibles de la fuente txexs mediante identificadores de glifo. En la representación gráfica aparecen correctamente. Para reproducir las fórmulas se dispone del TeX cotejado.
