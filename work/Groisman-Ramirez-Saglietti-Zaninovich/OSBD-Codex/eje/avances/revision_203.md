# Revisión adversarial de [203] · Cadenas disjuntas entre ventanas desiguales

**14 de diciembre de 2026. Dictamen favorable a (1)–(5) y a la mejora de [07].** Revisé [203](203_cadenas_disjuntas_entre_ventanas_desiguales.md), versión 7cbc76e1b235, con [199, (2)](199_paquetes_seleccionados_en_las_primeras_lineas.md), [201, (1)–(2)](201_brechas_pequenas_en_una_lista_de_tiempos.md), [202, (2)–(3) y §5](202_identidad_de_brechas_para_salidas_multiples.md) y [07, §1](07_tres_brazos.md). No encontré una laguna. El ordenamiento conserva la posibilidad de recoger todas las marcas de la familia dada. La estimación de los déficits individuales se hace con sus conexiones originales.

## 1. Tabla de prefijos y conexiones arbitrarias

Para cualquier emparejamiento admisible, en el paso $u$ hay $p-q$ cadenas activas, pues a cada salida $<u$ le corresponde una entrada $<u$. Esto incluye cadenas con plazos iguales a su entrada, que nunca están activas. En el emparejamiento ordenado las activas son exactamente $q+1,\ldots,p$. Aquí usamos $a_k\le b_1$, de modo que todo emparejamiento tiene extremos compatibles.

Se puede completar con etiquetas no decrecientes cualquier cadena en su intervalo activo, aun si no tomó letras. Para la lista activa ordenada $f_1\le\cdots\le f_l$, llamemos $M_i$ al máximo interior de [202, (3)]. Satisface $M_1=f_1$ y $M_i=\max(f_i,M_{i-1}+1)$. Hasta la posición $i$ debe haber alcanzado $f_i$, pues un salto que omitiera ese valor tendría que terminar en alguna etiqueta $f_j>f_i$ con $j\le i$. El tope $n-l+i$, al entrar en acción, rellena un sufijo de valores consecutivos hasta $n$. Todo valor original que hubiera sido alcanzado en ese sufijo sigue presente. El mínimo de las dos sucesiones estrictamente crecientes también es estrictamente creciente y queda en $\{1,\ldots,n\}$ porque $l\le k\le n$.

Supongamos que el índice ordenado $r$ sigue activo en el paso siguiente. Su rango anterior es $i=p-r+1$ y el nuevo $i+\Delta p$. Para cada $h\le i$ hay a lo sumo $h-1+\Delta p$ etiquetas en la lista del paso siguiente estrictamente por debajo del antiguo $f_h$. En efecto las supervivientes no disminuyen y se incorporan a lo sumo $\Delta p$ etiquetas. Por tanto $f'_{h+\Delta p}\ge f_h$. El nuevo máximo en el rango $i+\Delta p$ domina al anterior de rango $i$ término a término, y su tope pasa de $n-l+i$ a $n-l+i+\Delta q$. Se conserva la monotonía a lo largo de la cadena ordenada. El razonamiento permite $\Delta p,\Delta q$ simultáneamente positivos y entradas o salidas repetidas.

Si una letra se usó originalmente, su etiqueta queda presente en ese paso y la recoge una sola cadena ordenada. Al construir $t_{r,j}$, los pasos con etiqueta $\le j$ forman un prefijo de la actividad. Cuando $t_{r,j}>a_{r+1}$, en el paso $t_{r,j}$ sigue activa la siguiente cadena por $b_r\le b_{r+1}$. Su etiqueta es estrictamente menor, luego $\le j-1$. Se obtiene $t_{r,j}\le t_{r+1,j-1}$. En el otro caso basta $a_{r+1}\le t_{r+1,j-1}$. Esto cubre $j=1,n$ y los intervalos vacíos. Recíprocamente, en cualquier tabla de (2) los intervalos semiabiertos para la misma letra son disjuntos. Dos letras distintas no pueden ocupar la misma posición. Queda probada tanto la representación del óptimo como su dominación de toda conexión arbitraria.

## 2. Monge y signos del traslado

Las desigualdades de la tabla son comparaciones de pares de coordenadas y se preservan al tomar mínimos y máximos coordenados. El peso es suma de
$$
       N_j(t_{r,j})-N_j(t_{r,j-1}),
