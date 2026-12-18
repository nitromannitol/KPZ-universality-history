# Revisión independiente de [289] · Leyes límite y equilibrio con reloj variable

**15 de diciembre de 2026 UTC. Dictamen favorable con [288] como insumo.** Revisé [289](289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md), SHA-256 9b4c417df89128ae2950c180a232b1dffe13fbf323f2c13bf916095dfe65883e. Se sostienen (1)–(4) para cada límite subsecuencial indicado. Alcanzan para las hipótesis del candidato de [70, líneas 1–42](../../avances/auditoria_kpz/prueba/70_interfaces.md). No encontré una brecha. La identificación con el paisaje aún requiere el lado de referencia, el argumento de comparación y el paso de transiciones a campo. No se deduce de esta nota un equivalente absoluto de $B_p(T)$.

## 1. Alcance y versiones

Los identificadores siguientes son prefijos SHA-256. Tomé de [288, §1](288_compacidad_del_campo_con_escala_de_radio_finito.md), 3b68188679ed1aad, la definición del campo, el ajuste en $C_{\rm loc}(\mathcal D)$, la aproximación uniforme en probabilidad y el acceso simultáneo en cada compacto. Su [revisión separada, §6](revision_288.md) es favorable a esa versión. Se usa el ajuste a lo largo de sucesiones con ambos parámetros divergentes, con umbral que depende del compacto para cada estimación. Basta esa aproximación con el convenio de $-\infty$ fuera del acceso para los usos de composición, evolución y localización. Para el paso de momentos en (2) se puede trabajar con el piso.

