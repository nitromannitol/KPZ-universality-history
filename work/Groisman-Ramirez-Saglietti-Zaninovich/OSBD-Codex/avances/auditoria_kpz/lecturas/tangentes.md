# Segunda lectura de las tangentes y del paisaje en unidades propias

**Dictamen.** Verifico [N157](../alternativas/tangentes.md), líneas 7–130, y la aplicación de [N158](../alternativas/paisaje_propio.md), líneas 3–104, desde las premisas indicadas. No encuentro una brecha en los límites sucesivos ni en la transferencia de escalas. En estas implicaciones se puede conservar sólo (IB) cualitativo para pendientes deterministas convergentes, con $\chi$ continua positiva, junto con los resultados geométricos, estacionarios y de momentos previos a (CU). Para identificar el campo concedo el teorema abstracto y la referencia ya examinados en la auditoría. No vuelvo a certificar las citas externas ni las demostraciones anteriores. La identificación de la amplitud clásica en el último párrafo de N158 usa además N151.

Son controles uniformes para $r$ determinista en $K\Subset I$, ampliando el compacto antes de mover los precios. Uso el signo $\eta_i=h_{i-1}-h_i$, $c=v'(r)$, los relojes ordinarios y cada equilibrio ordinario anclado en el sitio cero de un corte determinista, independiente de la losa posterior. La simultaneidad espacial de una cota de premios se distingue del supremo exterior de leyes en los precios. N017, líneas 5–22, reserva $-\infty$ sin acceso en los máximos y asigna cero a $H^+$ antes de centrar.

## 1. El error que puede multiplicarse por una potencia de la razón de escalas

En N157, líneas 32–47, los insumos relevantes son N019, líneas 12–18 y 57–72, N055, líneas 3–9 y 63–68, N062, líneas 3–10, N063, líneas 16–26, N068, líneas 31–52, y N149, líneas 7–35. En las variables de N149 la cuenta exacta es
$$
 \mathbb E X(z)=\frac{t[v(r+Hz)-v(r)]-Hz m}{\sqrt n}
               =Q_{r,H}(z)+\frac{z(ct-m)}{n}.
$$
Con $\ell=m-\lfloor tv'(r+Hz)\rfloor$ se tiene $|\ell|\le n+2$. Trasladando el tránsito desde $\ell$ y pagando el incremento inicial centrado de longitud $|\ell|$ se obtiene $\|X(z)\|_q\le C_q$. La comparación de relojes a precios vecinos da $R_t(r+Hz)\asymp n$. Para $L$ grande, que haya un ganador exterior a $[-nL,nL]$ cuesta $C_q L^{-q}$. Al restringir y agregar la opción $-L$, la diferencia está dominada por $|X(z)|+L$ en la unión de ese fallo con $X(z)<-L$. Tomando $q>2p+4$ el costo medio es $\le C_p L^{-p}$, con constante independiente de $L$. Ningún argumento requiere que los óptimos de todos los precios estén confinados a la vez.

Condicionado en la losa, resto $F(-z\,\mathrm{id})$ al test. Esta constante tiene esperanza finita por N076, líneas 3–11 y 53–60, a $L$ fijo. La norma del test aplicado al perfil en $[-1,1]$ es $\le\sqrt L\|U\|_\infty$ y su constante Lipschitz es $\le\sqrt L$, aun si toda la ventana falla. Si $e_m$ es la distancia acotada Lipschitz máxima en el compacto ampliado entre el perfil de tamaño $m$ y el browniano del precio correspondiente, entonces $e_m\to0$. De fallar, se extraen tamaños estrictamente crecientes y precios convergentes, se completa la sucesión de precios por su límite y se aplica N145, líneas 42–49, sólo en su enunciado cualitativo. La continuidad de $\chi$ trata el coeficiente móvil. Con $U_0\ge1$ como altura de truncamiento queda, uniformemente en $r,|z|\le1$,
$$
 |Q_{r,H}(z)-f(z)|
 \le n^{-1}+C_p L^{-p}+ C L/U_0
       +(U_0+\sqrt L)e_{nL}
       + C\sqrt L\,\omega_{\sqrt\chi}(H).
