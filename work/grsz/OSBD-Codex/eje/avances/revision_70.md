# Revisión adversarial de [70] · Excesos puntuales y máximos sobre reinicios

**13 de diciembre de 2026. Dictamen favorable.** Rehice [70, (1)–(7)](70_bordes_orden_exacto.md) en los relojes comunes y contrasté sus dependencias de [69](69_bordes_colas_superiores.md) y [61](61_bordes_logaritmicos.md). No encontré una pérdida en las potencias de $\ell,K$ ni en las bases exponenciales. Las dos elecciones de $D_1$ son válidas. El ensayo inferior fuerza incluso $S_0-V_0\ge q$, mientras que el superior controla $F_0-V_0$. Para $D_2$ se trata en ambos sentidos de $F_0-S_0$.

Conviene precisar en [70, §4] que se suma **para cada $j$ fijo** sobre $i<j$. La suma del primer factor sobre todos los pares tendría un factor adicional de orden $m$. En [70, §3] dejo más abajo la identidad del cambio de medias de Poisson para despejar cualquier ambigüedad de lectura. Ninguna de las precisiones cambia el enunciado.

## 1. Qué controla el acierto simultáneo

Escribo $\Lambda=\log(2+\ell)$, $\rho_1=2$, $\rho_2=(3+\sqrt5)/2$. Para una caja fija rigen las ventanas polinómicas y los rangos $\ell^\delta\le M\le\ell^\nu$, $c\ell M\le v-u\le C\ell M$ de [69, §1], con $\delta>0$. Todas las diferencias son en número de marcas, antes de normalizar las alturas.

Uso las columnas de llegada de [59, §§1–2](59_transferencia_osbd.md), numeradas aquí de $1$ a $M$, en $[u,v)$. Para $M\ge2$, si $W_r$ son las visitas **obligatorias** a $r,\ldots,M$ en ese intervalo, con valor $-\infty$ en inviabilidad, entonces
$$
 V_0=\max(0,W_1),\qquad S_0=\max(0,W_1,W_2),\qquad
 F_0=\max(0,W_1,\ldots,W_M).
$$
Todo avance consume una marca en la columna de llegada. Tras la primera marca elegida han de aparecer todas las columnas hasta la final. La semilla puede pasar directamente de su nivel inicial en $1$ a una marca en $2$, y el plano puede iniciar en $r$ con nivel cero. Esto demuestra ambas inclusiones en las fórmulas. En las cajas de [70] se tiene $M\gg\log\ell$. En particular todo óptimo positivo de cada modelo es óptimo de visitas en el sufijo que efectivamente marca. Una mejora en ese sufijo se implementaría desde el mismo perfil extremo.

Para un grado de fallo $A$ se usa un evento $\mathcal G_A$ de probabilidad $1-O_A(\ell^{-A})$ que incluye la construcción de [61, §§2–5], en particular (5) para todos los óptimos. La acotación de diferencias de [61, (1)] sola no probaría la llegada temprana de [70, §3]. Verifiqué los siguientes pasos.

