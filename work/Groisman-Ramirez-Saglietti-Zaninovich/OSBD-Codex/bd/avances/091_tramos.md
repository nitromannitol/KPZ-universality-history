# 091 · Control de todos los tramos a escala adaptada

15 de diciembre de 2026, versión 1. BD clásico con adhesión lateral en la recta y relojes ordinarios independientes de Poisson de tasa uno. Recogemos y ampliamos aquí la parte de techos y módulos de revisiones/barreras_contacto.md del 15 de diciembre. Se adaptan los argumentos de la auditoría a densidad fija, en ../avances/auditoria_kpz/prueba/ capítulos 24–25 y de ../eje/avances/ notas 307 §2 y 313. Las demostraciones usan 001 v2 §§1–4, 002 v2 §4, 085 v1 §6 con 086 v1 §13, 086 v1 §6 para BK, 088 v1 §§1,2 y 6 y 089 v1 §§1–2. No requieren una estimación de ganancia positiva.

## 1. Unidades

Para $r$ en un compacto interior sea $c=v'(r)$ y usemos $B_t=\sigma_t(r)$, $R_t=B_t^2$ en (620), extendiendo ambas por uno a duraciones por debajo del umbral fijo común. Para $T\ge t\ge1$,
$$
   d(T/t)^\theta\le B_T/B_t\le C(T/t)^\Theta,\qquad
   0<\theta\le1/4,\quad \theta\le\Theta<1/2,\quad B_t\ge d t^{1/4}.
 \tag{654}
$$
Basta 088 §6 y (624). Sin suponer convergencia de las unidades a potencias, las razones en (654) son uniformes en el compacto.

Sea $S\ge1$ la duración de referencia determinista y sean $B=B_S,R=R_S$. Usamos coordenadas
$$
         s=(t-t_C)/S,\qquad x=(i-ct-x_C)/R
$$
para anclas $t_C,x_C$ deterministas. En una trayectoria de duración $t$ entre sitios $i,j$, con premio físico $Q$ de permanencias, usamos el premio corregido y el normalizado
$$
                   Z=Q+r(j-i)-t v(r),\qquad U=Z/B .
$$
Estos premios son aditivos en cortes compatibles. Sea $D$ el diámetro de las posiciones transversales $x$ de la trayectoria, incluyendo las caras anterior y posterior de cada salto. Si una frontera espacial coincide con un reloj, la convención de pertenencia del sitio se fija de antemano. Las estimaciones sirven también con un eje móvil de velocidad determinista $c'$ con $|c'-c| S\le C R$. Para un tramo de duración $t$ el cambio en el diámetro es a lo sumo $Ct/S$, absorbible en (655) por $1-\theta\ge3\theta/4$. Se ajustan las anclas al comienzo de la losa. Los centros de premio conservan siempre $r,v(r)$ exactos.

## 2. Techos y empalmes ordinarios

En una losa ordinaria de duración $S$ fijemos $0<\xi<\theta/8$. Hay $k>0$ y $V\ge1$ de normas de todo orden uniformes tales que para $\Delta=(1+t)/S$ vale simultáneamente en todos sus subintervalos de duración $t$
$$
    U + k\Delta^{-\theta} D\le
              V\Delta^{3\theta/4}(1+|x|)^\xi .
    \tag{655}
$$
Se puede usar cualquiera de las dos puntas $x$ como referencia. Desde toda punta inicial dada hay una conexión que cumple (655) con $-U$ en vez de $U$. También hacia toda punta final dada. Se admiten los dos cortes laterales de una marca y duración cero, interpretando el cobro según las caras elegidas. Una losa de duración $aS$ para $a$ fijo en un compacto positivo tiene esta misma propiedad en unidades de $S$ por cambio de constantes.

Detallamos los cambios para BD bilateral. En pieza determinista de largo $u\ge1$, con celdas de ancho $R_u$, sea $b'$ la celda de llegada de un camino y $b$ la de partida. El máximo de $Z/B_u+k_0 |b-b'|$ sobre los caminos de toda la pieza con $b'$ fijo tiene parte positiva de normas uniformes, para $k_0>0$ pequeño. En efecto al cambiar $r$ a $z=r\pm a/B_u$ con $a$ fijo pequeño y el signo del desplazamiento respecto de la característica,
$$
     Z_r/B_u\le Z_z/B_u-a|b-b'|+C .
