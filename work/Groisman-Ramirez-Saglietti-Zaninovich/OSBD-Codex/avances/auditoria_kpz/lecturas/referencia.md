# Lectura independiente de la referencia y de la caracterización

14 de diciembre de 2026, Santiago de Chile. Segunda lectura interna de Codex, sin consultar dictámenes ni reconstrucciones anteriores. Verifiqué los enunciados externos y su aplicabilidad. Los resultados publicados se toman como insumos, sin una auditoría de sus demostraciones internas.

## Dictamen

| Tramo | Dictamen en esta lectura | Alcance |
|---|---|---|
| [Referencia](../../objetivo_2/paisaje/referencia.md), líneas 3–9 | Verificado | Geometría, (Par), (Recorte) y (Est) del paisaje de referencia en las unidades usadas. |
| Referencia, líneas 13–40 | Verificado | (Adj) para cada tiempo determinista positivo, con el desplazamiento vertical de la salida incluido. En §3 doy un paso al límite más corto. |
| Referencia, líneas 44–69 | Verificado | (Copias) y (Tubos) para listas finitas deterministas, error por destino y constantes uniformes. En §5 propongo una prueba adicional que evita la convergencia de geodésicas. |
| [Identificación](../../objetivo_2/paisaje/identificacion.md), líneas 137–139 | Implicación verificada | Supone (Transicion), continuidad, estacionariedad temporal, composición y la independencia conjunta de las losas. El teorema 1.3 de Dauvergne–Zhang alcanza. |

No hallé una objeción invalidante en esos tramos. Esta lectura no acredita la estimación de barreras, la obtención de (Transicion), el ajuste del campo de OSBD ni (CU). La alternativa del §5 es una demostración candidata nueva, pendiente de revisión independiente. El dictamen sobre el argumento original es independiente de ella.

### Versiones locales

Fuentes de `avances/objetivo_2/paisaje/`, modificadas el 13 de diciembre de 2026. Horas locales con UTC−03 y huellas SHA-256.

| Archivo | Hora | SHA-256 |
|---|---|---|
| referencia.md | 19:39:59 | 7ac03f4db94275374229991c7f0622f8cef9f1f98caa95d51de2a929352a324e |
| identificacion.md | 21:14:46 | f3d9238ae5c7adb11bbbb6c574fbed48878ef47993f5ae6e11e91717e2b3e129 |
| [interfaces.md](../../objetivo_2/paisaje/interfaces.md) | 21:08:04 | a061de3661ad33578c871cb2520bf16d143ff3d8ce042e70414cd0dba9313df0 |
| [osbd.md](../../objetivo_2/paisaje/osbd.md) | 19:39:59 | 92861a41734da09948beb118d640d1a336ac294f84bd6d05f0b85a6458c01789 |

## 1. Fuentes externas y normalización

Los números de página corresponden al PDF de la versión arXiv enlazada. Consulté los textos el 14 de diciembre de 2026. Las fechas de las versiones son las del registro arXiv.

