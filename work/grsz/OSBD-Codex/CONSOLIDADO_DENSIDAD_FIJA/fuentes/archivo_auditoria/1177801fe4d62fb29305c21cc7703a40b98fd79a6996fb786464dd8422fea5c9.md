# Segunda lectura de N318 y N319 · Comparación de perfiles y del campo

15 de diciembre de 2026. Lectura adversarial para densidad fija. Las líneas se cuentan desde uno, incluidos los blancos. Las versiones se consignan abajo.

**Dictamen.** Favorable a (Una) y a su uso sin condicionar la losa en N317. Favorable a la reducción (Matriz) ⇒ (Campo finito) de N319, con todas las tasas estrictas allí indicadas, también para $p$ grande. Para $a=13$ se descarga (Matriz) mediante N317 y N318. Las pruebas conservan los márgenes de la escala temporal y las leyes ordinarias. No encontré una línea que exija cambiar la conclusión. Explicito los detalles que podrían ocasionar una falsa aplicación de los enunciados. En §7 dejo aparte una mejora candidata, pendiente de otra revisión, que reduce la matriz a una banda y evita la pérdida dependiente de $p$.

Usé como entradas matemáticas ya revisadas (Masas) de N293, la estimación del equilibrio ordinario JP8, la geometría de OSBD de 01, 25, 60 y 61, las unidades de 74, la referencia y los pasos del intercambio de N317 independientes de (CI). Verifiqué de nuevo la compatibilidad de las entradas, la prueba de (Ventana), (Retorno) y (Rectángulo) de N314 y las invocaciones que afectan al presente argumento. La comprobación del resto del intercambio está en [mi dictamen separado](revisar_intercambio.md), §§1–6. Esta lectura no refunda las cotas primitivas de equilibrio, la prueba entera de JP8 ni la de (Masas). Las dos reducciones se hacen con $T$ finito. No se usa la identificación cualitativa de la ley límite de OSBD.

## 1. Parámetros, leyes y estimaciones disponibles

En N293.5–32, $i_s(x)=\lfloor\vartheta+cTs+\tau T^{2/3}x\rfloor$. Denoto por $\vartheta$ la fase determinista, para distinguirla del exponente $\theta$ de N319. El numerador de la hoja cruda es $H_{Ts,Tt}+r(i_t-i_s)-T(t-s)v(r)$ y se divide por $\sigma T^{1/3}$. Así el precio suma el desplazamiento. En $A^{\rm fin}$ se sustituye $H$ por $H^+$ **antes** de centrar. Por 01.5–22, con acceso coinciden y en una composición sólo se usa $H$. Se trata de relojes ordinarios y $c=v'(r)$ en un compacto de $(0,1)$. Por 61.5–48 y 74.5–10, en una ampliación compacta todos los márgenes para las direcciones, las secantes, las unidades y sus inversas se eligen uniformes. Las uniones que siguen se hacen para un precio y una fase dados. No postulan buenos eventos simultáneos en el conjunto de precios o fases.

### 1.1. Verificación del margen de (Ventana)

En N314.7–22 sean $B=T^{1/3},N=B^2,w=\sqrt u$, $\Delta=2^{-\lceil u/\log 2\rceil}\in(e^{-u}/2,e^{-u}]$ y $b(s)=w(\sqrt s+s)$. Se necesita hasta $u\le a_0\sqrt{\log T}$ con $a_0$ constante, también al cambiar $T$ por el tiempo físico propio de una losa. Los puntos delicados son el radio $w$, la cola exponencial en $u$ y el uso de una caja que crece.