* Para $d\le m_b=\lfloor\ell^{1/20}\rfloor$ tomo como insumos [44, (4), (4a) y §4.1](44_base_de_la_induccion.md), con la cola $C\exp(-ca^{3/2})$ del error browniano a escala $d^{-1/6}$ en tiempo uno que allí se usa. A duración $V\le4C'd\ell+2$ el error de referencia para puntas enteras se puede tomar $C_A\Lambda^{2/3}\sqrt\ell\,d^{1/3}$, por unión polinómica. El redondeo exterior o estrictamente interior cuesta en forma $O(1+\sqrt d)$. Este costo, $d\ell^{31/100}$ y $d^2\Lambda$ son $o(\sqrt\ell\,d^{1/3})$. La exigencia de visitas se usa en la cota inferior a pendiente comparable con $\ell$. Para $d>m_b$ las duraciones de los pedazos de un libre no están controladas. Sirve [44, (6a)] para **toda** duración en las subbandas equilibradas, sumando la tangente común y usando la convexidad de $(\sqrt x-1)^2$. En la minoración se imponen duraciones proporcionales. El error por columna en unidades $\sqrt\ell$ es a lo sumo un polilogaritmo por $m_b^{-2/3}=O(\ell^{-1/30})$, absorbido por $\ell^{-1/200}$. Se obtienen las cotas simultáneas [61, (3)–(4)] con $E_d=(\Lambda/d)^{2/3}+\ell^{-1/200}$. Se incluye la realización invertida en columnas y tiempo.
* En la bisección de [61, §3], al cortar tras la última marca de las primeras $i=\lfloor l/2\rfloor$ columnas, el prefijo de duración $r$ es óptimo con punta derecha cerrada. La marca siguiente es estrictamente posterior. Las duraciones parciales no exceden tres veces las nominales. Al comparar [61, (4)] con las dos cotas (3) a pendiente común $\theta_l$, la cancelación de las tangentes da
$$
 \left|\sqrt{r/(i\theta_l)}-1\right|\le
 C_A\big((\Lambda/l)^{1/3}+\ell^{-1/400}\big).
$$
La suma hasta la primera altura $p<2R$, $R=\lceil C_4\Lambda\rceil$, es $O_A(C_4^{-1/3}+\Lambda\ell^{-1/400})$. Se fija $C_4$ suficientemente grande y después el umbral de $\ell$ para que sea menor que $1/10$. El valor absoluto del logaritmo del producto de cocientes de pendientes es entonces menor que $4/10<\log 2$, también en cada paso intermedio. Esto permite continuar la bisección dentro del dominio de pendientes ampliado. Para $d\gg R$ la última marca de las primeras $R\le p<2R$ columnas ocurre entre $c\ell p/2$ y $4C\ell p$ desde el comienzo. En el extremo opuesto la marca pertinente es la **primera** elegida en las últimas $p$ columnas en orden temporal original.
* Para excluir $a\ge R$ omisiones en [61, §4], si $a>M/2$ se compara con el libre en $\lceil M/2\rceil$ columnas usando la tangente del total. El margen es de orden $M\sqrt\ell$ porque $E_M$ se hace pequeño. Si $a\le M/2$, se biseca el sufijo con umbral $a$. Al sustituir su prefijo de $a\le p<2a$ columnas por visitas en $p+a$ con la misma duración $r\asymp\ell p$, la ganancia es al menos
$$
  2\sqrt r\,\frac{a}{\sqrt{p+a}+\sqrt p}-C_A a\sqrt\ell E_a
   \ \ge\ c_1 a\sqrt\ell .
$$
Si el prefijo es todo el sufijo se usa el intervalo entero. La minoración con puntas abiertas permite conservar la cola.
* Para recuperar las visitas en [61, §5], en ambos extremos se reservan intervalos de longitud $C_5\Lambda$, con $C_5$ fijado después de $C_4$. La suma de hasta $3R$ exponenciales tiene probabilidad de exceder $C_5\Lambda-2$ a lo sumo $2^{3R}e^{-(C_5\Lambda-2)/2}$. La cota del libre de [56, §2, (3)](56_forma_de_visitas.md) en las bandas de hasta $3R$ columnas y duración $O(\Lambda)$ cuesta $O_A(\Lambda)$ tras la unión sobre orígenes enteros y bandas. Si el sufijo tiene $d\ge2R$ columnas, ambas marcas de corte anteriores quedan en el tramo conservado por su orden y las cotas inferiores de duración. Si $d<2R$ hay menos de $3R$ columnas totales. Así la pérdida al borrar se paga por dos libres cortos, y se reponen las visitas faltantes estrictamente antes y después del tramo conservado.

En consecuencia sobre $\mathcal G_A$ hay viabilidad simultánea y $0\le F_0-V_0\le C_A\Lambda$. El déficit de una omisión grande en la caja cerrada supera esa pérdida, luego también todo óptimo del plano en la caja semiabierta omite a lo sumo $O_A(\Lambda)$ columnas. Los sufijos de esos óptimos y de la semilla tienen pendientes en $[c\ell,2C\ell]$ para $\ell$ grande. Todos los cortes anteriores se permiten **después** de observar los relojes.

