# Dictamen independiente sobre §§10–13 de BD bilateral

15 de diciembre de 2026, Santiago de Chile. Revisé el corte [articulo_20261215_1216](../../historial/articulo_20261215_1216/BD_KPZ.tex). El SHA-256 del PDF es `a9cb783d6507b3b254b93ae18c4de0ae164f2b4258e8c57e611c4860f261c7f1`. Verifiqué todas las entradas del manifiesto. Las líneas que cito corresponden a los archivos TeX de ese corte, dentro de *sections/*.

## Conclusión y límites

**No encontré un enunciado falso ni una laguna sustantiva en el tramo encargado.** La prueba de la masa integrada cierra primero para el déficit ordinario y después para el desplazado. En la obtención de la cota inferior espacial, la operación que usa un reloj auxiliar se hace con el adjunto. La activación que controla su costo se hace con la dinámica original. La transposición al borrar la marca enlaza correctamente ambas operaciones.

Reconstruí los antecedentes de §§1–9 y revisé los usos posteriores de estos resultados, en particular §§14–16 y §33. Este dictamen se limita a esa cadena de implicaciones. No certifica la identificación posterior del paisaje. Los antecedentes bibliográficos mencionados como inspiración en §§7 y 10 no funcionan como premisas matemáticas de estos argumentos. El texto prueba internamente la desigualdad de ocurrencia disjunta y las reglas de Poisson que necesita.

La uniformidad se entiende para elecciones deterministas en compactos interiores, con ampliaciones fijadas antes de tomar límites. La cota espacial es para observaciones a edad determinista y para la ley estacionaria. La proposición de contactos acota una **medida integrada**, dividida por el supremo de las esperanzas de un peso terminal. No proporciona la ley condicional del entorno de cualquier contacto elegido mirando los relojes.

## 1. Antecedentes y riesgo de circularidad

* La lista de marcas de §1 permite ignorar puntos e incluye los saltos de recompensa cero. El número esperado de realizaciones de una palabra de longitud $j$ es $t^j/j!$, aun repitiendo sitios, por la medida factorial de los puntos distintos. Con destino fijo hay a lo sumo $3^{j-1}$ palabras y con inicio fijo a lo sumo $3^j$. Esta observación justifica tanto las colas de longitud como la exhaustión de cajas. El núcleo que se concatena es $H$. El piso $H^+$ sólo interviene al medir observables.
* En la concentración afín, el incremento medio $p_i$ de la lectura transpuesta está en $[0,m'(s)]$ en las unidades de §1. La desigualdad de la cuerda para la exponencial conserva el sentido para $\theta<0$. El cambio de tiempo aporta $O(\theta^2 t)$ al logaritmo centrado. La cota superior centrada en $tv(r)$ usa $m_r(t)\le tv(r)$ sin pagar un prefactor polinómico. Ésta es la versión usada al invertir el costo de un tipo en §10.
* En la estimación de un desplazamiento de §1, el mínimo de $W(r)-rq_*$ existe por el intervalo de desplazamientos activos extremos, incluso si $q_*$ es uno de los extremos. Si $q$ es el activo más cercano de los dos que encierran a $q_*$, el punto $q_*+(A/B)(q_*-q)$ sigue entre ellos porque $A/B\le1$. La concavidad permite concatenar sólo uno de los dos. No se supone que cada sitio sea un origen óptimo para algún precio.
* En §2, al pasar de bits a Poisson, dos retenciones de la misma nube de intensidad $l$ comparten intensidad $1/l$. El desacoplamiento de esa parte cuesta a lo sumo $3V/l$ en volumen $V$. Se obtiene el producto después del límite. Para invocar la desigualdad en §10 bastan testigos formados por las propias marcas, en cajas crecientes. La prueba de diferenciabilidad de §2 usa dos argumentos de parada en experimentos ordinarios separados al permitir tiempos libres. No exige que la trayectoria elegida sea previsible.
* De §§2–4 se necesitan el módulo logarítmico de $R=-g'$, la atracción de la recta hacia el minimizador y que los precios interiores tengan todas sus direcciones de soporte lejos de los frentes. En la construcción estacionaria, la igualdad de las medias de mínimos y máximos acoplados se obtiene por conservación y estacionariedad. La igualdad de actividades que se usa después se deduce **en las marcas** y se compensa. El argumento de las franjas de §4 sólo usa el déficit a un desplazamiento y la martingala de §3. En el pago por reservas se descarta la única franja del grupo que puede tocar la región prescrita de la reserva.
* Para $p>q$ en §5, las cotas a los tres precios dan $(p-q)(k_p-k_q)/2\ge sA-5sA/10$. Al exceder uno la diferencia de desplazamientos, los caminos se encuentran y el intercambio da $Y_S^q\le Y_s^p$. Antes de §8 basta un calendario con edades $nB^{(3/2)^j}$ por el módulo logarítmico. El encadenamiento con edades diádicas de §11 necesita después la convexidad cuantitativa de §8.
* Las dos pérdidas logarítmicas de §§6–7 tienen pruebas anteriores al contacto integrado. Para la superior, en la tabla de *06_separation*, líneas 161–189, cada $\Gamma$ carga un subintervalo de un salto de un máximo de clase. Se trata cada orientación por separado, trasladando el pasado una columna a corte fijo sólo en la primera, se inserta una marca y se suma por la fórmula de Mecke. La banda final de ancho $CB_0$ limita la variación y el precio admisible tiene longitud $CB_0$, donde $B_0=K(\log(2+T)+y)$. Para la inferior, en *07_adjoint*, líneas 327–358, la cota sobre ancestros de §5 permite usar $j\le c_0T^{1/3}$. La pérdida por cadenas posteriores es entonces $CT^2e^{-cl}$, tras integrar un intervalo de precios de longitud a lo sumo $1/8$. Basta $l=O(\log T)$ y, por reflexión, dos marcas auxiliares.
* Con la cota superior preliminar, §8 obtiene $v(q+h)+v(q-h)-2v(q)\gtrsim h^3/\log^4(2/h)$. En efecto, una segunda diferencia demasiado chica a $T=Jh^{-4}\log^6(2/h)$ daría $B\lesssim\log^2(2/h)/h$, y la inserción dentro del tubo da $T^2\lesssim B^2TB/h$, imposible al elegir $J$ grande. En §9 la cota inferior preliminar a edad de orden $S^5$ cubre distancias $aS+O(1)$ y da $F(S)\gtrsim\sqrt{aS}/L$. Al seleccionar $t\in[b^{-2}M^{-4},b^{-2}M^{-2}]$ quedan $b\sqrt t\le M^{-1}$ y $\kappa\sqrt t\ge M$ con $a\ge M^{-o(1)}$. Esto permite aplicar de nuevo la comparación de franjas y da la pérdida de tangente $\exp[-C\log^2(2/|x|)]$.

En particular, la pérdida de tangente empleada en §10 y la convexidad empleada en §11 preceden a la mejora de §13. Ninguna requiere doblamiento de la medida de velocidades, curvatura clásica o un límite browniano.

## 2. Un cruce y dos listas en §10

Escribo $p=R(c)$, $L=h^{11/10}$, $N=\lceil h^{11/20}\rceil$, $m=L/N$, $J_0=h^{3/4}$ y $B_h=h/\log^{102}h$. Para el registro de tipos, $X=0$ implica $Y=N\bar a-Lg(c)$ por $v(p)=g(c)+pc$. Las dos elecciones baratas de desplazamiento redondeado dan costo $O(N\log h)=o(B_h)$ y pérdida $O(Nm^{3/5})=O(h^{22/25})=o(h)$. Las elecciones de velocidad $c\pm\epsilon$ dan las correcciones opuestas del desplazamiento con costo igual de pequeño.

En *10_crossing*, líneas 78–137, la desviación permitida es $\delta=\log^{-250}h$, $s=h^{1/40}$ y $t\asymp s\delta$. Se tiene $\log^2(2/\delta)=O((\log\log h)^2)=o(\log s)$. Así la pérdida tangente excede $s^{-1/10}$ uniformemente. Los controles afines en $p,R(c\pm\delta)$ y el cono se imponen antes de elegir el camino. Sumando el descuento sobre los intervalos con velocidad desviada, su fracción es a lo sumo

$$
 C s^{1/10}(t^{-2/5}+m^{-2/5})
 = O(h^{-3/400}\log^{100} h)=o(\delta).
$$

Al agrupar $O(\delta^{-1})$ intervalos, la mitad del tiempo queda en bloques sin excepción. La suma de errores transversales en cada uno y la longitud dentro de cada intervalo cuestan $O(s\delta)$. Entre $\exp[O((m/s)\log h)]$ registros de sitios iniciales se fija uno determinista por unión. Su tubo tiene volumen $V_0=O(ms\delta)$. La ocupación del testigo, elegido con los relojes viejos, es un subconjunto de medida al menos $m/2$ una vez condicionada esa configuración. Los regresos al mismo sitio usan intervalos de tiempo disjuntos de **una** nube adicional.

Con $\alpha=\log^{110}h/s$, la probabilidad de ganar $\alpha m/4$ en esa nube es al menos $1/2$ para $h$ grande. El costo por Cauchy–Schwarz es $O(1+(m/s)\log h+\alpha^2 V_0)$. Al dividir por $\alpha m/\log^{102}h$ las dos razones variables son $O(\log^{-7}h)$ y $O(\log^{-38}h)$. El descarte de longitudes mayores que $J_0$ cuesta probabilidad $\exp[-\Omega(J_0\log h)]$, menor que la probabilidad inferior recién obtenida. La selección de un tipo adicional cuesta $O(\log h)$.

Para cualquier tipo, la cola afín superior en el destino fijo implica
$a+pd-mv(p)\le C(\sqrt{m(1+r)}+1+r)$, con $r$ su costo. De aquí $Y\le C(\sqrt{L(N+B_h)}+N+B_h)=o(\alpha L)$ si $D\le B_h$, aun con $X$ libre. Mezclar una fracción $Ah/(\alpha L)$ de la familia mejorada cuesta $o(B_h)$ para cada $A$ fijo y aporta al menos $(d_0-o(1))Ah$. Esto fuerza $S_*/h\to\infty$. Si $|X|\le C_0h$ con costo $\le0.95B_h$, primero se corrige $X$ a costo adicional $o(B_h)$ y pérdida $O_{C_0}(h)$. Luego se aplica la misma mezcla con $A$ elegido después de $C_0$. Así se excluye $Y\ge S_*-C_0h$.

