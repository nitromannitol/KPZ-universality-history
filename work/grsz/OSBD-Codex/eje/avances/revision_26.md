# Revisión adversarial de TW y el campo reiniciado hasta $6/7$

**13 de diciembre de 2026.** Revisé [26](26_campo_6_7.md), SHA256 659935bc928c02c501d6607ed62137db5a34ac5834a2f4cd81dffdd6e89b79f3. La numeración sin prefijo corresponde a esa versión.

**Dictamen favorable a (1)–(6) bajo [25, (2)–(3)] y las entradas del libre.** Se obtiene el mismo intervalo $0<a<6/7$ fijo para la ley puntual y para el campo reiniciado, con uniformidad en los perfiles. El corrector lineal del centro de altura tiene signo $-d(\ell)>0$ por unidad de desplazamiento temporal. En §4 verifico su necesidad mediante el desplazamiento determinista que quedaría al omitirlo. En §§5–6 preciso el acoplamiento de los relojes, la interpolación y el orden de los pasos para $K$ real. No encontré una implicación inválida en [26]. La identidad con la semilla reflejada estricta fallaría si se aplicara directamente a todos los tiempos marcados.

## 1. Ley e insumos exactos

Las sucesiones de tiempos y escalas se toman deterministas. Se admiten todos los perfiles $G(1)=0$, $G(r)\in[-\infty,0]$ para $r\ge2$, entre semilla $S$ y plano $F$. El perfil puede elegirse mediblemente en cada índice, incluso observando los relojes. Los relojes son Poisson independientes de tasa uno por columna y se comparten entre todos los perfiles y rectángulos de cada índice. La variable de pendiente $\lambda$ mide tiempo por fila.

* Tomo como hipótesis [25, (2)–(3)](25_centro_y_curvatura.md), versiones 10aa68b33582 y e70cd9de6a4b. La última precisa la convención reflejada $(x,y]$ con salidas antes de $y$ y remite a [26] sólo para la aplicación gráfica a extremos marcados. No se usa esa remisión para deducir [25] en la malla. De [25, (3)] uso sólo la cota bilateral de $E^G=L-h_G^\circ$ simultánea en los perfiles y en las cajas con extremos **sin marcas** de una ventana de grado polinómico fijo, para $\lambda/\ell$ en compactos positivos. El error es $C_\epsilon\ell^\epsilon W_M$, con $W_M=1+\sqrt{M/\ell}+M\ell^{-7/2}$ y probabilidad de fallo $O_A(\ell^{-A})$ para todo $A>0$ ajustando constantes. De [25, (2)] bastan $0\le v_*\le C/\ell$ y la cota del resto afín con $\rho_*(x)=x^2+\ell^{-1/2}|x|+\ell^{-5/2}$. Se emplea siempre el centro completo de [25, (1)], una esperanza en $R_*=\lfloor\ell^6\rfloor$ filas con extremos fijos y duración $\lambda R_*$. La pérdida por visitar todas las filas se trunca en $\ell^{10}$ incluso en inviabilidad y la esperanza se divide por $R_*$. Al variar $\lambda$ se conserva el mismo $\ell$ y por tanto la misma altura y el mismo tope.
* Cotejé [M, §§2.1–2.4, (3.1), §14.2 y Prop. 14.14](../notas/osbd_revised.md) con la [fuente TeX local](../tex/osbd_revised.tex). [M, (3.1)] es la entrada para $m\to\infty$, $s>0$, $ms\to\infty$ con centro $s+2\sqrt{sm}$ y escala al cubo $\sqrt{s/m}(\sqrt s+\sqrt m)^2$. No se requiere la parte conjunta sobre dos líneas.
* Para el campo uso de [M, Prop. 14.14] la existencia, si $T_n\to\infty$ y $K_n\in\mathbb N$, $K_n=T_n^{a+o(1)}$, $0<a<1$ fijo, de un acoplamiento con el paisaje continuo $\mathcal L$ que conserva en cada $n$ la ley conjunta de los dos libres y da para $P_n$ de [M, (14.5)–(14.6)] convergencia casi segura uniforme en todo compacto de $U=\{s<t\}$. Basta la ley de las evaluaciones numerables de ese libre para recuperar los relojes. Las restricciones de los resultados de OSBD de [M] no se imponen a esta proposición de Poisson LPP.
* Usé la representación de [17, §3](17_campo_9_11.md), versión c85d249c9e7e, para los núcleos y la recuperación medible. No se importa su estimación del defecto ni su antiguo centro. La positividad de $\kappa$ se ve directamente en [03, (12)–(13)](03_puente_todas_las_escalas.md).