## 2. Cuenta exacta por RSK y persistencia de la igualdad

La palabra cronológica de $n$ columnas en tiempo $t$ tiene masa $e^{-nt}t^m/m!$ por palabra de longitud $m$. Se cancela $n^m$ al condicionar en la cuenta total y luego prescribir los símbolos. Invertir el orden de lectura y reemplazar cada símbolo $a$ por $n+1-a$ conserva la longitud creciente débil y transforma las últimas columnas en las primeras letras del alfabeto. Se necesitan ambas inversiones.

Rehice [69, §2, (4)]. La inserción por filas desplaza la primera entrada estrictamente mayor, con inversa por la última estrictamente menor. La primera fila mantiene los mínimos símbolos finales para cada longitud alcanzable de una subsecuencia débilmente creciente. Restringir a símbolos $\le r$ conmuta con la inserción porque un símbolo expulsado mayor que $r$ sólo desplaza entradas mayores. Las formas de las restricciones determinan exactamente el tableau de inserción, pues las casillas nuevas en el nivel $r$ reciben la letra $r$ y forman una banda horizontal por entrelazamiento.

Para la forma final $\lambda$, escribo $z_i=\lambda_i+n-i$, $m=|\lambda|$. El tableau estándar de registro es un camino de la escalera $(n-1,\ldots,0)$ a $z$ por incrementos unitarios que conserva el orden estricto. En la suma alternada sobre las permutaciones de la escalera, al primer encuentro hay un único par igualado. Intercambiar sus historias hasta ese punto cancela dos signos, y sin encuentros sólo sobrevive el orden inicial. El número de registros es
$$
 m!\det[(z_i-n+j)!^{-1}]
   =m!\,\frac{\Delta(z)}{\prod_i z_i!},
 \qquad \Delta(z)=\prod_{i<j}(z_i-z_j).
$$
La igualdad usa los factoriales descendentes mónicos de grados $n-1,\ldots,0$ tras extraer $1/z_i!$, con las entradas imposibles nulas. Por tanto cada patrón entrelazado tiene masa $e^{-nt}t^{|\lambda|}\Delta(z)/\prod_i z_i!$, sin factor $n!$.

En [70, §2] la igualdad con la última columna equivale a $\lambda^{(n)}_1=\lambda^{(1)}_1$ y fuerza todas las primeras partes intermedias. Para $n=2$ queda un patrón. Para $n=3$ la única elección es $\lambda^{(2)}_2\in[\lambda_3,\lambda_2]\cap\mathbb Z$, con $\lambda_2-\lambda_3+1=z_2-z_3$ valores. Toda lista estrictamente decreciente no negativa queda permitida. Si $Y_i$ son Poisson independientes de media $t$,
$$
 \Pr(E_h(t))=t^{-\binom n2}\,
 \mathbb E\!\left[{\bf1}_{Y_1>\cdots>Y_n}\Delta(Y)P_n(Y)\right],
 \qquad P_2=1,\quad P_3=Y_2-Y_3 .
$$
El exponente resta la escalera de $\sum_i z_i$. Los grados en diferencias son $1$ y $4$, de modo que la fluctuación gaussiana da $t^{-1/2}$ y $t^{-1}$ tras esa resta. Para la cota superior alcanzan los momentos centrados segundo y cuarto. Para la inferior bastan intervalos separados de los conteos normalizados y la palabra vacía en tiempos acotados. Esto verifica [70, (4)].

Como control independiente de la normalización, de la misma identidad se sigue
$$
 \lim_{t\to\infty}\sqrt t\,\Pr(E_1(t))=\pi^{-1/2},
 \qquad
 \lim_{t\to\infty}t\,\Pr(E_2(t))=\frac{3\sqrt3}{4\pi}.
