# Revisión adversarial independiente de [398] · Matrices de consultas

**15 de diciembre de 2026. Dictamen favorable** para [398](398_matrices_con_dimension_creciente_y_muchos_origenes.md) `aa8ff055071b08c6fc56b975a9c65d0f2041ab79f615932c6389a72a2a05c13f`. La deducción de (1) cierra tomando [397, (1)] como lema, con auditoría propia favorable. Verifiqué la propagación exterior en ambas orientaciones, el uso de la lista verdadera, la comparación por [395] y la suma de las pérdidas. No encuentro una laguna pendiente.

## 1. Alcance y fuentes

Uso las siguientes versiones, con huellas abreviadas a los primeros 16 caracteres del SHA-256.

* [381, §§1 y 5](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) `83d506387d026a6a`, [383, §1](383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) `e0e5a99d5e110c98` y [393, §§1–4](393_intercambio_a_horizonte_polinomico_con_tiempo_reducido.md) `d08bd260af7289fa` fijan la fase, la ley ordinaria, los controles del crudo y el intercambio.
* [394, (2)–(4)](394_pruebas_exactas_para_las_diferencias_de_la_hoja_de_airy.md) `59b55d2e36f0b7bb` y [395, §1 y §§3–4](395_comparacion_con_pesos_integrados_en_una_lista_de_intervalos.md) `4edc0e89e65f39ab` dan la representación bilateral y la comparación ponderada en su versión con diferencias.
* [396, §§1–3, 5 y (1)](396_una_fila_de_la_hoja_con_tasa_de_potencia_hasta_el_eje.md) `74301b059acbcab3` y [397, (1)](397_columna_y_variacion_cerca_del_maximo_sin_cambiar_de_precio.md) `8f6b800feb300717`, con [dictamen separado](revision_397.md) `6f8173e8c951e81e`, dan la expansión, la exploración y el mayorante de variación.
* Cotejé en la línea de densidad fija [N348, §§5–8](../../avances/auditoria_kpz/alternativas/potencia_campo.md) `e86719265f23ff2d`, [N350, §§5–8](../../avances/auditoria_kpz/lecturas/revisar_potencia_campo.md) `c8e53f5e4572e34e` y [N357, §§4–8](../../avances/auditoria_kpz/lecturas/impugnar_campo.md) `798d7ef2e2a9096b`. LW5–7 constan verificadas en [la tabla](../../avances/auditoria_kpz/DEPENDENCIAS.md) `f45121f6e11c9119`. Aquí se verifica el esquema con [393]–[397]. Las constantes de un compacto de precios físicos de aquella línea no se extrapolan al eje.

El único cambio de la versión inicial `4f24f0da5befc954` es la precisión «control uniforme en $c$» de §1. Concuerda con la desigualdad entre leyes para cada $0<c\le c_0<1$ determinista. El enunciado no requiere un suceso común a un continuo de ambientes o una selección de $c$ según los relojes. Se cuentan las casillas consultadas, incluidas repeticiones. Ordenar las parejas por el origen preserva la clase de tests por permutación de las coordenadas.

## 2. Propagación y exterior

En cada paso $\gamma\le s<t=s+d\le 1-\gamma$ se tiene un pasado del paisaje, un campo central independiente y un futuro de OSBD independiente de ambos. Según [396, §§1–3], la diferencia a comparar ya es una suma de integrales con $1\le |S|\le p\le3$ y derivada que puede leer las $k$ coordenadas. Esos pasos permiten orígenes distintos. Para cada término se fija $i_*\in S$ antes de observar la hoja o los niveles. La ley del pasado se realiza con el ensamble bilateral de [394] para la hoja de duración $s$, con abscisas relativas $(x_i-x_{i_*})/s^{2/3}$ y $(z-x_{i_*})/s^{2/3}$ y escala vertical $s^{1/3}$. Es suficiente una misma realización para todas las listas de este término. La linealidad de las integrales permite cambiar la base de un término a otro.