La realización usa a lo sumo cuatro tipos. En cada paso el número de bloques efectivamente usado difiere del índice por a lo sumo cuatro. El error espacial dentro y al final del paso es $O(J_0+m)$, también respecto del tiempo efectivo. La reserva $R_0\asymp h^{9/10}$ lo absorbe y cuesta $o(h)$ de recompensa. Las probabilidades de bloques prescritos se multiplican por independencia temporal. El conector final tiene velocidad en un compacto interior y la trayectoria queda en radio $h$.

Para la cota opuesta, esperar hacia afuera de ambos extremos permite tiempos en la malla $m$ conservando las marcas. Se pierden $O(m)$ de centrado temporal y $O(h)$ al corregir por desplazamiento. Una probabilidad al menos $e^{-0.90B_h}$ con extremos fijos permitiría, tras imponer longitud $O(L)$ y pagar $O(N\log L)$ por registros, uno de costo $\le0.92 B_h$. Las piezas largas tienen costo $\ge d j\log h$ y suman longitud $O(B_h/\log h)$. Reemplazarlas por vacías y completar las restantes con la mezcla barata contradice la exclusión anterior. Para dos listas se obtiene $1.80B_h$ antes de la unión polinómica y $1.7B_h$ después. El argumento permite excursiones sin control intermedio, lo que resulta decisivo en §12.