$$
Hay integrabilidad uniforme por la cota de los momentos exponenciales de $\pm(Y_i-t)/\sqrt t$ para $t\ge1$. El primer límite es la esperanza de la parte positiva de una normal de varianza dos. Para el segundo las diferencias normales consecutivas $x,y$ tienen varianzas dos y covarianza $-1$. La integral es
$$
 \frac1{2\pi\sqrt3}\int_{x,y>0}
 xy^2(x+y)e^{-(x^2+xy+y^2)/3}\,dx\,dy .
$$
Con $(x+y/2,\sqrt3 y/2)=(r\cos\theta,r\sin\theta)$ se obtiene el factor $4/(9\pi)$, la integral radial $\int_0^\infty r^5e^{-r^2/3}\,dr=27$ y la angular $\int_0^{\pi/3}(\cos 2\theta-\cos4\theta)\,d\theta/6=\sqrt3/16$. Son constantes de los sucesos $E_h$ exclusivamente. También contrasté por enumeración todas las palabras hasta longitud 13 en dos símbolos y 10 en tres. En cada longitud, contar directamente por subsecuencias y sumar $m!\Delta(z)P_n(z)/\prod_i z_i!$ dio lo mismo. Para reproducir el primer conteo se parte de $f_a=0$, se procesa cada símbolo $a$ con $f_a\leftarrow1+\max_{j\le a}f_j$ y al final se compara $\max_a f_a$ con el número de símbolos $n$. En el segundo se recorren los $z$ estrictamente decrecientes de suma $m+\binom n2$ y última coordenada no negativa. Esta comprobación finita es auxiliar.

La igualdad al final implica la igualdad para cada prefijo en la realización. Una ventaja estricta de alguna cadena libre en el prefijo persistiría al anexarle todas las marcas restantes de la última columna. La regla vale en cada corte tomando lados complementarios, incluso en una marca seleccionada observando el futuro. Ésta es la razón que permite truncar el ensayo en otros inicios y también cortar en una marca de un óptimo.

## 3. Verificación del lado superior de [69]

**Separación de dos libres.** En [69, (3)] el parámetro $h$ puede ser cualquier entero fijo positivo, incluso el $H$ grande de §3 de esa nota. Para $h<n\le C_0\Lambda$, $t\asymp\ell$, Chernoff en tiempos enteros y encierro monótono acotan la oscilación de cada conteo menos su tiempo por $C\sqrt t\,\Lambda$ salvo fallo menor que cualquier potencia. Se suman $n$ intervalos de una trayectoria y la escalera, obteniendo $z_1\le t+\sqrt t\,\Lambda^3$. Para $J=\lfloor\sqrt t\,\Lambda^{-4}\rfloor$ se aumentan las primeras longitudes en los últimos $h$ niveles por $0\le e_1\le\cdots\le e_h\le J$. El entrelazamiento subsiste y el cociente de masas es al menos
$$
 \prod_{k=1}^{e_h}\frac{t}{z_1+k}
 \ \ge\ \exp\{-CJ(\Lambda^3/\sqrt t+J/t)\}\ge c .
$$
La masa es la poissonizada, así que se permite el cambio de longitud de la palabra. El nivel $n-h$ queda fijo y cada longitud original modificada estaba en un intervalo de anchura $B$ desde su primera parte. La multiplicidad inversa es a lo sumo $(1+\lfloor B\rfloor)^h$ contando también las elecciones. Hay al menos $J^h/h!$ aumentos por patrón. Esto da la cota $C\Lambda^p\ell^{-h/2}$ para $B$ polilogarítmico.

**Los dos cortes.** Fijado $A$, se toma $H>2A+6$ entero, luego el margen de [61] y $J_0=\lceil C_3\Lambda\rceil$ que cubre las omisiones y las primeras $2R$ columnas del sufijo. Para $b\in\mathbb Z$, $u\in[b,b+1)$, $t_0=b+L$, $t_1=t_0+\ell$, $L=\lceil C_1\Lambda\rceil$, el corte inferior de [61, (5)] supera $t_1-u$ para cualquier $C_1$ fijo y $\ell$ grande. Así $C_1$ puede escogerse después de $C_3$ para visitar las primeras $J_0$ columnas en $(b+1,t_0)$, y el libre hasta $t_0$ cuesta $O_A(\Lambda)$ por [56, (3)]. Para $n\le J_0$ entre $t_0,t_1$ se puede comprimir la partición de tiempo como en [44, (4a)] reservando $C_A\Lambda$ por columna. Hay espacio porque $nC_A\Lambda<\ell$, y la pérdida por $n$ columnas es $O_A(n^2\Lambda)=O_A(\Lambda^3)$.