Cotejé [282, (1)–(4)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, [285, (5)–(7)](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00, [286, (1), (3) y §2](286_cotas_simultaneas_de_tramos_con_reloj_variable.md), e6572efdd3fd8256, y [287, (1)](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md), a4f395a2b61a147b. En relación con las versiones de los dictámenes de [286](revision_286.md) y [287](revision_287.md), los enunciados vigentes permiten el umbral de $M$ según el orden de momento y especifican el desplazamiento determinista común de las ventanas. Los usos de [289] respetan esas condiciones.

En la línea de densidad fija consulté [01, Geometría y acceso y (Caminos)](../../avances/auditoria_kpz/prueba/01_modelo.md), 93ea5f5cd5d0db5a, [60, líneas 200–218](../../avances/auditoria_kpz/prueba/60_compacidad.md), 8d40c343c8410f87, [70, hipótesis](../../avances/auditoria_kpz/prueba/70_interfaces.md), 1cf4752eab6f1feb, [74](../../avances/auditoria_kpz/prueba/74_osbd.md), 408431ab65a73087, y [75, líneas 60–72](../../avances/auditoria_kpz/prueba/75_tubos.md), b8f4c029dc71e30d. Cotejé el alcance de las lecturas de [compacidad](../../avances/auditoria_kpz/lecturas/compacidad.md), 61580b5457ffcc7d, y [aplicación a OSBD](../../avances/auditoria_kpz/lecturas/osbd.md), 78ce06ab8ee387bf. Los argumentos adaptados aquí evitan importar las cotas interiores sobre $v''$ y $\chi$. La verificación de (1)–(4) tampoco usa el teorema de comparación.

## 2. Composición, independencia y traslaciones

Denoto por $G_T$ el campo de [288, (1)] sin piso. El crudo satisface la composición exacta para todo corte, pues los intervalos se cuentan abiertos a izquierda y cerrados a derecha. La fila de empalme es la posterior a la marca de corte, si la hay. El cono finito desde un destino prolongado hasta el extremo derecho de la losa permite tomar esta propiedad simultáneamente, por intersección sobre filas. Tanto el avance como la duración se suman. En el corte $u$, cada entero $k$ tiene representante $z=(k-C_M(p)Tu)/(2R)$. Se obtiene la desigualdad de (1) para cada sextupla fija por el acceso y la aproximación, y luego para todas por densidad numerable y continuidad.

En un compacto de quíntuplas con $s<u<t$, ambas duraciones macroscópicas están separadas de cero. Se puede cubrir los tiempos por una losa fija en las unidades macroscópicas, trasladando el ancla de filas al entero inferior de la característica en el borde inicial. Con las unidades $B,R$ autorizadas en [286, §1], las coordenadas resultantes son $2x,2z,2y$ con errores $O(1/R)$. El peso en $x$ para el primer tramo y en $y$ para el segundo deja los términos positivos acotados en probabilidad uniformemente. Los descuentos dominan un múltiplo de $|x-z|+|z-y|$ salvo error acotado. Por tanto la suma cruda es a lo sumo $Z-k_0|z|$ simultáneamente, incluso al dejar libre $z$. Con $z=0$ hay acceso simultáneo y un minorante ajustado por [288]. Esta comparación excluye todos los ganadores exteriores a un intervalo determinista $[-L,L]$ con probabilidad de fallo de límite superior arbitrariamente pequeña.

Para el paso al límite, sea $D_L$ el supremo en el compacto del defecto absoluto de la composición restringida. Es continuo en el campo por estar los tres dominios de evaluación en compactos. En el éxito de la localización y del acceso, $D_L$ de la interpolación se acota por tres veces el máximo error local. Así, para $L$ elegido con fallo $\varepsilon$ y cada $h>0$,
$$
 \Pr\{D_L(A)>h\}
 \le\liminf\Pr\{D_L(\widetilde F_T)>h\}\le\varepsilon .
$$
Al bajar $h$ a cero queda igualdad con un máximo alcanzado en $[-L,L]$ salvo el mismo fallo. Con la desigualdad para todo $z$ ya probada, basta tomar una sucesión de $L$ enteros para fallos decrecientes a cero y agotar las quíntuplas por compactos. Se obtiene el máximo irrestricto simultáneo. No hace falta postular la existencia previa de geodésicas del límite.

La independencia se verifica en listas finitas sobre los crudos. Incluso en losas contiguas la convención de extremos evita compartir marcas. Los valores de una interpolación pueden usar marcas de losas vecinas, pero el error sobre las evaluaciones fijas desaparece por [288]. La ley producto pasa al límite y la continuidad recupera las restricciones completas mediante redes numerables. Para una traslación $(a,b)$ se trasladan las filas por $\lfloor C_M(p)Tb+2Ra\rfloor$ y el tiempo físico por $M^2Tb$. Cada piso difiere del deseado en a lo sumo una fila, reproducible con desplazamiento espacial $\le 1/(2R)$. La aproximación y el ajuste absorben ese cambio porque cada campo conserva el centro de su avance real.

## 3. Duración y parábola

A $d>0$ fijo, con $S=dT$ y $\lambda=B_p(S)/B_p(T)$, se tiene exactamente
$$
 G_S(x,s;y,t)=\lambda^{-1}G_T(\lambda^2 x,ds;\lambda^2 y,dt)
$$
y también la identidad con piso. Coinciden las filas, las épocas físicas y el numerador centrado. Por [285, (6)] $\lambda\to d^{1/3}$. Las imágenes de cada compacto quedan en otro compacto de $\mathcal D$, de modo que ajuste y aproximación en las dos escalas dan la transformación del campo completo. Esto no supone autosimilitud. Las cotas uniformes en $d$ se consiguen demostrando las propiedades de la sección unitaria para toda ley límite con las mismas constantes. No se toma un supremo temporal aleatorio.

Para recalcular (5), con $z=p+m/B$ y $m=b-a$ fijo,
$$
 \begin{aligned}
 j-i&=C_M(p)T+2R(m+y_0-x_0)+O(1),\\
 T(C_M(z)-C_M(p))&=2R(m+o(1)),\\
 \frac{\mathcal H_p-\mathcal H_z}{B}
 &=\frac{T(V_M(z)-V_M(p))-(z-p)(j-i)}{B}\\
 &=m^2-2m(m+y_0-x_0)+o(1).
 \end{aligned}
$$
La diferencia se entiende en acceso o para ambas versiones con piso. El resto tras agregar $(x-y)^2$ es $(x_0-y_0)^2+o(1)$ uniformemente en el cuadrado. Tras sustraer $\lfloor2Ra\rfloor$ a ambas filas, las desviaciones respecto de $0$ y $C_M(z)T$ son $2R x_0+O(1)$ y $2R y_0+o(R)$. Por [285, (6)] $B_z(T)/B\to1$. Basta el radio fijo $6B_z(T)^2$ de [287]. El umbral puede depender del cuadrado, pero la constante del momento límite es común, pues $z$ termina en una ampliación fija y $m$ sólo interviene en el umbral y en el resto que desaparece. Truncar el momento del supremo y pasar al límite antes de quitar el truncamiento prueba (2).

## 4. Equilibrio, media y acción

Se usa la ley ordinaria de [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104, con $r=M z$, y [279, (2) y §3](279_viaje_uniforme_y_perfil_browniano_sin_grado.md), 4f5f067faf61517a, en el sentido espacial de [su revisión, §4](revision_279.md). Por [208, (4)–(5)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, [268, §1](268_modulo_estirado_uniforme_de_la_velocidad.md), b426b9325e78f91f, y [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb, $C_M(z)=z^{-2}+O(M^{-3})$ y $r(M_z^{-2})=Mz$ para $M_z=M/\sqrt{C_M(z)}$. En particular $p_M\to-1$ y $C_M(p_M)=1$.

Por (2) la suma de momentos en cajas enteras con peso $(1+|i|+|j|)^{-q/4}$ converge si $q>8$. Se pueden aumentar los órdenes y se obtiene el control global indicado. La cota browniana se sigue sumando en anillos diádicos los costos de orden $2^{k/2}$ divididos por $2^{3k/4}$. En el destino cero la expresión a maximizar está acotada por
$$
 -x^2+2|x|+(Z+Z')(1+|x|)^{3/4}
$$
y en $x=0$ vale al menos $-Z$. Esto da todos los momentos del radio de los ganadores y de la corriente. En cada compacto de destinos persiste la coercividad uniforme y de ahí la continuidad de la acción. Para la cota por destino arbitrario se usa la traslación de $Q$ y la ley de los incrementos de $\beta$ reanclados allí, independientes de $Q$.

El precio para la entrada es $z=p-u/B$. Se tiene $(p-z)i/B=2u x_i$, mientras la varianza de la parte browniana en las unidades finales es
$$
 \frac{M_z^2\,2R}{M^2B^2}=\frac2{C_M(z)}\longrightarrow2 .
$$
La versión bilateral procede de un intervalo que cubre ambos semiejes recortados, invirtiendo y reanclando el perfil. No requiere suponer independencia de los dos lados en la red. Para la independencia límite basta la ley producto de la entrada y las evaluaciones crudas de la sección, pues los relojes posteriores al tiempo cero son independientes del perfil. El uso de [279] es de convergencia en ley del perfil, sin incluir la corriente futura en el objeto independiente. Si se quiere realizar $\beta$ independiente de todo el campo se toma el producto con la ley de éste, que deja intacta la ley conjunta de la sección y la entrada.

En (6) los términos en $i$ se cancelan exactamente. Con $j=j(y)$, vale
$$
 U_T(y)=\frac{Y_z(j,T)-Y_z(0,0)}B
   +\frac{T(V_M(z)-V_M(p))-(z-p)j}{B}.
$$
Por [285, (7)] la segunda fracción es $u^2+2uy+o(1)$ y $j-C_M(z)T=2R(y+u+o(1))$ para cada destino fijo. La primera fracción tiene media cero por el flujo y el gradiente exactos. Tiene todas las normas fijas acotadas en destinos acotados por [286, (3)]. En particular hay integrabilidad uniforme al pasar la media en $y=0$.

Los orígenes de todos los ganadores de (6) se controlan en torno de $j-C_M(z)T$ por [286, §2] a escala $B_z(T)^2\sim R$. Basta una unión sobre cada lista fija. En $|x_i|\le L$ la malla $1/(2R)$ tiende a cero y los errores de aproximación de los premios desaparecen con acceso simultáneo por [288]. La convergencia conjunta a funciones continuas permite pasar al máximo, y los recortes en la red y el límite permiten luego quitar $L$. Finalmente, por estacionariedad de gradientes, la lista $U_T(y)-U_T(0)$ tiene exactamente la ley de $f_T$ en los puntos $(j(y)-j(0))/(2R)$, que difieren de $y$ en a lo sumo $1/(2R)$. Por continuidad queda la igualdad en ley de procesos de (3). La media en cero es $u^2$ y $f_u(0)=0$, como requiere (Est). Se hace una elección de $u$ por vez.

## 5. Tubos y alcance del criterio

La franja de fuentes retenidas tiene radio $D$. El intervalo de **orígenes** se reduce a radio $D^{1/4}$. Esta diferencia es esencial porque el descuento de [286] es lineal. La coordenada final está a distancia $\le1/(2R)$ de $y$. Una salida de la franja, incluidos límites laterales, obliga a oscilación $\ge 2D-O(R^{-1})$ en las unidades de [286]. Con el marco desplazado por $\lfloor2Ry\rfloor$, el peso final es acotado y $\delta=1+1/T$. Se obtiene $CZ_T-kD$ con $k>0$ uniforme. La probabilidad de que supere $-kD/2$ cuesta $C_jD^{-j}$ en cada ambiente.

En $I_y$ la pérdida parabólica es a lo sumo $D^{1/2}$. Para $D$ grande el suceso de ínfimo $\le-kD/3$ exige en alguna caja un residuo de módulo al menos $kD/6$. Por (2) cuesta $C_q(1+D^{1/4})D^{-q}$, suficiente eligiendo $q>j+1/4$. Se fijan $D,y$ antes del límite. El cerrado para el ínfimo de la interpolación con umbral $-kD/3$, junto con la aproximación uniforme de error menor que $kD/6$ y el acceso, controla correctamente el límite superior del fallo crudo a $-kD/2$. En el éxito, un óptimo que salga no puede empatar. Los recorridos interiores dependen sólo de las marcas retenidas, tanto para permanencias como para avances a la fila de llegada. Por ello hay igualdad exacta de los premios sobre todo $I_y$ entre los dos ambientes.

Los subconjuntos de Poisson que se retienen son deterministas. Para grupos a distancia transversal mayor que $2D$ sus uniones son disjuntas, y cada complemento se completa con relojes privados independientes. La independencia conjunta de los grupos de copias pasa al límite en producto finito. Se extrae una sola subsucesión por lista y radio, usando el ajuste marginal. Para cada destino y cada umbral positivo se aplica Portmanteau al abierto donde la distancia uniforme de las secciones supera el umbral, y se baja éste a cero. Se obtiene igualdad de las secciones salvo fallo $C_jD^{-j}$ por destino en ese mismo acoplamiento. Ningún factor de cardinalidad de la lista entra en la cota.

Tomar el producto de la ley conjunta con el browniano preserva esa independencia. El máximo en $I_y$ de los incrementos de entrada más la sección copiada y su truncamiento son funciones medibles de los datos permitidos. El radio de ganadores de la corriente verdadera tiene momentos uniformes por el §4 de este dictamen. Basta el momento de orden $4j$ para el recorte de radio $D^{1/4}$ y el de orden $j$ para el truncamiento al nivel $D$, aumentando órdenes si hace falta. Para $D$ acotado se puede usar el valor constante cero y ampliar las constantes. Resulta (Tubos), con un solo acoplamiento para todos los órdenes.

En [70] se pide (Par) para cada duración positiva y (Est), (Tubos) para cada duración en $(0,1]$. [289] los da en las unidades exactas de cada una y con constantes comunes. Se requiere la independencia de las restricciones a losas deterministas y la composición simultánea ya verificadas. (Adj) corresponde sólo a la referencia. [70] compara la ley de una transición para cada entrada permitida. Identificar la ley conjunta del campo requiere el paso posterior expresamente separado en esa fuente.