## 3. La medida de contactos en §11

Con la ley de Poisson ordinaria y un inicio determinista $a$, la medida es
$$
 \Lambda_a(Y)=\mathfrak M^{-1}\int_a^0
   \mathbb E\sum_i {\bf1}_{J_i}\Omega(Q_j-P_i+\rho)Y_i(u)\,du.
$$
El factor anterior a $Y$ es medible respecto del futuro estricto de $u$. Para los supremos auxiliares $\mathcal A,\mathcal H$ se mantienen fijos $a_0,f$, los dos grupos, sus premios y el peso. Se toma el supremo en los umbrales y en $a\in[a_0,0]$. La finitud inicial, aunque dependa de todos los datos, basta para absorber factores.

**Niveles.** Para un nivel $l$ de la clase residual común, la prioridad $P\ge Q-l$ y su complemento estricto no pueden invertirse entre filas viables por el intercambio de caminos. Puede haber huecos. Para $u,l$ fijos hay a lo sumo una pareja vecina que realiza la frontera. Una continuación óptima de una fila de la primera clase conservará esa clase, pues de lo contrario la preferencia estricta contraria se propagaría hacia atrás. Para la segunda clase basta propagar una desigualdad débil. De aquí la monotonía de ambos máximos de clase, incluidos sus saltos desde $-\infty$.

Con $D_i\le z$, si $A=F-P_i-h_i$ y $B=G-Q_j-h_i$, entonces $0\le A\le z$ y $h_j-h_i\le B\le z$. El centro $r_0=Q_j-P_i$ dista de $G-F$ a lo sumo $z+|h_i-h_j|$. La corrección hasta un nivel permitido cuesta a lo sumo $1+\max(0,Q_i-Q_j,P_j-P_i)$, omitiendo las restricciones infinitas. Los términos finitos están acotados por $z+|h_i-h_j|$. Esto prueba la comparación de niveles en ambas orientaciones. Para $D'_i$ sólo se usa directamente a edad cero, cuando mover cualquier altura una columna cuesta una constante por la banda inicial.

**Pruebas de ventana finita.** En *11_contacts*, líneas 136–172, la separación de precios sucesivos es de orden $(j+1)^{-2}$. La segunda diferencia de §8 domina una constante por la cuarta potencia de esa separación. El exponente en la comparación de edades de §5 es entonces al menos $d s_j/(j+1)^{16}$ con $s_j=2^j\lceil x+|m|\rceil$. En el último paso se acorta la edad mayor si hace falta. El primer paso de concentración resta las medias iguales de las lecturas corregidas a los dos extremos. Las comparaciones usan sólo relojes de las ventanas anunciadas. Por reflexión se cubre el signo opuesto. Para una desigualdad no estricta del supremo basta probar excesos estrictos al umbral $x/2$ cuando $x$ es grande.

**Extracción de $L$ unidades de tiempo.** En una clase con longitud hasta $m$ se cumple, para cualquiera de los dos déficits,
$$
 D^\circ(h(u-L))\le D^\circ(h(u))+h_i(u)-h_i(u-L)
 \le z+Cm+B_i(u-L)
$$
sobre el suceso estudiado. Las ofertas en los dos lados de esta comparación son las mismas, obtenidas después de $u$. La primera desigualdad usa crecimiento de cada altura y la segunda se prueba recorriendo la lista hacia $i$. El evento relajado de la izquierda es controlable con las dos partes exteriores. Condicionadas éstas, la intersección de la clase de longitud con $E$ cuesta a lo sumo la media geométrica de sus dos cotas de probabilidad. No se presupone independencia entre $E$ y la longitud.

Al integrar sobre $u\ge a+L$, la ley conjunta del perfil anterior y del futuro coincide a cada corte con la que se obtiene iniciando en $a+L$. Es el mismo nuevo inicio para toda la integral y se conserva el denominador $\mathfrak M$. Si $a+L>0$ esta parte está vacía. En edades menores se pone $f$ en el corte y se usa el conteo de niveles con el peso $\Omega(X^0)$, cuya esperanza está incluida en $\mathfrak M$. Para edades inferiores a $\eta\le1$ esto deja $C\eta w(z)$, sin factor auxiliar.