$$
Aquí $\omega$ es el módulo de continuidad en la ampliación. Los dos términos de truncamiento se pagan con segundas normas por (Difusivo) y el máximo browniano. La dilatación del perfil es exacta con $nL$ entero, incluso en las interpolaciones. Se toma primero $n\to\infty$, después $U_0\to\infty$ y ambos con $L$ fijo. Por ello una convergencia de (IB) arbitrariamente lenta no afecta al $C_p$ anterior. El enunciado puntual en cada precio fijo, por sí solo, no justifica este argumento.

## 2. Descartar tangentes no cuadráticas y cambios de escala defectuosos

En N157, líneas 49–55, con $Z=\sqrt\chi\,\mathcal B$ y $N=(Z(L)-Z(-L))/(2L)$ se cumple $\operatorname{Cov}(Z(y),N)=y\chi/(2L)$ también en la rama negativa. La independencia de $Z(y)-yN$ y $N$ como proceso y variable sigue de gaussianidad y continuidad. La masa de la segunda derivada distribucional del promedio de máximos residuales es positiva o nula y a lo sumo $2L$ por las pendientes de todos los competidores, incluida la opción fija. En N149, líneas 76–109, la razón de las densidades desplazadas difiere de uno en $O(L^2 q)$ para $|u|\le L$, $q\le L^{-2}$. En el resto basta $O(L^{3/2}e^{-dL^3})$. La positividad da el factor relativo $f''(0)$ aunque éste fuese muy pequeño.

Para N157, líneas 59–103, pongo $k=w_H/(\zeta w_h)$, $H=n^{-1/2}$, $n=\lfloor(\delta/h)^2\rfloor$, $\zeta=h/H$. De N068, líneas 5–11, sale $k\le C\delta^{-1-\beta}$ y la igualdad $Q_{r,h}=k Q_{r,H}(\zeta\,\cdot)$ es exacta. A $D$ fijo se cumple $D\zeta L^2\le 4D\sqrt\delta$ y $L=\lceil\delta^{-1/4}\rceil$ queda fijo durante el primer límite. Para $\eta=\|Q_{r,H}-f\|_{[-1,1]}$, la cota del apartado anterior da
$$
 \limsup_{h\downarrow0}\sup_{r\in K} k\eta\le C_p\delta^{p/4-1-\beta}.
$$
La elección $p>4(\beta+2)$ es única para todo $\delta$ en ese compacto. Evité imponer una cota a $k\zeta^2$ en sí, que puede divergir al achicar $\delta$. Al promediar $f''$ con densidad $(\zeta-|s|)^+/\zeta^2$, la cota inferior relativa y $\int_0^h w_s\,ds\le h w_h$ dan
$$
 (1-C\sqrt\delta)k\zeta^2 f''(0)
 \le 1+4k\eta+C\delta^{1-\beta}e^{-d\delta^{-3/4}} .
$$
En particular el límite superior del producto de la izquierda es acotado. El resto de Taylor de $k f(\zeta\,\cdot)$ en $[-D,D]$ más $k\eta$ queda, tras el primer límite, en $O_D(\sqrt\delta)$. Se acota la distancia de $Q_{r,h}$ al subespacio cerrado de polinomios de grado a lo sumo dos. Esta distancia ya es independiente de la elección auxiliar de $\delta$. Dejarla bajar a cero no intercambia límites.

En N157, líneas 105–118, la equicontinuidad se sigue de $|Q'_{r,h}|\le w_{Dh}/w_h$. Si en $[-D-1,D+1]$ hay convergencia uniforme a $P$, las dos secantes de paso $\rho\in(0,1)$ acotan por convexidad
$$
 \|Q'_{r,h}-P'\|_{[-D,D]}
 \le 2\|Q_{r,h}-P\|_{[-D-1,D+1]}/\rho+\rho |P''|/2 .
$$
Por eso se conservan $Q(0)=Q'(0)=0$ y $Q'(1)-Q'(-1)=1$, fijando $P(x)=x^2/4$. La extracción diagonal funciona en cada sucesión arbitraria de precios. La resta en $\pm u$ da la primera de (Razones) uniformemente para $u$ acotado positivo. Para $u$ separado de cero y acotado, $a_0=B_{uT}/B_T$ se mantiene en un compacto positivo por (Reloj). Las dos identidades exactas del reloj dan $a_0^2=u\, w_{h/a_0}/w_h$ con $h=1/B_T$. La uniformidad obtenida permite ese paso móvil, de modo que $a_0^3=u+o(1)$.