- **DOV**, Dauvergne, Ortmann y Virág, [*The directed landscape*, v7, 12 de octubre de 2022](https://arxiv.org/pdf/1812.00309v7), ecuación (1), p. 2, teoremas 1.5, 1.7 y 1.8, pp. 7–8, definición 10.1 y lema 10.2, pp. 53–55, proposición 10.6, p. 58, teorema 10.9, p. 60, y teorema 13.5, p. 73.
- **MQR**, Matetski, Quastel y Remenik, [*The KPZ fixed point*, v3, 11 de octubre de 2020](https://arxiv.org/pdf/1701.00018v3), (2.1) y párrafo siguiente, p. 4, (3.1), p. 13, §3.1, pp. 13–14, teoremas 3.8, p. 19, 3.13, p. 20, y 4.5(ii), (v), p. 23.
- **NQR**, Nica, Quastel y Remenik, [*One-sided reflected Brownian motions and the KPZ fixed point*, v3, 27 de agosto de 2021](https://arxiv.org/pdf/2002.02922v3#page=8), (4.1)–(4.2), p. 8, y corolario 4.2, p. 9. Es una fuente primaria para la representación empleada en ambas notas.
- **DZ**, Dauvergne y Zhang, [*Characterization of the directed landscape from the KPZ fixed point*, v3, 9 de agosto de 2025](https://arxiv.org/pdf/2412.13032v3), (2), p. 2, (6), p. 4, teorema 1.3 y observación 1.4.2, p. 5.

Usaré $R(x,s;y,t)$ para DOV y $R_t f(y)=\sup_x\{f(x)+R(x,0;y,t)\}$. En [DZ, (6)](https://arxiv.org/pdf/2412.13032v3#page=4) ésta es exactamente la acción del punto fijo. Para el paso desde TASEP y para la caracterización basta la ley a un tiempo fijo. Tanto los perfiles continuos sublineales como las combinaciones finitas de cuñas pertenecen al espacio UC de MQR, que exige una mayorante lineal y algún valor finito. Para cada entrada determinista de esa clase se aplica NQR, corolario 4.2. Para entradas aleatorias independientes se integra la ley condicional.

Hay una cuestión de orden de variables en NQR. Allí la hoja lleva la parábola sumada, que se resta una sola vez en (4.2). Si se siguen literalmente los lugares de $x,y$ de (4.2) y de la definición que la precede, se ve el núcleo traspuesto. A tiempo fijo, con $Jf(x)=f(-x)$, el lema 10.2(1),(3) de DOV da $R_t^\top f\overset d=J R_t(Jf)$. Si se lee NQR con esa trasposición, basta aplicarlo a $Jf$ y reflejar la salida, usando MQR 4.5(v). Así se recupera la convención de DZ. No se deduce de esto identidad de adjunto alguna para una medida de perfiles.

## 2. Geometría, momentos e incrementos

Por [DOV, definición 10.1](https://arxiv.org/pdf/1812.00309v7#page=53) y teorema 10.9, hay un campo continuo con composición simultánea y núcleos independientes en intervalos abiertos disjuntos. Para la independencia de las restricciones **completas** a las losas, tómese cualquier familia finita de tiempos dentro de cada losa. Cada evaluación interior se obtiene por composición de los núcleos de los intervalos consecutivos de esa partición. Los supremos se pueden tomar sobre intermedios racionales por continuidad. Las particiones de distintas losas tienen interiores disjuntos aun si comparten un borde. Pasar a una familia densa numerable prueba la independencia de las restricciones.

El lema 10.2(5), con $q=t^{1/3}$, da $D_t\overset d=R_1$ para cada $t>0$, con $D_t$ de identificación, líneas 10–18. El inciso (4) conserva en ley el campo corregido
$$
C(x,s;y,s+d)=R(x,s;y,s+d)+(x-y)^2/d
$$
bajo $(x,y)\mapsto(x+as,y+a(s+d))$. A $s=0,d=1$, la cizalla desplaza sólo la segunda coordenada. Junto con la traslación común, esto da traslaciones arbitrarias de cada cuadrado. La [proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58) con $b=2$ acota el supremo en $[0,1]^2$ por una constante aleatoria con cola $\le C e^{-c m^{3/2}}$ tras cambiar constantes. De ahí (Par), uniformemente en los orígenes de los cuadrados y en la duración normalizada.

Dividir los supremos en cuadrados enteros por $(1+|i|+|j|)^{1/4}$ y sumar sus momentos de orden $p>8$ da un máximo con todos los momentos. El máximo browniano en coronas diádicas da $|\beta(x)|\le Z(1+|x|)^{3/4}$ con $Z$ de todos los órdenes. Por traslación al destino cero y al restar el valor inicial allí, para cualquier deriva determinista de Lipschitz a lo sumo 2 el funcional a maximizar se acota arriba por
$$
-x^2+2|x|+Z(1+|x|)^{3/4}
$$
y en cero vale al menos $-Z$. La región donde puede vencer ese valor y el módulo del supremo están dominados por polinomios en $1+Z$. Markov a órdenes arbitrarios da (Recorte), incluidas las dos truncaciones de interfaces, línea 14. Los mismos argumentos dan finitud y continuidad local de las salidas por maximización en compactos, e integrabilidad de la altura en cero para toda duración fija.

Sea $\beta$ browniano bilateral anclado de varianza 2 por unidad, independiente de $R$. Por [MQR, teorema 4.5(ii)](https://arxiv.org/pdf/1701.00018v3#page=23), $R_t\beta-(R_t\beta)(0)\overset d=\beta$. También se recupera esta afirmación de la inversión discreta del §3. Escribiendo $m_t=\mathbb E(R_t\beta)(0)$, la independencia de la losa siguiente tanto del perfil reanclado como de la altura ya acumulada da $m_{t+s}=m_t+m_s$. La escala browniana conjunta con la del paisaje da $m_t=t^{1/3}m_1$. Tomar $s=t=1$ fuerza $m_1=0$. Para $h(x)=\beta(x)+2ux$,
$$
R_1h(0)=u^2+\beta(u)+
\sup_z\{\beta(z+u)-\beta(u)+C(z+u,0;0,1)-z^2\}.
$$
El supremo tiene media $m_1$ por estacionariedad de los incrementos y de la hoja corregida. Su dependencia de $\beta(u)$ es irrelevante al sumar medias. Esto da (Est) de interfaces, línea 13, con signo positivo y sin factor adicional.

## 3. Adjunto con altura global

### 3.1. Inversión discreta

La convención de [MQR, (2.1)](https://arxiv.org/pdf/1701.00018v3#page=4) coincide con referencia, líneas 13–20. La pendiente $H(i)-H(i-1)$ vale $+1$ cuando hay partícula en $i-1$. El máximo estricto en $i$ intercambia los signos $+,-$ por $-,+$ a tasa uno y baja $H(i)$ en 2. En el anillo de longitud $2N\ge4$ con $N$ signos positivos, todos los estados tienen tantos pares $+,-$ como $-,+$. La medida uniforme de signos es estacionaria y, en tiempo inverso, cada intercambio inverso tiene tasa uno. La negación de todos los signos conjuga el proceso invertido al original y preserva la ley inicial. El rótulo espacial del intercambio se conserva.

Si $N_0(s)$ cuenta los saltos **aceptados** en cero, la diferencia de altura es $C_s=-2N_0(s)$. En la película invertida y negada el mismo rótulo cero aporta el mismo número de bajas. En particular, con $H_s^\circ=H_s-H_s(0)$ y ancla inicial cero,
$$
(H_0^\circ,H_s^\circ,C_s)\ \overset d=\ (-H_s^\circ,-H_0^\circ,C_s).
\tag{1}
$$
El último signo es esencial. Como control, en la recta la media de $C_s$ es $-2s/4=-s/2$ y cambiar el signo de la tercera coordenada ya contradiría esa media.

Para la recta, primero fijar $s<\infty$ y un conjunto finito de observaciones. Los signos iniciales en una caja fija convergen a los uniformes independientes por muestreo sin reemplazo. Se acoplan los relojes en la caja. Una influencia desde distancia $m$ exige una cadena temporal ordenada de $j\ge m-O(1)$ actualizaciones de vecinos. El número de listas de sitios es a lo sumo $C_0 C^j$ y para cada lista el número esperado de cadenas es $s^j/j!$, también con repeticiones de sitios por los momentos factoriales de Poisson. La suma de esta cola tiende a cero. Incluir en las terminales los relojes de cero hasta $s$ controla el conteo completo, tomando como última marca el propio intento en cero. Por tanto (1) y la estacionariedad de los signos sobreviven en la recta. No se hace crecer la duración microscópica antes de este límite.

### 3.2. Límite conjunto

Fijar $t>0$, $s=2\varepsilon^{-3/2}t$ y usar interpolación lineal. Por [MQR, (3.1)](https://arxiv.org/pdf/1701.00018v3#page=13), las tres coordenadas reescaladas son
$$
B_\varepsilon(x)=\sqrt\varepsilon H_0^\circ(2x/\varepsilon),\qquad
G_\varepsilon(x)=\sqrt\varepsilon H_s^\circ(2x/\varepsilon),\qquad
X_\varepsilon=\sqrt\varepsilon(C_s+s/2).
$$
El perfil final completo es $G_\varepsilon+X_\varepsilon$. La igualdad (1) vale con estas tres variables, con el mismo centrado en cada miembro.

Por Donsker, $B_\varepsilon\Rightarrow\beta$ en $C_{\rm loc}$, pues cada signo aporta varianza $\varepsilon$ en longitud $\varepsilon/2$. La desigualdad maximal cuadrática para los dos semiejes, incluida la interpolación, da
$$
\mathbb P\left(\sup_{|x|\ge 2^J}\frac{|B_\varepsilon(x)|}{1+|x|}>\eta\right)
\le C\sum_{j\ge J}\frac{2^{j+1}+\varepsilon}{\eta^2 2^{2j}}
\le C'\eta^{-2}2^{-J}.
$$
Lo mismo vale para $\beta$. Cortar continuamente fuera de compactos da convergencia en $\mathcal C_*$ de identificación, líneas 124–129, isométrico a $C_0(\mathbb R)$. Toda sucesión convergente allí tiene mayorante lineal común y converge localmente uniforme, suficiente para la convergencia inicial en UC de MQR §3.1.

El [teorema 3.13 de MQR](https://arxiv.org/pdf/1701.00018v3#page=20) admite entrada aleatoria independiente de la evolución y da convergencia en UC a tiempos positivos. Para evitar depender de continuidad de evaluaciones puntuales en UC, propongo usar directamente su [teorema 3.8](https://arxiv.org/pdf/1701.00018v3#page=19). Realizar $B_\varepsilon\to\beta$ casi seguramente en $\mathcal C_*$ a lo largo de cualquier sucesión por representación de Skoróhod, manteniendo independientes los relojes futuros. Para cada realización convergente, el teorema 3.8 se aplica a esa sucesión determinista de entradas y da la ley límite de cualquier lista de valores finales. Se admiten datos bilaterales por MQR §3.4. Por el §1, la ley límite condicional es la de las evaluaciones de $R_t\beta$ con $R$ independiente. Multiplicar el test continuo acotado de los valores finales por otro de la entrada y aplicar convergencia dominada identifica las leyes conjuntas. Incluir cero en la lista da la altura global. Así,
$$
(B_\varepsilon,G_\varepsilon,X_\varepsilon)\Rightarrow
(\beta,\gamma,X),\qquad
X=(R_t\beta)(0),\quad\gamma=R_t\beta-X.
$$
La afirmación vale al menos en distribuciones finito-dimensionales, suficientes por continuidad del límite. También vale en $\mathcal C_*^2\times\mathbb R$ por ajuste marginal, ya que $G_\varepsilon\overset d=B_\varepsilon$ y $X_\varepsilon$ converge en ley. El argumento de referencia, líneas 28–30, con el máximo en $[-1,1]$ también funciona. La cota superior se obtiene extrayendo maximizadores y la inferior aproximando desde el interior un maximizador del perfil límite continuo.

### 3.3. Integración vertical

Por (1), $(\beta,\gamma,X)\overset d=(-\gamma,-\beta,X)$. Para $\mu(dh)$ imagen de $dz\,\mathbb P_\beta(d\beta)$ por $h=z+\beta$ y todo test boreliano $\Psi\ge0$, Tonelli da
$$
\begin{aligned}
\int\mu(dh)\,\mathbb E\Psi(h,R_t h)
&=\mathbb E\int dz\,\Psi(z+\beta,z+X+\gamma)\\
&=\mathbb E\int dz\,\Psi(z-\gamma,z+X-\beta)\\
&=\mathbb E\int dw\,\Psi(w-R_t\beta,w-\beta)\\
&=\int\mu(dk)\,\mathbb E\Psi(-R_t(-k),k).
\end{aligned}
$$
El cambio $w=z+X$ se hace para cada realización antes de promediar. En la tercera línea quedan $dw$ y la ley producto de $(\beta,R)$. La simetría de $\beta$ da la medida $\mu$ para $k=w-\beta$, y $-R_t(\beta-w)=w-R_t\beta$. Esto prueba (Adj) de identificación, líneas 22–29. En particular no se ha supuesto que $X$ sea independiente de los incrementos finales. Al imponer $-R_t(-k)\ge F$ se obtiene $k(y)\ge F(x)+R(y,0;x,t)$ para todos $x,y$, lo que confirma la traspuesta en identificación, líneas 75–80.

## 4. Tubos de la referencia por el argumento original

### 4.1. Remuestreo

Fijar $D\ge4$, una lista finita determinista $\mathcal Y$ y un destino $y$ de la lista. En [DOV, teorema 1.5](https://arxiv.org/pdf/1812.00309v7#page=7) la imagen de $(x,s)$ es $(s+2xn^{-1/3},-\lfloor ns\rfloor)$. Para $s=0,t=1$ se obtienen exactamente las filas $0,-n$. Las posiciones iniciales de $I_y=[y-D/4,y+D/4]$ preceden a la final para todo $n$ suficientemente grande a $D$ fijo. En la fila $i$ se mantiene el intervalo
$$
J_{i,y}=\{a: |(i+na)/(2n^{2/3})-y|\le D\}.
$$
Es importante remuestrear **incrementos**. Sean $W_i$ ruidos blancos independientes en las rectas de las filas y $W_{i,y}$ fuentes privadas independientes de todos los demás ruidos. El movimiento de la copia se obtiene integrando desde cero
$$
\mathbf 1_{J_{i,y}}\,dW_i+\mathbf 1_{J_{i,y}^c}\,dW_{i,y}.
$$
Es browniano bilateral estándar. Para dos grupos separados por más de $2D$ las uniones respectivas de los intervalos conservados son disjuntas en cada fila. Lo mismo vale para cualquier número finito de grupos con esa separación mutua, de donde resulta independencia conjunta de las familias de ambientes. El ancla en cero no introduce información adicional. Los valores absolutos del movimiento dentro del tubo pueden diferir entre ambientes, pero todos los premios allí son sumas de incrementos idénticos.

### 4.2. Pérdida por salir del tubo

Para $x=y\pm D/4$ sea $h_n(r)=2xn^{-1/3}+[1+2(y-x)n^{-1/3}]r$ y sea $\pi_n$ una trayectoria óptima. El acoplamiento del teorema 1.5 da convergencia del campo en probabilidad en cada compacto. De toda subsucesión se extrae otra con convergencia casi segura en una exhaustión numerable. Por [DOV, teoremas 1.7–1.8](https://arxiv.org/pdf/1812.00309v7#page=8) y la formulación precisa del [teorema 13.5](https://arxiv.org/pdf/1812.00309v7#page=73), en esa extracción se cumple casi seguramente
$$
\sup_{0\le r\le1}\left|
\frac{\pi_n(h_n(r))+nh_n(r)}{2n^{2/3}}-\Pi_{x,y}(r)
\right|\longrightarrow0
$$
para la geodésica $\Pi_{x,y}$ entre $(x,0)$ e $(y,1)$. La unicidad para extremos deterministas tiene probabilidad uno. Basta una trayectoria elegida mediblemente, por ejemplo la que minimiza sucesivamente sus tiempos de salto en el conjunto compacto de óptimos. El teorema vale para toda elección. Los segmentos verticales que completan un salto no aumentan la distancia máxima a $y$, por convexidad en la fila y uso de los dos límites laterales con los extremos incluidos. La máxima distancia a $y$ es medible como máximo sobre las puntas de los segmentos. Se obtiene así convergencia en ley de ese escalar en la sucesión entera sin usar la medibilidad del camino discontinuo como elemento de un espacio con distancia uniforme.

Sólo se necesita la cota de módulo del teorema 1.7 para $\Pi_{0,0}$ de duración uno. Para transportar la cota, el término adicional de la cizalla de velocidad $a$ en un paso $(u,s;v,s+d)$ es $2a(v-u)+a^2 d$. Suma $2a(y-x)+a^2$ a lo largo de toda partición, independientemente del camino. Por el lema 10.2 y unicidad, $\Pi_{x,y}(r)-x-(y-x)r$ tiene la ley de $\Pi_{0,0}(r)$. Esto evita usar la fórmula de reparametrización general del enunciado 1.7. Su cota a extremos cero da momentos de todo orden de la norma uniforme. Como la recta dista de $y$ a lo sumo $D/4$, Portmanteau para la norma y Markov dan
$$
\limsup_n\mathbb P(\text{salida de la trayectoria})
\le\mathbb P(\|\Pi_{0,0}\|_\infty\ge 3D/4)
\le C_j D^{-j}.
$$
Son cuatro aplicaciones por destino, dos extremos por dos ambientes. La probabilidad no se multiplica por el tamaño de la lista.

### 4.3. Coincidencia simultánea en el intervalo de entrada

Para un ambiente y un $x$ intermedio, agregar una óptima desde $x$ a las dos extremas. En filas $-k$, $0\le k\le n$, una trayectoria se describe por tiempos $a_0\le\cdots\le a_{n+1}$ y tiene premio
$$
\sum_{k=0}^n [B_{-k}(a_{k+1})-B_{-k}(a_k)].
$$
Ordenar las tres listas por separado en cada índice preserva su monotonía en $k$ y conserva las tres entradas y el destino común. Conserva también la suma de los premios al permutar por separado las tres evaluaciones en cada borde. Ningún nuevo premio puede exceder al óptimo original de su misma entrada. La igualdad de las sumas obliga a que cada lista ordenada sea óptima. Ambas puntas de cada tramo horizontal de la mediana quedan entre las respectivas puntas de las dos trayectorias extremas. Las secciones del tubo por fila son intervalos, así que la mediana permanece adentro. Este argumento determinista vale para **todo** $x\in I_y$ en el mismo suceso. No requiere una unión sobre entradas.

Si vale en los dos ambientes, el valor en cada uno es el mismo máximo restringido. El centrado de DOV es determinista y común. Los núcleos de tiempos 0 y 1 son continuos en compactos accesibles por maximización sobre un símplex de tiempos tras cambio afín. Se puede extender cada núcleo a todos los $x,y$ sustituyendo, fuera del dominio, la coordenada final por la inicial cuando quedaría a su izquierda, con el correspondiente valor de borde. Esta extensión no afecta compactos fijos para $n$ grande. El ajuste marginal de DOV da ajuste conjunto de la lista finita con el original. La independencia entre subfamilias separadas se conserva al tomar límites de productos de leyes. La igualdad de dos secciones en $I_y$ es cerrada en la topología localmente uniforme. Portmanteau da una probabilidad límite de coincidencia al menos $1-C_jD^{-j}$. Se permite que el acoplamiento dependa de $D,\mathcal Y$.

Agregar ahora una única $\beta$ independiente del conjunto de núcleos. Con $\xi_y=R^{[y]}$ y $[v]_{-D}^D=\min(D,\max(-D,v))$, tomar
$$
\widehat X(y)=\left[\sup_{x\in I_y}
\{\beta(x)-\beta(y)+R^{[y]}(x;y)\}\right]_{-D}^D.
$$
Si hay coincidencia de las secciones, (Recorte) a radio $D/4$ no modifica la corriente, y $|X(y)|<D/4$, el supremo restringido ya es $X(y)$. Se necesitan las tres condiciones porque igualdad después de truncar no implica que la truncación esté inactiva en un extremo. Sus fallos cuestan juntos $C_jD^{-j}$ por destino. Para $1\le D<4$ se admite $\widehat X=0$ y auxiliares constantes aumentando $C_j$. Esto verifica interfaces, líneas 15–20, uniformemente para cada duración normalizada por la ley común $D_t\overset d=R_1$.

## 5. Alternativa candidata para ambas pruebas de (Tubos)

Se puede evitar toda convergencia de trayectorias, la selección de óptimas y la ordenación de tres caminos. La idea es prolongar una óptima una unidad de tiempo por cada extremo, para que incluso una salida pegada a un borde obligue a comparar premios de duración acotada por debajo. La estimación siguiente sólo usa (Par) de duraciones fijas en el límite continuo, estacionariedad temporal y composición. No presupone (Tubos), (Est) ni identificación.

### 5.1. Cota en el campo límite

Sea $P$ un campo continuo con las tres propiedades indicadas. Fijar $y\in\mathbb R$, $D\ge4$, y escribir
$$
I_y=\{x:|x-y|\le D/4\},\qquad E_y=\{z:D\le|z-y|\le D+1\}.
$$
Definir el funcional continuo en la topología de compactos
$$
\begin{aligned}
F(P)=\max_{\substack{x\in I_y,\ z\in E_y\\0\le r\le1}}
\{&P(x,-1;z,r)+P(z,r;y,2)\\
&-P(x,-1;x,0)-P(x,0;y,1)-P(y,1;y,2)\}.
\end{aligned}
\tag{2}
$$
Todos los argumentos tienen duración entre 1 y 2. Se cumple
$$
\mathbb P(F(P)\ge0)\le C_jD^{-j}
\quad\text{para todo }j>0
\tag{3}
$$
con constantes independientes de $y$. Una cota puntual en $r$ no justifica (3). Para controlar el máximo, poner $\delta_m=2^{-m}$ y
$$
U_m=\max_{0\le k<2^m}\sup_{z\in E_y}
|P(z,k\delta_m;z,(k+1)\delta_m)|,\qquad S_*=\sum_{m\ge0}U_m.
$$
Para cada $k$, la diagonal sobre los dos intervalos de $E_y$ se cubre con $O(2^{2m/3})$ cuadrados de lado $\delta_m^{2/3}$. La corrección parabólica se anula en la diagonal. Sumando momentos de los máximos de cada cuadrado y luego de los $2^m$ tiempos,
$$
\mathbb E U_m^p\le C_p\,2^{m+2m/3-mp/3}=C_p\,2^{-m(p-5)/3}.
$$
Minkowski da momentos de todo orden para $S_*$ tomando primero $p>5$. Si $r$ es diádico, tanto $[0,r]$ como $[r,1]$ se descomponen, cada uno, en intervalos diádicos con a lo sumo uno por escala. Componer manteniendo la posición $z$ da
$$
P(z,0;z,r)\ge-S_*,\qquad P(z,r;z,1)\ge-S_*
$$
para cada duración positiva. Por continuidad valen para todo $r$ en sus dominios, simultáneamente en $z$. Por ello,
$$
\begin{aligned}
P(x,-1;z,r)&\le P(x,-1;z,1)+S_*,\\
P(z,r;y,2)&\le P(z,0;y,2)+S_*.
\end{aligned}
$$
En el extremo de duración auxiliar cero se usa directamente la igualdad del término que queda, sin evaluar $P$ en tiempos iguales.

Sea $V$ el máximo en módulo de los cinco campos corregidos por su parábola de duración respectiva, a saber los dos términos de duración 2 en estas cotas y los tres términos de duración 1 sustraídos en (2), sobre $I_y\times E_y$. Por (Par), $\mathbb E V^p\le C_p(1+D)$, pues se necesitan $O(1+D)$ cuadrados a escalas 1 y $2^{2/3}$. En particular para el par $(x,x)$ sólo se cubre la diagonal. En (2) resulta la pérdida determinista
$$
\frac{(z-x)^2+(z-y)^2}{2}-(x-y)^2
\ \ge\ \left(\frac{(3/4)^2+1}{2}-\frac1{16}\right)D^2
=\frac{23}{32}D^2 .
$$
Así $F(P)\le 5V+2S_*-23D^2/32$. La probabilidad en (3) es $\le C_p(1+D)D^{-2p}$ para todo $p>5$, que basta. La cota usa dos intervalos espaciales de longitud uno para la excursión, incluso si $|y|$ es arbitrariamente grande.

### 5.2. Por qué la salida fuerza (2) en los modelos

Supóngase que el campo prelimitante de premios crudos $P_n$ converge tras interpolación a $P$ sobre los compactos de (2), con error uniforme de interpolación nulo en probabilidad y acceso simultáneo con probabilidad tendiente a uno. Si una óptima de $(x,0)$ a $(y,1)$ pasa por $(z,r)$ en la corona $E_y$, agregar una óptima de $(x,-1)$ a $(x,0)$ y otra de $(y,1)$ a $(y,2)$. Cortar la trayectoria prolongada en $(z,r)$. Las dos nuevas porciones no superan los dos máximos del primer renglón de (2). La suma de los premios prolongados es exactamente la del segundo renglón antes de restarla. Por tanto $F(P_n)\ge0$, interpretando máximo como supremo si el campo es discontinuo. Sólo se cortan trayectorias crudas. En particular **nunca** se invoca composición para un valor de relleno sin acceso.

Si la distancia entre campo crudo e interpolación en esos compactos es a lo sumo $\eta$, toda salida obliga a que el funcional de la interpolación sea al menos $-5\eta$. Este suceso medible contiene todas las salidas cuando hay acceso y se cumple la aproximación. Portmanteau sobre el cerrado $\{F\ge-5\eta\}$ y luego $\eta\downarrow0$ acotan el límite superior de la probabilidad de salida por (3). Se ha controlado a la vez todo $x\in I_y$ y toda óptima, sin cuantificar tasas de convergencia en $n$ ni intercambiar $D\to\infty$ con $n\to\infty$.

**LPP browniano.** En una fila $i$ y coordenada $a$, tomar $r=-i/n$ y $z=(i+na)/(2n^{2/3})$. La transformación de DOV devuelve precisamente $(a,i)$. Se recorren horizontalmente los tramos de cada fila y se completan los saltos con las filas intermedias a tiempo horizontal constante. En esas filas el premio es cero y el cambio de $z$ entre filas consecutivas es $1/(2n^{2/3})$. Toda salida desde el interior atraviesa $E_y$ en una fila válida. Al cortar, los incrementos de una misma fila se suman aun si la cortamos en el interior. El centrado de DOV, $2\sqrt n(t-s)+2(v-u)n^{1/6}$ para $(u,s;v,t)$, es aditivo exactamente. Los cinco premios de (2) son accesibles para todo $n$ grande a $D,y$ fijos y el teorema 1.5 da la convergencia uniforme necesaria en su acoplamiento. Se puede trabajar directamente allí con el campo límite. Aplicar el argumento al original y a cada copia marginal, prolongando los ambientes con filas adicionales independientes. El resto es el remuestreo y el paso al límite de §§4.1 y 4.3.

**OSBD bajo los insumos de [osbd.md, líneas 13–33 y 35–52](../../objetivo_2/paisaje/osbd.md).** Se requiere convergencia subsecuencial del campo completo sobre compactos interiores, acceso simultáneo, aproximación de valores crudos y las tres propiedades del límite usadas en §5.1. En una trayectoria de duración física $S$, a tiempo $w$ en fila $k$ poner
$$
r=w/S,\qquad z=(k-cw)/(\tau S^{2/3}).
$$
La fila de la fórmula con piso en $(z,r)$ es exactamente $k$. El error inicial y el salto transversal por marca están acotados por $1/(\tau S^{2/3})$, que tiende a cero para las pendientes en el compacto interior considerado. Entre marcas la coordenada es continua. Toda salida atraviesa $E_y$ para $S$ grande. Se corta en la fila ocupada después de la marca si el tiempo de corte coincide con una, cobrando esa marca una sola vez con la convención de los intervalos temporales. Los centrados $\rho(j-i)-Sv(\rho)(t-s)$ se suman exactamente porque la fila intermedia es la misma en ambos tramos. Las losas exteriores se añaden con relojes independientes. Así, condicional a los insumos citados, (3) también sustituye al cambio de característica y al lema de trayectorias de osbd.md, líneas 106–108. Basta usar los pasos de remuestreo y de paso al límite de sus líneas 99–104 y 110. La estimación de (3) es para el límite superior de la probabilidad en una subsucesión, suficiente para (Copias). No da una tasa a tamaño finito.

## 6. Verificación del teorema de Dauvergne–Zhang

En [DZ, (2)](https://arxiv.org/pdf/2412.13032v3#page=2), $UC_0$ consiste en perfiles semicontinuos superiores con valores en $\mathbb R\cup\{-\infty\}$, no idénticamente $-\infty$, con $\limsup_{x\to\pm\infty}f(x)/x^2\le0$. La clase $NW\subset UC_0$ del [teorema 1.3](https://arxiv.org/pdf/2412.13032v3#page=5) consiste en los de soporte finito racional y valores finitos racionales allí. La pertenencia a $UC_0$ excluye el soporte vacío.

Para $s<t$ racionales y $f\in NW$ definir
$$
K_{s,t} f(x)=\max_{a\in\operatorname{supp}f}\{f(a)+A(a,s;x,t)\},\qquad K_{s,s}f=f .
$$
La salida a duración positiva es continua y finita. Su cociente por $x^2$ tiende a $-1/(t-s)$ en ambos infinitos por (Global) de identificación, líneas 41–48, y estacionariedad temporal. Basta intersectar los sucesos para tiempos y datos de la clase numerable. La aplicación sobre $NW$ es medible por evaluaciones de las salidas continuas y por la identidad a duración cero. Los cuatro puntos del teorema se verifican como sigue.

1. Para cada $f$ y cada intervalo racional se tiene la ley del perfil completo del punto fijo a duración $t-s$ por (Transicion), traslación temporal y DZ (6). Para $s=t$ la ley está concentrada en $f$. La observación 1.4.2 distingue esta condición de las marginales a varios tiempos del teorema 1.1.
2. Para intervalos cerrados disjuntos la independencia de los operadores completos se sigue de la independencia de las losas. La hipótesis usada en identificación permite además extremos comunes.
3. Si $s<r<t$ y $g\le K_{s,r} f$, entonces
$$
K_{r,t}g(x)\le\sup_z\{K_{s,r}f(z)+A(z,r;x,t)\}=K_{s,t}f(x)
$$
por composición. En el caso exigido $s=r<t$ basta $g\le f$ y el orden. En ningún paso hace falta que $K_{s,r} f$ pertenezca a $NW$.
4. Para $b\in\mathbb Q$, $f+b\in NW$ y $K_{s,t}(f+b)=K_{s,t}f+b$ por la definición.

DZ (7) da un paisaje dirigido con esa representación simultáneamente para las entradas y tiempos racionales y todos los puntos de salida. La cuña de altura cero en $a\in\mathbb Q$ recupera $A(a,s;x,t)$ en la misma realización. La igualdad sobre las cuádruplas racionales es simultánea por numerabilidad. La continuidad de ambos campos en $s<t$ la extiende a todo el dominio. No se necesitó postular que las salidas de varias entradas distintas tuvieran ya su ley conjunta de paisaje. Ésa es justamente la información adicional aportada por el teorema.
