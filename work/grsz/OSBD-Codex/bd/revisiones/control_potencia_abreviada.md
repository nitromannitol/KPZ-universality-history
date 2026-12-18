# Potencia antes de activar · Revisión de la prueba abreviada

**Dictamen favorable** a la [adenda de un solo índice](control_potencia_previa.md) §§A–D, (P1)–(P8), incluida la contradicción final. La prueba da una potencia positiva uniforme para las bandas de precios en cada compacto interior. Por ende da mejora de potencia de la varianza en la vertical y en todas las rectas de esos compactos. La adenda del §6 de este dictamen muestra cómo lograr también la cota temporal con pérdida de dos logaritmos usando directamente (507) de [081], sin invocar ninguna sección de [085].

15 de diciembre de 2026, Santiago de Chile (UTC−3). Versión cotejada de la adenda del 15 de diciembre a las 06:39, SHA-256 7d7778364da165d23d1db37e6a55e7a7f8b3869b41cc64990e4a76473b5a44de. La selección de índice, las dos construcciones de alturas y velocidades y el argumento de premio son de otros investigadores. Anteriormente participé en el desarrollo de la estimación espacial y revisé parte de sus antecedentes, además de [132]. Aquí reconstruí la prueba abreviada cotejando los ingredientes usados, sin tomar como premisa el veredicto de la revisión que precede a la adenda.

Fijé las versiones de [135, segunda adenda](135.md), huella fb44b5008ce0, y [bandas de dos alas](bandas_potencia.md), huella 69f5baf631d7. De ellas se conservan (V2)–(V5), el procedimiento de (V10)–(V13) en las unidades de (B3)–(B4), los recintos y la comparación de franjas. Verifiqué esos pasos también. Se usa BD original en la recta, con adhesión lateral, las mismas marcas en los retornos, relojes ordinarios unitarios independientes y precios, edades y destinos deterministas. Las constantes pueden depender del compacto ampliado con margen interior. La uniformidad significa que las estimaciones valen con las mismas constantes para cada elección. La prueba no controla un máximo temporal continuo de las lecturas afines.

## 1. Qué se necesita antes del primer cruce

Bastan los conos, alcances, forma y sesgo de [001](../avances/001_insercion.md) §1 y [002](../avances/002_afin.md) §§1–4, la continuidad de $R=-g'$ en el interior, el equilibrio minimizante de [007](../avances/007_equilibrio.md) §1 y el piso (524) de [082](../avances/082_hueco.md) §7. Para trabajar en compactos de $(-r_*,r_*)$ basta que $r_*=\lim_{x\uparrow1} R(x)>0$, que resulta de [009](../avances/009_frente.md) y la concavidad. Entonces todos los apoyos de precios del compacto ampliado están en un mismo intervalo compacto de $(-1,1)$, aun si hubiera facetas. Equivalentemente se dispone de los capítulos [01](../prueba_kpz/capitulos/01_relojes.md), [02](../prueba_kpz/capitulos/02_diferenciabilidad.md), [03](../prueba_kpz/capitulos/03_equilibrio.md), [04](../prueba_kpz/capitulos/04_franjas.md) y (7.9) de [07](../prueba_kpz/capitulos/07_parejas.md). Los argumentos de martingala de §3 y competencia de §5 aquí abajo se derivan de esos ingredientes. En particular [132](../avances/132_reserva.md) §§2–4, que organiza la segunda comparación, se usa por su prueba.

Si falla toda potencia para $U_p(b)$ con $p$ en el compacto, existen $K\to\infty$ y precios $p$ variables con $U_p(2^{-K-1})\ge 2^{-o(K)}$. Basta tomar exponentes que tienden a cero y aumentar cada radio correspondiente a la potencia diádica inmediata. Tomar el punto medio $d$ del intervalo de velocidades de ese precio y radio, y $q=R(d)$, mete el intervalo inicial en el de (B2) a índice $K$. Conservando $q,d$ en todos los índices, ambas alas son no crecientes y están entre $2^{-o(K)}$ y $2$. Su mínimo $a=a_k$ es $\le1$. Los extremos pertenecen a $\partial v(q\pm\beta)$ por continuidad de $R$, incluso en un tramo constante. Para $x$ en esa banda, integrar $R-q$ entre $d$ y $x$ da
$$
                      0\le v(q)-qx-g(x)\le\beta |x-d|.
