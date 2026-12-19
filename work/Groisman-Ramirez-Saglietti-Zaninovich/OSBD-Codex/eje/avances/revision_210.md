# Revisión independiente de [210] · Orden de las columnas

**14 de diciembre de 2026. Dictamen favorable a (1)–(4) y al ejemplo.** Revisé [210](210_orden_en_las_columnas_y_perfiles.md), prefijo SHA-256 e2706d20f10834b5, con [209, §§1 y 3](209_campo_en_tiempos_fisicos.md), 48d20740160c4f65, como entrada de [revisión separada](revision_209.md). Cotejé la versión af1b6a6c1c2129f2 de [207](207_alinear_los_saltos_de_las_trayectorias.md). No encontré una brecha matemática. Sólo precisaría que el carácter escalonado de $F_K$ en §3 corresponde a las familias con óptimo no vacío en cada caja. Si se completa con las rectas entre las puntas nominales, resulta una familia continua en $\xi$ y sigue perteneciendo al espacio requerido.

## 1. Premios efectivos y condición cruzada

Por [59, §§1–2](59_transferencia_osbd.md) la primera marca en $p$ se alcanza exclusivamente desde $p$ o desde $p-1$. Cualquier procedencia de peso finito de esas dos permite la misma lista de marcas. Todo óptimo no vacío usa $A_{i,j}(p)$. La elección del menor índice en caso de igualdad fija además la posición anterior a la primera visita.

Si $p_1>p_2$, entonces
$$
       i_1\le i_2\le p_2<p_1\le j_1\le j_2 .
$$
La finitud de ambos premios intercambiados es necesaria y se sigue de (1), porque el lado derecho es finito y ningún sumando es $+\infty$. Con $i$ fijo y restricciones del mismo perfil ambos premios coinciden entre cajas en el dominio común, también en $p=i$.

Para un único perfil trasladado, escribamos $h=i_2-i_1$, $k=p_2-i_2$ y $m=p_1-p_2$. Con $h\ge0$, $m>0$ la desigualdad requerida es
$$
      a(k+h)-a(k)\ \ge\ a(k+m+h)-a(k+m).
$$
Todos los términos son finitos porque $a(k)$ y $a(k+m+h)$ lo son y el soporte es un segmento inicial. La desigualdad compara dos sumas de $h$ incrementos a distancia $m$ y tiene el signo correcto por concavidad. Se admite el segmento inicial infinito. Para $P(k)=-\alpha k$ hasta $M$ inclusive y $-\infty$ después, $a(0)=0$, $a(k)=-\alpha(k-1)$ para $1\le k\le M+1$ y $a(k)=-\infty$ para $k>M+1$. Este desplazamiento del borde de soporte incluye la semilla con $M=0$. Sin corte y con $\alpha=0$ se obtiene el plano.

## 2. Vectores extendidos y cadenas factibles

Trabajo en $[i_1-1,j_2]$ en índices de cortes. En cada vector el prefijo hasta $p-1$ inclusive vale $u$ y desde $j$ inclusive vale $v$. Al no haber marcas de borde, cualquiera de los convenios físicos da los mismos conteos. Por optimalidad se toman todas las marcas de cada fila $n$ en $(V(n-1),V(n)]$. La extensión añade intervalos vacíos. Para $U=\min(V_1,V_2)$ y $D=\max(V_1,V_2)$ se conserva la suma de los conteos en cada fila, restando las identidades de los conteos acumulados en los dos cortes. El prefijo de $U$ hasta $i_2-1$ vale $u$ y su final en $j_2$ es $v$. Para $D$ los extremos correspondientes son $i_1-1,j_1$. La asignación de $U$ a la segunda caja y $D$ a la primera es la que preserva esos extremos.

Con $p_-=\min(p_1,p_2)$ y $p_+=\max(p_1,p_2)$ se comprueba la positividad de las visitas fila por fila.

* Hasta $p_--1$ ambos vectores valen $u$. En $p_-\le n<p_+$ con $n\le j_1$, ambos cortes de $D$ son los de la cadena cuyo primer índice es $p_-$ y ambos de $U$ valen $u$.
* En $p_+\le n\le j_1$, el intervalo de $U$ contiene al original que termina antes. El de $D$ contiene al que empieza después. Hay marcas en ambos, incluso para $n=j_1$.
* Para $j_1<n\le j_2$, los dos cortes de $U$ son los de la segunda caja, pues $V_1$ ya vale $v$ desde $j_1$. Los dos de $D$ valen $v$. Si $p_+>j_1$ entonces $p_+=p_2$ y las visitas de $U$ comienzan allí. Esto cubre las cajas disjuntas y también se admiten cajas de una sola columna.

