# Revisión independiente de [224] · Soportes y esperas completas

**14 de diciembre de 2026. Dictamen favorable para (1)–(4) de [224](224_transporte_soportes_y_esperas_completas.md), versión a9dd89ef95f914ff, tomando [223, (1)](223_desviaciones_en_distancias_arbitrarias.md), f4464f9da82fc0ba, como lema con [dictamen separado favorable](revision_223.md).** No encontré una brecha. El insumo [223] se necesita para las colas en el rango de distancias sin cota superior y por tanto para las conclusiones sin recorte en norma y momentos. La banda, el transporte en probabilidad de los soportes y del campo, y la comparación de distribuciones por rectángulos se obtienen también sin ese insumo.

## 1. Ley y retiro del recorte

Uso la ley bilateral ordinaria de [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md) y [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md), 56b885fad598cf51. La estacionariedad se aplica a gradientes, orígenes y corrientes en intervalos trasladados. Ambas alturas absolutas están ancladas en el sitio cero a tiempo cero. Para pendientes ordenadas, la diferencia de altura de la pendiente menor menos la de la mayor es no decreciente en la columna y no creciente en tiempo. En efecto, su incremento espacial es la diferencia de gradientes en el orden opuesto y en cada marca su caída es la diferencia de las partes positivas en ese mismo orden opuesto. Cada columna tiene sólo finitas marcas en un intervalo compacto.

Fijemos $\nu\ge1$ y $N=2\ell/\delta^2\to\infty$ con $N\le\ell^\nu$. Para $n=\lfloor N\rfloor$, $\theta=\sqrt{n/N}$, $D_n=\sqrt{\ell n/2}$ se tiene
$$
       r_{-\theta}=r+\delta,\qquad r_0=r,\qquad
       D_n/D=\theta,\qquad N\delta/D=2 .
$$
Los dos apoyos son admisibles por [208, §§2–3](208_forma_dual_y_curvatura_media.md), pues $r+\delta\sim-\sqrt\ell$. Se puede elegir cualquier dirección óptima $c'$ de la segunda pendiente. Para $c''=c,c'$ se cumple $\ell''=1/c''=\ell(1+O(N^{-1/2}))$ por [218, (3)](218_transporte_en_la_escala_de_euler.md), 615beeae259766aa. En particular [223] se aplica a ambas marginales. No se requiere $\delta\to0$.

Para $1\le x\le\ell^P$ ya vale [219, (5)](219_soportes_y_cuatro_esperas.md), 60afbb69e4a05e5a, con $P$ fijo arbitrario. Tomemos $A=\nu+3$, $B_A=200(A+2)$ y $P>4B_{A+3}+10$. Al pasar a $x>\ell^P$ se tiene, uniformemente,
$$
 \begin{split}
 m=\lfloor Nx\rfloor&\ge Nx/2\ge(\ell'')^{B_A},\\
 m''=Hx/\ell''&=(1+O(N^{-1/2}))Nx\ge(\ell'')^{3B_{A+3}},\\
 \delta/(4\sqrt{\ell''})&\ge c_0 N^{-1/2}
             \ge c_0\ell^{-\nu/2}\ge(\ell'')^{-A}.
 \end{split}
$$
La primera consulta de [223] usa $m$ entero y la segunda admite $m''$ real. El margen entre $P$ y los dos grados absorbe el cambio de $\ell$ a $\ell''$.

* $J^L>Nx$ obliga a que el bloque de índices $1-m,\ldots,0$ esté vacío de discrepancias y $J^R>Nx$ hace lo propio en $1,\ldots,m$. En cada caso coinciden las dos sumas de gradientes, de medias separadas por $m\delta$. Una de ellas se aparta en al menos $m\delta/2$. El módulo de su desviación tiene por estacionariedad la ley del módulo de $X_m$ para esa marginal. El umbral estricto de [223] con $u=\delta/(3\sqrt{\ell''})$ queda por debajo.
* $\mathcal T^+>Hx$ o $\mathcal T^->Hx$ obliga a igualdad de corrientes en $(0,Hx]$ o $(-Hx,0]$, respectivamente. En la lectura hacia atrás basta esta implicación, incluso con la convención de ínfimo en la marca anterior. Por el apoyo $c$ de $v$ las medias difieren en al menos $Hx c\delta=Nx\delta$. La desviación forzada de una de ellas es $\ge Nx\delta/2>\delta m''/4$ para $N$ grande. Esta última cantidad es el umbral con $u=\delta/(4\sqrt{\ell''})$.