$$
con $N_j$ el conteo de la letra $j$ hasta el prefijo dado. Para cada argumento, mínimo y máximo sólo permutan los dos valores en la suma. El mínimo de las tablas óptimas de la izquierda de (3) tiene extremos $(\mathbf a,\mathbf b)$ y el máximo $(\mathbf a',\mathbf b')$. Esto prueba (3) exactamente, también en la versión escalar.

En el proceso de Poisson tomamos el corte anterior o posterior a una marca según su inclusión. En la entrada, incluirla corresponde a cortar antes de ella. En la salida, incluirla corresponde a cortar después. El orden de estos cortes es compatible con el orden de los tiempos, permitiendo los dos cortes a un mismo tiempo. Los bordes deterministas carecen de marcas casi seguramente. Así la reducción a prefijos conserva exactamente el peso, y el evento de existencia es medible por la finitud de la palabra en la ventana abarcadora.

Por (3) el incremento al retrasar la entrada es no decreciente en la salida. En particular se obtiene
$$
 \begin{split}
 V(a,b)-V(u,b)&\ge V(a,v_-)-V(u,v_-),\\
 P(\mathbf a,\mathbf b)-P(\bar u,\mathbf b)
      &\le P(\mathbf a,\bar v_+)-P(\bar u,\bar v_+).
 \end{split}
$$
Si $T$ es el peso total de una familia testigo y $\pi$ su emparejamiento tras ordenar cada lista, (4) y la primera desigualdad dan
$$
 \sum_i V(u,b_i)
 \le \sum_i V(a_i,b_{\pi(i)})+\mu\sum_i(a_i-u)+kL^C\alpha S
 \le T+\mu\sum_i(a_i-u)+(L^A+kL^C)\alpha S .
$$
Por la tabla y la segunda desigualdad, $T\le P(\mathbf a,\mathbf b)\le P(\bar u,\mathbf b)-\mu\sum_i(a_i-u)+L^C\alpha S$. Así se cancelan las dos derivas y queda (5). No se ha supuesto que ordenar independientemente las dos listas preserve la suma de sus libres escalares.

## 3. Plazos y ventanas deterministas

Al invertir tiempo y alfabeto desde $v=v_-$ o $v_+$ se conservan las subsucesiones débiles y la disjunción, con el orden de lectura invertido. Las entradas se convierten en plazos $v-a_i$, ordenados en sentido inverso a las entradas y con la correspondiente convención lateral. Los tiempos caen en $n\lambda+[-L^{A+1},L^{A+1}]W$. La separación de las ventanas originales es estricta para $L$ grande porque $n\lambda/W=n^{1/3}\gg L^A$.

En cada origen invertido determinista se aplica el módulo de [199, (2)] para las primeras $k$ líneas. La escalera es constante por línea y desaparece en los incrementos. Dentro de la ventana de plazos, si $L^A\alpha^2\le1$, el error después de descontar la pendiente es a lo sumo
$$
 L^{C_1} S\big(L^{A/2}\alpha+\exp(-2PL)\big)\le L^C\alpha S .
$$
Se unen los fallos de las dos comparaciones en sentido inverso sin suponer independencia. En [202, (2)] todas las observaciones de la tabla triangular caen entre el menor y el mayor plazo. Cada prefijo intermedio se realiza con un corte físico en ese rango, incluidos los casos en que los dos extremos físicos coinciden y las convenciones laterales difieren. Para plazos comunes $v-u$ todas las entradas de la tabla están forzadas a ese prefijo. Cada término de cualquier tabla de los plazos variables difiere de su correspondiente término común en a lo sumo dos errores del módulo, por cancelación de la deriva en las brechas. Esto compara los mínimos pese al cambio de dominio de minimización. La suma de las primeras longitudes cambia en $-\mu\sum_i(a_i-u)$ salvo esos errores de orden $L^C\alpha S$. Queda probado (4), incluida la primera línea usando una sola longitud.

En la vuelta al origen $u$ se aplica [202, (2)] a (5). Cada brecha sin escalera es no negativa y está acotada por el total de la tabla minimizante. La unidad para pasar a las partículas estrictas se absorbe porque $\alpha S\ge2\exp(L^{14}/3-L)$. Entre dos apariciones consecutivas de $j$ en las filas $r,r+1$ interviene $j+1$ por $t_{r,j}\le t_{r+1,j+1}\le t_{r+1,j}$, incluso con empates por el orden de [202, §5]. En una componente de longitud $b$ del soporte de una sublista hay por tanto a lo sumo $1+2+\cdots+b$ observaciones. Se cumple [201, (1)]. La lista completa tiene $m=k(k-1)/2$ observaciones y $B_\omega=k^2-1$.