$$

A duración $s$, desplazamiento entero $|n-ds|\le as/2+2$, se mide el defecto a $q$ con el máximo restringido al recinto $|X(u)-du|\le100as+5$, trasladado desde su partida. Sólo en la lectura se usa piso cero. Para $s\ge C a^{-2}$ se divide en $\lceil1/a\rceil$ tramos de duración $u\ge as/2$, con cortes en los enteros más próximos a la recta que une las dos puntas. Cada velocidad queda a $O(1/u)$ de $[d-a/2,d+a/2]$ y en margen interior. Es suficiente el cono de radio $20u$ desde cada partida. Tras descontar $d$, caben el error de partida $as/2+3$ y $21u$ en el recinto grande. Por ello el fallo de acceso restringido es $\le C a^{-1}e^{-c as}$. En éxito los defectos se suman como cota superior por composición y linealidad del término de precio. La primera media del defecto ordinario con piso de cada tramo es $\le C\sqrt{u\log(2+u)}+\beta a u+C$ por (10), integración y Lipschitz local en los redondeos. Para toda falla de composición basta $C(1+s)$. Esto y el coste crudo para $s<C a^{-2}$ dan (V2), también después de tomar el supremo ponderado por $s^{-1/4}$ de las edades $s\ge1$.

Para (V3), con $N=\lceil t^8\rceil$, el error medio de telescopar los $N$ aumentos de altura esperada sobre $[Nt,2Nt]$ respecto de $tv(q)$ es por arriba $\le C\sqrt{Nt\log(2+Nt)}/N=o(1)$. Elegir un índice con media de ese error $\le1$ se hace antes de las marcas. Se comparan las lecturas compensadas en los dos sitios más próximos a $(d\pm a/2)t$, restando la altura anterior en cero y el término $tv(q)$. En acceso ordinario desde cero, la parte negativa de cada lectura se acota por el defecto restringido, pues una conexión ordinaria cobra al menos cero. En falta de acceso, esperar desde el sitio final paga un coste medio polinómico del perfil previo independiente, multiplicado por la probabilidad exponencial del fallo. La distancia $at+O(1)$ entre los sitios está entre $\log^3(2+T)$ y $c_0 T^{1/6}$ a edad $T\asymp t^9$, uniformemente en el rango exponencial de (V3). El piso (524) y $\mathbb E|Y|\le1+2\mathbb E Y^-$ para ambas lecturas dan (V3). Alcanza así la ventana más corta de [082], y sólo la parte del piso anterior a su aplicación a las facetas.

Para $\Lambda$ grande fija, (V2) da cruce a más tardar en $2^{2k+o(K)}$ uniformemente, pues $a^{-1}=2^{o(K)}$. La unidad en $F_k$ obliga a $t_k\ge1/(\Lambda\beta a)$, y por tanto se puede usar (V3) en el cruce. Da $t_k\ge c\,\beta^{-2}/(\Lambda^2a\log^2(2+t_k))$ y (V4). En $s_*=t_k/2$ el cociente de la envolvente supera $\Lambda\beta a s_*^{3/4}=2^{k/2+o(K)}$. Los tiempos menores que uno y la unidad en $F_k$ aportan sólo una constante al supremo. Así se puede seleccionar un solo $t,n$ cuyo cociente de defecto medio sea al menos la mitad del de la envolvente. Queda
$$
 \mathbb E D_k(t,n)\ge Q/3,\qquad F_k(u)\le4Q(u/t)^{1/4}\quad(1\le u\le t),\qquad
 Q=F_k(t)\ge(\Lambda/2)\beta a s_*^{3/4}t^{1/4}.
$$
Si $t\le2^{2k-\eta K}$ con $\eta>0$ fija, (V2) dividido por $t^{1/4}$ es despreciable frente al umbral anterior. Esto prueba las escalas de $t,Q$ en (V5).

## 2. Maximizar una vez y transferir un solo techo