Este dictamen verifica la deducción desde esas entradas. La prueba de [25] tiene su [revisión aparte](revision_25.md). No se han vuelto a establecer los límites libres ni se consultaron las publicaciones externas de [M].

## 2. Ley puntual y magnitud de la comparación

Con las convenciones de [M, (2.1)–(2.5)], los valores en una marca se actualizan con las alturas del límite anterior. La trayectoria puede partir de cualquier $p\le k$ con aporte $G(p)$ y recoge las marcas de llegada. Por [M, (2.10)–(2.11), (2.16)–(2.17)] el libre de la comparación es el de **los mismos relojes**, reflejando tiempos y filas. El perfil conserva su aporte porque la fila terminal reflejada es $k-p+1$. En tiempos deterministas la salida antes de $t$ coincide casi seguramente con la altura en $t$. La diferencia de (1), antes de tomar el módulo, es exactamente
$$
 \frac{k v_*(\ell)-E^G}{\sigma_0}.
$$
El centro libre se corrige restando $k v_*(\ell)$. Esta cantidad no se identifica con la esperanza de $E^G$, que incluso puede ser infinita. El supremo sobre $G$ se logra en $S$ o $F$ por monotonía, y [25, (3)] excluye la inviabilidad simultáneamente salvo el fallo arbitrario.

Para $0<a<6/7$, $\nu=a/(1-a)\in(0,6)$, $k=\ell^{\nu+o(1)}$ con $\ell=t/k\to\infty$. Tiempos y tamaños caben en una ventana de grado fijo. Con $\sigma_0=\sqrt\ell\,k^{1/3}$, la división de los tres sumandos de $W_k$ da exactamente (2). Sus márgenes de potencia antes de la pérdida son
$$
 1/2+\nu/3,\qquad 1-\nu/6,\qquad 4-2\nu/3.
$$
Todos son positivos. Se toma $\epsilon$ estrictamente menor dejando holgura para el $o(1)$. La primera convergencia de (1) tiene así error de potencia fuera de una excepción de cualquier potencia. La tasa se refiere a la comparación entre alturas.

En [M, (3.1)] tenemos $m=k\to\infty$, $s=t$, $kt\to\infty$, y
$$
 \widehat\sigma(t,k)^3/\sigma_0^3=(1+\ell^{-1/2})^2.
$$
La razón de escalas tiende a uno. Slutsky da la segunda convergencia de (1) para toda elección medible de $G$, sin independencia. Si se exige una variable real, en el fallo de finitud puede tomarse cualquier reemplazo real medible, pues la probabilidad de ese fallo tiende a cero. No se deducen momentos para las alturas sin truncar.

La expansión final de [25, (2)] sola permitiría un error normalizado $O_\epsilon(k^{2/3}\ell^{-7/3+\epsilon})$ al sustituir la esperanza por los dos términos explícitos. Ese cálculo sólo garantiza despreciabilidad hasta $a<7/9$. Es importante conservar el valor completo en el nuevo intervalo.

## 3. Campo original y tiempos elegidos en marcas

Entre $(u,i)$ y $(v,j)$ con $u<v$, $i\le j$, el libre $P^{\rm raw}$ es la cardinalidad máxima de una cadena en $[u,v)\times\{i,\ldots,j\}$. De [M, (2.12), §14.2] se tiene
$$
 B^{G,{\rm raw}}((u,i),(v,j))
   =\max_{i\le p\le j}
     \{G(p-i+1)+B^{S,{\rm raw}}((u,p),(v,j))\}.
$$
La primera llegada desde $p$ a $p+1$ puede ocurrir en $u$ y se cuenta. El reinicio es inmediatamente antes de $u$ y la salida se mide inmediatamente antes de $v$. Las llegadas posteriores tienen tiempos estrictamente crecientes.