* En 25.3–35 (Exceso-total) tiene cola $Ce^{-dl}$ incluso con celda de **salida** fija y todo inicio. Los momentos de escala de 61.5–11 dan las mismas unidades hasta constantes. A cada precio $z'=z\pm w/B$ se cubre una ventana final determinista de longitud $O(wN)$ por $O(1+w)$ celdas propias. No hace falta cubrir los inicios. Sea $D_0=j-i-c_zT$, $c_z=v'(z)$. El signo de $D_0$ en $z'-z$ da un descuento $-w|D_0|/N$ en $Z_z/B$, con resto $\le CTw^2/B^3=Cu$. Se pagan ambos signos por adelantado. Así se obtiene N314.24–31, incluido el techo global $Cu-kw|x|$ para $|y|\le 2w$, pues el desfase de los pisos cuesta a lo sumo dos filas.
* Para un ancla determinista y radio entero $M\ge T^{1/2}$, la cota JP8 en $[-1,1]$ da el error $CM^{-e}\le CT^{-e/2}$ para algún $e>0$ local, por N219.259–278 y N235.206–230. Se usa el test truncado de la norma uniforme entre $\lambda-1$ y $\lambda$, con el interpolado del perfil de equilibrio anclado y dividido por $\sqrt M$. La oscilación máxima respecto del ancla se lee en los nodos. La reflexión browniana y la cota de $\chi$ añaden $Ce^{-d\lambda^2}$. En los dos cortes la ley de los incrementos es la ordinaria. No se la sustituye por la ley de los incrementos vistos desde el origen elegido.
* (Puente-E) se aplica en radio fijo a $i_0=j-\lfloor c_zT\rfloor,j$. Junto con acceso y (Exceso-total) con descuento por oscilación, deja una conexión de puntuación $\ge-CB$ medible en una franja fija de radio $C_1N$ con probabilidad $\ge1/2$. Las $\lceil u\rceil$ franjas trasladadas de N314.42 son disjuntas como recintos de marcas, incluso dejando una fila para el salto. Basta una conexión. Comparar sus dos extremos con los originales usa el mismo equilibrio, máximos de variación en radio $O(uN)$ y $\lambda=C\sqrt u$. La cota inferior de tránsito es $-CuB$. Los ensayos de franja son independientes entre sí. Las variaciones del equilibrio y la conexión se piden por unión.
* En la corona de índice $a\ge C_*w$ de N314.45, el umbral $\lambda=c_1w\sqrt a$ cuesta $Ce^{-dua}+CT^{-e/2}$. El aumento de la entrada es $\le wa B/2$ eligiendo $c_1$ pequeño. El descuento de la primera viñeta deja el tránsito allí debajo de $-CuB$ al fijar $C_*$ grande. Por el cono de 01 bastan $O(1+\log T)$ coronas, con excepción $Ce^{-dT}$. Así se controla **cada** origen óptimo, a radio $C_*wN$. La elección de $C_*$ es uniforme en el precio auxiliar.
* A $z_\pm=r\pm A_0w/B$, con $A_0$ fijo grande después de $C_*$, los orígenes mínimos son monótonos por cruce, como en 60.104–117. Usar los dos extremos de cada ventana en ambos sentidos basta. Los tránsitos, las dos oscilaciones ordinarias a radio $O(wN)$ y el cambio de precio a $r$ cuestan $O(uB)$, pues el desfase es $O(wN)$ y $w^2=u$. En la orientación inversa la lista empieza en la fila de origen o su vecina y termina en la fila prescrita. Hay avance de orden $T$. Al volver, se llega al vecino o a la fila opuesta de aquel origen con costo de centrado $\le |r|$. El margen de varias filas da los órdenes de cruce. Acotar el segundo premio cruzado usa el techo en una ventana final determinista ampliada. Resulta el piso para todas las parejas del cuadrado. No se aplican constantes de (Puente-E) dependientes de un radio creciente.
* La diferencia en salida entre dos filas se encierra entre los incrementos de $h^{z_+},h^{z_-}$ en ese orden. En cada paso diádico $s\ge\Delta$ de N314.52–56, las variaciones de radio $O(sN)$ con $\lambda=C_3\sqrt u$ cuestan $O(\sqrt{us})$ en altura y el cambio de precio cuesta $O(ws)$. Hay $\le C u^2e^u$ peticiones. Se tiene $\Delta N/T^{1/2}\to\infty$ y $u^2e^u T^{-e/2}\le Ce^{-d'u}$ en todo el rango. Eligiendo $C_3$ grande también se paga la cola gaussiana. El módulo de entrada se deduce de 60.158–166 porque sustituir una salida por el máximo con la vecina cuesta $O(b(\Delta))$, incluido $|r|/B$, en los dos sentidos. Al proyectar se descartan los equilibrios auxiliares.

Para $R$ usé [DOV v7, definición 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=53), [proposición 10.5 y (104)](https://arxiv.org/pdf/1812.00309v7#page=57) y [proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58). En cada caja unidad el supremo del residuo $R_{0,1}(x;y)+(x-y)^2$ tiene cola $Ce^{-dm^{3/2}}$ a nivel $m$ por traslación espacial y oblicua. Los umbrales $u+|i-j|$ de N314.58 cuestan en suma $Ce^{-d'u}$ para los $O(w)$ índices $j$ y todos los $i$. Al restar la parábola se obtiene el descuento lineal de pendiente $kw$. El módulo local resulta de (104) con umbral $C\sqrt{u+n}$ en las $O(4^n)$ aristas de paso $s_n=C'w2^{-n}$. La suma de $\sqrt{(u+n)s_n}$ desde el nivel comparable a $s\vee\Delta$ es $O(\sqrt{u(s\vee\Delta)})$ porque el nivel de inicio es $O(u)$. Se agrega la variación $Cws$ de la parábola. Aquí la cola en (104) es gaussiana, una aplicación directa del exponente $3/2$ de la proposición 10.5 a esta última cuenta no daría idéntica estimación.

### 1.2. (Retorno) y (Rectángulo)

Para las $m$ espigas de N314.63–93, la malla $\mathcal M$ incluye $0,\pm J$, $J=\lceil w\rceil$, los anclajes $a_i$ redondeados a $\Delta\mathbb Z$ y sus vecinos a distancias $2^n\Delta$ dentro de la ventana. Se eliminan los puntos duplicados. La malla tiene $\le Cmu$ puntos aun cuando coincidan espigas. Todos sus intervalos tienen longitud $l\ge\Delta$. La función $g_*=\max_i(f_i-Mb(|\cdot-a_i|))$ varía a lo sumo $Mb(l)$ en cada intervalo por subaditividad. La ley de los niveles es Lebesgue en cero por dos cadenas independientes de incrementos gaussianos de varianza $2l$. En las cajas de ancho $\sqrt\Delta$ el exponente por paso se acota por $C_Mu(1+l)$ y el costo logarítmico de normalización y ancho por $C_Mu$. Como $\sum l=2J$, se obtiene
$$
 e^{-C_Mmu^2}\le p_E\le\sqrt\Delta .
$$
El límite superior usa sólo la restricción en cero.

Dados los nodos, las oscilaciones de los puentes respecto de sus cuerdas son $\le\sqrt{ul}$ salvo costo total $Cmu e^{-du}$. Para un punto a distancia $d_i$ de $a_i$ en ese intervalo, $l\le d_i\vee\Delta$. Si $d_i>\Delta$, ambas distancias de los extremos a $a_i$ son $\ge d_i/2$ por los nodos diádicos, incluso si el intervalo termina en $\pm J$. Así se absorbe el error del puente en $b(d_i)+b(\Delta)$ y la cuerda se domina por su extremo más alto. El presupuesto $M b(d_i)/2$ domina el módulo de (Ventana) con margen, salvo $C_M b(\Delta)$. Para el otro sentido se usa $a_i$. En $\pm J$, $b(|\pm J-a_i|)\ge u/2$ a $u$ grande. Fuera, para un browniano de varianza dos, la martingala $\exp((k/2)B_s-(k/2)^2s)$ da probabilidad $\le e^{-ku/2}$ de superar $u+(k/2)s$. Esto y el techo global excluyen ambos semiejes al elegir $M$ después de las constantes de (Ventana). Los puentes y el exterior se tratan tras fijar los nodos y el núcleo se sortea independiente de la entrada condicionada. Se obtiene (Retorno) sin factor $1/p_E$.

La diferencia de probabilidades condicionadas de un ortante inferior de salidas cuesta en cambio $CT^{-\zeta}2^{|\mathcal M|}/p_E$. En efecto, en cada nodo la condición de entrada es la diferencia exacta de las dos condiciones $\{h(z)\ge g_*(z)\}$ y $\{h(z)\ge g_*(z)+\sqrt\Delta\}$. La condición de salida es $\{Ph\le g\}$ con las caras cerradas de (Masas). Los niveles y posiciones de entrada son $O_M(u)$ y la lista finita de salidas no tiene cota de cardinal en N293.23–32. Sólo se usa esta diferencia para la comparación de ortantes. Queda así (Rectángulo), sin densidad de la ley de salida ni factor adicional por el número de sus coordenadas.

## 2. N318.17–75 · Una entrada sin regularidad

### 2.1. Cuantificadores de (Tamaño)

Primero se fijan las constantes de N314 para $a_0=1$, incluido $M$. Luego $c_3$ para el módulo en $h=c_3\epsilon^2/u$, y $c_2$ para las pérdidas en $\Delta$. Con $C$ grande en la primera condición de (Tamaño), $u$ es grande, $D\le w/4$ y $\epsilon\ge e^{-u/C}$. Se sigue
$$
 \frac{\Delta}{h}\le c_3^{-1}u e^{-u(1-2/C)},\qquad
 \frac{b(\Delta)}\epsilon\le 2\sqrt u\,e^{-u(1/2-1/C)},\qquad
 b(h)\le 2\sqrt{c_3}\epsilon .
$$
Con $c_0$ pequeño en la segunda condición, $\log T\ge u^3/c_0$, pues $D\epsilon^{-2}\ge1$. Esto asegura $u\le\sqrt{\log T}$, los umbrales $O_M(u)\ll T^\zeta$ y $T^{-1/10}=o(\Delta)$. La interpolación de 61.52–65 tiene nodos temporales exactos en 0 y 1, y sólo usa vecinos espaciales en esta consulta. La suma de las dos distancias espaciales a un vértice es $\le4T^{-1/10}\le\Delta$. En (Ventana) tales vecinos tienen acceso y su cambio de valor es $\le C b(\Delta)$. Es válido aunque el punto crudo esté en una cara de salto.

### 2.2. Supremos y reducción a espigas

En N318.43–53 se puede tomar una partición semiabierta, cerrando el último extremo. Por cada pieza activa queda un representante activo con pérdida $\le\epsilon/32$ respecto del supremo de las alturas de esa pieza. El reemplazo añade $\le C b(h)\le\epsilon/32$ al cambiar el argumento del núcleo. Así $0\le Pf-Pf_0\le\epsilon/16$ en todo el intervalo y la oscilación de $Pf$ a paso $h$ es $\le\epsilon/32$ por el mismo incremento uniforme en salida. Los conteos satisfacen
$$
 1\le m\le\lceil 2D/h\rceil,\qquad
 q=\lceil 2D/h\rceil+1,\qquad m+q\le C_{c_3}Du\epsilon^{-2}.
$$

El dato determinista puede tener conjunto activo arbitrario. En $A$ hay en el cuadrado una partición finita determinista, semiabierta con los extremos que realmente tocan el dominio. Para cada fila de entrada basta el supremo determinista de $f$ en su intersección, igual a $-\infty$ si es vacía. Cerrar primero la gráfica podría trasladar una altura a la fila siguiente. Para $R$ y el interpolado sí se puede usar el cierre compacto de los pares activos $(x,f(x))$, con funcional Lipschitz respecto del núcleo continuo. Así se obtiene la medibilidad aun sin borelianidad de un **dato fijo**. El supremo de la diferencia de perfiles se calcula fila a fila en $A$ usando la continuidad del otro perfil y verificando los extremos asignados. En el paso por $V_P=Ph$ la entrada es continua y hay un número finito de orígenes viables por salida física en $A$ casi seguramente, por 01.9–22. Para $R$ el crecimiento browniano, (Global) de 70.44–51 y la continuidad permiten el recorte a un compacto aleatorio común. La integrabilidad de las masas de barreras se requiere en (Masas), no como una cota de densidad del vector $V_P$.

### 2.3. Acoplar las muestras completas

Por §1 y (Tamaño), en cada marginal condicionada a $E$ con núcleo independiente valen
$$
 \|V_P-Pf_0\|_\infty\le\epsilon/32,\qquad
 \|V_P\|_\infty\le C_4u
$$
y (Ventana) salvo $C(1+mu)e^{-du}$. La segunda cota usa $m\ge1$, acceso en la caja y $|f_i|\le D$. En N318.65–73 se pueden tomar cajas producto de intervalos $(a,b]$, de lado $\le\epsilon/4$, que recubren $(-2C_4u,2C_4u]^q$. La cara izquierda externa queda dentro del costo de salida del cubo. En cada caja se usan exactamente los $2^q$ ortantes inferiores de inclusión y exclusión. Nada exige ignorar átomos en las caras. La suma de diferencias en módulo es a lo sumo
$$
 C T^{-\zeta}\exp\{Cmu^2+q\log(Cu/\epsilon)\}
 \le C T^{-\zeta}\exp(C' Du^3\epsilon^{-2})
 \le C T^{-\zeta/2}
$$
al fijar $c_0$ de modo que $C'c_0\le\zeta/2$. Aquí $\log(u/\epsilon)=O(u)$ y la malla de entrada ya se pagó en $Cmu^2$.

Si las masas de una caja son $p_i,q_i$, se le asigna peso $\min(p_i,q_i)$ multiplicando las leyes normalizadas de las dos muestras **completas** restringidas a esa caja. Se omiten los términos nulos. Si la masa restante común es $r_*>0$, el producto de las dos medidas restantes se divide por $r_*$. Esto conserva exactamente ambas leyes conjuntas originales. La masa no emparejada es a lo sumo la masa fuera del cubo de un lado más $\sum_i|p_i-q_i|$. Por ello basta ahora la unión de las excepciones de las dos marginales. Ni el error de retorno ni el de acceso se multiplican por el número de cajas. La cota total es
$$
 C T^{-\zeta/2}+C(1+mu)e^{-du}\le C e^{-c_1u}.
$$
En efecto $\log(1+mu)\le C'+(5/2)\log u+2u/C$ y se puede aumentar $C$ en (Tamaño). El costo en altura es
$$
 \epsilon/4+2(\epsilon/32+\epsilon/16)+2\epsilon/32=\epsilon/2 .
$$
La interpolación usa parte del margen. Al proyectar quedan los dos núcleos con su ley ordinaria. El evento deseado es una propiedad de ellos y del dato determinista. No se requiere independencia entre núcleos en este acoplamiento. Esto demuestra (Una).

## 3. De (Una) a las aplicaciones de (CI) en N317

Con $D\le C l^b$, $\epsilon=l^{-j'}$ y $u=l^{2b+1}$, el lado izquierdo de la condición superior en N318.21–22 es $O(l^{7b+3+2j'})$. Es suficiente $T\ge\exp(l^a)$ con $a>7b+3+2j'$ a $l$ grande. Para tests de módulo y constante Lipschitz $\le C l^{b'}$ la cota en media es $C l^{b'}(l^{-j'}+2Ce^{-c_1u})$. Se elige $j'>j+b'$ antes de fijar $a$. En falta de acceso se permite cualquier relleno real medible dentro del test acotado. Esto incluye la lista de N317.13, sin multiplicar por la dimensión en norma máxima. Si se repite una abscisa en la entrada se conserva la mayor altura.