La unión de los fallos marginales da $C_p(Nx)^{-p}$, sin independencia entre pendientes ni inversión de la dinámica. Junto con [219] da la cola para todo $x\ge1$ a cada orden fijo. Se obtiene finitud casi segura y, usando un orden estrictamente mayor que $2p$, las normas uniformes de orden $2p$ para las cuatro coordenadas. El umbral de tamaños para esta última afirmación puede depender de $p$.

En el acierto del encierro de [219, §4] y para ambos $J\le N^{1+\epsilon}$, el error de las dos comparaciones es en suma $\le 2(\lceil N^{2/3+\epsilon}\rceil+2)/N$. El tiempo positivo lee el lado izquierdo y el negativo el derecho. Los cuatro umbrales temporales usados para encerrar los ínfimos caen en el radio $3N^\epsilon$ cuando son positivos. El fallo del encierro y el de los dos recortes espaciales tienen probabilidad $O_m(N^{-m})$ a todo orden fijo. En el fallo, Hölder cuesta a lo sumo $C_{p,m}N^{-m/(2p)}$ en norma de orden $p$ por las normas completas recién obtenidas. Esto prueba la segunda línea de (1) sin intercambiar un límite de recortes con un límite de tamaños.

## 2. Banda para las dos orientaciones y la familia ordenada

Escribo $b=b_N=\lceil N^{2/3+\epsilon_0}\rceil$. En la malla de tiempos físicos $\ell m$ se necesitan $|m|\le4N^{1+\epsilon_0}+1$. Para tratar tiempos negativos se pueden incluir todos los destinos de módulo $\le10N^{1+\epsilon_0}$ sin cambiar el orden de la cuenta. Para cada pendiente extrema $r\pm C\delta$ el índice de [212] es $\mp C\theta$ y el avance propio $K'=c_\xi\ell |m|$ difiere de $|m|$ en $O_C(N^{1/2+\epsilon_0})$. Se amplía a un grado fijo mayor que $\nu(1+\epsilon_0)+1$ en [217, (1)](217_origen_corriente_y_varianza_en_ventanas.md), 6fa2a83e64696512. El máximo desplazamiento de los orígenes de una consulta respecto del centro propio tiene norma de cualquier orden fijo $q$ acotada por $C_q N^{(2/3)(1+\epsilon_0)}$. Para $0<K'<1$ sólo queda $|m|=1$ y vale la comparación con duración doble de [218, §3] desde el mismo corte inicial. Para $m=0$ el origen coincide con el destino.

La holgura frente a $b$ es $1/6$ en el centro y $\epsilon_0/3$ en el radio. Por tanto exigir a todos los orígenes distancia $\le b/8$ al centro entero destino menos $|m|$ cuesta $\le C_q N^{2+2\epsilon_0-q\epsilon_0/3}$, haciendo primero $N$ suficientemente grande. Se puede obtener cualquier potencia prescrita de fallo. Esta cuenta usa sólo tiempos deterministas y admite el factor cuatro de (4).

Para cualquier par ordenado, con orígenes $i_+,i_-$ de la pendiente mayor y menor, respectivamente, entre dos cortes $\alpha<\beta$ hacia el destino $j$, evaluar el camino del otro en cada altura da
$$
               Z_{i_+}(\alpha)\le Z_j(\beta)\le Z_{i_-}(\alpha).
$$
Para $m\ge0$ se usa directamente desde cero. Para $m<0$ se usan los destinos $j-m\pm\lfloor b/3\rfloor$ en cero desde $\ell m$. Los orígenes del destino menor están a la izquierda de $j$ y los del mayor a su derecha. La cota superior del destino menor da la inferior de $Z_j(\ell m)$ y la inferior del mayor da su superior. La monotonía temporal entre vecinos de malla y la diferencia de a lo sumo una unidad de sus centros con $\lfloor j-Ns\rfloor$ dan (4).