La ventana de pruebas desde $u$ es determinista, de longitud $\le L^A fW$. Se usa [201, (2)] con exponente del corredor aumentado y exponente de umbral y longitud suficientemente grande según $k,A$. Se suma sobre a lo sumo $(k-1)^m$ listas. El fallo de (4) se paga aparte, ya que $\exp(-PL)\le(\alpha/2)^P$ y $\alpha^m f^{(k^2-1-m)/2}\ge\alpha^{k^2-1}$. Esto da (1) con $P>k^2$. La inversión de toda la caja conserva la ley y el déficit de cada conexión, lo que permite la salida corta.

## 4. Parámetro mayor y comparación con [07]

Con $L\ge\log(2/\alpha)$ se mantiene $\alpha\ge2\exp(-L)$. En [201] hay $O(L)$ escalas, a lo sumo $L^C\alpha^{-2}\le L^C\exp(2L)$ centros de malla y parámetros $\rho\ge\alpha$ admisibles en [199]. El costo del módulo y la absorción de los errores sobre todas las listas sólo usan esa cota inferior para $\alpha$. Cuando $\alpha\ge L^{-A/2}$ basta la cota trivial en [203, (1)] con $C\ge A(k^2-1)/2$. En el resto se tiene $L^A\alpha^2\le1$ para la comparación de plazos. Los exponentes de logaritmos pueden así fijarse independientemente del cociente $L/\log(2/\alpha)$.

Denoto por $\lambda_0,S_0,W_0$ los parámetros de [07, §1], con $\Lambda=\log(2+\ell^{2P+4})$ para su grado fijo. Dividir por $n$ la separación real de centros da $\lambda/\lambda_0=1+O(\Lambda^{C_0}n^{-1/3})$ y por tanto $W/W_0,S/S_0\to1$. Para $n\ge\ell^c$ y $L=\Lambda^{1/20}$ se tiene $\log n\ge L^{14}$ eventualmente. Dado $B$ fijo y $\alpha=\sqrt\delta\ge\Lambda^{-B/2}$,
$$
 \log(2/\alpha)\le\log2+(B/2)\log\Lambda\le L,\qquad
 \alpha S\gtrsim\ell^{1/2+c/3}\Lambda^{-B/2}\longrightarrow\infty .
$$
Si la tolerancia adicional de [07] es $K_0\alpha S_0$ con $K_0=O(\Lambda^d)$ y $d$ prefijado, basta tomar $A>\max(2,1/c,20C_0,20d)$ en [203]. Esto cubre $\lambda\le n^A$, los dos anchos, la tolerancia constante y la ampliada. Para $\alpha\ge1/2$ basta la cota trivial. Con $k=3$, $f=1$ se obtiene $C\Lambda^{C'}\delta^{3/2}$. El umbral a partir del cual sirve el cálculo puede depender de $B$, mientras $C'$ se fija antes de elegirlo. Este control de la probabilidad de [07, (B3)] no requiere cambiar los usos anteriores de esa nota.

## 5. Contraste finito independiente

En memoria enumeré directamente las tablas factibles de (2). Para cada emparejamiento calculé además el máximo por programación dinámica en la posición de la palabra y la última letra tomada por cada cadena, pudiendo omitir la posición o asignarla a una cadena elegible. Usé todas las palabras para $(k,n,\text{longitud})$ igual a $(2,3,4),(3,3,4),(3,4,3),(4,4,3)$ y todas las listas ordenadas de extremos con $a_k\le b_1$.

Hubo 38 616 casos de palabra y extremos, incluidos 24 305 con $a_k=b_1$ y 15 780 con algún intervalo ordenado vacío. En 116 631 conexiones el peso nunca superó el de la tabla y en 2 246 fue estrictamente menor. La conexión ordenada siempre alcanzó el peso de la tabla. También contrasté (3) en las 836 580 cuádruplas comparables de esos ensayos, con 744 desigualdades estrictas y ninguna violación. Estos controles finitos complementan la prueba general de §§1–4.