Sea ahora $w=t-s\in[l^{-b''},1]$ y $S=Tw$. Al restar $K_s=\lfloor\vartheta+cTs\rfloor$ a ambas filas, para $x=w^{2/3}x'$ se obtiene $i_s(x)-K_s=\lfloor\vartheta_s+\tau S^{2/3}x'\rfloor$ con $\vartheta_s=\{\vartheta+cTs\}$. Para $y=w^{2/3}y'$ se obtiene $i_t(y)-K_s=\lfloor\vartheta_s+cS+\tau S^{2/3}y'\rfloor$. El numerador es el de tiempo físico $S$ y el valor en las unidades originales es $w^{1/3}$ por el de esa hoja. La entrada se transforma en $w^{-1/3}f(w^{2/3}\cdot)$. Se conservan las leyes de relojes trasladados. Para $R$ se usa DOV v7, lema 10.2 con factor $w^{1/3}$. Las posiciones y alturas sólo se multiplican por potencias fijas de $l$ y $S\ge\exp(l^a)$ si $T\ge\exp(l^{a+1})$ a $l$ grande. La misma cuenta vale para $w$ acotado superiormente por una constante en N319. La transformación es exacta en el núcleo crudo y con piso, sin interpolación en cada losa.

Comprobé en particular tres usos del exterior en N317.