$$
La corrección usa $u U(r,1/B_u)=R_u$ y convexidad como en 088 §6. Aquí $U(r,h)$ de dos argumentos es el ancho angular de (620). Por (609) al precio $z$ y el paso $1/B_u$ el máximo a extremo fijo cuesta $O_p(B_u)$ en cada norma fija, pues $U(z,1/B_u)\le C U(r,1/B_u)$.
 Al maximizar sobre $b'$ **dentro** de una celda, la oscilación adicional cuesta $O_p(\sqrt{R_u})$ por (559) a ese precio. Para $u$ acotado sirve el cono de listas. Con $b$ fijo y $b'$ libre se reserva la mitad del descuento y se suman las colas en $b'$. El máximo por lo tanto cuesta lo mismo en toda norma fija. Para un enlace desde una fila se intenta avanzar $\lfloor cu\rfloor$ y para enlazar hacia una fila se intenta llegar con ese mismo avance. Los déficits máximos sobre la celda tienen las mismas normas por (622), (625) y la malla diádica en el rectángulo de dos extremos, con orden de momento $p>4$. Si falla el acceso se usa la vertical, de coste $O(u+1)$ en un suceso de probabilidad $\le Ce^{-du}$ por (10) y unión sobre las filas.

Partimos la losa por mitades hasta piezas de longitud en $[1,2)$. En el nivel último se aplican esas afirmaciones a todos los subintervalos de la pieza por prolongación vertical para el techo y por espera para el enlace, pagando las variaciones de centro acotadas en los intervalos de duración menor que dos. Tomando el supremo sobre piezas de nivel $j$ y celdas $b$ (o $b'$) tras dividir los costes por $2^{j\theta/16}(1+|b|)^\xi$ se obtiene un $W$ de normas de todo orden, pues las potencias $p$ grandes se suman. Descomponemos cada subintervalo en a lo sumo dos piezas por nivel y los fragmentos extremos. Para el techo se corta previamente en los dos extremos de la oscilación, admitiendo cortes laterales. Sea $D_*$ la suma de los módulos de los desplazamientos transversales de las piezas en unidades de $R$. Paga $D$ para el techo. En una pieza de duración $u$, 
$$
 (B_u/B)(1+|b|)^\xi\le C(u/S)^{\theta(1-2\xi)}(1+|x|+D_*)^\xi .
$$
Se usa la longitud de la pieza madre para un fragmento final. El descuento físico en desplazamiento cambia por $B/B_u\ge d(S/u)^\theta$. Así la suma cobra $d'\Delta^{-\theta}D_*$ y cuesta $CW\Delta^{5\theta/6}(1+|x|+D_*)^\xi$. En la suma se usa $\theta(1-2\xi)-\theta/16>5\theta/6$ y la serie geométrica desde la mayor de las piezas. Se absorbe el término en $D_*^\xi$ por la mitad del descuento y una potencia de $W$ por $\Delta^{3\theta/4}$. En el enlace se concatenan las opciones en orden directo o inverso y al final se suma con el techo del camino obtenido para cobrar $D$, que aquí podría superar $D_*$. Se obtiene (655).


## 3. Una cola exponencial

Para cada celda determinista de ancho uno en la coordenada transversal y $l\ge1$,
$$
  \mathbb P\{\exists\pi\ \text{en un subintervalo de la losa}:
             \ \text{inicio en la celda},\ U+k'D\ge l\}\le C e^{-d l}.
 \tag{656}
$$
Vale también con final en la celda. Los tiempos y los sitios se pueden elegir con el ambiente. Partimos la coordenada transversal en celdas de ancho uno usando una partición determinista que contenga la prescrita. Se puede desdoblar una celda cerrada en dos semicerradas. Por (655), si $0<k'$ es menor que la mitad del mínimo de $k\Delta^{-\theta}$ en $0<\Delta\le2$, para una pareja de celdas de índices $b,b'$ la probabilidad del éxito entre ellas es
$$
                     \le C_m(1+l+|b-b'|)^{-m}
$$
a todo orden $m$ fijo. Se ancla el eje en una de las celdas y se usa $D\ge|b-b'|-1$. A nivel $l_0$ fijo grande, la suma sobre cualquier extremo con el otro fijo está acotada por $1/2$.

A lo largo de una trayectoria $U+k'D$ es subaditivo por partición temporal. Los aumentos en las marcas están acotados por una constante $C_0$ que cubre $1+|r|$ y el salto transversal de una unidad física. Entre marcas la cantidad es continua. Si alcanza $m(l_0+C_0)$ hay por tanto al menos $m$ fragmentos con puntaje $\ge l_0$, cortando desde la punta indicada al llegar al umbral y reiniciando en cada corte. Cada marca de cruce se asigna al fragmento que la usó y se reinicia por la otra cara temporal sin repetir el cobro. Este procedimiento vale en ambas direcciones de exploración, conservando el significado físico de los premios.

Con una lista fija de celdas en los cortes, cada fragmento certifica un suceso creciente por sus marcas, incluyendo los saltos de pago cero. Se pueden omitir otras marcas en la misma columna. Por BK como en 086 §6 la probabilidad de ocurrencia con certificados disjuntos es a lo sumo el producto de las probabilidades, incluso si la trayectoria vuelve a un mismo reloj. Para más de dos sucesos se itera usando la unión de los certificados previos. Primero se restringe a cajas finitas y luego se agota el espacio pues todo testigo tiene una lista finita. La medibilidad con tiempos libres se obtiene enumerando las marcas usadas, las caras de los extremos de oscilación y las posiciones de partida, y comprobando desigualdades lineales en los tiempos de los extremos en los intervalos correspondientes. Al sumar desde la punta no fijada se obtiene $2^{-m}$. Esto demuestra (656).

## 4. Continuidad en las cuatro coordenadas

En todo compacto de posiciones y fechas en el dominio de ambas puntas con duración normalizada $\ge b>0$, para $1/S\le\rho\le\rho_0$ pequeño, salvo error $\le C_p\rho^p$ para cualquier $p$, hay acceso simultáneo, los máximos centrados y normalizados son de módulo $\le C\rho^{-\theta/8}$ y difieren en $\le C\rho^{\theta/8}$ en consultas a distancia supremo $\le\rho$. En efecto por (625), a fechas fijas, el módulo espacial a radio $h=\rho^{\theta/2}$ cuesta $C_m h^{1/2-2/m}$ en norma $m$ para $m>4$ sobre el compacto. Se cubre con $O(h^{-2})$ cuadrados y dentro de cada uno se usa la malla diádica hasta el espaciamiento de una fila. Para los valores absolutos sirve además (622) en los anclajes. La falla de acceso simultáneo cuesta $\le C e^{-dS}$ por (10), tomando una malla temporal fija con holgura interior y esperando antes y después por vertical. Así, en todas las parejas de fechas de malla de paso $\rho$ separadas por $\ge b/2$, podemos exigir el módulo espacial $\le\rho^{\theta/8}$ y la cota de valor absoluto $\rho^{-\theta/8}$ en un compacto ampliado, al coste anunciado eligiendo $m$ grande. Pedimos también $V\le\rho^{-\theta/8}$ en (655).

En dos consultas cercanas usamos una pareja de fechas de esa malla común interior, dejando huecos de longitud $\le3\rho$ en cada extremo. Los enlaces de (655) en esos huecos pierden $\le C\rho^{5\theta/8}$ y se desplazan $\le C\rho^{13\theta/8}$. Esto da un piso $-C\rho^{-\theta/8}$ en la consulta completa. En cada óptimo se acota por (655) el premio del complemento de cada hueco desde la punta opuesta en $C\rho^{-\theta/8}$, luego el hueco se desplaza $\le C\rho^{7\theta/8}$ y aporta $\le C\rho^{5\theta/8}$. Las puntas interiores del óptimo en una consulta y de los enlaces en la otra distan $\le\rho+2/R+C\rho^{7\theta/8}<h$. Se compara en la malla en ambos sentidos. Vale también para tiempos reales, sitios redondeados y cortes a ambos lados de las marcas.


En resumen, sean $H^{\rm nor}$ los premios máximos normalizados con los centros exactos, leídos en las filas más próximas a las coordenadas y conservando $-\infty$ en inaccesibilidad. Dadas las dos parejas $\mathbf u,\mathbf v$ de posiciones y épocas de partida y llegada en el compacto anterior, para cada $1/S\le\rho\le\rho_0$ fijo se tiene simultáneamente en las consultas indicadas, con probabilidad de fallo $\le C_m\rho^m$,
$$
 \begin{aligned}
        \sup_{\mathbf u}|H^{\rm nor}(\mathbf u)|&\le C\rho^{-\theta/8},\\
        \sup_{\|\mathbf u-\mathbf v\|_\infty\le\rho}
             |H^{\rm nor}(\mathbf u)-H^{\rm nor}(\mathbf v)|
                                  &\le C\rho^{\theta/8}.
 \end{aligned}
 \tag{657}
$$
El suceso incluye acceso. Para varias escalas diádicas se suman sus probabilidades de fallo. Las épocas pueden variar en un intervalo fijo de longitud mayor que uno en unidades de $S$, agrandando la losa de referencia. El argumento con mallas usa sólo cotas de una losa, con sus constantes cambiadas por factores acotados de (654).

## 5. Límites de las cuatro coordenadas

Consideremos una sucesión de $S\to\infty$ con precios en el compacto interior. Usemos $t_C=x_C=0$. Escribimos las parejas de puntos como $(x,a;y,b)$ con $a<b$ en unidades de $S$. La lectura anterior corresponde a las filas más próximas a $cSa+Rx$ y $cSb+Ry$, con tiempo físico de $Sa$ a $Sb$. Se pueden usar relojes en todos los tiempos reales por extensión independiente. Aplicamos el piso cero al premio físico sólo en la interpolación. En la malla de las cuatro coordenadas de paso $1/S$ interpolamos multilinealmente, por ejemplo dando valor cero al campo normalizado en los nodos con $b\le a$. El tratamiento de esos nodos deja de intervenir en cada compacto del dominio abierto.

Las interpolaciones son ajustadas para convergencia uniforme local y el error uniforme al sustituir las lecturas crudas por la interpolación tiende a cero en probabilidad en cada compacto. En efecto (657) con $\rho=2/S$ controla la segunda afirmación. Para la primera se usa (657) en una escala fija pequeña y en las sucesivas mitades hasta la última por encima de $1/S$, con suma de probabilidades de fallo arbitrariamente pequeña al elegir la primera escala. En el último intervalo de escalas se controla la interpolación por su variación lineal por coordenada entre nodos consecutivos. Por compacidad de Arzelà y Ascoli y agotamiento del dominio se obtiene el ajuste.

Sea $\mathcal L(x,a;y,b)$ un límite subsecuencial continuo. Tiene las propiedades siguientes.
* Su ley es invariante por traslaciones comunes de los tiempos y por traslaciones comunes de las posiciones. Los campos en intervalos temporales deterministas con interiores disjuntos son independientes.
* Para cada conjunto compacto de parejas con $b-a$ separado de cero, las varianzas son finitas y tienen piso positivo. Las varianzas de las lecturas interpoladas convergen en la subsucesión para cada pareja.
* Casi seguramente, para todo $a<u<b$ y $x,y\in\mathbb R$,
$$
       \mathcal L(x,a;y,b)=\max_{z\in\mathbb R}
               \{\mathcal L(x,a;z,u)+\mathcal L(z,u;y,b)\}.
 \tag{658}
$$
En particular $\mathcal L$ es una métrica dirigida en el sentido de la desigualdad triangular inversa.

Las invariancias se comprueban en listas finitas por estacionariedad de Poisson. En la traslación temporal hay además que trasladar las filas por el entero más próximo a $cS$ veces el incremento normalizado, pagando como máximo un error de dos filas en cada extremo, despreciable por (657). La independencia se comprueba en las lecturas crudas de las listas antes de interpolar y pasa a la ley límite, usando después continuidad y una familia numerable densa. Los momentos son los de (622) y (654) con margen uniforme en el compacto. En las interpolaciones basta la cota superior en un orden mayor para tener integrabilidad uniforme y luego usar la aproximación en probabilidad para compartir los límites con las lecturas crudas.

## 6. Caminos en un límite subsecuencial

Para probar (658) y tratar la elección de los caminantes fijamos primero un compacto de extremos en el dominio. Por (655) y (657), salvo probabilidad arbitrariamente pequeña, todas las rutas óptimas entre ellos están en un compacto transversal común. En efecto el piso $-C$ para el premio normalizado y el descuento lineal en el diámetro con referencia en el extremo inicial dan ese confinamiento. Cada subtramo tiene también premio $\ge-C'$ descontando los techos del prefijo y del sufijo con las respectivas puntas exteriores. Por tanto en cada subintervalo de duración normalizada $\Delta_0$ de cada óptimo,
$$
                  D_{\rm tramo}\le C''(\Delta_0+1/S)^\theta .
 \tag{659}
$$
El factor aleatorio se controla en probabilidad de forma uniforme. Más precisamente fuera del fallo de acceso y del piso, de probabilidad arbitrariamente pequeña, sólo se usa el control de (655) en un intervalo temporal fijo ampliado. Se admiten en (659) los sitios de ambas caras de cualquier salto y todos los empates.

Para detallar el paso simultáneo, agotamos el dominio por compactos, por ejemplo con módulo de coordenadas $\le l$ y duración $\ge1/l$ para cada entero $l$. Registramos junto al campo interpolado, por cada compacto, la constante de (655) en la losa ampliada, el supremo del módulo de las lecturas crudas y el supremo de los errores de interpolación, dando a los dos últimos valor $+\infty$ en fallo de acceso. Se puede calcular el supremo en una caja finita casi seguramente por los conos y el número finito de caras temporales para cada horizonte. Estos registros son ajustados en los reales extendidos y sus límites son finitos casi seguramente, con los errores nulos. Extrayendo otra subsucesión podemos realizar la convergencia conjunta casi seguramente por el teorema de representación de Skorokhod en el producto separable completo. Se recuperan condicionalmente las realizaciones discretas por sus leyes regulares dado el registro, pues los relojes forman un espacio boreliano estándar de configuraciones. Sólo se usa esta realización para afirmaciones sobre la ley límite.

En tal realización la cota de los diámetros y (659) valen eventualmente en cada compacto con una constante finita dependiente del compacto y de la realización. Para extremos convergentes dentro del dominio consideramos cualquier sucesión de óptimos. En coordenadas transversales interpolamos linealmente sus valores a tiempos de una partición del intervalo de la trayectoria en partes de duración física entre uno y dos. La distancia uniforme a la trayectoria original es $O(S^{-\theta})$ por (659). Después de reparametrizar afínmente los tiempos en $[0,1]$ hay compacidad subsecuencial de las trayectorias. Todo límite, escrito de nuevo en sus tiempos reales normalizados $[a,b]$, es un camino continuo $\pi$ de $x$ a $y$ con módulo Hölder de orden $\theta$.

Para cada partición finita $a=t_0<t_1<\cdots<t_m=b$ se toman los cortes correspondientes de las trayectorias discretas. La sustitución de un subtramo por uno mejor entre sus puntas contradiría la optimalidad, por lo que se tiene igualdad de premios máximos sumados. El corte en una marca, si ocurre, usa el sitio posterior y la marca se cobra sólo en el tramo que termina allí. Los extremos intermedios están en un compacto, las duraciones de la partición tienen mínimo positivo y las lecturas crudas convergen localmente en la realización, de modo que
$$
       \mathcal L(x,a;y,b)
         =\sum_{i=1}^m
            \mathcal L(\pi(t_{i-1}),t_{i-1};\pi(t_i),t_i).
 \tag{660}
$$
La desigualdad opuesta a mejorar el miembro izquierdo con cualquier elección intermedia se obtiene en la misma realización por concatenación discreta y límite. En particular (658) vale para todos los extremos y tiempos, con máximo alcanzado. Los argumentos son deterministas una vez fijada la convergencia local en todos los compactos y las cotas de las trayectorias. Así existen geodésicas del límite entre todas las parejas y todo límite de óptimos es una de ellas. Esta conclusión deja abiertas la unicidad, la aproximación de cada geodésica por óptimos y la identificación de la ley de $\mathcal L$.