Para el alcance simultáneo, si $\rho_1<\rho_2$ y sendos ganadores $i_1<i_2$ aparecen en ese orden, la diferencia de entradas $h^{\rho_1}-h^{\rho_2}$ es no decreciente y los precios de tránsito son comunes. Las desigualdades de optimalidad obligan a empate en ambos sitios para ambas entradas. Se sigue que tanto el mínimo como el máximo de los orígenes son no crecientes con la pendiente. Basta controlar las dos pendientes extremas, ampliando el intervalo con margen si se desean ambas lecturas en los extremos. El orden se toma primero en una familia numerable densa y se completa como en [212, §2]. Para los cortes de malla y destinos considerados el cono de posibles orígenes es finito casi seguramente y común a todos los parámetros. La evolución entre cortes respeta los dos límites laterales por dependencia finita. En cada columna los relojes son localmente finitos, lo que permite además la interpolación monótona temporal para todos los parámetros. En esta afirmación se entiende siempre la resta en el orden que da masa positiva, también al comparar dos lados de un salto de pendiente.

## 3. Soportes discretos y átomos

La red espacial y el conjunto de marcas de cada columna son localmente finitos, de modo que los dos soportes discretos son cerrados. Fijados $j,s$, escribo $k_0=\lfloor j-Ns\rfloor$. En la mitad interior del dominio de (4) comprobé las cuatro implicaciones, con la condición de ventana aplicada al punto del conjunto ya trasladado o reflejado que se quiere aproximar.