1. En N317.74–90, 119–164, la fase de $A$ es común para el futuro y el tramo que se compara. El pegado exacto pasa por una misma fila en el corte. El perfil continuo $F$ de incrementos pegados es medible dado el exterior. En los exteriores regulares su amplitud desde el ancla se acota por el número polinómico de celdas por su oscilación acotada. Los conjuntos $D_i$ son uniones finitas de intervalos cerrados, incluidos eventuales puntos, y están determinados antes de la losa. El funcional de $PF$ que suma $-F+H_i+G_i$ y toma los supremos tiene constante Lipschitz uno en norma máxima. Aunque $G_i$ tenga saltos, se usan sus celdas verdaderas, las de la salida de $A$ y las intersecciones con $D_i$, con extremos y densos interiores. En los exteriores retenidos $G_i$ tiene acceso en la caja. El tamaño de las constantes aditivas no aumenta el módulo ni la constante Lipschitz del test final.
2. En N317.166–174, 249–266 se resta $H_i(0)$ en la entrada $\bar H_i|_D$ y se lo restituye en el test junto con $G_i$ y $-m_i$. La proyección sobre $[-1,1]$ da control unitario aun en fallo del tramo. Las derivadas primeras y los indicadores de incompatibilidad son exteriores. Al despejar la comparación se paga el fallo de las identidades con el vector original por el módulo acotado o, en la aproximación lineal, por $2+k$. Nunca se pide una media de salida sin truncar sobre una losa mala.
3. En N317.185–216 las dos entradas $C_1-C_1(z)$ y $C_1-C_1(z)+\psi$ en $J$ se comparan **por separado**, cada vez con el truncamiento a $[-l^2,l^2]$. La diferencia de medias se obtiene por linealidad. El indicador del aumento del máximo corrido usa las curvas y es independiente de la columna que se retira. La actividad, que sí consulta esa columna, se eliminó previamente mediante la desigualdad para la elevación. Las cotas de altura y el factor $\alpha^{-1}$ son polinómicos. Aquí $1-t\ge\gamma\ge l^{-1}$.

A exterior fijo basta la desigualdad determinista de medias, uniforme en los datos permitidos. Después se integra el valor absoluto de la diferencia condicional. No se selecciona mediblemente un acoplamiento ni un representante casi óptimo por cada exterior. Las variables que se integran sí son medibles. En los casos anteriores se usan intervalos finitos, funciones continuas sobre ellos y las intersecciones de las particiones con sus extremos efectivos. Para un dato aleatorio arbitrario N318.86 exige medibilidad de las operaciones y esa exigencia debe conservarse.

Se usan precisiones polinómicas fijas para un número finito de aplicaciones, aunque las sumas tengan longitud polinómica. Elegir un único $a$ grande en la escala $\exp(l^a)$ es válido. En N317.289–315 el cambio gaussiano deja $C e^{Cv^{11}}u^{-1/10}$ y $u=l^{1/1500}$ con $l=\lceil\exp(v^{12})\rceil$. El error es $O(v^{-1})$ y $l^a\le\exp(v^{13})$ a $v$ grande para cada $a$ fijo. Por tanto queda disponible (Matriz) de N319 con $a=13$ para la hoja con piso, con la uniformidad en listas, precios y fases de N317. El exponente general $a$ de N319 se puede tratar como parámetro independiente del utilizado en (Escala-log).

## 4. N319.7–48 · Consultas, supremos y redondeo

Sea $\mathcal K$ compacto no vacío de $s<t$. El vacío es trivial. El margen mínimo de duración $d_*>0$ permite ampliar a $\mathcal K'$ con duración $\ge d_*/2$ y redondear tiempos y posiciones al vecino inferior de las mallas $1/n$ y $h=n^{-8/3}$. Todas las consultas redondeadas quedan en esa ampliación a $n$ grande. En una caja temporal fija hay $O(n)$ tramos elementales, incluso si se usan tiempos negativos. Para $D=n^\delta$ con $\delta>0$ las abscisas de $\mathcal K'$ quedan dentro de $[-D,D]$ a $n$ grande.