La función $w$ es creciente porque el factor de corrección al derivar su logaritmo es como mínimo $1-100/201$. La submultiplicatividad sale de que $\log w(x)/x$ decrece. En las clases del sobre anterior se suma $\sum_{k\ge0}e^{-\theta k}w(k+1)<\infty$. Esto da la cota de eventos raros con factor $\mathcal H$. Al aplicar esa cota a las pruebas del sobre en $u-\ell$ se usa que el sitio elegido desde el futuro de $u$ ya está fijado por el condicionamiento. La pérdida de $w(Cs_j)$ es absorbible uniformemente porque
$$
 \sup_{j\ge0}\frac{(j+1)^{16}}{(\log n+j\log 2)^{100}}
 =O((\log n)^{-84}),\qquad n=\lceil x+|m|\rceil.
$$
El decaimiento resultante $e^{-dx}$ tiene tasa independiente de $\theta$, aunque la constante multiplicativa dependa de él. Se elige $\theta<d$ y sólo después el umbral de absorción para el supremo de $\mathcal H$. Queda $\mathcal H\le C\mathcal A$. Hasta aquí persiste $\mathcal A$ en las dos estimaciones de eventos raros.

## 4. Activación del déficit ordinario en §12

**Elección de parámetros.** La distancia de $K$ a los precios extremos permite tomar $p>\max_K|q|$ y $c(p)<d_0<d_1<d_2<1$. El margen de velocidad es al menos $(p-\max_K|q|)(d_0-c(p))>0$ por simetría de $v$. Después se eligen el radio del cono, $\epsilon,\gamma$ y la banda inicial. Esta elección es compatible con las ampliaciones de precios de §11. La variable $h=h_0+z$ y las duraciones de la ventana se fijan antes de observar los puntos.

**Elección del camino viejo.** En duración $s$, para el desplazamiento más cercano a $sc(q)$ la recompensa corregida es al menos $-\epsilon s$, salvo error exponencial, por §1. Tanto ésta como la del óptimo se comparan con la recta anclada en el destino a costo $(\gamma D_0+\epsilon)s$ cada una. La pérdida total es a lo sumo $(3\epsilon+2\gamma D_0)s<\Delta s/8$. En el tramo final se imponen conectividad hasta $j$ y longitud $O(h)$ para los candidatos a distancia $\le d_0t_*$ de $i$, una vez excluidos los desplazamientos más rápidos por el margen $\Delta$ y el exceso afín. Para el tramo largo se prueban primero los $O(h)$ destinos posibles y se controla el sobre inicial al rezago completo.

Para una secuencia de sitios prescrita, las variables de exceso afín de los bloques son independientes. El logaritmo de su momento exponencial total está acotado por $m\log C+C\theta^2mB$. Con $\theta$ fija pequeña se obtiene probabilidad $\le Ce^{-dmB}$ de superar $\Delta mB/8$. En combinación con la cota anterior esto deja a lo sumo $m/4$ bloques rápidos. La enumeración de $(C\mathcal R)^{m+1}$ secuencias cuesta $O(m\sqrt h)$ en el logaritmo.

**Las dos pruebas de bloque.** Los extremos de la cuerda central se redondean dentro del bloque previamente fijado y $|c'-c|\le1/L$. Cada lectura de la malla tiene duración entre $a_2h$ y $B$ y velocidad en un compacto interior al tomar $a_2$ grande. El costo de fallar tiene exponente al menos $dh^2/B\asymp h^{9/10}$. Entre puntos de malla se puede esperar. Para la cota superior de la altura vieja en el tubo se prolonga hasta $y$ y se usa la igualdad de óptimo del bloque entre $x$ e $y$. Esto funciona aun si el camino viejo salió del tubo.

La prohibición de listas de longitud mayor que $C_2 L$ se controla esperando desde el comienzo en cada uno de $O(L)$ sitios posibles y aplicando el cono desde un sitio fijo. El segundo test calcula la probabilidad de la unión prohibida integrando sobre una nube ordinaria dentro del tubo y conservando el exterior del intervalo central. Por Markov su fallo cuesta $Ce^{-0.3B_h}$. Para $h$ suficientemente grande se tiene $B_h\gg h^{9/10}$. Los pares de tests son independientes entre bloques para cada secuencia prescrita. La unión sobre secuencias deja exponente negativo de orden
$$
 m h^{9/10}\asymp\mathcal R h^{-1/5}
 \quad\text{frente a}\quad O(m\sqrt h).