Un plano testigo de $D_h\ge q$ debe tomar una marca antes de $t_0$. De lo contrario podrían anteponerse visitas hasta su primera columna marcada. Para $h=1$ en esta mayoración se usa $F_0-V_0$. Si $r,a,n$ son la primera columna marcada y las últimas antes de los dos cortes, respectivamente, se cumple $h+1\le r\le a\le n\le J_0$. El tramo intermedio usa sólo columnas entre $a$ y $n$. Visitar $1,\ldots,n$ en ese tramo y continuar la misma cola es admisible para el competidor inferior, por lo que
$$
 L_n-L'_{n-l}\le C_A\Lambda^3\qquad(1\le l<a).
$$
La unión en $n$ con $l=H$ absorbe $a>H$ en $O_A(\ell^{-A})$. Con $l=h$ da el factor $\ell^{-h/2}$ salvo polilogaritmos y depende únicamente del segundo intervalo. Los índices de salida $j,v$ no intervienen en la unión.

**Costo hasta el encuentro.** Si $a\le H$, la cadena de primeras llegadas de [69, §4] parte de $0$ ficticia para visitas o de $1$ para la semilla. El plano se estaciona inicialmente en $r$. Por los saltos unitarios y la posibilidad de llegar hasta $H$ antes de $t_0$, ambas cadenas deben encontrarse a más tardar en ese corte. La competidora puede quedarse con la cola estrictamente posterior al encuentro. La marca del encuentro se cuenta a lo sumo una vez en cada cadena. La ventaja del plano hasta allí debe ser al menos $q$.

Fijando un registro de celdas de saltos, columna $r$ y celda del encuentro, se pagan a lo sumo $2H+2$ celdas excepcionales por la cuenta completa en $H$ columnas. Se incluye la primera celda para cubrir el posible inicio adaptativo. En una celda ordinaria anterior al encuentro, con posiciones $s<f$ de la competidora y el plano, la ausencia de salto obliga a $N_{s+1}=0$ y la diferencia es a lo sumo $N_f-N_s$. Para $s>0$, $f>s+1$ el momento exponencial con esa restricción es
$$
 \mathbb E[\rho_h^{N_f-N_s}{\bf1}_{N_{s+1}=0}]
   =e^{\rho_h+\rho_h^{-1}-3}\le1.
$$
Para $s=0$ y $f>1$ da $e^{\rho_1-2}=1$, y si $f=s+1$ la cuenta positiva se anula. El costo excepcional es a lo sumo $e^{(2H+2)H(\rho_h-1)}$. Markov y la unión sobre $O_H(L^{2H+2})$ registros dan $C_H L^{2H+2}\rho_h^{-q}$. Para cada registro se toman las condiciones necesarias en celdas deterministas, sin condicionar en que ocurra ese registro. La unión de esas pruebas antes de $t_0$ es independiente de la unión de pruebas en $n$ desde $t_0$. Se multiplica y sólo entonces se suman los fallos globales. Queda comprobada [69, (1)] incluso para $u$ seleccionado con todos los relojes.

## 4. Ensayos inferiores en una caja

Para cada $A$ fijamos $T_0=C_0\ell\Lambda$ con $C_0$ mayor que la constante que resulta de $4C\ell p$ en §1. En $\mathcal G_A$ los óptimos de visitas y semilla han marcado la columna $h+1$ antes de $u+T_0$, porque el sufijo de la semilla sólo puede omitir la primera. Para $q=O(\Lambda)$, $b_q=O(\Lambda)$ y $b_q+T_0<c\ell M$ para $\ell$ grande. El ensayo completo cabe en la caja.

