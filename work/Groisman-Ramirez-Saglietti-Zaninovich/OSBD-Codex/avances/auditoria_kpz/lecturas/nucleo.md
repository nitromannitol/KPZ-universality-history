# Segunda lectura de la ecuación de Stein y los máximos

**Dictamen independiente del 14 de diciembre de 2026.** Verifico N088 §§1–4 en las versiones indicadas al pie. Se recuperan V116 §§6–8 y V248 §§1–3 con la adaptación de V154 §§3–4 sin (CU), sin (IB) y sin presuponer una ley única de perfil. Concedo los lemas anteriores, las fórmulas de N086, (Triángulo) y el álgebra de (Ciclo-finito) de N087. No revisé de nuevo las demostraciones de esos insumos. No encontré una implicación rota en el tramo asignado. Preciso abajo la justificación del test de calor variable y los límites del argumento.

Fijo $r_n\to r$ en un compacto interior, $j=v(r)\ge1$, $0<c=v'(r)<1$. La ley inicial es la de equilibrio ordinaria en tiempo determinista. Se trabaja con el signo de las alturas,
$$
 B_n(k/n)=(h_k-h_0+r_n k)/\sqrt n.
$$
En una subsucesión cualquiera con $B_n\Rightarrow X$ en $C_{\rm loc}(\mathbb R)$ escribo $P$ para la ley de $X$. La extracción adicional para los pesos preserva $P$. Las cotas de los insumos son locales uniformes en la pendiente. Los límites débiles en lo que sigue son por subsucesiones, sin una tasa común.

## 1. Qué identifica la extracción

Sea $\Lambda_n(dx\,dy\,df)=dx\,dy\,\mathbb E[\mathcal I_{ab}\delta_{B_n}(df)]$, con $a=\lfloor nx\rfloor$, $b=\lfloor ny\rfloor$, y valor cero para $a=b$. En un cuadrado $S$ la marginal espacial está dominada por $C\,dx\,dy$. Para un compacto $K_0$ de perfiles, (Perfil-directo) de N059 aplicado a la distancia truncada da
$$
 \Lambda_n\{(x,y)\in S,\ {\rm dist}(f,K_0)>\epsilon\}
 \le C |S|\left(l^3\Pr(B_n\notin K_0)
       +\frac{l^4}{\epsilon\sqrt n}+e^{-dl}\right).
$$
El orden $l,K_0,n$ cubre la cola de la sucesión para cada $\epsilon>0$. Para los índices iniciales se amplía $K_0$ por ajuste de un número finito de medidas. Al intersectar entornos cerrados de radios decrecientes a cero con errores sumables se obtiene un compacto porque la métrica de N059 es completa y la intersección tiene redes finitas a cada radio. Un único entorno cerrado podría carecer de compacidad. La misma extracción diagonal vale para las tres medidas, por $\mathcal D\le\mathcal I$ y $\mathcal U\le2\mathcal I$. La dominación espacial en el límite garantiza consistencia al restringir a cuadrados menores.

Para la desintegración sin normalizar, se multiplica la probabilidad condicional dada la posición por la densidad de la marginal espacial, poniendo cero donde ésta se anula. Al probar primero con funciones positivas continuas de posición se obtiene, para cada entero $l\ge2$ y cada $F$ Lipschitz a valores en $[0,1]$,
$$
 \nu_{xy}(F)\le Cl^3 P(F)+Ce^{-dl}
$$
casi en toda pareja. Se usa una familia numerable de funciones $\min(1,m\,{\rm dist}(f,O^c))$ para las uniones finitas de abiertos básicos $O$, incluyendo la constante uno. Monotonía y regularidad exterior extienden la desigualdad a todos los borelianos simultáneamente fuera de un solo nulo. En particular $\nu_{xy}\ll P$ al enviar $l$ a infinito. Fubini y Radon–Nikodym dan una densidad conjunta $K$ respecto de $dx\,dy\,P$, simetrizable, cuyas secciones representan las fibras por unicidad en una clase numerable. Ya es lícito poner $E=\{f:K(x,y,f)>2Cl^3\}$, obteniendo
$$
 P(E)\le C'l^{-3}e^{-dl}.