Para cada compacto $\mathcal C\subset U$ la diferencia $h=t-s$ está separada de cero y las coordenadas son acotadas. Como $\tau/T=2K^{-1/3}\beta^{1/3}=o(1)$, los tiempos de $\Phi$ y las filas tienen el orden exigido en todo el compacto para $n$ grande. Basta una ventana con $m=O_{\mathcal C}(K+1)$ columnas y longitud $b=O_{\mathcal C}(T+1)$ ampliada para incluir los redondeos. Ambas magnitudes son polinómicas en $\ell$ y se pueden trasladar las coordenadas para incluir valores negativos.

Aplicar una sola reflexión $(u,i)\mapsto(-u,-i)$ en esta ventana produce de nuevo filas Poisson independientes. Al trasladar una caja cuya base temporal sea $[u,v)$, la base reflejada es $(-v,-u]$ y las filas van de $-j$ a $-i$. A extremos de malla determinista casi seguramente sin marcas, [M, (2.11)–(2.14)] da la correspondencia de trayectorias y pesos simultáneamente en todos los rectángulos de la malla y todos los perfiles. En efecto al partir de $p$ la fila terminal reflejada es $d_0=j-p+1$, de modo que $G(M-d_0+1)=G(p-i+1)$, con $M=j-i+1$. Es la extensión a perfiles de la identidad de semilla. Se usa [25, (3)] en la ventana reflejada común sin condicionar en qué extremos elegirá la realización.

**Intento de romper la reflexión.** En dos columnas y con una sola marca en la segunda justo en $u$, la semilla de $[u,v)$ puede llegar en $u$ y da uno. La semilla estricta reflejada exigiría una salida de la primera fila anterior a la hora final, imposible para esa marca. La identidad de [M, (2.14)] está enunciada para extremos deterministas casi seguramente. La prueba de [26] la usa dentro de su alcance.

Para pasar a extremos cualesquiera, en una malla de paso $\Delta=\ell^{-B}$, la probabilidad de dos o más marcas de todas las columnas juntas en una celda es $\le(m\Delta)^2/2$. La unión cuesta a lo sumo $C(b+\Delta)m^2\Delta$. Con $K=\ell^{\nu+o(1)}$ y $T=K\ell$ se puede tomar $B>A+3\nu+2$ para fallo $O(\ell^{-A})$. El interior de [26] tiene longitud positiva para $n$ grande. Sean $P_-,P_+$ los libres de los redondeos interior y exterior, $H_-,H_+$ las dos alturas de un mismo perfil. Para los valores originales $P,H$,
$$
 P_-\le P\le P_+,\qquad H_-\le H\le H_+,\qquad P_+-P_-\le2.
$$
Para $H$ basta prolongar en las columnas de inicio y final conservando el mismo aporte inicial y todas las llegadas, incluida la eventual llegada en $u$. Para la última desigualdad se borran de una cadena libre las marcas de las dos celdas extremas. De ahí se obtiene
$$
 (P_+-H_+)-2\le P-H\le(P_--H_-)+2.
$$
Es lícito que una visita se pierda al borrar una marca porque la operación se efectuó sólo en el libre. Ambos signos del defecto gráfico se obtienen de [25, (3)] en los dos redondeos, incluso si uno de los extremos originales es una marca.

**Comprobación finita.** Enumeré las 3543 palabras de longitud entre cero y siete sobre una a tres filas. Para cada perfil de primera entrada cero y restantes en $\{-\infty,-1/2,0\}$ comparé la actualización gráfica con la recursión sobre todas las posibles marcas de salida en la palabra de tiempo y filas invertidos. En los 30 293 pares de palabra y perfil hubo acuerdo con extremos sin marcas. Al situar la primera marca en $u$ y aun así exigir en el reflejo la última salida estrictamente anterior al final hubo 6291 desacuerdos. Para las palabras de al menos dos letras probé el encierro con la palabra completa como exterior, sin primera ni última letra como interior y las cuatro elecciones de inclusión de esas letras. El encierro se cumplió en los 120 984 casos. La prueba general es la comparación determinista anterior.

## 4. Término de pendiente y normalización