Con $b=q/2$ para $h=1$ las cuentas iniciales $(0,q)$ tienen masa
$$
 p_q=e^{-q}(q/2)^q/q!\sim (2\pi q)^{-1/2}2^{-q}.
$$
Para $h=2$ pongo $\rho=\rho_2$, $b=q/\sqrt5$, $n=\lfloor b/\rho\rfloor$. Se tiene $b\rho-b/\rho=q$ exactamente, de modo que la parte entera superior es $n+q$. Las cuentas $(n,0,n+q)$ tienen masa
$$
 \begin{split}
 p_q&=e^{-3b}\frac{b^{2n+q}}{n!(n+q)!}\\
    &=\rho^{-q}\Pr\{\operatorname{Pois}(b/\rho)=n\}
                  \Pr\{\operatorname{Pois}(b\rho)=n+q\}\\
    &\sim \frac{\sqrt5}{2\pi q}\rho^{-q}.
 \end{split}
$$
Usé $\rho-\rho^{-1}=\sqrt5$. La segunda línea incluye el costo de la columna vacía por $\rho+\rho^{-1}=3$. Estos equivalentes son para $q\to\infty$, y los valores acotados, incluso $n=0$, admiten una constante inferior común en [70, (5)].

A partir de $u+b$ se exige $E_h(T_0)$ en esas mismas columnas, de forma independiente de las cuentas iniciales. Para $h=1$, en la primera etapa las visitas no pueden recoger nada. Desde el fin de esa etapa hasta la primera marca elegida del óptimo en $2$, incluida, su peso es a lo sumo la cuenta de $2$ por la propiedad de prefijos. La semilla puede recoger todas las de $2$ desde $u$, ganando al menos $q$, y seguir por la misma cola. Para $h=2$ la semilla no llega a $3$ en la primera etapa por la ausencia de marcas de $2$, y recoge a lo sumo $n$ marcas. Hasta la primera marca elegida en $3$ en la segunda etapa su aporte adicional está acotado por la cuenta de $3$ de ese tramo. El plano puede empezar en $3$, ganar al menos $(n+q)-n=q$ y conservar la cola. Esas primeras marcas están dentro del ensayo en $\mathcal G_A$.

En un comienzo determinista,
$$
 \Pr\{D_h\ge q\}\ge p_q\Pr(E_h(T_0))-\Pr(\mathcal G_A^c).
$$
Para $1\le q\le B\Lambda$ basta $A>h/2+B\log\rho_h+2$ fijado antes de $C_0$. La contribución positiva es al menos $c\Lambda^{-1-h/2}\ell^{-h/2}\rho_h^{-q}$ y absorbe la excepción. La misma elección permite absorber la excepción de [69, (1)] por arriba. Con $q=1$ la diferencia entera de los extremos tiene probabilidad $\ell^{-1+o(1)}$ de ser positiva. Su igualdad fuerza la de todos los perfiles por monotonía. Para crudos se añade el fallo de viabilidad. Esta estimación es uniforme en los datos deterministas, sin una afirmación de coincidencia simultánea en los reinicios.

## 5. Superposición dentro de un bloque

Escribo $Q_h=\log_{\rho_h}(K^{5/3}\ell^{1-h/2})$, $q=\lfloor Q_h-B_0\log\Lambda\rfloor$ y $l=2(b_q+1)$. Bajo $\ell^\delta\le K\le\ell^\nu$, tanto $q$ como $l$ son comparables con $\Lambda$ para toda elección fija de $B_0$ y $\ell$ suficientemente grande. Para un bloque que empieza en $U_0$ tomo $u_i=U_0+(i-1)l$, $1\le i\le m=\lfloor T_0/l\rfloor\asymp\ell$. Cada ensayo termina antes de $U_0+2T_0$.