La condición $0<a_K\le1$ justifica $L_K$. La corrección de los dos logaritmos en (P1) cuesta $o(K)$ en todo el intervalo de índices por la cota inferior común $a_K$ y la superior $2$. Así el logaritmo de base dos de la cantidad a maximizar es $k/4+o(K)$ y $k/K\to1$. En particular $k'=k-l$ es admisible para todo $l$ fijo al final de la sucesión. El cociente de los productos de alas en $k'$ y $k$ es al menos $G_0$ porque cada razón es $\ge1$. Esto da (P2) con el sentido escrito. Si para algún $l$ fijo ese cociente máximo de alas supera $1+\epsilon$ a lo largo de una subsucesión, (P2) domina toda potencia fija de $G_0$ por un factor divergente. En caso contrario ambas razones tienden a uno para cada $l$ fijo. La extracción diagonal para $J_K$ puede imponerse con $J_K\le\sqrt K$.

Para (P3) se parte cada duración $z\le u$ en $J=\max(\lceil8G\rceil,\lceil z/t_{k'}\rceil)$ duraciones $b=z/J$. Escribo $a'=a_{k'}$. En cada tramo el incremento difiere de $db$ en $\le ab/2+2/J+1\le a'b/2+2$. El centro inicial corregido dista $\le az/2+3$ de cero y el radio de la reserva es $100a'z/J+5\le12.5az+5$, suficiente para el recinto mayor si $z\ge C a^{-3}$. En esa región, si $J=\lceil8G\rceil$, entonces $b\ge za/(9a')\ge (C/9)(a')^{-2}$. El error de accesos en primera media es $\le C'(1+z)J(a')^{-1}e^{-caz}\le C'' a^{-6}$. Si domina la otra opción, $b\ge t_{k'}/2$ y basta pagar el mismo error con exponente $-c a't_{k'}$, que vence incluso dos potencias de $t$. Para $z<C a^{-3}$ basta el coste crudo $C(1+z)$. En el resto se paga por el cruce de $k'$
$$
 J F_{k'}(b)\le \Lambda H\beta a (J t_{k'})^{3/4}z^{1/4},
                     \qquad Jt_{k'}\le t_0+2z .
$$
Tomar el supremo y absorber la unidad y $Ca^{-6}$ da (P3) ya desde $1/M$, pues $\beta a t_0^{3/4}M^{-1/4}=2^{k/2+o(K)}$ para $M=2^{o(K)}$ y $l$ fijo.

La relación del segundo término de (P3) en $t$ con el piso de $Q$ está acotada por $C H(t_0/s_*)^{3/4}$. Por (P2) es a lo sumo
$$
             C\, 2^{-5l/16} G^{7/4} G_0^{-3L_K/4}.
$$
En el primer régimen tiende a cero y en el segundo su límite superior es $\le C2^{-5l/16}$. Se elige $l$ fijo grande en este último, con constantes independientes de $l$. La absorción da (P4). En el primer régimen,
$$
           P=t/t_0\ge c_l G^{-7/3} G_0^{L_K}.
$$
En consecuencia $P\to\infty$, $\log G_0=o(\log P)$ y $P=2^{o(K)}$ por (V4)–(V5). En el segundo se puede tomar $P=2^{J_K}-1$. No hace falta que esa cantidad esté dominada por $t/t_0$.

## 3. Verificación del seguimiento para bandas inclinadas

Conservé la notación de (B3)–(B4). El precio de la martingala puede ser $r$ o su vecino. Escribo $b=u/M$ y $D_r=v(r)-v(q)-(r-q)d+|r-q|a$. Para cualquier oferta $A$ de soporte finito, el potencial con el equilibrio minimizante a precio $r$ es $V(A)=\mathbb E_f\max_i(A_i+f_i)$. Sus aumentos predecibles individuales son no negativos y suman $v(r)$ por compensación en la ley estacionaria. En particular los saltos del potencial son $\le v(r)$ y los incrementos descontada la deriva constante son centrados aun después de revelar el resto de una lista en el recorrido inverso. La martingala se justifica por localización y el cono, como en (3.4)–(3.5).

Para $w\le b$ se prueba el entero $n$ más próximo a $dw$. Con $B_n=\max_i(A_i+f_{i-n})$ se elige un ganador antes de consultar las marcas frescas. El incremento de la martingala en esa duración es $\mathbb E_f(Y-B_n)-(wv(r)-rn)$, con $Y$ el valor de las ofertas tras la duración $w$. La parte negativa en acceso desde el punto de la oferta probada cuesta en primera media $\le F_k(b)+wD_r+|r-q|$. Aquí la desviación del precio en el entero redondeado tiene signo desconocido y se toma su módulo. Si $\alpha_w$ es la probabilidad de acceso, $\alpha_w\mathbb E_f(B_n-B_0)^+\le wv(r)$ porque $Y\ge B_0$ siempre y $Y\ge B_n$ en acceso. Por ello en el fallo se paga a lo sumo
$$
     (1-\alpha_w)\big[(wv(r)-rn)^++wv(r)/\alpha_w\big].
$$
Para $w$ grande el coste es acotado por el margen interior. Para $w$ acotado la martingala está por encima de $-w v(r)$. Esto da primera norma $\le C(F_k(b)+bD_r)$ uniformemente en el soporte y las ofertas, incluso con los parámetros elegidos en cada escala.

Se puede reiniciar la cota tras cada parada de la exploración inversa, con la oferta actual ya conocida y duración restante $\le b$. La desigualdad maximal del módulo da probabilidad condicional $\le1/2$ de otra excursión de tamaño doble de la cota de primera norma. El exceso en el cruce está acotado por $v(r)$. Iterar da norma exponencial condicional a la misma escala salvo constante. Si $L_b=F_k(b)+bD_*$, al parámetro $\theta=c/[E(u/s)^{1/4}]$ de (B3) tenemos $\theta L_b\le c/\sqrt M$. Taylor con el centrado da coste condicional $\exp(C\theta^2L_b^2)$ por sección, que se itera $M$ o $M+1$ veces. El máximo con destino fijo se domina por la martingala desde una oferta única por Jensen. Esta argumentación no requiere independencia de los estados intermedios.

Para una ventana de destinos de radio $ab/16\ge1$ se extiende la lista ganadora en tiempo fresco $b$ al entero más próximo al centro más $db$. El desplazamiento adicional se desvía de $db$ en $\le ab/8$, así tiene velocidad en margen interior. La probabilidad de acceso ordinario está uniformemente separada de cero, por el alcance y $b\ge16$. En acceso el coste medio de la parte negativa del premio a $r$ está bajo $C L_b$. Por $e^x\ge1+x$, dando cero al factor en fallo y reduciendo $c$ según el margen, su media condicional queda separada de cero. La lectura en $u+b$ se controla por las $M+1$ secciones al mismo parámetro. Si el radio es menor que uno bastan dos sitios. La prolongación se utiliza para el cálculo de una esperanza y queda fuera de las variables de losa que se comparan después.

En la bisección de una losa de duración $s$, al nivel $j$ con $u=s2^{-j}\ge1$ hay $2^j$ partes y para cada una $\le C(b'+2)Mt/u$ ventanas en el recinto de (V11), donde $b'$ mide el desvío en unidades $at$. Si el radio es menor que uno se usa $au<16M$ para la misma cuenta de sitios individuales. El pago $C E 2^{-j/4}(1+j+\log(Mt/s)+\log(b'+2)+x)$ basta para esos máximos con fallo sumable en $j$ de suma $\le C e^{-x}$. El paso final de la malla está en $[1,2)$. Extender un prefijo o sufijo por espera hasta la cara exterior de la malla cuesta una constante en tiempo corregido y dista a lo sumo dos de la línea en el tramo añadido, además del radio original. Esto incluye ambos lados de una marca elegida en la trayectoria, pues se puede omitir una marca. La descomposición en a lo sumo dos partes por nivel y la suma geométrica dan (V11) con la normalización de (B3).

En las $N$ losas, el cambio entre los índices redondeados de los centros en unidades $at$ no supera $b_i+2$ para $b_i=\lfloor D_i^\pi/(at)\rfloor$. Fijados previamente códigos y enteros las variables $G_i$ de (V11) son independientes. Su cota de cola da $\mathbb E e^{G_i/(CE)}\le C(Mt/s)^C(b_i+2)^C$. En la cota por Markov del exceso de la suma se aumenta la constante del presupuesto que contiene $\sum_i\log(b_i+2)$. De ese modo absorbe las $\prod_i C(b_i+2)$ opciones de cambio y deja un producto de factores de suma $\le e^{-1}$ sobre cada entero. Esto da (V12) simultáneamente, ya que $\log(b_i+2)\le C+D_i^\pi/(at)$. Se hace la unión antes de elegir la lista.

Para un ensayo a $e\in\partial v(r)$, el vecino a distancia $\kappa$ y signo $\sigma$ da, en todo corte de la pieza $i$, con $z(u)=\sigma(X(is+u)-X(is)-eu)$,
$$
          \kappa\max\{z(u),z(s)-z(u)\}
                \le 2G_i-Z_r^{(i)}+\kappa\epsilon_e s .
$$
En efecto se cambia el precio sólo en el prefijo o sólo en el sufijo y en cada caso la corrección de forma adicional cuesta a lo sumo $\kappa\epsilon_e s$. Si $m_i$ es el supremo del máximo de la izquierda sin $\kappa$, $2m_i-z(s)\ge D_i^\pi$ porque $m_i\ge \max(0,z(s))$. Para el destino final redondeado de velocidad $e$ la suma de los $z(s)$ tiene módulo $\le1$. Una lista que alcanza el piso de (10) da $Z_r(\pi)\ge-C\sqrt{Ns\log(Ns)}-C$ en probabilidad $1-o(1)$. Así se obtiene
$$
 \sum_iD_i^\pi\le1+2N\epsilon_e s+
                4\kappa^{-1}\sum_iG_i-2\kappa^{-1} Z_r(\pi).
$$
La fracción de la suma de desvíos que vuelve por (V12) es $\le C E/(\kappa at)=o(1)$ bajo (P7). Para $N=\lceil t^3\rceil$ el error de forma dividido por $N\kappa at$ es exponencialmente pequeño en $K$. Esto verifica (B4), en especial el factor $s$ y no $t$ al pagar $\epsilon_e$.

## 4. Velocidades y potencias de las subdivisiones

En el primer régimen hay al menos $cP^{1/4}$ intervalos cerrados disjuntos de radio $\kappa=\beta P^{-1/4}$ dentro de cada zona exterior. Por orden de los apoyos la suma de sus diámetros angulares no supera $A_{k'}^\sigma$ pues $l\ge1$. En la zona central del lado corto basta la cota $a$. El diámetro de la ventana seleccionada en cada zona controla la diferencia entre el apoyo elegido y todo cociente incremental con su vecino, aun con apoyos múltiples. Se consigue la cota de $\epsilon_e$ de §B.

La velocidad centrada requerida $x$ cumple $|x|\le0.6a$ porque $at\to\infty$. Un apoyo central de velocidad centrada $z$ satisface $|z|\le a$. Si $x\ne z$ se elige el exterior del signo de $x-z$, que está más allá de $x$. La interpolación tiene suma de desplazamientos en módulo $\le (|x|+2|z|)t\le3at$. Cuando $x=z$ basta el centro. Si se agrega al otro un ensayo de duración $<\delta at/100$, el cambio de desplazamiento y el incremento de la suma de módulos son $\le\delta at/50$, usando el diámetro dos de las velocidades. Para el exterior que siga en uso se tiene $A_k^\sigma s_i\le4at$ y con ello $\epsilon_{e_i}s_i\le C G_0P^{-1/4}at=o(at)$. El centro utiliza sólo $s_i\le t$.

En el segundo régimen $e_\sigma=d+\sigma A_k^\sigma$ se toma en el extremo exterior de cada conjunto de apoyos. La razón de tiempo de cada ensayo está acotada inferiormente por $0.4a/(A_k^++A_k^-)\ge0.2a$. El desplazamiento en módulo del ala corta es $\le at$ y el otro $\le at+|n-dt|$. El vecino exterior de paso $\kappa=\beta P$ permanece dentro de la banda a índice $k-J_K$. La variación de apoyos al avanzar desde el extremo elegido es $\le A_{k-J_K}^\sigma-A_k^\sigma=o(A_k^\sigma)$ y el cociente incremental queda entre ellos. Esto completa (P5) y en ambos regímenes $s_i\ge c_\delta at$. La cota (P6) sale al evaluar $v(q)$ en el apoyo $e_i$, sumar $\kappa(|e_i-d|+\epsilon_{e_i})$ para el vecino y usar (P5). Se mantiene el peso $s_i$ frente a cada término, sin requerir alas comparables.

Pongo $y=t/s\ge1$ y $M=\lceil P y^{1/3}\rceil$. Normalizando por $\kappa at(u/s)^{1/4}$, la contribución de la inclinación es $\le C(1+\beta/\kappa)P^{-1/2}y^{-1/6}$. El defecto en el primer régimen cuesta por (P3)
$$
 C\Lambda H P^{1/4}
       \left[y^{-1}M^{-1/2}+P^{-3/4}M^{1/4}y^{-1/4}\right]
      \le C'\Lambda H P^{-1/4}y^{-1/6}.
$$
Aquí $H=P^{o(1)}$. En el segundo régimen se usa (V5) hasta edad $1/M$ porque $Q(Mt)^{-1/4}=2^{k/2+o(K)}$. Con (P4) la cota es $C\Lambda H P^{-1}M^{1/4}y^{-1/4}\le C'\Lambda H P^{-3/4}y^{-1/6}$ y $H$ está acotado. En ambos regímenes queda (P7) para $K$ grande con parámetros fijos. Se cumple $E\ge s^{1/4}$ y el término de (B4) donde aparece el logaritmo es $O(P^{-1/8}(1+\log P))$ por la acotación de $y^{-1/6}\log y$. En particular $s/t$ puede tender a cero sin alterar el seguimiento.

Sobre la misma lista del piso de (10), la pérdida a precio $q$ está acotada por
$$
 N s\big[v(q)-qe-g(e)\big]+C\sqrt{Ns\log(Ns)}+C
       \le 6N\beta at+C\sqrt{Ns\log(Ns)}+C.
$$
El término principal es $\le12NQ/\Lambda$ y el resto $o(NQ/\Lambda)$ al fijar primero $\Lambda$. Se obtiene (P8) a la vez que el control de los desvíos. Es importante que la conversión de precio se haga para la lista larga hacia un destino prefijado.

## 5. Franjas y último promedio

Sea $w=\delta at/(200m)$, $l_0=\delta t$ y $Y=\exp(\lambda Z_{q,*}/Q)$ para la franja de radio $4w$ de una sola prueba de duración $s$. Se puede usar la martingala a $q$ con $F_k(t)=Q$, para controlar a parámetro $\lambda/Q$ un destino fijo en duración $s+l_0\le t$. Según §3 y el centrado, el techo es $1+C\lambda^2$ para $\lambda$ pequeño. Elegir entre $m$ franjas trasladadas en múltiplos enteros de $\lceil10w\rceil$ y prolongar la mejor hasta el entero más próximo al centro final de la primera más $dl_0$ sólo exige un desplazamiento a distancia $\le al_0/2+2$ de $dl_0$. El factor de la prolongación independiente tiene media condicional $\ge1-\lambda F_k(l_0)/Q-Ce^{-c l_0}$. Basta acceso ordinario. Esto da
$$
                \mathbb E\max_iY_i\le1+C(\lambda^2+\lambda\delta^{1/4})+o(1).
$$
El mismo techo vale para una sola ventana de destinos sin restricción en el resto. Los $Y_i$ de las franjas completas sí son independientes y de igual ley, pues las marcas que utilizan están en dominios disjuntos fijados de antemano. Cada salto de la regla original usa la marca del sitio al que llega.

Para (962), a $\delta,m$ fijos (P8) da $\rho\to0$ con $\sum D_j^\pi\le\rho wN$, y $\omega=13/\Lambda$. Se registra la posición centrada al corte en múltiplos de $w$ cambiando sólo al salir de la distancia $w$ y redondeando entonces al más cercano. Entre cambios se gasta variación mayor que $w/2$. Hay a lo sumo $2\rho N$ cambios, con suma de sus módulos en unidades $w$ de a lo sumo $3\rho N$. Marcar también los $\le\rho N$ tramos con $D_j^\pi>w$ deja un número de códigos de logaritmo $\le C N\rho\log(1/\rho)$. A código fijo la traslación entera mete el tramo ordinario en la franja de prueba porque sobra un margen de $2w$. El excepcional sólo necesita la ventana de llegada ya controlada. La independencia entre losas, Markov a parámetro $\lambda/Q$ y la unión sobre códigos dan (962), y de ahí $\mathbb EY\ge1-C\lambda/\Lambda-o(1)$. Ninguna de estas verificaciones usa $s\ge t/10$.

Por Jensen con dos copias y la identidad de su máximo,
$$
        \mathbb E|Y-\mathbb EY|\le
                    2(\mathbb E\max(Y_1,Y_2)-\mathbb E Y).
$$
Al comparar ahora con uno y dividir por $1-e^{-\lambda\tau}\ge\lambda\tau/2$ resulta el $p_*$ anunciado en §D. La constante explícita en ese techo depende del compacto y de $\tau$, independiente de $l,\Lambda,m,\delta$ en los rangos indicados. El error que queda sí admite dependencia de los parámetros fijos. Las dos aplicaciones del registro de posiciones en §§3 y 5 usan escalas distintas y uniones incondicionales.

En éxito de los grupos se eligen las listas antes de abrir los conectores. Cada punta de ensayo se aparta de la referencia en $\le4w+(m-1)\lceil10w\rceil$. Dos errores así y $\delta at/10$ caben en $\delta at/2+2$. En los conectores de duración $\delta t$ o $2\delta t$ se pide ahora acceso restringido dentro de su propio recinto. La referencia se aleja a lo sumo $4at$ de la línea de velocidad $d$, y los radios de conector suman como máximo $200\delta at+5$ en un instante. Todo cabe en el recinto del defecto de $t,n$. En la primera media se pagan $2\tau Q+3F_k(2\delta t)+o(1)$, pues se suman los premios corregidos al mismo precio $q$.

En fallo, cada tramo de reserva de duración $b$ tiene extremos en los sitios más próximos a la interpolación de $0$ a $n$. Como $b\le t/2$, el error de desplazamiento respecto de $db$ es $\le ab/2+2b/t+1\le ab/2+2$. El centro inicial corregido está a distancia $\le at/2+3$ de cero y el recinto añade a lo sumo $50at+5$, luego cabe. Para un tramo interior a un ensayo, su diámetro más el barrido relativo del centro es $\le204at/J+10<2w$ con $J=\lceil C_1m/\delta\rceil$ y, por ejemplo, $C_1=10^5$. Los tramos de conector están en intervalos separados. Los cortes son deterministas y no hay marcas en esas fechas casi seguramente. Así hay por lo menos $m-1$ franjas de cada grupo, prefijadas, cuyos fallos son conjuntamente independientes del defecto restringido de ese tramo. Se descarta cualquier condición sobre las demás al pagar el defecto multiplicado por el indicador de fallo del grupo. Incluso para los ensayos cortos $b\ge c_{\delta,m}at$, suficiente para que la falta de acceso restringido, pagada con $C(1+t)$, cueste $o(1)$.

Por concavidad se tiene $\sum (b/t)^{1/4}\le(2J+3)^{3/4}$. Los dos grupos posibles cuestan a lo sumo $8Q(2J+3)^{3/4}p_*^{m-1}+o(1)$ en media. En la comparación con el piso $Q/3$, fijar $m=8,\ \tau=1/100,\ \lambda=\delta^{1/4},\ \Lambda=\delta^{-1}$ deja $2\tau+12(2\delta)^{1/4}+O(\delta)$ en el límite superior. El último exponente es $7/4-3/4=1$. Puede fijarse $\delta$ suficientemente pequeña antes de seleccionar los índices. Las constantes que dependen de la extracción y de $l$ sólo aparecen en errores que desaparecen al pasar $K\to\infty$. Esto contradice el fallo de (B1). En el argumento no se ha condicionado la ley de un recinto de reserva en que las franjas que lo tocan fallen.

## 6. Adenda propia sobre la salida temporal sin [085]

Se sigue de (B1) que en un compacto interior el apoyo de cada precio es único y $|v'(q')-v'(q)|\le C |q'-q|^\alpha$. Reducimos $\alpha$ a lo sumo a uno. Para $c=v'(q)$ el coste de forma de (978)–(979) de [135](../avances/135_origenes.md) es $D\le C h^{1+\alpha}$. Esa recurrencia de §§1–4 se deriva sólo del producto de certificados de [003] y de un dato espacial. El dato puede tomarse de [081](../avances/081_separacion.md) §5, (507), para cada orden fijo $p\ge2$. En efecto, en una ventana hasta $2^m$ se descompone cada prefijo en intervalos diádicos, uno a lo sumo por longitud. El máximo de los $2^j$ posibles incrementos de largo $2^{m-j}$ cuesta en norma $8p$ a lo sumo $C_p 2^{j/(8p)}2^{(m-j)/2}\ell(s)^{3/2}$ por traslación. Se suma la serie en ambas direcciones. Como $\ell(s)^{3/2}\le C\ell(T)^{3/2}(1+s/T)^{1/8}$, queda (978) con $A=C_p\ell(T)^{3/2}$.

Para precisar el alcance de la importación, el producto de certificados aplicado a dos lecturas da (980) porque fuera del evento de origen común una marca compartida por las óptimas permitiría intercambiar sus prefijos, preservando ambos óptimos. Con $Z$ el mayor desvío de todos los ganadores y $b\ge\max(1,A_s^2,\|Z\|_p)$ se prueba distancia $\lceil4u^{3/2}b\rceil$ y nivel $8u A_s\sqrt b$ en esa desigualdad. Por (978) y Markov se paga $C(u^{-2p}+u^{-3p/2})$ para $u\ge1$, integrable para el momento $p$. Para $d_s=1+s/T$, $U_j$ el supremo de la norma centrada en la forma dividida por $d_s$ en los precios de radio $h(1-2^{-j-1})$ y todas las edades, y $\lambda_j=h2^{-j-2}$, las dos lecturas vecinas dan $\lambda_j\|Z\|_p\le C d_s (U_{j+1}+TD)$. El sesgo se obtiene en tiempo doble descontando $\theta\lambda_j$ por sitio de desvío y pagando el supremo compensado de la entrada por coronas, de coste $C A_s^2/(\theta\lambda_j)$ por (978). Con $b_0=(U_{j+1}+TD)/\lambda_j+A^2/\lambda_j^2$ y $\theta=A d_s^{-3/8}/(\lambda_j\sqrt{b_0})$, el error de duplicar el tiempo es $\le C A d_s^{5/8}\sqrt{b_0}$. Se suma con los pesos $2^{-j'-1}$ sobre los tiempos $2^{j'}s$. Junto con la fluctuación a $b=C d_s b_0$ resulta $U_j\le C A\sqrt{b_0}$. La cantidad $U=\sup_j2^{-j}U_j$ es finita por el cono antes de usar la desigualdad y satisface $U\le C A\sqrt{(U+TD)/h}+C A^2/h$. Así se recupera (979) directamente.

Ahora se ajusta el paso al dato de [081] tomando
$$
 h=\left(\frac{\ell(T)^3}{T}\right)^{1/(2+\alpha)}
$$
para $T$ grande. Los precios vecinos están en el compacto ampliado. De (979),
$$
 \|W_T(q;0)-Tv(q)\|_p
 \le C_p\left(\ell(T)^3/h+Th^{1+\alpha}\right)
 \le C'_p T^{1/(2+\alpha)}\ell(T)^{3(1+\alpha)/(2+\alpha)}.
$$
El exponente logarítmico es $\le2$. Se obtiene en particular $\operatorname{Var} W_T(q;0)\le C_\eta T^{1-\eta}$ para $0<\eta<\alpha/(2+\alpha)$ y $T\ge2$, ajustando constantes en tiempos acotados. Esta ruta evita la referencia de [134] a las primeras secciones de [085], además de prescindir de (559), la activación y el control espacial sin logaritmos. Para la potencia de las bandas tampoco se necesitaba (507).