Para $R$, en la notación de [DOV v7, proposición 10.5](https://arxiv.org/pdf/1812.00309v7#page=57), se usan $b$ fijo grande, $\epsilon_0\le 1$ fijo menor que el margen de duración y distancias $\tau_0=O(1/n)$ en los dos tiempos, $\xi=O(h)$ en las posiciones. En particular $\tau_0\le\epsilon_0^3/b^3$ a $n$ grande. El costo para el residuo parabólico es a lo sumo
$$
 Z\left(n^{-1/3}\log^{2/3}n+h^{1/2}\log^{1/2}(4b/h)\right)
$$
con $Z$ de todos los momentos. La parábola es Lipschitz en la caja separada de la diagonal. La proposición 10.6 en la misma caja da directamente todos los momentos del supremo.

Para OSBD la cota $T^{-1/40}$ que se invoca procede de **60.191–196**, bajo (CU) y (Momentos-E) ya disponibles por 61.5–26. No hace falta inferirla de la tasa más débil indicada por la otra ruta en 61.52. Verifiqué los pasos relevantes de la primera prueba.

* A paso diádico $T^{-1/10}\le e\le e_0$ para $e_0$ suficientemente pequeño, con $a_e=e^{-1/3}$, los dos orígenes auxiliares se separan a orden $a_e T^{2/3}$ en direcciones opuestas, salvo $C_q e^q$ para todo $q$, por 60.121–136 y 61.29–35. El incremento espacial tiene norma $p$ a lo sumo $C_p(\sqrt e+a_e e)\le C'_p\sqrt e$, usando la comparación en ambos destinos. Para la extensión temporal se obtiene el control inferior con el puente y el superior prolongando los mismos equilibrios, con desfase $O(1+a_e eT^{2/3})$ respecto de su dirección. Los términos $\sqrt{a_e e}$ y $a_e^2 e$ son $e^{1/3}$. En el fallo basta Hölder y (Puente-E). Para la entrada se usa 60.158–166, donde la inversión puede cambiar una fila y cuesta el módulo espacial ya acotado. Se obtienen exactamente las dos potencias de (Malla-E).
* La fase $\vartheta$ desplaza ambas posiciones por $\vartheta/(\tau T^{2/3})$ y las mantiene en un compacto fijo ligeramente ampliado. Los argumentos se aplican a vértices desplazados con la misma diferencia entre vecinos. No se usa que trasladar las consultas conmute con interpolar en una malla fija.
* Para $p'>\max(p,4/\delta)$ la suma
$$
 \sum_{m\le m_*}2^{m(1/3-\delta)}
       \left\|\max_{\text{aristas de nivel }m}
                    |\Delta A^{\rm fin}|\right\|_{p'}
 \le C_{p'}\sum_{m\ge0}2^{-m(\delta-4/p')}
$$
es uniformemente finita en las cajas interiores, empezando a un nivel fijo suficientemente fino. Se usaron $O(2^{4m})$ aristas. El enlace diádico entre dos puntos hasta su escala, con un número acotado de aristas por nivel, da la seminorma de exponente $1/3-\delta$. A distancias bajo el paso terminal $\lambda_T$, la interpolación multilineal tiene constante Lipschitz a lo sumo $C/\lambda_T$ por el máximo de las aristas terminales en cada celda. Ese control implica el mismo exponente cruzando las caras que correspondan. Las distancias grandes se pagan por los momentos del supremo, obtenidos desde los vértices de nivel inicial y la misma suma.
* Para conectar la consulta cruda con dos puentes de malla, uno interior y otro exterior, se usan conectores de duración $\asymp\lambda_T T$ y desfase $O(1+\lambda_T T^{2/3})=O((\lambda_T T)^{2/3})$. Al acortar a tiempos físicos enteros con filas fijas, se cambia el centrado y el desfase en $O(1)$. Extender por permanencia conserva cualquier conexión y su premio como cota inferior. A umbral $\lambda_T^{1/4}T^{1/3}$, por (Puente-E) la probabilidad de una pérdida excesiva en acceso es $\le C_q\lambda_T^{q/12}$ por cuádrupla. La unión sobre $O(T^4)$ cuádruplas y accesos exponenciales cuesta cualquier potencia inversa de $T$ eligiendo $q$ después del orden deseado. El máximo de aristas del último nivel cuesta $\le C_p\lambda_T^{1/4}$ por $q\ge\max(48,p)$. Fuera del suceso se aplica Hölder con la cota en norma $2p$ del supremo con piso $\le C_{p,\mathcal K'}(1+T^{2/3})$, por (Tramo) y el centrado. La tasa es $\lambda_T^{1/4}=O(T^{-1/40})$. Para acceso simultáneo del propio compacto se acortan directamente las consultas completas, ahora de duración $\asymp T$ y desplazamiento en un cono interior por $0<c<1$. El fallo es $\le C e^{-dT}$ tras la unión.

Así (Redondeo) es una estimación en norma $p$ del supremo, tanto para comparar el interpolado con el piso en la consulta redondeada como para comparar dos valores con piso. El error $T^{-1/40}$ es despreciable en el régimen de N319. Los supremos ordinarios de los campos finales en $\mathcal K'$ tienen momentos de todo orden uniformes.

Hay una cuestión de espacio de estados. $W_p$ de N319.23–29 se formula sobre $C(\mathcal K)$, espacio polaco en norma uniforme, con el interpolado y $R$. Para $A^{\rm fin}$ se afirma una norma $p$ del error uniforme en un acoplamiento. Ese supremo es medible incluso para compactos irregulares y una pareja dependiente de campos. En la caja fija a $T$ dado hay un conjunto finito de filas relevantes y casi seguramente un número finito de marcas entre ellas. Se particiona según las dos filas y las marcas incluidas por las condiciones de tiempo $(Ts,Tt]$. En cada pieza $H^+$ es constante, el centrado es afín y el otro campo es continuo. Se reemplazan las desigualdades estrictas por márgenes cerrados $1/m$, se toma unión en $m$ como en 60.198 y se usa compacidad del conjunto de consulta. Por ejemplo, la existencia de un punto de $\mathcal K$ que cumple las restricciones cerradas y un umbral cerrado se decide por el máximo en $\mathcal K$ del mínimo de las holguras continuas, medible mediante un denso fijo. La consulta redondeada añade una partición finita análoga. Para $A=-\infty$ sin acceso, una sola falla ya puede dar distancia infinita. El enunciado evita atribuir a ese campo crudo una cota $W_p$ incondicional.

## 5. N319.50–100 · Composición y controles uniformes

### 5.1. Control de los cortes completos

El valor con piso en cualquier consulta redondeada es $\ge-n^{\delta/4}$ salvo probabilidad $\le C_m n^{-m}$ para cada $m$ por los supremos de §4 y Markov de orden grande. En acceso da el piso del campo crudo. Para todo corte interior, sean $z$ su coordenada y $x,y$ las posiciones acotadas de la consulta. En OSBD se aplica (Tramo) de 60.24–71 en el horizonte físico de la caja temporal, trasladando el eje por la característica y la fase. Al convertir las unidades, el peso de entrada del prefijo es acotado por la posición $x$ y el de salida del sufijo por $y$. Cada duración relativa $e$ con corrección de red es $\asymp (1+\text{duración física})/T$ y está entre $c/n$ y $C$. Los descuentos son entonces $\ge c'>0$ y el cambio en ellos por ambos pisos es $O(T^{-2/3}n^{1/3})$. Se obtiene para la suma, en caso de acceso,
$$
 C(1+Z)-c'|z|
$$
con todos los momentos de $Z$ uniformes. Para $R$ se usa 70.17–21, 44–51. A duración individual $e\le C$, (Global) permite absorber $C Z(1+|z|)^{1/4}$ en una fracción del descuento cuadrático dejando a lo sumo un polinomio en $1+Z$. Las constantes resultantes conservan todos los momentos. Es válido pedir estos controles $\le n^{\delta/4}$ simultáneamente en los $O(n^2)$ intervalos temporales deterministas, por Markov y unión. No se hizo una unión sobre un continuo de tiempos.

Si $|z|>D$, la cota superior es estrictamente menor que el piso con margen creciente. En una cadena que atraviese ese punto, el prefijo y el sufijo están acotados por sus valores completos, por composición de 01.22 y [DOV v7, lema 10.8](https://arxiv.org/pdf/1812.00309v7#page=60). De aquí resulta la restricción simultánea en todos los cortes. Controlar la suma de $O(n)$ techos elementales no justificaría el radio elegido. Recorrer la posición real en cada corte de OSBD recorre todas las filas y la partición semiabierta es la misma en ambas losas contiguas.

### 5.2. Control elemental

Al pasar de $T$ a $S=T/n$ se aplican las identidades de §3 a $w=1/n$. En las unidades propias se requiere el módulo para distancias $\le2n^{-2}$ en un cuadrado de radio $2Dn^{2/3}$. Para la referencia la proposición 10.5 de DOV en duración uno permite $b=O(1+Dn^{2/3})$, $\epsilon_0$ fijo y distancia temporal cero. La cola de la constante a umbral $n^{\delta/2}$ está acotada por $C b^{10}e^{-d n^{3\delta/4}}$. El factor espacial es $O(n^{-1}\sqrt{\log n})$ y la parábola cuesta $O(n^{-4/3+\delta})$.

Para OSBD, al cubrir por cuadrados solapados de lado fijo se requieren $O((1+Dn^{2/3})^2)$ por tramo. Para un centro $(x_0,y_0)$ se toma $c'=c+\tau S^{-1/3}(y_0-x_0)$ con $r'=(v')^{-1}(c')$ en una ampliación fija y $|r'-r|\le C D n^{2/3} S^{-1/3}$ por (CU). Si $K=\lfloor\vartheta_s+\tau S^{2/3}x_0\rfloor$ y $\eta=\vartheta_s+\tau S^{2/3}x_0-K$, las dos coordenadas de N319.84–91 se escriben
$$
 \hat x=\frac{\tau}{\tau(r')}(x-x_0)+\frac{\eta}{\tau(r') S^{2/3}},\qquad
 \hat y=\frac{\tau}{\tau(r')}(y-y_0)+\frac{\eta}{\tau(r') S^{2/3}} .
$$
La misma $\eta\in[0,1)$ en ambas fórmulas comprueba los pisos. Se restó $K$ entero a ambas filas y el nuevo precio usa fase cero. Las coordenadas son acotadas con constante Lipschitz uniforme. El cambio en altura es el factor acotado $\sigma(r')/\sigma(r)$ más el término
$$
 \frac{(r-r')(j-i)+S(v(r')-v(r))}{\sigma S^{1/3}} .
$$
Para dos parejas próximas, la **diferencia** de este término cuesta $\le C D n^{2/3}(n^{-2}+S^{-2/3})$, incluyendo los cambios de filas en los saltos. No se acota el término absoluto por esta cantidad.

Se usa (Ventana) a tiempo $S$ y precio $r'$ con $u=n^{2\delta}$, admisible ya que $S\ge\exp(\exp(v^a))$, $v=n^\beta$, $a>0$. Ahora $\Delta\le e^{-n^{2\delta}}\ll n^{-2}$ y $b(C n^{-2})\le C'n^{-1+\delta}$. Se obtiene tanto acceso como (Elemental) con probabilidad de fallo $Ce^{-d n^{2\delta}}$ por cuadrado. Las uniones por cuadrados y por los $O(n)$ tramos se absorben a todo orden inverso de $n$ sin independencia. Las pendientes móviles se eligen para los centros deterministas. No se usó un resto de Taylor puntual para extrapolar una cota parabólica sobre ventanas crecientes.

### 5.3. Vuelta a la red

Al redondear hacia abajo una posición de corte de $[-D,D]$, queda en $h\mathbb Z\cap[-2D,2D]$. En unidades propias de ambos tramos adyacentes el desplazamiento espacial es $\le h n^{2/3}=n^{-2}$. La misma posición nueva transmite la misma fila física, aunque cambie la traslación que representa cada tramo. No hace falta que la fila nueva coincida con la primitiva. Por (Elemental) el costo por tramo en unidades del campo es $\le C n^{-4/3+\delta}$. Para la cota inferior se redondea una cadena arbitrariamente próxima al supremo restringido. Para la superior se usa que cada cadena de la red también es admisible en el problema sin restringir. Hay $O(n)$ sumandos. Sólo en el suceso de acceso elemental se identifican las matrices con piso con las crudas, conservando la composición exacta. Se obtiene el error total anunciado a la vez en todas las consultas redondeadas.

## 6. N319.102–143 · Transporte, costo acumulado y elección de escala

La red espacial tiene $O(n^{8/3+\delta})$ nodos. En unidades propias de cada intervalo las parejas forman una lista de $O(n^{16/3+2\delta})$ entradas con posiciones de módulo $\le 2n^{2/3+\delta}$. Así $v=n^\beta$ domina ambos tamaños para $\beta>16/3+2\delta$. Se usa (Matriz) con la fase del tramo y duración física $S$, en las **mismas** unidades para toda la lista.

La distancia de transporte que se necesita aquí es la del costo acotado $\rho=1\wedge\|\cdot\|_\infty$ aplicado a la diferencia. En cada marginal de cada intervalo basta truncar fuera de un cubo determinista de probabilidad complementaria pequeña y aproximar dentro por puntos de una malla finita para tener costo medio $\le1/v$. El número de códigos no entra en la estimación de (Matriz). En el problema finito, para $f(x)+g(y)\le\rho(x,y)$ la función $H(x)=\min_y(\rho(x,y)-g(y))$ domina $f$ y cumple $-H(y)\ge g(y)$, usando la diagonal. Se extiende por la misma expresión a todo el espacio y tiene oscilación $\le1$ y constante Lipschitz $\le1$ para $\rho$. Restando una constante es test de (Matriz). El objetivo dual se acota por la diferencia de medias de $H$, que al volver a las matrices originales cuesta $C/v$ más los dos errores de cuantización. La dualidad lineal finita da el costo óptimo entre códigos. La triangular al recuperar las matrices reales conserva el orden $C/v$.

Las matrices de intervalos elementales en OSBD sólo dependen de las marcas del intervalo abierto a izquierda y cerrado a derecha y de filas deterministas. En $R$ vale la independencia conjunta de DOV, definición 10.1. Incluso tomando intervalos con margen entre ellos se recupera el caso adyacente por continuidad. Por tanto en cada lado los códigos son conjuntamente independientes. Sobre el producto de las tablas de acoplamiento por intervalo se condicionan las muestras completas de **cada lado en su propia secuencia de códigos** mediante restricciones normalizadas en eventos de masa positiva. Esto restituye exactamente la ley completa de relojes y la del paisaje, incluidas las evaluaciones intermedias, exteriores y la interpolación. No se deduce ni se requiere que los sucesos geométricos sean independientes de los códigos o que los pares de matrices reales sean independientes entre intervalos después de esta operación.

Con los sucesos geométricos de §5 en ambos campos, sean $X_n,V_n$ los de N319.114–122. Se tiene $\mathbb E V_n\le Cn/v$ bajo este acoplamiento. En $\{V_n<1\}$ cada distancia truncada es su valor sin truncar. Para una cadena dada basta la suma de los errores de los intervalos que usa, cada uno una vez. Tomar el máximo de cadenas y después el de consultas no multiplica el costo. Así
$$
 X_n\le C n^{-1/3+\delta}+n^{-1/3}V_n
$$
en el suceso conjunto. El complemento tiene probabilidad $\le C_mn^{-m}+Cn^{1-\beta}$. Por §4 se controlan todos los momentos de $X_n$ mediante los supremos de los **campos finales** en $\mathcal K'$. En consecuencia
$$
 \|X_n\|_p\le C n^{-1/3+\delta}
       +C_{p'} n^{-(\beta-1)(1/p-1/p')}.
$$
Si $\beta>1+p/3$ se puede elegir $p'$ finito grande con $(\beta-1)(1/p-1/p')>1/3-\delta$. En este paso no se estimaron normas altas de matrices en ventanas crecientes. Agregar los dos errores de (Redondeo) concluye la cota en norma $p$ del supremo y, por definición de transporte, la de $W_p$.

Fijados $a>0,p,\theta$, se eligen $0<\delta<1/12$ y $\beta>\max(16/3+2\delta,1+p/3)$ con $\theta<(1/3-\delta)/(a\beta)$ cuando $\theta<1/(a\max(16,3+p))$. Para $n=\lfloor(\tfrac12\log\log T)^{1/(a\beta)}\rfloor$ queda $v^a\le\tfrac12\log\log T$ y
$$
 \log S=\log T-\log n\ge\sqrt{\log T}\ge\exp(v^a)
$$
a $T$ grande. El piso no altera la potencia. El resultado cubre $p=1$, el empate $p=13$ y todo $13<p<\infty$ fijo. Para $a=13,p=1$ se alcanza cualquier exponente estrictamente menor que $1/208$. No hay aquí cota en el extremo ni constantes uniformes en $p$, al aproximarse a la diagonal temporal o al variar simultáneamente los precios en la misma realización.

## 7. Complemento candidato · Una banda de la matriz y costos truncados por intervalo

Esta mejora se propone para segunda lectura independiente. Es separable del dictamen sobre N318 y N319.

**Proposición candidata.** Bajo los mismos insumos que N319, con (Matriz) para un $a>0$, en (Campo finito) y en la cota del supremo acoplado con piso se puede tomar
$$
                 0<\theta<\frac1{14a}
        \qquad (1\le p<\infty\text{ fijo}).                \tag{Banda}
$$
Para $a=13$ correspondería $1/182$ como extremo abierto. No se requiere la mejora candidata de las rampas de mi otra lectura.

### 7.1. En cada paso basta una banda determinista

Conservo $n,h,D$ de N319, escojo $0<\delta<1/12$ y ahora tomo $\beta>14/3+2\delta$. Sigo imponiendo $S=T/n\ge\exp(\exp(v^a))$, $v=n^\beta$. Esto sigue alcanzando para todas las estimaciones geométricas de §§4–5, pues $a\beta>0$. Llamo pequeño a un costo de probabilidad $\le C_m n^{-m}$ para todo $m$ fijo.

Solicito los siguientes sucesos adicionales, en las leyes originales y para $P=A,R$, con los valores de **todos** los núcleos en unidades de campo $T$ salvo especificación.

1. Para cada paso elemental $[b,b+1/n]$ y $|z|,|z'|\le D$, escribiendo $Q_b(z,z')=P(z,b;z',b+1/n)$, se tiene
$$
 \begin{split}
 Q_b(z,z')&\le C n^{-1/3+2\delta}-k n^{1/3+\delta}|z-z'|,\\
 Q_b(z,z)&\ge-C n^{-1/3+2\delta}.
 \end{split}                                               \tag{Paso}
$$
En efecto en unidades propias se aplica (Ventana) con $u=n^{2\delta}$, trasladando conjuntamente las posiciones para centrar el destino en cada ventana de longitud uno que cubre el radio $Dn^{2/3}$. En OSBD una traslación real de centro $c_0$ equivale a sustraer de ambas filas $\lfloor\vartheta_b+\tau S^{2/3}c_0\rfloor$ y mantener la parte fraccionaria como fase. En $R$ es estacionariedad. La posición de salida trasladada está a distancia $\le1$ de cero, luego el descuento $-kw|x|$ de (Ventana) en la posición de entrada domina $-kw|x-y|+kw$ y $kw\le Cu$. El piso en diagonal es local. Las $O(n(1+Dn^{2/3}))$ peticiones cuestan en suma una probabilidad pequeña.
2. Para cada intervalo entre tiempos de malla con duración entre $d_*/8$ y la longitud de la caja temporal, se tiene acceso para posiciones de módulo $\le D$ y, al variar una posición a distancia $r_0$ dentro de esa ventana, la variación de su núcleo es
$$
             \le C n^\delta(\sqrt{r_0}+r_0)+n^{-2}.          \tag{Largo}
$$
Aquí se aplica (Ventana) en las unidades propias con $u=C_0 n^{2\delta}$, $C_0$ fijo suficiente para cubrir la ventana tras dividir las posiciones por la duración a potencia $2/3$. Los factores de cambio de unidades y sus inversas quedan acotados. El término por $\Delta$ se absorbe por $n^{-2}$. Hay $O(n^2)$ intervalos y el costo de fallo es pequeño.

Por §5.1, para cada consulta redondeada basta considerar cadenas a distancia a lo sumo $n^{-2}$ del supremo global, todas dentro de $[-D,D]$. Fijo una de esas cadenas y un paso $(z,z')$ en ella. Al menos uno de los intervalos complementarios en la consulta, prefijo antes del paso o sufijo posterior, tiene duración $\ge d_*/8$ para $n$ grande. Si el sufijo es largo, conservo el prefijo de la cadena, sustituyo el paso por $(z,z)$ y uso el valor **completo** del sufijo desde $z$ hasta el destino. Para acotar la cadena dada por arriba se usa el valor completo del sufijo desde $z'$. Son comparables por (Largo). El nuevo competidor no necesita conservar la restricción de las demás posiciones, pues la comparación es con el supremo global. Si el prefijo es largo, conservo el sufijo, sustituyo el paso por $(z',z')$ y comparo los dos prefijos completos hasta $z,z'$. En ambos casos, con $r_0=|z-z'|$, resulta
$$
 k n^{1/3+\delta}r_0
 \le C n^{-1/3+2\delta}+ C n^\delta(\sqrt{r_0}+r_0)+2n^{-2}.
$$
Se absorbe el término lineal de la derecha a $n$ grande. Por la desigualdad cuadrática, $C n^\delta\sqrt{r_0}\le(k/4)n^{1/3+\delta}r_0+C' n^{-1/3+\delta}$. Luego
$$
                    |z-z'|\le C_* n^{-2/3+\delta}.
$$
Esto vale simultáneamente para cada paso. No se ha supuesto que las posiciones de una trayectoria elegida sean independientes de los sucesos de comparación.

Al redondear los cortes intermedios a la red se añade a cada separación a lo sumo $2h$. Fijo $K_*>C_*+2$ y conservo únicamente las entradas con
$$
 z,z'\in h\mathbb Z\cap[-2D,2D],\qquad |z-z'|\le K_* n^{-2/3+\delta}.
$$
Para la cota inferior en el máximo de sumas se puede usar cualquiera de las cadenas anteriores y aproximar el supremo arbitrariamente bien. Para la superior cada cadena de la banda sigue siendo una candidata original. El error de §5.3 no cambia. La banda contiene las diagonales y permite una cadena entre los extremos de cada consulta redondeada a $n$ grande, incluso interpolando linealmente las posiciones y redondeándolas con paso $h$, pues hay al menos $nd_*/2$ tramos y los extremos son acotados. El número de entradas por intervalo es
$$
 O\!\left((1+D/h)(1+K_*n^{-2/3+\delta}/h)\right)
       =O(n^{14/3+2\delta})\le v .
$$
Las posiciones en las unidades propias son de módulo $\le2D n^{2/3}\le v$. Es una lista determinista antes de mirar los campos.

### 7.2. Evitar la pérdida en $p$

En unidades elementales, **todas las entradas de la banda** de cada campo tienen módulo $\le C_*'n^{2\delta}$ y acceso salvo probabilidad pequeña. Para verlo se repite la cobertura por ventanas unitarias de destinos del punto 1, ampliando a $[-2D,2D]$ y usando ahora $u=C_1 n^{2\delta}$ con $C_1$ fijo grande después de fijar $K_*$. La entrada trasladada está a distancia $\le1+K_* n^\delta$ del centro, de modo que la segunda línea de (Ventana) cubre ambas posiciones. Este uso posterior no cambia $K_*$ en (Paso).

Ahora se hace el transporte de §6 para las listas de la banda, cuantizando con error esperado en $\rho$ de a lo sumo $e^{-n}$ por ley e intervalo. Es posible por finitud de la matriz a $n$ fijo. El tamaño de la malla de **valores** no interviene en el límite para el número de **entradas**. Tras la dualidad finita, si $U_j$ es la distancia truncada entre los dos códigos acoplados del intervalo $j$, se obtiene $0\le U_j\le1$, $\mathbb E U_j\le C/v$. Por el producto de tablas, las variables $U_j$ son independientes, también después de levantar a los campos. Así
$$
 \mathbb E\exp\!\left(\sum_j U_j\right)
 \le\prod_j\left(1+(e-1)\mathbb E U_j\right)
 \le \exp(C n/v).
$$
La suma es $\le n^\delta$ salvo probabilidad pequeña. Por otro lado, la suma de los errores truncados entre las matrices reales y sus respectivos códigos en ambos lados tiene media $\le Cne^{-n}$ por las leyes marginales, luego es $\le1$ salvo probabilidad pequeña. Se deduce
$$
          \sum_j \rho(X_j,Y_j)\le n^\delta+1
$$
para las matrices reales en unidades elementales, sin afirmar independencia de estos errores reales.

En el suceso de control de todas las entradas de la banda, $\|X_j-Y_j\|_\infty\le\max(1,2C_*'n^{2\delta})\rho(X_j,Y_j)$, incluso cuando la distancia truncada es uno. Al comparar las cadenas idénticas se obtiene por tanto
$$
 X_n\le C n^{-1/3+\delta}
   +n^{-1/3}\sum_j\|X_j-Y_j\|_\infty
       \le C' n^{-1/3+3\delta}.
$$
El fallo total es pequeño. Usar los momentos uniformes de los campos finales en $\mathcal K'$ y Hölder deja la misma tasa en toda norma $p$ fija. El redondeo de §4 cuesta menos. Para $n$ como en N319.135–141, el exponente es $(1/3-3\delta)/(a\beta)$, con $\beta>14/3+2\delta$. Hacer $\delta$ pequeño y acercar $\beta$ por arriba da (Banda). Toda la comparación de transporte se refiere a una sola lista por intervalo, sin acumular costos por parejas ni por el número de posibles cadenas.

## 8. Fuentes, versiones y límites del dictamen

Se indican los pasajes usados de cada fuente respecto de `avances/auditoria_kpz/`. Los horarios son locales de Santiago. En N320 remito a mi lectura anterior para el resto del telescopio y las rampas. La prueba de §7 se puede omitir íntegra sin cambiar la verificación de los capítulos IV y VI.

| Fuente | Pasaje | Fecha de copia | SHA-256 |
|---|---|---|---|
| `alternativas/finito_perfil.md` | N318 · 1–90 | 2026-12-15T04:07:37 | `886cded1f8c94c9ba653e1d510b6cd571dc254060ce080214f217092ace7bc51` |
| `alternativas/finito_campo.md` | N319 · 1–144 | 2026-12-15T04:12:29 | `05e64be471630296cb699c293afe782a15a88aa1746cb46c86eebbb2f14d9108` |
| `lecturas/intercambio_cuantitativo.md` | N317 · 1–315 | 2026-12-15T04:00:32 | `b7e92149360b63762d53a124d1919577bcb8c2782954a8a70a7cc0e1217e8ce2` |
| `lecturas/revisar_intercambio.md` | N320 · §§1–6, líneas 1–288 | 2026-12-15T04:13:25 | `88a2c3afb283ae24d19b9dbb451e02b7a8393af5fe9be9f699bb6c3a05215aa2` |
| `alternativas/semilla_tasa.md` | N314 · 1–93 | 2026-12-15T04:03:04 | `f20b88b06ecd75ab5865be632fa0debaab81a88c14c33aff1f0f7e29cafe54fe` |
| `alternativas/finito_barreras.md` | N293 · 5–44 | 2026-12-15T03:33:52 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| `lecturas/espigas_cuantitativas.md` | N296 · 5–31, 86–177 | 2026-12-15T03:41:54 | `3ffef8a1a4c09df1d0a9ccbd619757442b56ca2089f248de4399abeb1b1bc59e` |
| `lecturas/potencia.md` | N219 · 259–278 | 2026-12-15T00:53:28 | `b6560cef93dbce3ffe88d5ed529fa0e722f5525641dece4b10a35bac734fc897` |
| `lecturas/transporte_puntual.md` | N235 · 206–230 | 2026-12-15T01:06:40 | `a8d33bae0861f05ed32d860dc29fec50b12eeb047a8dcf475bc66004eca93530` |
| `prueba/01_modelo.md` | 5–22 | 2026-12-14T18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| `prueba/25_excesos.md` | 3–35 | 2026-12-14T20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| `prueba/60_compacidad.md` | 5–198 | 2026-12-14T18:25:20 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| `prueba/61_conversion.md` | 5–67 | 2026-12-14T23:02:18 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| `prueba/70_interfaces.md` | 5–21, 44–51 | 2026-12-15T00:52:20 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| `prueba/74_osbd.md` | 5–26, 30–43 | 2026-12-14T22:45:07 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |

Para la referencia se consultó [Dauvergne, Ortmann y Virág, versión 7](https://arxiv.org/pdf/1812.00309v7#page=53), en la definición 10.1, lema 10.2, proposiciones 10.5–10.6 con (104), lema 10.8 y teorema 10.9. Las hipótesis sobre $R$ son de la ley ya identificada de referencia. No se invocó una velocidad de convergencia de un modelo discreto hacia esa ley.

La conclusión de N318 es para **una** entrada fijada en la comparación. La de N319 es para **un** compacto interior y un orden fijo, con acoplamientos que pueden depender del tamaño y de los demás parámetros. El campo crudo con $-\infty$ admite la afirmación en acceso de N319.29. La versión con piso admite el control del supremo en el acoplamiento y la interpolada el de Wasserstein en continuas. La identificación cualitativa o cuantitativa de una familia acoplada simultáneamente en el precio no se deduce de aquí.