El evento $A_i$ exige sólo las cuentas iniciales y $E_h(T_0)$ en el intervalo siguiente. Para $i<j$ lo debilito suprimiendo de la igualdad el tramo desde $u_j$ en adelante. El evento obtenido es necesario por §2, tiene duración de igualdad $d_{ij}=(j-i)l-b_q\ge(j-i)l/2$ y es independiente de $A_j$. Se usan intervalos semiabiertos disjuntos con extremos deterministas. Así
$$
 \Pr(A_i\cap A_j)\le C p_q ((j-i)l)^{-h/2}\Pr(A_j).
$$
Con $N=\sum_i{\bf1}_{A_i}$, $\mu=\mathbb E[N]\asymp m p_q T_0^{-h/2}$, para **cada $j$** vale
$$
 \sum_{i<j} C p_q ((j-i)l)^{-h/2}
 \le
 \begin{cases}
 C' p_q\sqrt{m/l}\le C''\mu & (h=1),\\
 C' p_q\log(2+m)/l\le C'' & (h=2).
 \end{cases}
$$
Usé $ml\asymp T_0$, $\log(2+m)=O(\Lambda)$ y $l\asymp\Lambda$. Al multiplicar por $\Pr(A_j)$ y sumar ahora sobre $j$, resulta $\mathbb E[N^2]\le C\mu(1+\mu)$. Cauchy–Schwarz da
$$
 \Pr(N>0)\ge c\min(1,\mu)
 \ge c'\min\left(1,\frac{T_0^{1-h/2}\rho_h^{-q}}{l(1+q)}\right).
$$
Esto prueba [70, (6)]. Incorporar $\mathcal G_A$ dentro de $A_i$ destruiría la independencia usada al truncar. La prueba conserva esa intersección para después de la elección del reinicio.

## 6. Geometría de los reinicios y pérdidas de logaritmos

En [59, (1)] con las escalas de [58, §1](58_campo_de_visitas.md), $T=K\ell$ y $\tau\sim2\ell K^{2/3}$. En cualquier compacto fijo de $U$, $M=K(t-s)+O(1)\asymp K$ y $v-u=T(t-s)+O_{\mathcal C}(\tau)\asymp\ell M$. Se pueden ampliar los exponentes de [69, (1)] a $\delta/2,\nu+1$ y el intervalo de pendientes. Para $i=\lfloor Ks\rfloor$,
$$
 u=i\ell+\ell\{Ks\}+\tau x .
$$
Hay $O_{\mathcal C}(K)$ posibilidades de $i$ y $O_{\mathcal C}(\ell K^{2/3})$ valores de $b=\lfloor u\rfloor$ por cada una. Con grado local de excepción superior a $A+2+5\nu/3$, la unión da [69, (2)]. El mismo techo sirve para $S_0-V_0$. El supremo de los costos enteros con piso tiene testigo porque en la ventana hay finitas marcas. Es medible en la compleción por proyección del evento boreliano en relojes y argumentos del compacto, como en [58, §5]. La reducción al par de perfiles extremos evita proyectar sobre elecciones arbitrarias de perfiles.

Para la minoración se usa únicamente $\mathcal C_0$. Tomo $i=0,3,6,\ldots\le\lfloor K\rfloor$, $s=i/K$, $t=s+1$, $y=x\in[0,1]$. Entonces $\lfloor Kt\rfloor=i+\lfloor K\rfloor$ incluso con $K$ no entero, $M=\lfloor K\rfloor+1$, $u=i\ell+\tau x$ y $v=u+T$. Se tiene $\ell/2\le T/M\le\ell$. Para cada $i$ caben $\lfloor\tau/(3T_0)\rfloor\ge c K^{2/3}/\Lambda$ bloques completos en la ventana de inicios, pues $K^{2/3}/\Lambda\to\infty$. Cada inicio de la lista corresponde a $x=(u-i\ell)/\tau$ permitido. Por el paso tres, los grupos de $h+1\le3$ columnas iniciales son disjuntos para índices distintos. Dentro de cada grupo los bloques usan tiempos disjuntos. Hay por lo tanto al menos $cK^{5/3}/\Lambda$ sucesos independientes de éxito en un bloque, aunque las **cajas completas de OSBD** puedan solaparse.