En consecuencia las visitas de $D$ y $U$ son sufijos enteros a partir de $p_-$ y $p_+$, respectivamente. Si $p_1\le p_2$ no cambian los premios. Si $p_1>p_2$ su suma no baja por (1). Cada valor nuevo está acotado por el óptimo de su propia caja. La suma no puede subir y cada cadena es óptima. Normalizar $U$ usando las mismas marcas no aumenta ninguna coordenada. Dentro de la segunda caja,
$$
        \operatorname{norm}(U)\le U\le V_2.
$$
La primera y la última son representaciones normales óptimas no vacías. Por minimalidad lexicográfica de $V_2$ las dos desigualdades son igualdades. Fuera de ella $U$ tiene la extensión de $V_2$. Resulta (2) en todo el dominio común.

## 3. Inversión de cortes y tolerancia

Para $u<q\le v$, la primera coordenada $N$ cuyo corte es $\ge q$ satisface $p\le N\le j$ y $V(N-1)<q$. Si $N>p$, la visita a $N-1$ ya terminó estrictamente antes de $q$. Si $N=p$ basta que el dato inicial estuviera en $p$ o $p-1$. Cuando $N<j$ la última marca de $N$ ocurre a partir de $q$, de modo que por orden temporal estricto no se pudo avanzar a $N+1$ hasta $q$ inclusive. Para $N=j$ se usa el límite de la caja. Así $N-1\le\pi(q)\le N$ para ambas lecturas de una marca. En $u$ se toma el límite derecho. De (2) resulta $N_1(q)\le N_2(q)$ y por tanto (3).

La unidad puede ser necesaria bajo (1). Como control, tómense las cajas $(0,2)$ y $(0,3)$ con perfiles $(0,-\infty,0)$ y $(0,0,0,0)$, respectivamente. Hay sólo una marca en la fila dos y luego una en la tres. Los premios efectivos son todos cero. Ambas cadenas óptimas comienzan las visitas en dos. El desempate por procedencia menor empieza en dos para la primera y en uno para la segunda. Antes de la primera marca se alcanza la diferencia uno.

## 4. Alcance de (4)

Fijados $s,t$, la otra punta espacial y el intervalo determinista de variación, el piso de la coordenada móvil es no decreciente y continuo por la derecha. La lista de pares es finita en cada escala. Con un perfil y desempate por par, todas las decisiones son medibles por comparaciones finitas. Los tiempos de borde son deterministas y no hay marcas allí casi seguramente. También se puede fijar una lectura común en la malla de interpolación. Por [209, (3)] se usa la misma función central $K((1-b)s+bt)$ para todos los pares sin corrección posterior a puntas nominales. Por ello $F_K$ es escalonada en el evento de acceso y selección no vacía. La interpolación en una malla común conserva la desigualdad (3) con error $1/W$, $W=2K^{2/3}$.

Las consultas transformadas de [209, §1] están en $\mathcal D_{2B}$ para $K$ grande. Se tiene $j-i=K(t-s)+O_B(K^{2/3}+1)$, por lo que [184, §1](184_omision_inicial_y_modulo_de_todas_las_trayectorias.md) da acceso y excluye toda cadena vacía óptima simultáneamente. Una tal cadena omitiría $j-i+1>K^{1/2}$ columnas. La primera dirección de [209, §3] con déficit cero respecto de cada perfil y $S=\sqrt\ell K^{1/3}$ da una curva de déficit $\le a=C R^{-3}$ a distancia $\le C E_R(0)$ de cada interpolante. La malla común de paso $\le1/K$ está en su alcance. Se conserva [209, (2)] con el centro $T(t-s)v(r(c))-r(c)(j-i)$, por [208, (3)](208_forma_dual_y_curvatura_media.md).

Para $L(x,s;y,t)=\mathcal L(-x,s;-y,t)$, la versión derecha respecto de $\xi$ corresponde al negativo de la versión **izquierda** respecto de $-\xi$ para la punta fija reflejada de $\mathcal L$. Así se conserva el orden creciente. La parametrización afín en $[0,1]$ preserva la norma uniforme. [205, §1 y último párrafo](205_geodesicas_hacia_un_destino_fijo.md) y [206, §§1–2](206_grafo_de_todas_las_trayectorias.md) se aplican en ambos sentidos, para el destino móvil según [207, §4]. Se usa la alternativa para una trayectoria completa y la estimación de los nodos, que son deterministas.