A parámetros fijos hay sólo un número finito de listas cortas, de ubicaciones de nodos y de extremos. Los conjuntos numerables de pruebas de salida son deterministas para cada lista, incluidos los bordes efectivos de las celdas de fase. Se usan las identidades de [394] en un único suceso de probabilidad plena por intersección numerable. Para las lecturas crecientes se puede comenzar a la izquierda de $-2L$ y para las decrecientes a la derecha de $2L$, eligiendo el punto anterior a todas las ventanas y nodos en la orientación respectiva. Para orígenes iguales se usa la diferencia cero. Los signos opuestos usan las mismas líneas inferiores reflejadas según corresponda.

El exterior de una lista es el de [395], con el futuro completo de ley común. No se revelan libremente las otras filas verdaderas de la hoja en el complemento. En [394, (2)], si el segmento de lectura es exterior, todas las evaluaciones $H(z_j)$ del segundo término se hacen allí, incluso las de puntos elegidos por el exterior, y son medibles por continuidad. Así $D_i$ es un dato exterior. El valor de entrada verdadero del segmento podría depender de lo ocurrido en una ventana previa. Para $\bar M_i$ se propaga, en un orden de nodos fijado, el valor obtenido copiando la entrada hasta la salida de cada ventana. Con ello todo $\bar M_i$ requerido es exterior. No hace falta que diferentes reglas de subdivisión den el mismo resultado al propagar un valor artificial. Basta aplicar la misma regla determinista al verdadero y al copiado en cada comparación.

En la lectura hacia la derecha el incremento sobre $[a,b]$ es $\Delta(H_i-H)$, y en la lectura hacia la izquierda es $\Delta(H-H_i)$, escribiendo $\Delta F=F(b)-F(a)$. Cada uno es no negativo en el caso correspondiente y acotado por $\Delta(H_k-H_1)$, porque las diferencias entre orígenes ordenados son crecientes. Se aplica también a cualquier parte de la ventana. En un tramo exterior, el máximo con el mismo $D_i$ no aumenta el déficit ni le invierte el signo. En una ventana aumenta a lo sumo en el incremento de los orígenes extremos, desde la entrada hasta la salida incluida. Esto prueba (3) simultáneamente en los nodos indicados y en el continuo de cada ventana por monotonía y continuidad. Los máximos de la malla gruesa y el recorte del ancla son no expansivos, también si una puntuación inaccesible se omite en ambos máximos.