$$
La raíz cuadrada de esa cota de probabilidad absorbe $w(C\mathcal R)$ porque $\log w(C\mathcal R)=O(\mathcal R h^{-50})$. Las pruebas cortas se pagan con $w(Ch)e^{-dh}$. Así los errores integrados tienen el factor $\mathcal A w(z)e^{-d'h}$ requerido. Para edades menores que $S_0$ se usa directamente el conteo en niveles con el **peso terminal real**, después de excluir $B_i(u)>h$. Pagar $w(CS_0)$ allí sería insuficiente.

**Resiembra y entradas múltiples.** Dado todo el entorno viejo, el cruce alto usa sólo la nube nueva y la prohibición puede involucrar el exterior. Restar las probabilidades da al menos $e^{-1.1B_h}-e^{-1.4B_h}\ge e^{-1.2B_h}$. No se multiplican dos probabilidades dependientes. Las conexiones inicial y final del bloque quedan disponibles, así como el acceso alternativo a $j$. Se obtiene un aumento de al menos $S-Ch$ en ambas ofertas de referencia y se conservan el nivel elegido, $J_i$ y su peso.

Una trayectoria nueva que supera su máximo terminal viejo ha usado al menos una marca sustituida. Para la primera y la última de esas marcas, el prefijo hasta $k_1,t_1-$ y el sufijo desde $k_2,t_2$ siguen siendo factibles con los relojes viejos. Por ello la mejora es a lo sumo
$$
 A_0+h_{k_1}(t_1-)-h_{k_2}(t_2)
 \le A_0-(t_2-t_1)g(c')+C_4h.
$$
Aquí $A_0$ incluye ambas marcas extremas y **toda** la excursión intermedia, aun si la lista sale y vuelve varias veces. Para un extremo único se cuenta una sola marca. Esperar menos de una unidad antes del primer uso da un inicio abierto, a costo $O(1)$ y con ambos extremos en radio $2h$. Las fronteras temporales deterministas carecen de marcas casi seguramente para cada $i,u$ y sus opciones finitas. Basta esta afirmación en la integral.

La prohibición de listas largas limita los aumentos totales por $C_5 B$. Si las dos clases ya superaran los umbrales altos en $u-S_0$, sus dos continuaciones conservarían clases opuestas hasta $u$. En la dinámica física usar la misma marca fuerza el mismo sitio **después** de ella. Sus excursiones serían por tanto disjuntas y cada una tendría exceso al menos $S-(C_3+C_4+2)h$. Los valores de $C_3,C_4$ se fijan antes de $C_*$. La contradicción fuerza un aumento de clase que sigue siendo al menos uno después del truncamiento.

**Costo de seleccionar el bloque.** Para $W={\bf1}_{J_i}\omega_i$, $V$ la condición retenida e $I$ la condición en la imagen, a $i,u$ fijos se tiene
$$
 e^{-1.2B_h}\mathbb E[W{\bf1}_V]
 \le\sum_b\mathbb E[W{\bf1}_{V,\,b\text{ elegido}}{\bf1}_I(\omega^b)]
 \le\sum_b\mathbb E[W{\bf1}_I(\omega^b)].
$$
Cada sumando final tiene la ley ordinaria, pues $b$ ahora es determinista y $W$ sólo mira el futuro. Hay $O((1+\mathcal R)^3)$ opciones. Es esencial eliminar primero el selector. Por ejemplo, con dos intervalos fijos de longitud uno, sustituir el primero si estaba vacío y el segundo en otro caso deja al primero vacío con probabilidad $e^{-2}$, aunque cada sustitución fija conservaría $e^{-1}$.

En una sola realización ordinaria, $G-F$ es común a todos los cortes. Caben $O(1+B)$ niveles y a lo sumo una fila por nivel y corte. La variación total por máximo truncado es $\le C_7 B$, y su integral en ventanas móviles cuesta $\le C_7 B S_0$. El precio del peso es $e^{C\sqrt B}\Omega(X)$. Esto deja
$$
 \Lambda_a(D_i\le z)
 \le C(1+\mathcal R)^C e^{1.2B_h+C\sqrt B}
      +C'\mathcal A w(z)e^{-dh}.
$$
El logaritmo del primer sumando es $o(h/\log^{100}h)$. Se fija $h_0$ grande y se absorbe el segundo término tras dividir por $w(z)$ y tomar el supremo finito. El argumento no usa una cota previa uniforme de $\mathcal A$.

## 5. Desplazamiento y cota superior de §13

Una comparación puntual $D_i\le D'_i+C V_i$ con $V_i$ local sería falsa. Tómense $i=0$, $A=\{0\}$, $B=\{1,6\}$, premios cero, sin marcas futuras en los tres destinos y con perfil plano salvo $h_6=M$. Se realiza desde la recta plana con $M$ marcas en 6 y silencio en los vecinos y los sitios locales relevantes. Entonces $J_0$ vale, $D_0=M$, $D'_0=0$ y $V_0=1$. La comparación inversa también falla poniendo la altura excepcional en 7.

La solución de *12_activation*, líneas 331–357, sí cubre esos ejemplos. Dado el pasado hasta $u-L$ y el futuro de $u$, el ganador mínimo $k$ de la lectura ordinaria anterior ya está determinado. Para $k>i$ basta una marca en $k+1$ en el intervalo intermedio y para $k\le i$ basta esperar. La excepción tiene probabilidad condicional a lo sumo $e^{-L}$. Con las excepciones de cono y sobre se gasta $C\mathcal A' w(z)w(CL)e^{-dL}$, donde $\mathcal A'$ es el supremo aún pendiente del déficit desplazado. El éxito implica $D_i(h(u-L))\le z+CL$ con las mismas ofertas. Al cambiar el inicio a $a+L$ se aplica el resultado ordinario ya demostrado. Como $\log w(CL)=o(L)$ se fija $L$ grande y queda absorbido $\mathcal A'$.

En la identidad del hueco de §6 revisé ambos sentidos de $e-f$ y la igualdad. Al restar las lecturas directas y transpuestas se cancelan los emisores exteriores. Quedan tres lecturas directas en $k,j,j+1$, una de ellas igual a $R$, y dos adjuntas. Si la fila $j$ está vacía ambas contribuciones positivas desaparecen. En caso de igualdad se mantiene la prioridad derecha. Para una contribución positiva se tiene $J_k$ y la diferencia entre la normalización común por $P_k$ y la separada por $P_k,Q_j$ cuesta a lo sumo $|Q_j+rn-z-P_k|$. Ésta es precisamente $|e-f|$. En consecuencia
$$
 |z-(Q_j-P_k+rn)|+\mathcal D R+D'_k\le C V_k.
$$
El nivel de §11 usa prioridad débil a favor del primer grupo. El cálculo en §6 emplea la otra convención. Sólo se transfiere la desigualdad estricta $J_k$ y el déficit, de modo que ese cambio no afecta la integración.

Con $m\le V_k<m+1$ la longitud en $z$ y la respuesta se acotan por $C(m+1)$ cada una. El peso truncado $\psi$ satisface $\psi(s+t)\le\psi(s)e^{\sqrt{|t|}}$ por $\theta\min(|t|,x)\le\sqrt{|t|}$. Las cuatro diferencias locales dan $V_k\le C(1+B_k(u))$. Una vez descartada la condición de interfaz dependiente de $z$, se suma
$$
 C\sum_{m\ge0}(m+1)^2 e^{C\sqrt{m+1}} w(C'(m+1))e^{-dm}<\infty.
$$
La normalización por $\mathfrak M$ se restaura una vez y está acotada por $M_n$, el supremo en edades de la esperanza de la extensión por tangentes. De la comparación convexa sale $M_{n+1}\le(1+C\theta^2)M_n$. La base $M_1$ es uniforme por la envolvente de §5. Con $\theta=\epsilon\min(x/n,x^{-1/2})$ queda $n\theta^2\le\epsilon\theta x$. La cola es $C\exp[-d\min(x^2/n,\sqrt{x})]$.

Al integrar, los dos órdenes de momento son $\sqrt{np}$ y $p^2$. Para el máximo, hasta $2p^3$ se paga $(4p^3+1)^{1/p}$, uniformemente acotado. Por encima se descompone hasta longitudes entre $p^3$ y $2p^3$, donde ya se absorbe $p^2$ en $\sqrt{lp}$. La suma de $2^{j/p-j/2}$ es uniforme para $p\ge4$. El cuarto momento cubre los órdenes restantes. El paso a equilibrio se hace para longitud fija por atracción, con holgura en la cola. Las constantes siguen siendo uniformes en la longitud.

## 6. Adjunto, encuentro seleccionado y cota inferior

**Operación de §7.** En $K$ la marca se usa desde el sitio que suena. Tras invertir el tiempo se obtiene $H$ con extremos intercambiados. En *07_adjoint*, líneas 61–109, para cada precio relativo fijo fuera de la clase residual, la última fila izquierda antes de una marca es previsible. Si se agota la derecha debe seguir aplicándose el desplazamiento. En cada instante cada índice de un conjunto finito de destinos tiene una fuente de tasa uno, sin compartirla. Compensar el producto de funciones generatrices da los incrementos de Poisson ordinarios respecto de la filtración conjunta. El índice de destino del único reloj auxiliar puede cambiar. Una trayectoria ganadora de la izquierda se traslada una unidad hacia la izquierda y el $+q$ del premio inicial compensa el término lineal terminal. Resta a lo sumo $\lambda$ de pérdida.

En el suceso de encuentro con $1/8<\Delta-z<1/4$, la diferencia $\Delta$ está en la clase residual de las diferencias de prefijos porque el precio terminal se cancela en el sitio común. En cualquier trayectoria óptima de $B$ antes del primer encuentro, $P_i-Q_i=\Delta$ produciría un óptimo de $A$ en el mismo sitio. Por integridad de las diferencias queda $P_i-Q_i\le\Delta-1<z$. Así se transfiere el prefijo de la familia perdedora. En la primera marca común sólo uno salta y el otro espera en el sitio $d$. El donante y la dirección son únicos por el orden anterior. Tanto si salta la derecha como si salta la izquierda, el hueco posterior está en $d$ y la familia $B$ llega allí con pérdida $g_0=\Delta-z$.

Con silencio viejo en $d-1,d,d+1$, el índice libre se mantiene en $d$. Con $m$ marcas adicionales la trayectoria recoge $m-1$ unidades, salta a $d-1$ y sigue la continuación izquierda traducida. Gana al menos $m-1-g_0-q-\lambda\ge1/2$ con $m=2+\lceil\sup |q|\rceil$ y bastan dos si $q\le0$.

**Compresión sin parada.** El primer encuentro depende de la configuración completa. Tras Mecke se impone la marca y se dejan fijos su índice, su tiempo y $d$. En el intervalo posterior se mueven los puntos alcanzables por cadenas desde la terna. Si un punto se mueve, todo punto posterior del intervalo en su columna o en una vecina también se mueve. Los únicos intercambios de orden son entonces entre operadores que conmutan, incluidos los de distancia dos. El producto de operadores posterior se conserva para toda semilla. En cada corte previo y en la cara inmediatamente posterior de la marca permanecen iguales los prefijos y los valores de continuación. Se preservan **todos** los sitios de óptimos relevantes para el primer encuentro, incluso con empates.

La familia movida se recupera por las mismas cadenas. Si su cardinal es $\le l$, la verificación cabe en radio $l+2$. El jacobiano inverso es a lo sumo $(1+1/l)^l\le e$ y la unicidad del encuentro evita multiplicidad al invertir Mecke. De masa $\zeta/2$ retenida resultan al menos $\zeta/(2e)$ con silencio. El éxito auxiliar tiene probabilidad al menos $e^{-1}\tau^m/m!$ condicionada al entorno viejo y la ganancia excede $1/2$ sobre el piso $U_z-\lambda$. Se recupera $\zeta\tau^m/(4e^2m!)$.

**Uso de §11 para que $\tau$ sea fija.** Al quitar la marca, $F^0\le F$ y $G^0\le G$, con igualdad para el grupo que esperaba. Si $k$ es el menor de los dos sitios, $F=P_k+h_d$ y $G=Q_{k+1}+h_d$ en la muestra con la marca. Las prioridades estrictas sumadas dan $P_k+Q_{k+1}>P_{k+1}+Q_k$. En tiempo invertido el perfil tiene edad $T-u$ y gradiente inicial $-q+\psi_0(y)-\psi_0(y-1)$. Las referencias son las siguientes.

| Donante | Sitio que espera | Grupos en §11 | $(i,j)$ |
|---|---|---|---|
| $k+1$ | $k$ | $A,B$ | $(k,k+1)$ |
| $k$ | $k+1$ | $B,A$ | $(k+1,k)$ |

En ambos casos $D_i=0$ en la muestra sin la marca. La longitud en $z$ se integra **antes** de descartar la condición del primer encuentro con la marca impuesta, lo que deja un factor $\le1/8$ independiente de $|I|$. Después del borrado, ni $J_i$ ni $D_i$ dependen de $z$. La cadena posterior de duración $\rho\le1$ lee en tiempo invertido una parte de la última unidad disponible y conserva su cota condicional en el punto fijo. La primera cota de rareza con $L=1$ da costo $Ce^{-d l}$. El costo de edad $<\rho$ es $C\rho$. Primero se toma $\rho$ pequeña y después $l$ grande según $\zeta$ y el compacto. Queda $\tau=\rho/(l+1)>0$ independiente de edad, grupos, premios y longitud del intervalo de precios.

**Orden inferior.** En §7, $q=-r$ y el traslado de la observación $-j$ a $-j-1$ suma justamente $q$. Las diferencias de las funciones de exceso positivo $G_j$ son no negativas, también en los precios excepcionales por continuidad. Al sumar en $j<n\le c_0 T^{1/3}$ resulta $c(n-1)\tau^2\le 2(4M_n+1)M_n$ por reflexión a $q\le0$. La cota $M_n\ge e^{-3}/2$ usa silencio en ambos vecinos y uno o dos puntos en cero, que dejan cantidades separadas por una unidad. Se absorbe el término lineal. Al fijar $n$ y mandar $T$ a infinito se usa integrabilidad uniforme por la cota superior. La diferencia corregida en equilibrio está centrada, por lo que ambas partes tienen mitad del primer momento absoluto.

## 7. Usos ulteriores y detalles que conviene ampliar

* En §14, la cota superior a todo orden fijo permite aplicar §8 con $A=C_p$. El origen $I$ de la recta desplazada se determina por la franja de relojes, independiente del perfil inicial de equilibrio. Así el término inicial cuesta $C\mathbb E\sqrt{|I|}$. En la contradicción por cruce, $Z$ depende sólo de la entrada e $Y$ sólo de la franja, por lo que $\mathbb E(Z-Y)^+\ge\mathbb E Z^+\gtrsim\sqrt n$. Las excepciones de probabilidad $C/M$ cuestan $C\sqrt{n/M}$ por el segundo momento. La elección de $M$ anterior a $h$ respeta la uniformidad.
* En §15, la comparación en el extremo opuesto usa $-q$ al transponer. Para un origen aleatorio $J$ la comparación se impone a todos los destinos accesibles y se paga el máximo espacial en un intervalo determinista. La cota inferior del sesgo usa la entrada estacionaria independiente y $d\sqrt{\lfloor\delta L\rfloor}-C\delta L/B>0$ al elegir $\delta$ pequeña, luego $T$ grande.
* En *16_zeros*, líneas 100–148, los desplazamientos mantienen los premios enteros hasta una constante por grupo y añaden exactamente $q$ por paso. Se elige un índice que minimiza una **esperanza integrada** antes de observar la muestra. El promedio es $O(\delta/\epsilon)$ porque $L=B^2$. El costo inferior de §13 con $\zeta=\eta/8$ es independiente del intervalo de longitud $6\delta B$ y permite la contradicción en el orden de límites indicado.
* En §§21 y 24 las cotas de oscilación inicial usan radios deterministas y suma sobre anillos o comparaciones de edades. La elección de centros aleatorios requiere allí estimaciones simultáneas adicionales. En §32 las perturbaciones lineales conservan exactamente los incrementos iniciales corregidos cuando se cambia el precio. En §§36–38 se usan órdenes fijos y, en *37_brownian*, línea 177, un orden que crece como $\log m$. La constante uniforme en $p$ de §13 cubre también este uso. En §§41, 49 y 51 son suficientes órdenes fijos para mover anclas, sumar anillos y absorber redondeos.
* En *33_auxiliary*, líneas 28–74, se aproxima equilibrio desde una recta. A cortes fijos, la atracción en ventanas finitas y la finitud del soporte futuro dan el paso con holgura uno en el déficit. Un exceso estricto del sobre tiene un testigo finito. Fatou en cortes y sitios es legítimo y no se exige una banda determinista al perfil estacionario. El evento raro general se vuelve a estimar retirando la ventana temporal en la propia ley estacionaria. El ganador remoto de las líneas 168–180 se fija antes de leer los relojes auxiliares. La sustitución por esa evolución conserva la medida marginal de la respuesta antes de introducir el factor dependiente de $X$.

**Aclaraciones de exposición, sin reparación sustantiva pendiente.** En *33_auxiliary*, líneas 58–67, la clase $b\le B_k<b+1$ puede contener igualdad en $b$, mientras que la cota previa está enunciada con $>x$. Para $b\ge1$ basta aplicarla con $x=b-1$, y para $b=0$ se usa la primera línea sin sobre. En *12_activation*, líneas 309–312, la justificación por conos finitos se aplica directamente al conteo final. Para los sobres anteriores sobre toda la recta se puede explicitar que son supremos numerables de lecturas medibles, cada una con cono finito. Para el test exterior se integra el indicador medible contra la ley de la nube nueva, con el tubo determinado por extremos fijos. En ambos pasajes las cotas permanecen idénticas.

## 8. Intentos de refutación finita

Hice tres enumeraciones en memoria. Sus resultados sólo comprueban identidades deterministas y convenciones de borde. Ninguna simula la probabilidad de un evento asintótico.

1. **Identidad del hueco.** Usé todas las palabras de longitud cero a cuatro sobre $-2,-1,0,1,2$, leídas con el adjunto sobre cuatro pares de grupos. Los pares, dando cada premio como $(sitio,premio)$, fueron $((-1,0)),((0,0))$, $((-2,0)),((2,0))$, $((-3,0),(-1,-1)),((0,2),(3,0))$ y $((-2,-2),(-1,2)),((1,0),(3,2))$. Quedaron 356 pares distintos de vectores de ofertas. Para cada uno sumé a la derecha uno de $-4,-1,-1/2,0,1/2,1,4$ y probé las $3^5$ alturas de periodo cinco con valores en $\{-5,0,5\}$. En 605.556 casos comparé la suma de las actualizaciones directas menos las adjuntas, columna por columna, con ambas expresiones $\Gamma$. Verifiqué además la carga al salto de clase después de la inserción, la necesidad de $J_k$ y el control local de $D'_k$. Hubo 132.435 casos con hueco entre las clases y 40.581 con $e=f$ en filas vecinas. No observé discrepancias.
2. **Encuentro y reloj auxiliar.** Usé palabras de longitud cero a seis en el mismo alfabeto y los grupos $((-1,0)),((0,0))$, $((-1,0)),((1,0))$, $((-2,0),(0,0)),((1,0),(2,1))$, $((-2,1),(-1,-1)),((0,0),(2,1))$ y $((-2,-1),(0,1)),((1,0),(3,0))$. La función terminal fue $qy-\lambda{\bf1}_{y\ {\rm par}}$ con $(q,\lambda)=(0,0),(\pm1/4,1/4),(\pm3/2,0)$. Calculé por programación dinámica los prefijos y las continuaciones para localizar todos los optimizadores en cada corte. Probé el traslado para $z=\Delta\pm3/16$ y la inserción auxiliar inmediata para $z=\Delta-3/16$ en encuentro. Para desafiar la conmutación trasladé al final de la palabra posterior toda la cadena susceptible de movimiento, manteniendo su orden interno. De 488.275 configuraciones hubo 126.373 con encuentro, 64.067 con donante derecho, 62.306 con donante izquierdo, 26.036 sin clase derecha inmediatamente después y 11.038 con varios destinos óptimos comunes. En 43.835 cambió el orden de la palabra posterior. No fallaron la identidad tras borrar, la conservación de la continuación, el traslado ni la ganancia.
3. **Niveles y transmisión.** Usé los grupos de la primera prueba, ambas orientaciones, palabras de longitud cero a cinco y las entradas $f_i=qi+\tfrac14{\bf1}_{i\ {\rm impar}}$ con $q=-1/2,0,1/2$. Estas entradas sólo prueban las identidades algebraicas que valen sin banda. En 93.744 configuraciones recorrí los cortes con los niveles enteros de $-15$ a $15$ y obtuve 442.188 parejas candidatas $J_i$. Verifiqué orden, monotonía de ambos máximos, elección de nivel y extracción de intervalos. En 46.096 comparaciones el ganador estaba a la derecha y había una marca de transmisión en la columna siguiente. Todas satisficieron la desigualdad requerida. En 27.894 comparaciones sin esa marca la desigualdad sin condición habría fallado.

Los contraejemplos de §§4–5 de este informe delimitan exactamente dónde sería incorrecto sustituir la suma sobre opciones por una afirmación de independencia o comparar los dos déficits a partir de gradientes locales. El argumento del corte revisado mantiene las condiciones necesarias en ambos pasos.