El ejemplo de N157, líneas 121–130, resiste centros móviles. Si $|r|/h\le M$, el error integrado se domina trasladando a $[-M-D,M+D]$ y excluyendo una vecindad arbitrariamente pequeña de cero. Si $|r|/h\to\infty$, el error es $O_D(h/|r|)$. En el centro cero $w_h/(2h)=b(h)+o(1)$ tiene subsecuencias de límites uno y tres. Además para $T=t_0(1/h)$, $B_T(0)^3/T=w_h(0)/h$ tiene límites dos y seis. Incluso (CU) junto con (Tangente) no fuerza una amplitud clásica en este ejemplo analítico. El ejemplo no realiza la dinámica de OSBD.

## 3. Duraciones, centros móviles y parábola

N158, líneas 7–46, utiliza exactamente la extensión de N073, líneas 56–88, a factores acotados con sus inversas. Las traslaciones comunes en el límite se comprueban en crudos por traslación de tiempo físico y por un entero común de filas. Un error de hasta una fila en cada punta cambia la coordenada transversal en $O(1/R)$, absorbido por (Cuatro) de N073, líneas 16–29, a radio $\max(C/R,1/T)$. La independencia se transmite en listas deterministas de crudos, pues los intervalos de relojes se toman abiertos por izquierda y cerrados por derecha. La interpolación temporal a ambos lados de un corte no tiene por qué ser independiente.

Para $S=dT$ a $d>0$ fijo, se mantienen $r=r_T,a(r),b(r)$ en las dos escalas. La transformación en la línea 34 de N158 devuelve exactamente las mismas filas en los pisos. Las imágenes de un compacto interior quedan en otro compacto interior fijo y la razón de alturas está acotada. La aproximación por las dos interpolaciones y la continuidad del límite permiten sustituir los factores móviles por sus límites. Al volver a reescalar el campo $P$ por $e>0$ se obtiene el mismo reescalamiento de $A$ por $de$. Esto permite demostrar (Par) para cada duración de $P$ con una misma constante, sin presuponer que $P$ y $A$ tengan idéntica ley.

Una comprobación útil de N158, líneas 48–69, es la siguiente versión uniforme del traslado. A $h=1/B_S(r)$, para $|z|\le M$, $u$ en un compacto de $(0,\infty)$,
$$
 \frac{w_{uh}(r+hz)}{w_h(r)}
 =Q'_{r,h}(z+u)-Q'_{r,h}(z-u)=u+o(1).
$$
Vale incluso cuando el intervalo trasladado atraviesa el centro cero del ejemplo oscilante. Con $u=1$ y $r'=r+hz$ resulta $t_{r'}(B)/S\to1$. También se puede invertir sin (Razones) en el nuevo centro, ya que para $B_2\ge B_1$ se cumple $t_{r'}(B_2)/t_{r'}(B_1)\ge(B_2/B_1)^2$. Así $B_S(r')/B\to1$ y $R_S(r')/R\to1$. Aquí todos los restos son uniformes en el intervalo fijo de $z$.

Por N030, líneas 198–204, existe el precio $\widehat r$ para $m$ fijo y $S$ suficientemente grande. La ecuación $Q'_{r,h}(\widehat z)=bm$ se encierra usando $\pm(2\sup_K b\,|m|+2)$ y da $\widehat z=2bm+o(1)$. Al restar $\lfloor bRA_0\rfloor$ a las dos filas, la primera dista de cero a lo sumo $bR+1$ y la segunda dista de $Sv'(\widehat r)$ a lo sumo $bR+1$. Por la razón de relojes basta un único radio de N076, líneas 53–60, independiente de $m,d$ tras fijarlos y hacer $S$ suficientemente grande. El cambio de precio dividido por $aB$ vale
$$
 \frac{Q_{r,h}(\widehat z)-\widehat z\, b(m+y_0-x_0)}a
       +O(|\widehat z|/R)
 =-m^2-2m(y_0-x_0)+o(1).