Las ventanas están en $[-2L,2L]$, con $r_0\le |J_j|\le M(r_0+9h')\le2Mr_0$ para $b$ pequeño y $M=12000$ fijo. Por [393, (3)] se obtiene $W_J\le C_M v^C r_0^{0.4995}=o(\beta)$, ya que $0.974\cdot0.4995-0.485=0.001513$. El control se obtiene para todas las listas desde el mismo módulo de las dos filas extremas.

## 3. Dónde se cobra la variación

Para cada $a$ se conserva la única lista verdadera y el peso $W_0(B_S,a)$ de [396, (3)]. Si $W_J=0$, en cada ventana se tiene $H_i=H+\bar M_{ij}$, y las anclas coinciden. En $z\in C\cap J_j$, la distancia al exterior de $K_j$ es al menos $2h'>q$, pues $q/h'\le2 b^{0.006}$. La localización de [393, (4)] vale para $H_i$ y $H$ en cada una de las dos leyes del paso. Basta tomar el supremo sobre el mismo entorno para trasladar la constante. Así las pruebas y la derivada quedan iguales en los controles.

Si $W_J>0$ y el peso no se anula, en cada marca un índice de $S$ da al menos $m_i-\beta-\lambda-\eta\ge m_i-4\beta$, pues $\lambda=2\beta$ y $\eta\le\beta$. Cada componente contiene una marca, aun junto a $\pm L$. La componente de variación positiva satisface por tanto las dos condiciones de [397, (1)] con $C_0=2M$. La condición de proximidad admite cualquier índice de la lista original. Su mayorante medible $\mathcal B'$ sirve para todos los $a$ y todas las listas. Esta deducción se hace en la ley original de pasado y futuro y no necesita acoplar conjuntamente las columnas de [397, §1].

Para $p\ge2$, acotar ambos términos por su módulo cuesta tras integrar $C v^p\lambda^p\mathbf1_{\mathcal B'}$ en los controles. Para $p=1$, $S=\{i_*\}$ y $\bar M_{i_*j}=0$. La prueba es la misma aun con variación positiva. La diferencia de derivadas cuesta $C k v^2 W_J\le C_M v^3\beta$, y la integral del peso agrega $2\lambda$. En ambos casos se obtiene por término
$$
 C_M v^3\beta^2\mathbf1_{\mathcal B'} .
$$
Aquí se usa que $B_S$ en $W_0$ no cambia con $a$ y que, en cada muestra y nivel, sólo una lista puede contribuir. Aunque $\bar B$ sí dependa de la lista, las cotas anteriores son simultáneas. En el fallo de los controles bastan la derivada acotada y $\int |W_0|=2^{|S|}\lambda^p$. Si la potencia del prefactor de [397, (1)] es $C_{\rm var}$, el costo esperado por término queda en
$$
 C v^{3+C_{\rm var}} b^{1.5057}+\mathcal E_*,
 \qquad 2(0.485)+0.55(0.974)=1.5057 .
$$
Este costo se paga antes de enumerar. No se agrega al peso ninguna condición sobre la variación, la proximidad al máximo ni la localización de la losa central.

## 4. Lecturas verdaderas, pruebas y desintegración

Ahora se enumera una lista prefijada, con su indicador dentro del peso. Por marca hay a lo sumo diez visitas en el intervalo ampliado, cinco nodos de la malla gruesa y dos extremos. En efecto no se visita ningún nodo en el interior del salto y sólo se añaden bordes de longitud $4h'$ a cada lado. La malla gruesa tiene separación al menos $r_0/2$. Fusionar componentes no aumenta estas cotas sumadas. Basta para $U$ una dimensión
$$
 15M + 3(15M+2M)=66M .
$$
Se puede fijar $m_0=80M$ en [395], admitiendo longitud hasta $2Mr_0$. El número de variables de integración de niveles es $|S|\le3$. Las ubicaciones de las lecturas internas y los extremos de $J_j$ son deterministas al enumerar la lista, aunque la probabilidad de que se realice pueda ser muy pequeña.

Para los índices de $S$ se necesitan las diferencias reales en los nodos que deciden la lista y el ancla original. En el interior y en ambas puntas se toman directamente de $U$. En un tramo exterior se empieza en $t_0$ o en el valor verdadero de la punta de salida de la última componente en esa orientación y se aplica (2). Esto da exactamente la consulta aun si el último intervalo produjo variación. Para la derivada completa basta evaluar $H+\bar M_i$ en la malla gruesa con la misma altura en cada nodo interior para todos los índices. El número creciente de $D_i$ exteriores no consume lecturas internas.

Para extender a $U$ arbitrario se fija un orden de evaluación, se toma la coordenada indicada si la posición es una punta y se reinicia cada tramo con el valor suministrado, sin imponer consistencia entre coordenadas. En los nodos exteriores la contracción del máximo implica cambio de a lo sumo $\rho=\|U-U'\|_\infty$ en las diferencias propagadas. En los interiores los cambios de la altura y de la diferencia dan juntos a lo sumo $2\rho$. El mismo $2\rho$ vale para $B_i$, $i\in S$, y $\rho$ para todas las $\bar B_i$. Esta extensión usa operaciones medibles incluso cuando $D_i=-\infty$. En los exteriores excepcionales nulos se pueden fijar versiones triviales.

Las pruebas para producir la lista se evalúan sólo en los nodos que ésta prescribe, con el signo débil para marcar y estricto para seguir sin marca. Si cambia el resultado, alguna decisión en esos nodos debió cambiar. Hay a lo sumo $3 b^{-2}$ franjas de ancho $\le4\rho$ junto a niveles $H_i(z)+G_i(z)+\eta$. Las fronteras de soporte $B_i\pm\lambda$ añaden hasta seis franjas. Su volumen total en el cubo está acotado por $C b^{-2}\rho(2R_0)^{|S|-1}$. Fuera de ellas se usan $\operatorname{Lip}(\psi)\le C k v^{p+1}$, las potencias de grado acotado de [396, (3)] y el recorte de las anclas. El peso está acotado por $C v^3$ y su variación integrada por $b^{-D}\rho$ para $D$ fijo suficientemente grande. Esto funciona si dos índices o dos lecturas coinciden, sin suponer que carecen de átomos.

Para la lista fija el evento que acota $G_i$ y $\bar M_{ij}$ es exterior. El módulo de $G_i$ en la ventana se lee en las celdas del futuro. Para la segunda cota se usa $|\bar M_{ij}|\le |H_i(z)-H(z)|+W_J$ en un punto de cada ventana bajo la ley verdadera. Los controles de [393] implican las cotas de todas las listas simultáneamente. Sólo se impone la condición exterior de la lista en curso, con peso y barrera nulos en su fallo. El nivel
$$
 g_a(z)=\min_{i\in S}(a_i-G_i(z)-\bar M_{ij})
$$
es exterior a $a$ fijo, acotado por $R_0+C v^C$ y común a ambas leyes. La prolongación por cero fuera del cubo original da [395, (1)].

En [395, §§2–4], al pasar a $H=c_j+f$ en $K_j$, la prueba es $(P f)(z)\le g_a(z)-c_j$ con ambos desplazamientos restados. El traslado se justifica bajo la medida que recupera el ensamble, antes de expandir las cajas. Al discretizar $U$, las cajas de $M_i$ usan diferencias de pruebas superiores con umbrales prefijados. [394, (4)] las transforma en pruebas inferiores de $H$ para los dos signos, incluso cuando la punta de salida se lee después de atravesar una ventana. Los puntos de estas pruebas son fijos a exterior dado. En los conectores la dependencia de la altura en la punta interior tiene coeficiente no negativo. El orden, los pisos y el tratamiento de niveles altos son los de [395]. Se expanden las pruebas ya representadas en la ley verdadera. No hay motivo para pedir que trayectorias auxiliares arbitrarias generen otra hoja. Las decisiones de lista y $\psi(\bar B)$ sólo figuran en el coeficiente evaluado en cada representante. La barrera de salida permanece exacta e independiente de $U$. No se repondera la ley por haber producido la lista. Se aplica así [395, (2)] con costo $C_N b^N$ por lista.

## 5. Suma y orden de elecciones

El número de listas está acotado por $b^{-D_0}$ con $D_0=2M+1$ para $b$ pequeño. Las listas largas de [396, (5)] se pagan ya antes de sumar y las vacías se cancelan. Con $O(k^3)$ términos, una cota por intercambio es
$$
 C\big(v^8 b^{1.94}+v^6 b^2+
     v^{6+C_{\rm var}} b^{1.5057}+v^3 b^{N-D_0}\big)+\mathcal E_* .
$$
Sólo el último término pierde $D_0$. Se fija primero el exponente $a_1$ de [396, (1)] mediante su prueba con origen común, independiente de [397]. Para el intercambio general se puede volver a elegir $\epsilon$ suficientemente pequeño para los módulos y la separación de [397], con $(6+C_{\rm var})\epsilon<0.0027$ y $\epsilon<0.003$. Los prefactores son de potencias fijas antes de determinar los órdenes de fallo. Se toma $N>D_0+10$ y se aumenta $A_*$ al final para [393], [395] y [397]. En particular la duración del futuro $wK\ge v^{-200}K$ puede superar $b^{-D_{\rm col}a_1}$ para cada precisión fija $D_{\rm col}$ de [397, §1] exigiendo $A_*>D_{\rm col}a_1+200\epsilon$. No se realimenta la elección previa de $a_1$.

El costo por paso es $O(b^{1.503})$. Los $b^{-3/2}$ pasos dan $O(b^{0.003})=O(1/v)$. Restan $O(v^{-18})$ de los extremos y $2/v$ de la convolución. Para $l=\lceil u^{3/(2\epsilon)}\rceil$ se tiene $u\le v=l^{2\epsilon/3}\le 2u$. Con $a_2>A_*/\epsilon$ se absorbe la constante que separa $u^{A_*/\epsilon}$ y $b^{-A_*}=v^{A_*/\epsilon}$. El precio se aplica sobre el desplazamiento entero, con fase común en ambos lados del corte y composición cruda. A duración uno el acceso simultáneo falla con probabilidad $\le C e^{-d_0 c^{-1} K}$ por [383], al asegurar $u\le\eta_{383}K^{1/3}$. En el acceso el piso previo al centrado y el crudo coinciden. Condicionar cambia las esperanzas de los tests acotados por a lo sumo dos veces esa probabilidad. Resulta (1) con la uniformidad y las dos lecturas de ley anunciadas.