La parte entera de $q$ da
$$
 \rho_h^{-q}\ge K^{-5/3}\ell^{-(1-h/2)}\Lambda^{B_0\log\rho_h}.
$$
El segundo argumento del mínimo de §5 es al menos $cK^{-5/3}\Lambda^{B_0\log\rho_h+1-h/2-2}$, cantidad que tiende a cero por $\delta>0$. Este mismo límite inferior, ajustando la constante, vale para la probabilidad de éxito de un bloque. La probabilidad de que todos fallen es entonces a lo sumo
$$
 \exp\{-c\Lambda^{B_0\log\rho_h-2-h/2}\}.
$$
Por ejemplo $B_0=6$ permite que ambas potencias de $\Lambda$ superen uno. Para cualquier $A$ prefijado, $C_0=C_0(A)$ es fijo al aumentar $\ell$. La última probabilidad es $o(\ell^{-A})$. Se suma **una vez** $\Pr(\mathcal G_A^c)$ para convertir algún ensayo exitoso en un testigo de ventaja. Esto da [70, (7)] con la unidad de margen por el redondeo y sin condicionar el ambiente restante en el ensayo seleccionado.

## 7. Momentos y alcance

Sea $Y=\sup_{\mathcal C}D_h$ con $\mathcal C\supset\mathcal C_0$. De $Y\ge0$, $Q_h=O(\Lambda)$ y [70, (7)] resulta
$$
 \mathbb E[(Q_h-Y)_+^p]\le
 (B_0\log\Lambda+1)^p+C_A\Lambda^p\ell^{-A}.
$$
Para el otro signo, en $\mathcal G_A$ se tiene $Y\le C_A\Lambda$. Uso la cota incondicional de [69, (2)] al umbral $Q_h+x$, que cancela exactamente el factor $K^{5/3}\ell^{1-h/2}$. Para $x_0=C'\log(2+\Lambda)$,
$$
 \mathbb E[(Y-Q_h)_+^p{\bf1}_{\mathcal G_A}]
 \le x_0^p+C_A\Lambda^{p_A}
     \int_{x_0}^\infty p x^{p-1}\rho_h^{-x}\,dx
       +C_{A,p}\Lambda^p\ell^{-A}.
$$
Se separó el término de excepción antes de extender la integral al infinito. Con $C'>2(p_A+1)/\log\rho_h$ el término integral es acotado, usando la mitad del decaimiento exponencial para absorber el polinomio.

El total de marcas de una ventana determinista que cubra el compacto tiene media $O_{\mathcal C}(\ell K^2)$ por sus $O(K)$ columnas y longitud temporal $O_{\mathcal C}(\ell K)$. Con piso domina a $Y$ y su norma de orden $2p$ es $O_{p,\mathcal C}(1+\ell K^2)$. Cauchy–Schwarz da
$$
 \|Y{\bf1}_{\mathcal G_A^c}\|_p
   \le C_{A,p,\mathcal C}(1+\ell K^2)\ell^{-A/(2p)}=o(1)
$$
si $A>2p(1+2\nu)$. El orden de elección es $p,\nu$, luego $A$, después los parámetros de los eventos y de la cola, y finalmente el umbral de $\ell$. Esto completa [70, (2)].

Para $K=T^{a+o(1)}$, $0<a<1$ fijo, $\log K/\log\ell\to a/(1-a)$, con lo cual se pueden fijar $\delta,\nu$ y $\log(2+\Lambda)=o(\log K)$. El error de [70, (3)] tras dividir por $\log K$ tiende a cero en cada $L^p$ fijo. La diferencia entre perfiles con piso alcanza su supremo en los dos extremos por monotonía. En crudo, ya la ausencia de marcas de la última columna de una caja fija tiene probabilidad positiva y hace inviable la semilla cuando $M\ge2$. La versión con error infinito en inviabilidad sólo autoriza la conclusión en probabilidad. La minoración del máximo utiliza la familia de inicios de $\mathcal C_0$. Una caja fija por sí sola tendría probabilidad de exceso positivo tendiendo a cero, lo que impide extender la constante inferior a todo compacto.