Se mantienen exactamente $\Phi,\chi,\tau,\sigma,\beta$ de [M, (14.5)–(14.6)]. Como control de la convención, el término cuadrático de $V+2\sqrt{VKh}$ al pasar de $V=Th$ a $Th+\tau\zeta$ es
$$
 -\frac{\sqrt K\,\tau^2\zeta^2}{4T^{3/2}h}=-\sigma\,\frac{\zeta^2}{h}.
$$
La parte parabólica del límite de [M, (14.2)] queda en el campo. El centro libre sólo sustrae la parte afín. Para el corrector del defecto se tiene
$$
 d(\ell)=-\frac{\kappa}{\sqrt\ell(1+\sqrt\ell)^3}
         =-\kappa\ell^{-2}\beta^{-3}<0 .
$$
En particular $\beta-d(\ell)>\beta$. Se usa el coeficiente del módulo afín de [25, (2)]. Esa cota tiene un residuo aun en desplazamiento cero y no se debe identificar $d$ con la derivada exacta de la esperanza truncada.

En ambos redondeos sea $e_V=V-Th-\tau\zeta$, $|e_V|\le2\Delta$. El error de filas es $e_M=M-Kh=1+\{Ks\}-\{Kt\}\in(0,2)$. Con $\mu=V/M$,
$$
 x_0=\frac{\mu-\ell}{\ell}
 =\frac{\tau\zeta+e_V-\ell e_M}{M\ell},
 \qquad |x_0|\le C_{\mathcal C} K^{-1/3}.
$$
Así $\mu/\ell$ pertenece a un compacto positivo fijo y $M\asymp_{\mathcal C} K$. La identidad que controla ambos errores simultáneamente es
$$
 \begin{split}
 Mv_*(\mu)-Khv_*(\ell)-d(\ell)\tau\zeta
 &= e_M\big(v_*(\ell)-\ell d(\ell)\big)+d(\ell)e_V\\
 &\quad +M\big(v_*(\mu)-v_*(\ell)-d(\ell)(\mu-\ell)\big).
 \end{split}
$$
Los dos primeros términos cuestan $O(\ell^{-1}+\ell^{-2}\Delta)$. Aplicar [25, (2)] al resto da exactamente (5) porque $q_M\lesssim_{\mathcal C} q_K$. Tras dividir por $\sigma=\sqrt\ell K^{1/3}\beta^{2/3}$, los términos de $q_K\rho_*(x_0)$ son a lo sumo de órdenes
$$
 \ell^{-3/2},\qquad K^{1/3}\ell^{-2},
       \qquad K^{2/3}\ell^{-4}.
$$
Sus márgenes respectivos $3/2$, $2-\nu/3$ y $4-2\nu/3$ son positivos. Al normalizar $W_M$ se obtienen los de §2 por comparabilidad de $M,K$. La diferencia entre los libres del encierro cuesta además a lo sumo $2/\sigma=o(1)$ como potencia. Se puede tomar $\epsilon$ menor que todos los márgenes dejando holgura en los exponentes. Puesto que
$$
 B_n^G(z)-P_n(z)=
 \frac{Kh v_*(\ell)+d(\ell)\tau\zeta
             -(P^{\rm raw}-B^{G,{\rm raw}})}{\sigma},
$$
el encierro y estas cotas prueban (4) con error de potencia fuera de una excepción de potencia arbitraria.

**Magnitud efectiva de la variación.** Para $\zeta$ separado de cero en el compacto,
$$
 x_0=\frac{2\beta^{1/3}\zeta}{hK^{1/3}}+O_{\mathcal C}(K^{-1}).
$$
La razón entre el error del módulo de [25, (2)] y $\ell|d(\ell)(\mu-\ell)|\asymp|x_0|$ es a lo sumo
$$
 C_\epsilon\ell^\epsilon
 \big(K^{-1/3}+\ell^{-1/2}+\ell^{-5/2}K^{1/3}\big)=o(1)
$$
tomando $\epsilon<\min(\nu/3,1/2,5/2-\nu/3)$ con margen. Por tanto la variación de $v_*$ tiene allí el signo opuesto al de $\zeta$ para $n$ grande. La fila extra y el redondeo temporal son $o(|d(\ell)|\tau)$, pues $|d(\ell)|\tau\asymp\ell^{-1}K^{2/3}$. En particular la variación del centro del defecto es efectivamente asintótica a $d(\ell)\tau\zeta$. El argumento absoluto de (5) cubre también $\zeta$ cerca de cero.