1. Si $Z_j(Hs)>Z_{j-1}(Hs)$, entonces $Z_{k_0+b}(0)>Z_{k_0-1-b}(0)$. Algún $k\in[k_0-b,k_0+b]$ tiene masa positiva y $|k-(j-Ns)|\le b+1$.
2. Si $Z_k(0)>Z_{k-1}(0)$, para $j_\pm=\lfloor k+Ns\rfloor\pm(b+2)$ se tiene $Z_{j_-}(Hs)\le Z_{k-1}(0)<Z_k(0)\le Z_{j_+}(Hs)$. Hay un sitio ocupado en $(j_-,j_+]$ a distancia $\le b+3$ de $k+Ns$.
3. En una caída estricta de $Z_j$ a tiempo $Hs$ se tiene $Z_j(Hs')>Z_j(Hs)$ para $s-1/N<s'<s$. Al usar (4) en ambos tiempos, $\lfloor j-Ns'\rfloor$ supera a $k_0$ en cero o una unidad. Hay masa espacial en algún $k$ con $|k-(j-Ns)|\le b+2$.
4. Para un sitio $k$ ocupado a tiempo cero, sean $s_\pm=(j-k\pm(b+2))/N$. Entonces $Z_j(Hs_-)\ge Z_k(0)>Z_{k-1}(0)\ge Z_j(Hs_+)$. La trayectoria es escalonada con finitas marcas en el intervalo, así que hay una caída en $(Hs_-,Hs_+]$.

Esto justifica las comparaciones con error $h_0=(2b+4)/N$. Se mantiene cualquier aumento estricto, incluso de una unidad y aunque haya multiplicidades. No se traslada la masa por una biyección de sitios con eventos. La existencia de una caída en la última implicación usa la finitud local además de la monotonía. Ninguna de las implicaciones condiciona en el lugar o la hora de la marca.

## 4. Un solo acoplamiento y ventanas crecientes

Tomé $\epsilon_0=1/12$ y $0<a<\min(\gamma/4,\epsilon_0/4,1/100)$ para $\gamma$ de [222, (1)](222_atomo_con_tasa.md), 6e2e5492bab73e25. Las celdas de paso $h=N^{-a}$ con cero nodo usadas en [224, §4] dan $O(N^{2a})$ indicadores para la pareja $-\theta,0$. Al pasar los dos extremos $x$ de cada prueba a $x/\theta^2=Nx/n$, los parámetros son $O(N^a)$ y los pisos son exactamente $\lfloor Nx\rfloor$. La lista y el dominio caben en $n^\gamma$ para $N$ grande. Esta es una aplicación conjunta de [222], con fallo $O(n^{-4\gamma})$.

La representación bilateral de [220, §2](220_dos_observaciones_por_unidad.md) antes del cambio de ley da para el par de índices $-\theta,0$ la primera componente sin centrar en el punto medio $B_1(x)-W(x)-2\theta x$ y la diferencia de la segunda menos la primera $2(A_\theta(x)-A_\theta(0))$, donde $B_1,W$ son brownianos estándar independientes y $A_\theta(x)=\sup_{z\le x}(W(z)+\theta z)$. Tras multiplicar por $\theta$ y evaluar en $x/\theta^2$, se tienen los mismos dos procesos con parámetro uno y brownianos reescalados. El browniano de $M$ es $\theta W(\cdot/\theta^2)$ en esta representación. La diferencia discreta es $\theta(F_0-F_{-\theta})(j/n)=Z_j(0)/D$. Esto explica por qué basta el error $2\theta n^{-10\gamma}$ en la tercera línea a tiempo cero. La misma representación conserva los indicadores de constancia.

Se puede agregar el browniano por su ley condicional dada la pareja continua y adjuntar la evolución bilateral por la ley condicional de la construcción original de [212] dada la pareja discreta del corte cero. Los perfiles en los nodos determinan todos los gradientes de ese corte. También se puede completar primero a perfiles enteros de la recta si sólo se conservaron restricciones. Bastan espacios estándar de trayectorias continuas, marcas localmente finitas y alturas en tiempos racionales con la versión continua a derecha. Se recupera así la ley marginal de los relojes con la evolución, incluida su dependencia del corte cero hacia el pasado. La banda (4) se exige en esa marginal y se suma su fallo, sin requerir una cota uniforme de probabilidad condicional dada la pareja observada ni la independencia del pasado.

En cada celda $(x,y]$ el indicador discreto detecta exactamente las columnas $\lfloor Nx\rfloor<i\le\lfloor Ny\rfloor$. Un átomo en un nodo, incluido cero, se asigna a la celda que termina allí. En la referencia la probabilidad de que un nodo determinista pertenezca al cerrado $F$ es cero por [219, §3], porque la brecha entre el máximo y el browniano con deriva es estrictamente positiva allí. Se puede excluir a la vez la lista finita de nodos. Entonces $F$ corta la celda si y sólo si el incremento de $M$ es positivo. Se obtiene $F_0^N\sim_{7N^a,h}F$. La mera ausencia de átomos de la medida límite no bastaría para excluir un punto del soporte exactamente en el extremo de una celda vacía.

Para componer las comparaciones locales hay que guardar margen. Con $e=a/2$ y $L=N^e$, al pasar desde un punto de $F_s^N$ en $[-L,L]$ al corte cero se llega a un punto de módulo $\le 2L+h_0<7N^a$. En sentido inverso, desde $s+F$ se consulta $F$ en radio $2L$ y al volver con la aproximación de $F_0^N$ el punto trasladado tiene módulo $\le L+h$, dentro de la mitad de (4). Con la isometría $x\mapsto j/N-x$ las mismas cotas sirven para $E_j^N$. El error en ambos sentidos es $\le h+h_0\le N^{-e}$ eventualmente. Así no se está suponiendo transitividad sin margen de la relación local.

Para la última línea de (3) los dos argumentos de (4), divididos por $N$, distan a lo sumo $(b+1)/N=O(N^{-1/4})$ de $j/N-s$ y quedan en el radio $7N^a$. El aumento de $M$ se acota por la oscilación de $B(x)+x$ en el mismo intervalo. Sobre intervalos solapados de esa escala el fallo para un módulo $N^{-1/10}$ es $\le C N^{a+1/4}\exp(-c N^{1/20})$. Luego el error total es $\le 2\theta n^{-10\gamma}+2 N^{-1/10}\le N^{-e}$. La intersección de los tres controles tiene fallo $O(N^{-e})$. Las masas de intervalos se leen por incrementos espaciales entre los dos pisos y por la diferencia valor anterior menos posterior entre los dos tiempos, con convención $(u,v]$. Esto no implica proximidad en variación total.

La simultaneidad en tiempo es medible. Basta el evento de controles de malla y de módulos que se acaba de construir. Para medir además los propios fallos de (3), la distancia a $F$ se lee por los incrementos de $M$ en intervalos racionales. La distancia a $F_s^N$ se lee por los indicadores en la red numerable, y la de $E_j^N$ por el código de marcas. La existencia de un punto o tiempo que viole una inclusión es una proyección de una relación boreliana y por tanto es medible en la completación. Esto evita reducir sin justificación a tiempos racionales cuando un punto puede estar justo en el borde de la ventana.

## 5. Cuatro distancias, rectángulos y momentos

Sean $d_L,d_R$ las distancias al primer punto de $F$ por izquierda y derecha desde cero. Son estrictamente positivas y finitas casi seguramente. Por [219, §3] tienen ley conjunta $(UV^2,(1-U)V^2)$, con momentos de todo orden. Si se quieren las variables explícitas en el mismo acoplamiento basta poner $U=d_L/(d_L+d_R)$ y dar a $\sqrt{d_L+d_R}$ un signo simétrico independiente para obtener $V$. La ley conjunta anterior garantiza que $U$ es uniforme e independiente de ese normal.

En el acierto de las celdas y $d_L,d_R\le N^a$ coinciden las primeras celdas ocupadas en cada sentido. A izquierda el primer sitio es $1-J^L$, que puede ser cero, y a derecha es $J^R$. Los errores de las dos distancias reescaladas son $\le h+1/N$. El control del encierro de §1 de esta revisión con $\epsilon=1/12$ permite agregar $O(N^{-1/4})$ para las esperas temporales, salvo fallo de orden arbitrario. El ínfimo que define $\mathcal T^-$ da el tiempo transcurrido desde la marca anterior, aunque el valor positivo hacia atrás sólo se alcance pasada esa marca. La cola gaussiana de $V$ permite el recorte de $d_L,d_R$ con fallo de potencia arbitraria. Se obtiene así en el mismo acoplamiento
$$
        \Pr\{\|A_N-A_*\|_\infty>3N^{-a}\}\le C N^{-a}.
$$
En el fallo, Hölder y la cola completa de (1) dan error $\le C_{p,\nu}N^{-a/(2p)}$ en norma de orden $p$. Para cada rectángulo inferior, la diferencia de indicadores fuera del fallo exige que alguna coordenada límite esté a distancia $\le3N^{-a}$ de su umbral. En un intervalo de longitud $s\le1$ cada marginal da masa a lo sumo
$$
           \Pr\{|V|\le\sqrt s\}+
           s\,\mathbb E[|V|^{-2}\mathbf1_{\{|V|>\sqrt s\}}]
                                    \le C\sqrt s .
$$
La unión de cuatro ensayos da $O(N^{-a/2})$ sin densidad conjunta, que no existe en dimensión cuatro por las dos repeticiones. Por ello $e_p=a/(2p)$ sirve en (2). En el telescopio de productos se eliminan los factores de exponente cero, para $0<\beta<1$ se usa $|x^\beta-y^\beta|\le|x-y|^\beta$ y para $\beta\ge1$ basta $\beta|x-y|(x+y)^{\beta-1}$. Hölder con órdenes fijos y los momentos completos dan una potencia para cada producto indicado.

## 6. Alcance de las fuentes

Cotejé el [tomo VIII, cap. 185 §1, 186 §§1–2 y 187 §1](../../avances/objetivo_2/manuscrito_saltos.md), 9566b0e75bf78ac0, y los [dictámenes favorables, §§12–14](../../avances/objetivo_2/saltos/revision.md), c6c8b8635ce08111, el 14 de diciembre. Coinciden la comparación con el cerrado completo, el orden de las esperas y el argumento de intervalos marginales. Los costos para esta aplicación provienen de [217]–[219], [222] y [223]. Se evita importar constantes de un compacto interior cuando $c\to0$, la escala $2\chi(r)/\delta^2$ o un acoplamiento simultáneo en todos los tamaños. La construcción de (2)–(3) es para un par prefijado a cada tamaño en equilibrio ordinario. La extensión de (4) a todos los pares del intervalo es una afirmación interna de la evolución discreta, sin cambio de ley por masa o por evento.