Poniendo $\rho=R^{-3/8}$ para el radio, $d=R^{-15/8}$ y $b_0=\rho+C E_R(0)$, tenemos $a\le\sqrt d$, $1/W=o(\rho)$, $E_R(0)=o(\rho)$ y
$$
       \sqrt d\,\rho^{-3/2}=R^{-3/8},\qquad
       a/(d\rho^2)=C R^{-3/8}.
$$
La única celda cuya distancia entre las curvas de borde debe ser $\le5b_0$ es la última, con fallo $\le C d/\rho=C R^{-3/2}$ por [196, (1)](196_separacion_maxima_de_geodesicas.md). La unión con los fallos $O(R^{-100})$ de transferencia y la aplicación de [207, §3] dan (4). La misma realización sirve para los perfiles compatibles elegidos con los relojes porque los insumos de transferencia son simultáneos. Cada familia tiene su propia biyección. Una lista determinista finita de observaciones se cubre por unión. No se toma un evento común para todos los intervalos ni se concluye (4) con desempates arbitrarios.

## 5. Contraejemplo y contraste finito

En §4 de la nota, en la primera caja la única procedencia que llega a cuatro es tres. El valor óptimo es siete. En la segunda caja, desde uno se cobran las dos marcas de dos, las dos últimas de tres y la de cuatro, con valor cinco. Ninguna marca anterior de tres se alcanza desde uno, y desde cuatro el valor es uno. A tiempo $3.5$ las posiciones son $3$ y $1$. Los premios cruzados $A_1(2)$ y $A_2(3)$ son ambos $-\infty$. Con intervalos de radio menor que $1/2$ alrededor de los tiempos indicados, disjuntos y contenidos en $(0,10)$, el suceso de una marca por intervalo en la columna indicada y ninguna otra en las cinco columnas tiene probabilidad $e^{-50}\prod_{k=1}^{9}|J_k|>0$, donde $J_k$ son los nueve intervalos. La violación persiste y sólo refuta el orden determinista general.

Como control independiente enumeré las 1024 palabras de longitud cinco en las filas cero a tres. Para cada caja de esas filas tomé todas las entradas posteriores a la inicial en $\{-\infty,-1,0\}$, con la inicial cero. Hay 58 cajas con perfil y 872 pares ordenados de cajas de índices distintos que cumplen (1) en todos los índices de premios finitos. Enumeré todas las subsecuencias no vacías, exigí pasos de cero o uno desde cada procedencia posible y llegada a la fila final, e incluí el valor de la cadena vacía al maximizar. En 514062 comparaciones con óptimo no vacío en ambas cajas verifiqué (2), la inversión por $N$ y (3), aun leyendo después de la marca en la primera cadena y antes en la segunda. Hubo 63168 comparaciones con empate de vectores normales distintos en alguna caja y 28420 entre cajas disjuntas. Antes de elegir el mínimo lexicográfico, en 10804 pares de vectores óptimos con $p_1>p_2$ verifiqué que el máximo y mínimo normalizados pertenecían a las respectivas listas óptimas con los primeros índices intercambiados. Estos ensayos sólo controlan casos finitos.

## 6. Dependencias

Consulté el [registro superior](../../REGISTRO.md), el [índice](../../avances/objetivo_2/README.md) y el [tomo II, caps. 32 §4 y 42 §2](../../avances/objetivo_2/manuscrito_paisaje.md), prefijo SHA-256 08402d919997f285, el 14 de diciembre de 2026. La [revisión, §§4, 8 y 14](../../avances/objetivo_2/paisaje/revision.md), fd6cfdfdbc8191df, es favorable bajo sus entradas. Allí intervienen (CU), compactos interiores y, respectivamente, pares deterministas de puntas o perfiles de equilibrio en un índice de pendiente. El paso de [210] usa directamente el orden finito de las marcas y el lema determinista de [207], junto con la aproximación de [209]. No hay dependencia circular ni transporte de constantes de equilibrio al régimen $c=1/\ell\downarrow0$. La ley es la de los relojes ordinarios. No interviene un sesgo por masa o evento ni la equivalencia condicional de amplitudes de [209, §4].