**Qué ocurriría al omitir el término.** Manteniendo $Kh v_*(\ell)$ pero suprimiendo $-d(\ell)\tau\zeta$ de $\chi_*$ se añadiría a $B_n^G$ exactamente
$$
 -\frac{d(\ell)\tau}{\sigma}\zeta
       = 2\kappa\,\beta^{-10/3}\frac{K^{1/3}}{\ell^{3/2}}\,\zeta .
$$
Para $a<9/11$ este desplazamiento tiende a cero uniformemente en compactos. Para $K=\lfloor\ell^{9/2}\rfloor$, $T=K\ell$ se tiene $a=9/11$ y el límite del desplazamiento es $2\kappa\zeta$. En $z=(0,0\,;\,1,1)$ altera la ley marginal de [M, (14.2)]. Para $9/11<a<6/7$ diverge a $+\infty$ en ese punto y a $-\infty$ si $\zeta=-1$. Las leyes del campo corregido en esos puntos son tensas por (4) y el límite del libre. Así se comprueba la advertencia de [26] incluso en la ley de un punto del campo. En $a=9/11$ se trata de un ejemplo, pues las correcciones subpolinómicas admitidas pueden cambiar el límite del cociente. En $a=6/7$ falla ya el margen de (2) y de (5), lo que no refuta una ley límite en el extremo.

## 5. Recuperación de relojes, supremos y acoplamiento

Para dejar explícito lo que se necesita de [M, Prop. 14.14], en su acoplamiento tomemos el vector de evaluaciones del libre en el conjunto numerable
$$
 D_n=\left\{\left((u-Ts)/\tau,s\,;\,(v-Tt)/\tau,t\right):
             u,v,s,t\in\mathbb Q,\ u<v,\ s<t\right\}.
$$
En la ley original este vector se calcula como función boreliana de las configuraciones. Las configuraciones localmente finitas por fila y su producto numerable son espacios estándar de Borel. Se puede muestrear según la ley condicional de los relojes dado el vector, como en [17, §3], preservando la ley gráfica por índice y el acuerdo en todas las evaluaciones simultáneamente. En particular para cada fila $i$ hay $s<t$ racionales dentro de $(i/K,(i+1)/K)$ y, dados $u<v$ racionales, en ese punto $\sigma P_n+\chi=Q_i([u,v))$. Los datos condicionados contienen todas esas cuentas. La recuperación no requiere condicionar en una función con saltos como variable boreliana para la métrica uniforme.