$$
El signo compensa los términos no acotados de $(x-y)^2$. El resto $(y_0-x_0)^2$ está en $[0,1]$. Al pasar a la ley límite el supremo del módulo elevado a $p$ y truncado a cualquier altura fija es un test continuo acotado. La cota límite no depende de la altura, de los dos vértices o de la duración. Se retira entonces el truncamiento. (Par) de N002, líneas 15–21, requiere exactamente este orden de cuantificadores. No se ha tomado un supremo aleatorio sobre todos los cuadrados o todas las duraciones.

## 4. Equilibrio, tubos y semilla

En N158, líneas 72–93, $z=-2ua/b$ queda en un intervalo fijo. Para un compacto espacial de radio $D$, elijo un entero fijo $M>D+1$ y $n=M\lfloor bR\rfloor$. La entrada interpolada es exactamente
$$
 F_S(x)=\frac{\sqrt n}{aB}B_n^{r'}(bRx/n)+2ux .
$$
El límite en el compacto tiene difusividad $\chi b/a^2=2$. Se usa (IB) en $[-1,1]$ y continuidad en la reparametrización. El tamaño $n$ puede repetirse entre dos elecciones de $S$ y basta extraer tamaños estrictamente crecientes en toda subsucesión dudosa. La independencia de la sección límite respecto de la entrada se comprueba con los crudos de una red densa en la losa y el ajuste de las interpolaciones, como en N156, línea 56.

Para $j=\lfloor cS+bRy\rfloor$, $\ell=j-\lfloor Sv'(r')\rfloor=O_D(R)$, basta trasladar el tránsito de N062 desde $\ell$ al destino $j$. El residuo aleatorio es el incremento inicial centrado de longitud $|\ell|$, de normas $O_D(B)$. El residuo determinista antes de dividir es
$$
 S[v(r')-v(r)]-(r'-r)j=B\{Q_{r,h}(z)-zb y+O(|z|/R)\}.
$$
Así hay integrabilidad uniforme y la media corregida en cero tiende a $z^2/(4a)=u^2$. El confinamiento de N068, línea 52, se aplica en $r'$ a una lista fija de destinos con unión finita. En un compacto de orígenes hay acceso simultáneo con alta probabilidad. El máximo en la malla converge al máximo continuo por la aproximación uniforme y la malla de paso $1/(bR)$. Después se deja crecer el compacto por confinamiento en los crudos y (Global) de N002, líneas 46–55, en el límite. Las diferencias a la salida tienen la ley del perfil de equilibrio trasladado por $\lfloor cS\rfloor$, con hasta una fila de error por evaluación y con deriva $2u$. Para una lista fija, N055 controla ese costo por $O(1/B)$ en primera norma. Esto da (Est) en N002, líneas 22–26, sin requerir independencia entre entrada y salida.

Para N158, líneas 95–99, verifiqué el uso de N007, líneas 3–44 y 54–72. Las cinco duraciones son de uno a dos, y los momentos diagonales de las duraciones auxiliares diádicas emplean (Par) ya en el límite. En coordenadas $u=w_0/S$, $z=(i-cw_0)/(bR)$ la fila de corte es exacta. Entre marcas $z$ es continuo y sus saltos son $1/(bR)$. En el corte por marca se toma la posición posterior, cobrando una sola vez. Toda salida atraviesa la corona de ancho uno. Las marcas que necesita un camino íntegramente en el tubo son las del tubo, pues se cobra en la fila de llegada. Las fuentes retenidas por grupos separados son disjuntas y las restantes privadas. El funcional de cinco premios se usa por ambiente, con error por destino. La coincidencia de dos secciones sobre una red densa es cerrada en el producto numerable y pasa por Portmanteau. No hay unión sobre todos los destinos en la cota individual. El acoplamiento se toma independiente del browniano auxiliar. Es exactamente (Tubos) de N002, líneas 27–32.

Con la referencia de N005 y la comparación concedida en N002, líneas 34–42, y N004, líneas 71–87, queda identificada toda ley subsecuencial. La uniformidad en pendientes surge por extracción de una sucesión testigo. La aplicación de N008, líneas 9–21, a N158, líneas 99–104, sólo necesita sustituir los momentos clásicos por N076 o N073 en unidades propias. En $y=0$, $c=(k-1)/T$, el centro $Tv(r)-r(k-1)=TG(c)$ es exacto. La falta de acceso en compactos se paga aparte por N073, línea 16. Finalmente $B_T^3/T=w_{1/B_T}/(1/B_T)$ y N151, líneas 55–72, dan $2v''(r)+o(1)$ uniformemente en $K$. De $a=b^2$ y $b^3=\chi/2$ salen las dos constantes anunciadas. El paso a unidades clásicas no interviene en la identificación anterior.

## Versiones consultadas

Revisión del 2026-12-14T22:54:04-03:00 en America/Santiago. Fechas locales de modificación y SHA-256 cotejados en disco con VERSIONES.tsv. Las rutas parten de avances/auditoria_kpz/.

```text
N157  alternativas/tangentes.md  2026-12-14T22:48:11-03:00  02e70f1ce944234f57d3c9cc9d8e4b8680e1e4f466330815b85cc0aa8f3916a6
N158  alternativas/paisaje_propio.md  2026-12-14T22:50:27-03:00  41f58ee4aa2ccb22980fb42f6eec3ecfbbdcb61334c22f7b8b319ff7c2d06e59
N017  prueba/01_modelo.md  2026-12-14T18:43:33-03:00  93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9
N019  prueba/03_equilibrio.md  2026-12-14T18:43:54-03:00  cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03
N030  prueba/06_velocidad.md  2026-12-14T18:54:04-03:00  854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012
N055  prueba/16_difusivo.md  2026-12-14T19:30:53-03:00  035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149
N062  prueba/18_franja.md  2026-12-14T20:38:10-03:00  f982a5dbf48a4990db9b7932c41b16a29a7cd0d08f0c8de8d462949ffcc2fa1f
N063  prueba/19_replicas.md  2026-12-14T20:39:29-03:00  fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60
N068  prueba/22_escalas.md  2026-12-14T20:46:50-03:00  c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae
N076  prueba/23_puentes.md  2026-12-14T20:56:07-03:00  adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099
N073  prueba/26_cuatro.md  2026-12-14T20:54:22-03:00  cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9
N145  prueba/53_browniano.md  2026-12-14T22:30:50-03:00  b9b1539a47cf693ca2bb6f982d06dbbce9c5837c897bced17a2c7fa75c81dc47
N149  prueba/54_curvatura.md  2026-12-14T22:34:49-03:00  0b4bcebb8463b280fb5f0c2c672e8ba449d8e81abb858033cfffd61bc5e3a5e7
N150  lecturas/browniano.md  2026-12-14T22:35:09-03:00  6d142f9c97972021511aa69519df00625a3b4c25ca53d781e4176106ec7c625f
N151  prueba/55_cocientes.md  2026-12-14T22:39:09-03:00  a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359
N002  prueba/70_interfaces.md  2026-12-14T18:03:43-03:00  1cf4752eab6f1febbb5319c3c21ec7ed2a28599b86b6a87c3f293bd83838843b
N003  prueba/71_barreras.md  2026-12-14T18:06:35-03:00  34052a0a5bb94c282a69f42c080734bd3288ea45bb23774e04c2dc1e7c9f200a
N004  prueba/72_transicion.md  2026-12-14T18:11:30-03:00  facb095b5bc658a279856730dfd699876f64a15104b50397d5b04df805c2aa2c
N005  prueba/73_referencia.md  2026-12-14T18:21:05-03:00  f04608ef9a2e3e78118dbc4f881decff82bde52577fcacca983db6c2160b723a
N007  prueba/75_tubos.md  2026-12-14T18:24:02-03:00  b8f4c029dc71e30d3bac2aef6d7f2bfbfd425b2a65a6a3afd69c98527bb36863
N008  prueba/76_conclusion.md  2026-12-14T18:24:09-03:00  831245e42aff766849e8485fa7cd3badda2027913a94c359cdd4d9510b59ca0f
N156  prueba/74_osbd.md  2026-12-14T22:45:07-03:00  a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22
```