$$
Sumar por bandas consecutivas da la integrabilidad de $\exp(d'K^{1/3})$ esencialmente uniforme si $d'(2C)^{1/3}<d$. Con la versión más débil de V116 §5, el mismo cálculo da $C_q l^{-90000-q}$ al nivel $2Cl^{90000}$. Elegir $q$ entero arbitrariamente alto basta para cualquier momento finito.

La dominación espacial sola sería insuficiente. Por ejemplo, para dos perfiles distintos $f_0,f_1$ con probabilidades $1-1/n,1/n$, el peso $n\mathbf1_{\{f_1\}}$ tiene masa uno y selecciona en el límite $\delta_{f_1}$, singular respecto de $\delta_{f_0}$. La estimación anterior excluye esa concentración.

(Unidad) contra un test cilíndrico Lipschitz acotado de $m$ evaluaciones interpoladas cuesta a lo sumo $2C m\,{\rm Lip}(F)/\sqrt n$ por pareja distinta, contando también el ancla. Las evaluaciones racionales determinan la ley. La banda $a=b$ sólo mide $O_S(1/n)$, así que las densidades de $\mathcal U,\mathcal D$ son $j,K-j/2$. En el producto de tres posiciones y un perfil, cada medida de pareja se tensoriza con Lebesgue en la posición sobrante. En un cubo fijo, las coincidencias de dos índices cuestan $O(1/n)$ para cada término por la dominación espacial. Pasando la desigualdad de $\mathcal D$ integrada contra tests continuos positivos acotados resulta
$$
 K\ge j/2,\qquad K(x,y)+K(y,z)-K(x,z)\ge j/2\quad(x<y<z)
$$
casi por doquier en los productos respectivos. El medio salto proviene de sustituir $\mathcal U$ contra tests. No requiere una desigualdad triangular para $\mathcal U$.

## 2. Coordenadas prescritas y derivadas

Sea $A(s,t)={\rm sgn}(t-s)K(s,t)$. Para $0<\delta<1$ fijo, $\ell=\lfloor n\delta\rfloor$ y $a_i=\lfloor nx_i\rfloor$, los bloques de N086 corresponden a los intervalos
$$
 [(a_i+1)/n,(a_i+\ell+1)/n).
$$
El factor de conversión de la integral de $\Lambda_n$ a la media es $n^2/\ell^2$. Los bordes se mueven $O(1/n)$, y fuera de las celdas diagonales el signo de $b-a$ coincide con el de $t-s$. Para tests acotados el costo de todas esas bandas se anula a $\delta$ fijo. La aproximación de las medias por integrales es uniforme en compactos de perfiles. Fuera de ellos basta el ajuste ponderado del §1. En la izquierda, $-\sqrt n\,Y(A_i)/\ell$ es el incremento normalizado entre los extremos, con segunda norma $O(\delta^{-1/2})$ para $n$ grande por (Difusivo). Para $\phi\in C_b^2$ invariante por constantes se obtiene (Campo-suave),
$$
 c\,\mathbb E[Q'_\delta(x_i)\phi(Q_\delta)]
 =\sum_k\mathbb E[A_\delta(x_i,x_k)\partial_k\phi(Q_\delta)],
$$
con $Q_\delta(x)=\delta^{-1}\int_x^{x+\delta}X$ y $A_\delta$ el promedio rectangular de $A$, incluso para centros repetidos. La misma extracción funciona para toda lista fija porque la convergencia de medidas ya obtenida sirve para cada rectángulo de frontera nula.

A $\delta$ fijo, $A_\delta(x,x)=0$ por antisimetría. Tomar $\phi=\partial_i G$ con $G$ invariante por traslación común y derivadas de órdenes uno a tres acotadas permite derivar $\mathbb E G(Q_\delta)$ en $x_i$. En un compacto $\sup |Q_\delta'|\le{\rm osc}(X)/\delta$ en el compacto ampliado. Para $\delta\downarrow0$, $A_\delta\to A$ en $L^p_{\rm loc}(ds\,dt\,P)$ para cada $1\le p<\infty$ por continuidad de las traslaciones, extendiendo desde un compacto mayor. Al integrar en las posiciones restantes sólo se multiplica la cota por un volumen finito. Los factores $\partial_{ik}G$ están acotados y convergen puntualmente. Se obtiene en distribuciones
$$
 c\,\partial_{x_i}\mathbb E G(X(x_1),\ldots,X(x_m))
  =\sum_{k\ne i}\mathbb E[A(x_i,x_k)\partial_{ik}G(X(x_1),\ldots,X(x_m))].
$$
La convolución compacta en alturas preserva la invariancia y extiende a $C^2$ con derivadas primera y segunda acotadas, incluido crecimiento lineal. La cota esencial del lado derecho da un representante localmente Lipschitz, igual a la esperanza por continuidad. Para tests generales de (Campo) el límite distributivo es el del producto regularizado. Un cambio de $K$ en $\{s=0\}\cup\{t=0\}$ conserva todas las medidas y todos los promedios, pero puede destruir una fórmula evaluada en $(0,t)$. Los puntos prescritos sólo se invocan para la versión promediada.

## 3. Orden convexo y extremos del intervalo de calor

La estacionariedad espacial discreta da invariancia de $B_n$ bajo traslación de malla con reanclaje. Por ajuste y continuidad subsiste para toda traslación real de $X$. Los incrementos son centrados por integrabilidad uniforme. Con $G(z)=\varphi(z_2-z_1)$ se elige $i=2$ y se ensaya en $(x_1,x_2)$ contra $\rho(x_1)\psi(x_2-x_1)$, $\rho,\psi$ suaves no negativas de soporte compacto, $\int\rho=1$, $\psi$ soportada en $(0,\infty)$. Los dos signos negativos en $A(x_2,x_1)$ y $\partial_{21}G=-\varphi''$ se compensan. Para $\varphi$ convexa con las cotas anteriores y $a=j/(2c)$ se sigue
$$
 \partial_t\mathbb E\varphi(X(t))\ge a\,\mathbb E\varphi''(X(t)).
$$

Para evitar cualquier combinación de pruebas convexas con coeficientes negativos, uso la alternativa por particiones de N088. Fijo $T>0$ y $f_s(x)=\mathbb E\varphi(x+\sqrt{2a(T-s)}\,Z)$ con $Z$ normal estándar independiente. Entonces $\partial_s f_s=-a f_s''$ en el interior y $D(s,t)=\mathbb E f_s''(X(t))$ es continua en $[0,T]^2$ por acotación y continuidad. Para $0\le u<v\le T$, congelar en $u$ y después variar el test en el extremo $v$ da
$$
 \mathbb E f_v(X(v))-\mathbb E f_u(X(u))
 \ge a\int_u^v\{D(u,t)-D(t,v)\}\,dt .
$$
La desigualdad distributiva integrada vale en todos los extremos por continuidad, y la integral de la derivada del calor llega hasta $T$ por acotación de $f_s''$. Sumando, el error absoluto es a lo sumo $aT$ por el módulo de continuidad de $D$ a la escala de la partición. Como $X(0)=0$,
$$
 X(T)\ \ge_{\rm cx}\ \sqrt{jT/c}\,Z .
$$
En efecto se suavizan las partes positivas y se aproximan las convexas por máximos crecientes de rectas soporte, restando una recta fija. Las medias coinciden. Vale también para $X(-T)$ porque tiene ley $-X(T)$. Para $T>0$ ambas colas tienen soporte no acotado. La comparación por sí sola permite momentos exponenciales infinitos. Si se quiere finitud, (Bernstein) y Fatou dan el mayorante gaussiano al pasar al límite.

El mismo orden para una marginal se comprueba por (Viaje) y (Poisson-cx) con $m=s=0$, tiempo $\lfloor nT\rfloor/v'(r_n)$, centrado y escala $\sqrt n$. El error en primera norma es $o(1)$ y la Poisson centrada converge con segundos momentos acotados. Se cambia el signo para la altura a la derecha. Esta comprobación sólo cubre la comparación marginal utilizada en V160 §1.

## 4. Las tres muestras y el máximo

Fijo $N,\alpha,\beta>0$, $d_0>1$. Tras la extracción en $n$ y con $\delta$ fijo, las cuadraturas de N087 dan exactamente el ciclo de V248 al refinar la malla. Por continuidad de las integrales de $A$ sobre rectángulos móviles, $A_\delta$ es continua para casi todo perfil y su supremo se domina por $\delta^{-2}\int |A|$ sobre el cuadrado ampliado. Los pesos de cuadratura son probabilidades, por lo que esta cota y $\sup |Q'_\delta|$ bastan para dominar ambos lados. Es irrelevante que $N$ no sea múltiplo del paso. El término de derivada se convierte en $F'(x)=\int w_x(s)Q_\delta'(s)\,ds$.

Condicionalmente al perfil sean los tres centros independientes de densidad $p$ de V248. Escribo $P_2$ para la probabilidad promediada de distancia $<d_0$ de los primeros dos y $P_3$ para la de tres distancias $\ge d_0$. De $p'=\beta pF'$ y $V'=p*g'$ con $g'=\mathbf1_{(-d_0,d_0)}/d_0$ casi por doquier,
$$
 c\,\mathbb E\int_0^N pVF'
 =\frac c\beta\mathbb E[p(N)V(N)-p(0)V(0)]-\frac c{\beta d_0}P_2
 \ \ge\ -\frac c{\beta d_0}P_2 .
$$
El borde tiene ese signo incluso para $N<d_0$. Al retirar $\delta$ se pasa en el minorante y en el ciclo, sin tomar el límite de $Q'_\delta$ aislado.

En $[0,N+2]$, $H=[X]_{1/3}$ tiene toda norma finita al sumar los máximos diádicos a orden $p>6$ tan alto como haga falta, con costo $C_{p,N}2^{k(1/3+1/p-1/2)}$. Los promedios trasladados y $F$ conservan la cota $H$. En un intervalo de longitud $D>0$, integrar a distancia $\min(D,(1+aH)^{-3})$ de un máximo, incluso si es un extremo, acota la densidad proporcional a $e^{af}$ por $C_{a,D}(1+H)^3$. En cada término del ciclo hay tres factores $p$ y dos $w$. Su producto se acota por $C_{N,\alpha,\beta}(1+H)^{15}$, en segunda norma. Cauchy–Schwarz en el producto de posiciones y perfil permite sustituir $A_\delta$ por $A$. Después basta dominación para los pesos. Esto justifica V154 §4. La vía de V248 con (BEu) también funciona, pues el mayorante gaussiano de incrementos límite y la unión en la malla diádica a umbrales $u2^{-k/4}$ dan cola $C_N e^{-d_Nu^2}$ para la oscilación a escala $u\ge1$, ajustando constantes.

Tras $\delta\downarrow0$ los pesos interiores son densidades respecto de Lebesgue, aun dado $X$. Por Fubini la desigualdad para $J_A$ se usa entonces fuera de un nulo sin sesgarla. Escribo $J_A(s,t,u)=A(s,t)+A(t,u)+A(u,s)$ y $G(x,y,z)=g(x-y)+g(y-z)+g(z-x)$. Para $x<y<z$, $G=0$ si $z-x\le d_0$ y $G\le0$ siempre. En el resto, los soportes extremos de las ventanas unitarias son disjuntos y ordenados. Al ordenar las tres muestras interiores, la alternancia de $J_A$ da el determinante de V248 sin factor seis. Quitando factores positivos en filas y columnas quedan indicadores de intervalos. Alguna fila extrema tiene a lo sumo una entrada uno. Si falta esa entrada el determinante es cero. Si está fuera de la esquina diagonal correspondiente hay una columna vacía por orden de los extremos. En la esquina se expande con signo positivo y el menor de tamaño dos es no negativo por la implicación de accesos cruzados a directos.

Es esencial restringir ese argumento. Con centros $0,1/4,1/2$ y columnas $3/8,3/4,9/8$ la matriz de indicadores es
$$
 \begin{pmatrix}1&1&0\\1&1&1\\0&1&1\end{pmatrix}
$$
y tiene determinante $-1$. Esta terna queda anulada por $G$. Para huecos consecutivos $\ge d_0$, el determinante integra uno sobre las muestras ordenadas y $G=-1$. Por simetría del producto, el mayorante del ciclo es $-\beta jP_3/6$. La inclusión de eventos da $P_3\ge1-3P_2$, de donde
$$
 P_2\ge\left(3+\frac{6c}{\beta^2 j d_0}\right)^{-1}.
$$

Por último $\alpha\to\infty$ a $N$ fijo. El módulo uniforme de continuidad en todas las ventanas da $F\to U$ uniformemente, incluyendo máximos en los extremos. Para $\beta=1,d_0=2$, queda $P_2\ge1/6$. Dado el perfil la densidad es $\le1/Z_N$ y la cercanía cuesta a lo sumo $\min(1,4/Z_N)$. Así $\Pr(Z_N\le48)\ge1/12$. En cada celda relevante fuera de las dos franjas de borde se elige $s\in[1,N]$ con $X(s)\ge M-h$. El intervalo $[s-1,s]$ aporta al menos $e^{-h}$ y la multiplicidad es a lo sumo tres, incluso contando celdas cerradas. Las dos franjas tocan a lo sumo seis celdas, que bastan también si $N<1$. Se obtiene la cota explícita $150e^h$ simultánea en $h\ge0$ en ese suceso. El piso de probabilidad vale para cada $N>0$ con constantes absolutas. No se obtiene un evento común a todos los anchos ni una cota de la media de $Z_N$.

## Versiones comprobadas

Fechas de modificación en Santiago (UTC−03) y SHA-256 calculados sobre los archivos. Las claves remiten a las rutas de [VERSIONES.tsv](../VERSIONES.tsv).

| Clave | Fecha y hora | SHA-256 |
| --- | --- | --- |
| N088 | 2026-12-14 21:12:35 | `f49bb0f9b55121351a7d915e45a033c293508a7ce68dd8a09884ed971c037ed1` |
| V116 | 2026-12-13 17:13:15 | `c276975949f18464f802f0ef25b7f60dabb817973ef171552666779e276a03ef` |
| V154 | 2026-12-13 23:05:29 | `e6c88bf2828441a9333095afe8407c50adb503435c9761bcdb6daf315d0506ca` |
| V248 | 2026-12-13 17:14:01 | `36872d33e0aa5e1caf6da2a4be50f10a49a3c83855a47f7c0959069bab17e10b` |
| N086 | 2026-12-14 21:08:21 | `d862fd27913b5f9c2ee6c4e200e4b464d3a3348791b3f7c16da050c59769bbed` |
| N087 | 2026-12-14 21:10:13 | `c5f724c9cb8bdaf29b4ea39b9f6e50ddb2dcaff6e47d8a98e837680a4815dae0` |
| N019 | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N048 | 2026-12-14 19:23:27 | `26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69` |
| N055 | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N059 | 2026-12-14 20:30:07 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N079 | 2026-12-14 20:57:47 | `07c7c1335c95de365106d8ba51db3cef6a6fa14880ee295b2138dd02aa5ea60b` |
| V160 | 2026-12-13 23:06:55 | `7852e109a0713973ef3368d3710199cd2c4ec17db7795a31a776f1bb36cf2413` |