Sea $P_n'$ el libre reconstruido y $\mathcal C'$ un compacto con $\mathcal C\subset\operatorname{int}(\mathcal C')$ y $\mathcal C'\subset U$. Fijado $n$ grande, para cada punto de $\mathcal C$ se aproximan $s,t$ por racionales desde el interior de las respectivas celdas de filas, incluso si estaban en su borde izquierdo. Los tiempos físicos $u,v$ se aproximan por racionales **ambos desde abajo**. Las coordenadas espaciales se obtienen por las fórmulas de $D_n$, así que los puntos aproximantes están finalmente en $\mathcal C'$. Los relojes reconstruidos son localmente finitos. En las filas dadas la palabra de $[u,v)$ se conserva finalmente aun si $u$ o $v$ son marcas. Si hay marcas en los extremos, la aproximación incluye la de $u$ y excluye la de $v$. Por continuidad de $\chi$ y del paisaje,
$$
 \|P_n'-\mathcal L\|_{\mathcal C}
 \le\sup_{D_n\cap\mathcal C'}|P_n-\mathcal L|
 \longrightarrow0\qquad\text{casi seguramente}.
$$
Se puede usar un agotamiento numerable de compactos. El argumento sólo pide acuerdo en $D_n$ y finitud local de los relojes reconstruidos. En la ley gráfica reconstruida vale (4) con $P_n'$ en lugar del libre original, por igualdad de la ley para cada $n$. El triángulo da (6) **en probabilidad**. No se reclama una tasa para el límite libre, ni un único entorno de relojes compartido entre tamaños distintos.

En (4) y (6) los supremos sobre perfiles se realizan en $S$ o $F$, por monotonía de la altura cruda y centro común. Para estos extremos las evaluaciones en configuraciones y parámetros son conjuntamente borelianas. En una ventana acotada basta ordenar las marcas, decidir qué columnas e instantes intervienen y maximizar sobre listas finitas con las desigualdades de llegada correspondientes. Los sucesos de que el supremo exceda un umbral son proyecciones de borelianos sobre el espacio de los relojes, o de los relojes y el paisaje continuo. Son universalmente medibles y basta la compleción. En cada compacto y para $n$ grande el libre es finito. La diferencia absoluta de una altura $-\infty$ con una referencia finita se toma como $+\infty$.

## 6. Interpolación y escalas reales

La interpolación multilineal $I_n^G$ se hace después de centrar y normalizar como en (3), en una malla de paso $1/n$ en las cuatro coordenadas, con cero en vértices fuera del dominio, no admisibles o no finitos. Para un perfil elegido mediblemente, las evaluaciones de la interpolación son medibles y las realizaciones continuas. Por generación del boreliano de $C(U)$ con evaluaciones en un denso numerable se obtienen variables ordinarias en ese espacio.

Sobre $\mathcal C'$ como arriba, para $n$ grande y con probabilidad tendiente a uno todas las alturas pertinentes son finitas para todos los perfiles, por (4) con la semilla. Allí la interpolación queda entre las de $S,F$. El reemplazo por cero **no tiene por qué conservar el orden en el fallo**. Usando la convexidad de los pesos y el diámetro $2/n$ de cada celda se obtiene, en el evento de finitud,
$$
 \begin{split}
 \sup_G\|I_n^G-B_n^G\|_{\mathcal C}
 &\le\max_{G,H\in\{S,F\}}\|I_n^G-B_n^H\|_{\mathcal C}\\
 &\le 2\sup_G\|B_n^G-\mathcal L\|_{\mathcal C'}
                 +\omega_{\mathcal L,\mathcal C'}(2/n).
 \end{split}
$$
El máximo de las cuatro discrepancias, completado por $+\infty$ en el fallo, es un acotante medible en la compleción que depende sólo de los relojes. Su convergencia en probabilidad a cero se transfiere a la ley gráfica original. Para el perfil semilla la interpolación converge al paisaje en probabilidad en el acoplamiento por (6) y la continuidad local uniforme de $\mathcal L$. Para cualquier selección medible $G_n$, en la ley original $\|I_n^{G_n}-I_n^S\|_{\mathcal C}\to0$ en probabilidad por (4) en los vértices de $\mathcal C'$ y el orden de perfiles en finitud. Así se admite incluso una selección con información adicional sin acoplarla de nuevo. Por agotamiento compacto se obtiene $I_n^{G_n}\Rightarrow\mathcal L$ en $C(U)$ con topología localmente uniforme. El enunciado para campos crudos es (6), lo cual evita la obstrucción de [revisión de 06, §7](revision_06.md).

Si $K$ es real positivo, $b=\lfloor K\rfloor/K\to1$, $K'=bK$, $T'=bT$. La nueva sucesión satisface las hipótesis enteras, conserva $\ell,\beta,v_*(\ell),d(\ell)$ y da $\tau'=b^{2/3}\tau$, $\sigma'=b^{1/3}\sigma$. Al transformar ambos pares por $(x,s)\mapsto(b^{-2/3}x,b^{-1}s)$ se conservan tiempos, pisos de filas y **ambos** centros. Los campos originales son $b^{1/3}$ veces los nuevos en esos puntos. Los compactos transformados quedan dentro de un compacto ligeramente mayor y la transformación tiende localmente a la identidad. Esto transfiere (4) y (6) por continuidad del paisaje. Se aplica después la interpolación a los campos originales, sin suponer que la transformación conmute con la malla.

**Alcance.** Las afirmaciones son para las alturas reiniciadas con perfiles entre semilla y plano, con $a$ fijo y permitido el $o(1)$ en el exponente. No se establece aquí una evolución desde datos iniciales macroscópicos, la convergencia de caminos óptimos ni el caso crítico $a=6/7$.
