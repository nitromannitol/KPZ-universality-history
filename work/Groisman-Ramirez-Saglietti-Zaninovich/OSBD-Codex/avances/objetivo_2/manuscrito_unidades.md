# OSBD a densidad fija · IX. Ventanas ocupadas

Una pareja de equilibrios cuando la probabilidad de detectar una diferencia puede ser arbitrariamente pequeña. Las dos corrientes, el primer y el último evento y todas las brechas interiores.

## Resultados del noveno tomo

Consideremos en la recta dos equilibrios de pendientes $\rho,\rho+\delta$ en el mismo ambiente estacionario. Decimos que está ocupada una ventana de $n$ sitios si en al menos uno difieren los gradientes. La ventana temporal de duración $n/c$ en una fila fija está ocupada si en ella ha habido al menos un envío discrepante, con $c=v'(\rho)$. En las dos observaciones ordinarias la probabilidad de ocupación es
$$
         1-S_0(l^2)+O_A(l\Lambda_n^{-e}),\qquad
         l=\delta\sqrt{n/(2\chi)},\quad 0<l\le A,
$$
con $\Lambda_n=\exp((\log(2+n))^{1/40})$ y $e>0$. Aquí $S_0(x)=\mathbb P(UZ^2>x)$ para $U$ uniforme y $Z$ normal estándar independientes. En particular si $n\to\infty$ y $\delta\sqrt n\to0$ ambas probabilidades son equivalentes a $2\delta\sqrt{n/(\pi\chi)}$.

En ese régimen, condicionando en presencia, la espera inicial, el lapso del primer al último desacuerdo y la espera final, como fracciones del total, tienen ley límite
$$
                    \operatorname{Dirichlet}(1/2,1/2,1/2).
$$
Las longitudes de las brechas internas divididas por el lapso y ordenadas convergen a las de las excursiones de un puente browniano, independientes del triple. Calculamos también la suma de las raíces de las longitudes y su coeficiente logarítmico. El condicionamiento por presencia y el sesgo por masa dan leyes distintas de los perfiles.

## Modelo y dependencias

**Equilibrio.** En cada fila $i\in\mathbb Z$ suena un reloj de Poisson independiente de tasa uno que actualiza $h_i\gets 1+\max(h_i,h_{i-1})$. Para la pareja ordenada por pendiente indicamos con $+$ la pendiente mayor y con $-$ la menor. Las alturas se reanclan antes de cada evolución que exige relojes futuros independientes. El acoplamiento ordinario conserva el orden de los gradientes $\eta_i^\pm=h_{i-1}^\pm-h_i^\pm$. Su diferencia $\omega_i=\eta_i^+-\eta_i^-$ da el aumento espacial de $h^--h^+$.

**Escalas y muestreos.** Usamos (CU) o la prueba del [tomo III](manuscrito_forma.md#capitulo-103). La pendiente $\rho$ está en un compacto interior y las cotas son locales uniformes. Se toma $s_n=\sqrt{\chi(\rho)n/2}$ como unidad de altura, de modo que $\delta n=2l s_n$. Los perfiles del par se centran inicialmente por $\rho$ y después por la pendiente media. Para describir los perfiles usamos dos cambios de ley desde la observación ordinaria. El primero condiciona en masa positiva en el intervalo y el segundo sesga la ley por $\omega_0/\delta$. Al tratar los retornos se distingue además Palm por sitio o evento y el sesgo por longitud.

**Herramientas.** Los capítulos iniciales usan el paisaje extendido y las líneas de Airy. Para los resultados discretos se usan el [bloque corto](manuscrito_paisaje.md#capitulo-35), la [estimación de ramas](manuscrito_equilibrio.md#capitulo-10), las [aproximaciones fuertes](manuscrito_campo.md#capitulo-162) y los [saltos hasta una unidad](manuscrito_saltos.md#capitulo-183). Las referencias al horizonte son las del [tomo II](manuscrito_paisaje.md#capitulo-33). La versión Markdown conserva los enlaces a las [revisiones](unidades/revision.md) y a las fuentes consultadas.

## Ruta de la prueba

**1. Tres antepasados.** Los capítulos 188–190 acotan la probabilidad de tres geodésicas disjuntas entre ventanas de distinto ancho y trasladan el argumento a los relojes de OSBD por franjas. En el paso por las líneas de Airy es importante admitir tres lugares de contacto arbitrariamente próximos.

**2. El browniano reflejado.** Los capítulos 191–192 comparan la observación de un bloque ocupado con la masa de discrepancia. Se resuelve una ecuación de Poisson con condición de reflexión. La comparación admite una selección de intervalos posterior a la observación de las alturas.

**3. Probabilidades pequeñas.** Los capítulos 193–195 aíslan una discrepancia en el pasado y comparan los dos perfiles actuales con otros dos cuyas pendientes están más separadas. El costo absoluto de la comparación conserva el factor de la probabilidad de presencia, lo que permite describir la ley condicionada hasta derivas arbitrariamente pequeñas.

**4. Sesgo por una unidad.** Los capítulos 196–197 identifican la ley del horizonte centrado en una unidad típica de su medida de aumento y obtienen la convergencia desde OSBD al sesgar por la masa de un sitio.

**5. Presencia en una ventana temporal.** Los capítulos 198–200 controlan los perfiles y los soportes de la entrada y las corrientes en el mismo ambiente. Se calcula la ley del primer y el último evento por los récords de un browniano con deriva.

**6. Brechas interiores.** Los capítulos 201–202 determinan la partición de las longitudes a partir de un proceso de Poisson y la transfieren a las dos listas de OSBD. Los capítulos 203–204 alcanzan umbrales intermedios arbitrarios, calculan el término aleatorio de la suma de raíces y obtienen la constante de los momentos críticos de Palm.

## Índice de la demostración

### I. Tres geodésicas y tres antepasados

- [188 · Tres brechas de Airy en lugares arbitrariamente próximos](#capitulo-188)
- [189 · Tres geodésicas entre ventanas desiguales del paisaje](#capitulo-189)
- [190 · Tres antepasados en los relojes de OSBD](#capitulo-190)

### II. La entrada reflejada y las pendientes auxiliares

- [191 · Centrado por masa para ventanas elegidas después de observar el horizonte](#capitulo-191)
- [192 · Aplicación del centrado a dos equilibrios auxiliares](#capitulo-192)

### III. La ley relativa de los perfiles

- [193 · Localizar en presencia de una discrepancia anterior](#capitulo-193)
- [194 · Ley relativa de los dos perfiles en una discrepancia rara](#capitulo-194)
- [195 · Transición uniforme desde la primera masa hasta la escala crítica](#capitulo-195)

### IV. El perfil visto desde una unidad

- [196 · El horizonte visto desde una unidad del aumento](#capitulo-196)
- [197 · Palm por unidad en OSBD](#capitulo-197)

### V. Las dos corrientes y sus extremos

- [198 · Una discrepancia rara en el corte temporal](#capitulo-198)
- [199 · Dos campos transportados bajo un condicionamiento de presencia](#capitulo-199)
- [200 · El primer y el último desacuerdo de una ventana ocupada](#capitulo-200)

### VI. La partición interior y el exponente crítico

- [201 · Los intervalos sin discrepancias y un puente browniano](#capitulo-201)
- [202 · Convergencia de la lista completa de brechas](#capitulo-202)
- [203 · Brechas largas en escalas intermedias](#capitulo-203)
- [204 · La raíz de la longitud en el exponente crítico](#capitulo-204)

---

<a id="capitulo-188"></a>

## 188 · Tres brechas de Airy en lugares arbitrariamente próximos

[Nota original](unidades/brechas.md) · [Índice](#índice-de-la-demostración)

**14 de diciembre de 2026.** El objetivo de esta parte es obtener estimaciones relativas para discrepancias arbitrariamente raras. Seguimos la idea de emplear ventanas desiguales de [eje, 202–204](../../eje/avances/204_ventanas_del_paisaje_y_ausencia_de_brazos.md), consulta del 14 de diciembre, (1) de la nota 204. Damos otra prueba del caso que se usará. No pasa por el problema de visitas en filas con $\ell\to\infty$. La tabla de contactos tiene el orden de [Dauvergne, lema 4.5 y figura 7](https://arxiv.org/pdf/2302.07802#page=35). Para nuestra suma es importante que los lugares distintos de la tabla puedan aproximarse entre sí sin ninguna separación mínima.

### 1. Estimación puntual

Sea $\mathcal A$ el conjunto parabólico de líneas de Airy de difusividad dos y
$G_i=\mathcal A_i-\mathcal A_{i+1}$. Para $t_1\le t_2\le t_3$ deterministas, $0<h<1/2$ y $L=\log(2/h)$,
$$
 \mathbb P\{\max(G_1(t_1),G_2(t_2),G_1(t_3))\le h\}
 \le \frac{C L^C h^9}{\sqrt{h^2+\min(1,t_3-t_1)}}.
 \tag{TresBrechas}
$$
En particular el precio en un lugar triple es de orden a lo sumo $h^8$ salvo logaritmos.

Pongamos $d_i=t_{i+1}-t_i$. Si ambos son $\le4$ tomamos un intervalo de longitud diez centrado en $t_2$. En el resto de los casos, si ambos son $>1$ tomamos intervalos de longitud uno centrados en los tres puntos. Si uno es $>4$ y el otro $\le1$, tomamos intervalos de longitud tres centrados en el punto aislado y el medio del par. Son disjuntos con distancia positiva cuando hay más de uno. Cada prueba dista $\ge1/2$ de los extremos de su intervalo.

Usamos [Dauvergne, teorema 3.8](https://arxiv.org/pdf/2302.00097#page=22) con tres líneas. Existe una ley auxiliar tal que dado el exterior de esos intervalos para las tres líneas, los interiores son puentes independientes, y al condicionar en el orden completo se obtiene la ley de Airy. La independencia se lee también del punto 2 de ese teorema sobre un solo intervalo grande, fijando después los tramos intermedios. El precio de descondicionar está acotado por una constante universal por el punto 3. Mantendremos en el numerador la condición de orden entre las tres líneas en cada intervalo.

En cada intervalo de centro $a$ sumamos a las líneas la misma función afín $a^2+2a(t-a)$. Pedimos valores corregidos de módulo $\le K=C L^C$ en las puntas y en los lugares de prueba. El descarte en la ley original es $\le C h^{12}$ por estacionariedad tras sumar $t^2$ y [los lemas 2.1–2.2](https://arxiv.org/pdf/2302.00097#page=10). Entre pruebas contiguas en el mismo intervalo pedimos además diferencias corregidas de módulo $\le K\sqrt{d_i}$, aumentando $K$ en esta condición. En efecto, una vez fijadas puntas buenas, la media del puente libre tiene pendiente $O(K)$ y sus incrementos tienen varianza a lo sumo $2d_i$. La misma cota de descarte vale tras descondicionar como arriba. Usamos $K$ para una cota común polilogarítmica en lo que sigue.

### 2. Precio del orden entre pruebas

Fijemos los valores en las puntas y en los lugares distintos de prueba, ordenados dentro de cada terna. En interiores separados quedan puentes libres independientes. En un tramo exterior, entre la punta y la prueba más cercana, de longitud $b\ge1/2$, el precio del orden es a lo sumo
$$
 C K^C u v (u+v)
$$
si $u,v$ son las dos brechas en la prueba. En efecto, para ternas decrecientes $x,y$ en la prueba y en la punta, reflexión en el primer choque y división por la densidad libre dan
$$
 F=\sum_{\pi\in S_3}\operatorname{sgn}(\pi)
 \exp\left(\frac{\sum_j x_j(y_{\pi(j)}-y_j)}{2b}\right).
$$
Cada exponencial es $\le1$ por reordenamiento. Tomando $x=(u+v,v,0)$ por traslación, las derivadas en el cuadrante hasta orden tres se acotan por $C K^C$. Vale $F(u,0)=F(0,v)=0$ y $\partial_{uv}F(0,0)=0$, pues el determinante $\det(\exp(x_i y_j/(2b)))$ tiene desarrollo alternante en $x$ de grado mínimo tres. Se integra la derivada mixta. En particular, con una prueba sola en el intervalo, los dos tramos exteriores juntos cuestan $\le C K^C h^2$. Cuando la prueba extrema tiene una vecina a distancia $d$, la otra brecha en esa extrema es $\le h+2K\sqrt d$ y el precio de ese tramo exterior es
$$
 C K^C h(h^2+d).
$$

En el tramo entre dos pruebas contiguas de tipos distintos a distancia $d$ el precio se acota por
$$
 C K^C\,\frac{h^2}{h^2+d}.
$$
Tomamos uno si $d=0$. Si $d>0$, dado el puente del medio, las probabilidades de orden de cada par son respectivamente decreciente y creciente en ese puente. El puente está asociado. En efecto sus evaluaciones sucesivas interiores en una malla finita son funciones crecientes de normales independientes por la transición del puente con coeficiente de regresión positivo. Se usa la desigualdad para productos y se pasa a mallas densas por continuidad, con probabilidad nula de mínimo exactamente cero para cada diferencia con extremos positivos. El precio común está entonces acotado por el producto de las dos probabilidades sin condicionar en ese puente. Por reflexión, para brechas $p,q$ en los extremos de un par, el factor es $1-\exp(-pq/(2d))$, ya que la diferencia tiene difusividad cuatro. En cada par el producto $pq$ es $\le h(h+2K\sqrt d)$. Esto da la cota, separando $d\le h^2$.

### 3. Integración

Para una terna de pruebas en un intervalo, los dos tramos exteriores y los dos interiores dan juntos $C K^C h^6$ como cota del precio de orden. Los factores $h^2+d_i$ se cancelan incluso a distancia cero. Para un par el resultado es $\le C K^C h^4$ pues queda un factor $h^2+d\le C$. Con un lugar aislado ya obtuvimos el exponente dos.

Falta pedir las pruebas $0\le G_i(t)\le h$ en la ley libre, usando el signo que ya impone el orden retenido. Una sola cuesta $C h$. Dos contiguas de distinto tipo cuestan $C h^2$ por independencia de la primera y tercera líneas dada la del medio. Para tres en un intervalo, pedimos primero las pruebas de la primera brecha en $t_1,t_3$. La densidad de la primera evaluación está acotada y, dado este valor, la varianza de la última es al menos $c(t_3-t_1)$ por la fórmula del puente y los márgenes. Se paga a lo sumo $C h^2/\sqrt{h^2+t_3-t_1}$, usando sólo una prueba a distancias $\le h^2$. Dadas las dos primeras líneas, la tercera cuesta $C h$ en $t_2$. Estas cotas son uniformes en las puntas. Multiplicando se obtiene (TresBrechas).

<a id="capitulo-189"></a>

## 189 · Tres geodésicas entre ventanas desiguales del paisaje

[Nota original](unidades/triple.md) · [Índice](#índice-de-la-demostración)

### 1. Enunciado

Para cada $\epsilon>0$ hay $\zeta>0$ tal que, con $0<\lambda<1/2$, $D=\lambda^{-\zeta}$ y duración determinista $b\in[1/2,1]$, se tiene
$$
\begin{split}
 &\mathbb P\{\text{tres geodésicas del paisaje disjuntas en el abierto}\\
 &\qquad\text{entre }[-D,D]\ \text{y}\ [-D\lambda^2,D\lambda^2]\}
 \le C_\epsilon\lambda^{3-\epsilon}.
\end{split}
 \tag{Triple}
$$
Se permiten coincidencias en los extremos. La prueba admite cualquier factor fijo en los dos radios. El suceso se lee en la completación por proyección desde curvas continuas, imponiendo separación en una sucesión exhaustiva de compactos interiores y aditividad en particiones racionales.

Por inversión temporal, reflexión si fuera necesaria y escala, partimos de $|x|\le C D\lambda^2$ y llegamos a $|y|\le C D$ a duración uno. Usaremos el paisaje extendido de [Dauvergne y Zhang, teoremas 1.4 y 1.6](https://arxiv.org/pdf/2102.00954#page=9). Su hoja de duración uno se escribe $S$ para listas no decrecientes de igual longitud. En la misma realización, $S(\mathbf x,\mathbf y)$ es el supremo de la suma de longitudes sobre curvas disjuntas en el abierto entre las respectivas puntas. Por eso el suceso implica, para alguna pareja de ternas ordenadas,
$$
 S(\mathbf x,\mathbf y)=\sum_{j=1}^3 S(x_j,y_j).
$$
Cada curva separada aporta a lo sumo su peso puntual y las tres testigo alcanzan la suma.

### 2. Retraer la primera ventana

Para $\lambda$ suficientemente pequeño y $0<\zeta<1/10$, salvo probabilidad $\le C\lambda^{12}$, podemos reemplazar $\mathbf x$ por $0^3$ y los $x_j$ por cero con costo total a lo sumo
$$
 h=C D^C\lambda\log^C(2/\lambda).
$$
También podemos redondear en las tres primeras líneas que aparecen a continuación un argumento a distancia $\le\lambda^2$ en $[-CD-1,CD+1]$ al mismo costo. Las constantes absolutas en la potencia de $D$ se fijan antes de elegir $\zeta$ pequeña.

En efecto, por [Dauvergne y Zhang, lema 5.6](https://arxiv.org/pdf/2102.00954#page=44), las hojas de órdenes uno a tres corregidas con $\sum (x_j-y_j)^2$ tienen incrementos en dos puntos a distancia $q<1$ acotados por $a\sqrt q$ salvo probabilidad $Ce^{-d a^{3/2}}$. En una caja de radio $CD+2$ tomamos mallas de paso $D\lambda^2 2^{-j}$, $j\ge0$, con redondeo común por defecto que conserva el orden. Hay a lo sumo $C\lambda^{-12}2^{6j}$ pares vecinos a un múltiplo fijo del paso, incluyendo enlaces al padre. Tomando $a=C(\log(2/\lambda)+j)$, sumando y usando continuidad se obtiene la cota indicada para desplazamientos a lo sumo $C D\lambda^2$, incluyendo la variación determinista de las parábolas. Las sumas de las primeras $k$ líneas son $S(0^k,y^k)$, $k=1,2,3$.

### 3. La tabla de tres contactos

Escribimos $\mathcal A$ para las líneas parabólicas correspondientes. Vale simultáneamente
$$
\begin{split}
 \sum_{j=1}^3\mathcal A_1(y_j)-S(0^3,\mathbf y)
 =\min\{&G_1(t_1)+G_2(t_2)+G_1(t_3)\colon\\
 &y_1\le t_1\le y_2\le t_3\le y_3,\quad t_1\le t_2\le t_3\}.
\end{split}
$$
En efecto, [Dauvergne y Zhang, proposición 5.9, (62)](https://arxiv.org/pdf/2102.00954#page=47) da la suma de las tres líneas en $y_1$ más el máximo de la suma de incrementos entre $y_1$ y las salidas sobre las tres líneas. La primera curva sale inmediatamente. La segunda pasa de la línea dos a la uno en $t_1$ y la tercera de la tres a la dos en $t_2$ y de ésta a la uno en $t_3$. La segunda debe haber dejado la dos al entrar la tercera y ésta sólo llega a la primera cuando la segunda ya terminó. Son justamente las restricciones indicadas, por clausura para los empates. La fórmula resulta de telescopar, y se extiende a salidas repetidas por continuidad o tomando límites de las tablas.

Por positividad de las brechas, en el suceso de §1 hay tres pruebas como en [TresBrechas](#capitulo-188), todas de costo en altura a lo sumo $h$, aumentando la constante al redondear por defecto en una malla de paso $\lambda^2$. Tomamos $\zeta$ tan pequeño que $h\to0$. Hay a lo sumo $N=CD\lambda^{-2}$ lugares. Para distancia exterior $j$ en pasos hay $\le N(j+1)$ ternas y el factor singular de (TresBrechas) es $\le C(1+\lambda^{-1}(j+1)^{-1/2})$, pues $h\ge\lambda$. La suma de estos factores es $\le C(N^3+\lambda^{-1}N^{5/2})\le C N^3$. El precio total es $\le C D^C\log^C(2/\lambda)\lambda^3$. Esto prueba (Triple) eligiendo $\zeta$ y cubriendo los $\lambda$ restantes con una constante.

<a id="capitulo-190"></a>

## 190 · Tres antepasados en los relojes de OSBD

[Nota original](unidades/ramas.md) · [Índice](#índice-de-la-demostración)

Suponemos (CU) en un compacto interior. Sea $c=v'(\rho)$, $R=\tau T^{2/3}$, fijemos una traslación de la coordenada $i-ct$ y consideremos entradas sobre sitios del intervalo $[-r^{-a} R,r^{-a}R]$ a tiempo cero. Los precios iniciales son reales en cualquier parte no vacía de esa ventana y $-\infty$ fuera de la parte elegida. Pueden especificarse varias entradas deterministas, en cantidad fija. Los pesos se centran sumando $\rho\Delta i-v(\rho)\Delta t$ y se toma para cada entrada y destino el óptimo **inferior**, incluyendo los dos lados en las marcas. Sólo se cuentan los destinos con acceso. Los relojes en $[0,T]$ son frescos.

### 1. Dos estimaciones

Fijado $0<\epsilon<1$ existe $0<a<1/10$ tal que para $0<r<1/2$ y $T\ge r^{-100}$ vale lo siguiente. Sea $s=r^3T$.

* Para un destino prefijado de coordenada en $[-R,R]$ la probabilidad de que entre los elegidos hacia él aparezcan tres posiciones distintas a tiempo $T-s$ es
$$
                     \le C_\epsilon r^{3-\epsilon}.
 \tag{TresRamas}
$$
* Para los destinos en toda esa ventana y cada entrada, sea $N$ la suma, sobre las entradas, de los números de posiciones distintas que toman sus elegidos a tiempo $T-s$. Existe una variable $N_*$ tal que
$$
 \mathbb E N_*\le C r^{-2-a},\qquad
 \mathbb P\{N>N_*\}\le C_p r^p\quad(p>0).
 \tag{Cambios}
$$
Por orden de cada árbol el conteo controla sus cambios de posición en la lista ordenada de destinos con acceso.

Los dos resultados son uniformes en datos, traslaciones y pendiente. Se puede usar cualquier múltiplo fijo de $R$ para la ventana de destinos y disminuir $a$ a voluntad, absorbiendo también múltiplos constantes en el radio de partida para $r$ suficientemente pequeño.

### 2. Prueba a razón fija

En la notación de [anillo §1](manuscrito_saltos.md#capitulo-178), usamos sólo la franja de tiempos relativos $[-1,-\lambda^3]$ alrededor de un centro determinista $(x_*,t_*)$ a escala $S$, y $D=\lambda^{-\zeta}$. Damos tres entradas deterministas sobre $[-D,D]$ en unidades de $\tau S^{2/3}$ en la frontera exterior. Pedimos que existan, para las tres entradas, destinos dentro de $[-D\lambda^2,D\lambda^2]$ en la frontera interior, para los que los tres óptimos inferiores estén disjuntos en posiciones en la franja. La separación pedida es dos a dos y cuenta ambas lecturas laterales. Los tres destinos aquí pueden seleccionarse tras observar los relojes.

Dado $\epsilon_0>0$, tomando $\zeta>0$ suficientemente chico, luego $\lambda$ suficientemente chico y $S\ge S_0(\lambda)$ la probabilidad es
$$
                              \le\lambda^{3-\epsilon_0}.
 \tag{UnaFranja}
$$
Para verlo fijamos $\lambda$ y pasamos al límite en cualquier sucesión con $S\to\infty$. Adjuntamos el indicador y, cuando vale uno, una elección medible de testigos y sus destinos. Cuando vale cero podemos poner curvas constantes ficticias. Los controles de [estabilidad §2](manuscrito_equilibrio.md#capitulo-10) de módulo, confinamiento y piso del premio en cada subintervalo racional interior se aplican simultáneamente a **todos** los elegidos, con constantes ajustadas a $\lambda$ fijo. En la rama con indicador uno el argumento de [anillo §2](manuscrito_saltos.md#capitulo-178) da ajuste conjunto con las hojas y todo límite de los caminos es geodésico entre sus puntas. Basta la optimalidad entre las propias puntas y la composición en particiones racionales, por (Paisaje) sobre compactos crecientes. No se requiere unicidad a los destinos aleatorios.

En esa rama no pueden coincidir dos límites en un intervalo interior de longitud positiva. En efecto para cualquier intervalo racional interior, dado un piso $-H$ del premio centrado en unidades de $\sigma S^{1/3}$ para el rival, el costo en OSBD de separación estricta en todo él con distancia uniforme menor que $u\tau S^{2/3}$ se hace arbitrariamente pequeño al bajar $u$ después de hacer crecer $S$, por (SinParCercano) de [estabilidad §3](manuscrito_equilibrio.md#capitulo-10) desde la primera entrada del par. El fallo del piso se paga aparte, con probabilidad arbitrariamente pequeña aumentando $H$, y el orden izquierda o derecha es constante por disjunción y saltos de una fila. Usamos el abierto de distancia uniforme menor que $u$ en las interpolaciones, con margen para el error de malla, y una unión numerable de intervalos. Por [Dauvergne, lemas 3.3(2) y 5.1](https://arxiv.org/pdf/2302.07802), todo encuentro interior entre dos geodésicas del paisaje incluye un tramo común de longitud positiva. Por tanto las tres geodésicas límite son disjuntas en el abierto. Aplicamos [Triple](#capitulo-189) a duración $1-\lambda^3$ con exponente de pérdida $\epsilon_0/2$. La cota límite es menor que $\lambda^{3-\epsilon_0}/2$ para $\lambda$ suficientemente pequeño. La extracción desde cualquier sucesión da la uniformidad indicada.

### 3. Los radios a un solo lado y la iteración

Basta tratar tres entradas. Si los tres elegidos hacia el mismo destino tienen posiciones distintas en $T-s$, son disjuntos en todo $[0,T-s]$. En efecto, desde un punto común hacia un destino común deben seguir el mismo sufijo inferior entre puntos. Vale también en una marca fijando el lado correspondiente del corte, por sustitución del sufijo.

Tomamos primero $\lambda=2^{-J}$, $r=\lambda^m$, con $J$ grande fijo y $m$ grande. Usamos como centro $(x_*,t_*)$ la fila misma del destino y $t_*=T$. Escribimos
$$
 S_l=2^{-l}T,\qquad W_l=\tau S_l^{2/3},\qquad
 N_0=3Jm,\qquad S_{N_0}=s .
$$
Con fallo $\le C_p r^p$, en al menos $(1-\beta)m$ índices $k\in\{0,\dots,m-1\}$, poniendo $l=3Jk$, $h=l+3J$, las posiciones de todos esos óptimos a tiempos $T-S_l,T-S_h$ distan de la característica por el destino a lo sumo $D W_l,D W_h$, respectivamente. Aquí $\beta>0$ se fija antes de elegir $a$ chico y $J$ grande.

Precisamos la versión a un lado. Por (ModuloPreliminar) de [radios §1](manuscrito_saltos.md#capitulo-179), las distancias divididas por $W_l$ son $\le C r^{-a}$ en todos los índices, incluidos $0,N_0$. Para cada $0\le l<N_0$ se toma el $U_l$ de (SustraerForma) en el único tramo $[T-S_l,T-S_{l+1}]$. Para $l=N_0$ se puede poner $U_l=1$. El argumento por celdas de [radios §2](manuscrito_saltos.md#capitulo-179) vale sin el segundo tramo y da independencia y los momentos de todo orden. La comparación de una posición interior con la cuerda entre sus vecinas sólo usa los dos tramos contiguos. Por ello (ContraccionRadios) de su §3 vale con índices extremos $0,N_0$. Se aplica (EscalasCentro) de [centro §2](manuscrito_saltos.md#capitulo-180) con $l_0=0$ y $N=N_0$. Su prueba pierde a lo sumo $C a m+C$ índices por los bordes y usa los momentos de esos $U_i$ independientes en la lista espaciada. De allí sale la afirmación tomando $J$ grande. No hace falta estimar ningún premio entre $T-s$ y el destino.

Para cada $k$ revelamos los relojes hasta $T-S_l$ y calculamos los tres perfiles prolongados desde sus entradas, restringiéndolos al radio $D W_l$ y conservando sólo los precios finitos. En la franja siguiente ensayamos (UnaFranja), dando fracaso para alguna entrada vacía. El costo condicional es a lo sumo $\lambda^{3-\epsilon_0}$ ya que $S_l\ge s\ge r^{-97}$ supera el umbral para $m$ grande. En los índices buenos los segmentos de los tres elegidos siguen siendo los inferiores desde los precios prolongados y restringidos hacia sus propias posiciones en $T-S_h$, por optimalidad, consistencia y admisibilidad del origen en el recorte. La disjunción exige el éxito en esos índices. Esta necesidad se prueba sin condicionar en que los radios sean buenos.

Elegimos $\epsilon_0,\beta$ para que $(3-\epsilon_0)(1-\beta)>3-\epsilon/2$, usamos $p=6$ y tomamos $J$ con $2\le\lambda^{-\epsilon/2}$. La torre sobre cualquier sublista determinista y la unión sobre sublistas dan
$$
 C r^6+2^m\lambda^{m(3-\epsilon_0)(1-\beta)}\le C' r^{3-\epsilon}.
$$
Para $r$ intermedio se redondea hacia arriba a $r'\in[r,r/\lambda)$ de la sucesión. La disjunción se conserva en el intervalo más corto hasta $T-(r')^3 T$. Disminuyendo a la mitad el exponente de margen los radios pedidos caben en los admitidos para $r$ pequeño. Esto da (TresRamas).

### 4. Cuenta de cambios

Partimos la lista de destinos en $O(r^{-2})$ intervalos de longitud $\le s^{2/3}$. Por (ModuloPreliminar), con fallo $\le C_p r^p$ todos los elegidos de un mismo intervalo pasan a tiempo $T-2s$ en el radio $C r^{-a}s^{2/3}$ en torno al centro trasladado por $-2cs$. Para $r$ no diádico se usa la potencia de dos superior en el módulo y un exponente de margen que dé el mismo radio hasta una constante. En detalle, su prueba en [radios §1](manuscrito_saltos.md#capitulo-179) se aplica literalmente con último intervalo diádico de duración entre $s/2$ y $s$ y tubo de radio proporcional a $r^{-a}$ en cada escala.

Para cada intervalo y entrada prolongamos los precios hasta $T-2s$ y los restringimos a ese radio. Sumamos en $N_*$ los números de posiciones en $T-s$ de los elegidos desde esos datos, dando cero para las listas vacías. En el éxito del módulo, cada elección original está incluida. Condicionalmente a lo revelado hasta $T-2s$, por (RamasD) de [bloque §2](manuscrito_paisaje.md#capitulo-35) la esperanza de cada término es a lo sumo $C r^{-a}$. Su prueba sólo requiere partir el dato en $O(r^{-a})$ celdas y que el cambio de dirección de cada una sea interior, pues (Ramas) se aplica luego con radios fijos. El cambio es $O(r^{-a}s^{-1/3})=o(1)$. Esto prueba (Cambios), absorbiendo los $r$ separados de cero por (Ramas) a fracciones en compactos interiores.

<a id="capitulo-191"></a>

## 191 · Centrado por masa para ventanas elegidas después de observar el horizonte

[Nota original](unidades/reflejado.md) · [Índice](#índice-de-la-demostración)

### 1. Coeficiente de una ventana

Sea $0<l\le1$. En el horizonte estacionario tomamos el par de índices $-l/2,l/2$. Por [Busani, Seppäläinen y Sorensen, definición D.1 y (D.1)](https://arxiv.org/pdf/2203.13242#page=63), para dos brownianos estándar bilaterales independientes $B,W$ podemos escribir
$$
 \begin{aligned}
 Y(t)&=W(t)+lt,\qquad A(t)=\sup_{u\le t}Y(u),\qquad Q(t)=A(t)-Y(t),\\
 L(t)&=B(t)-W(t)-lt,\qquad U(t)=L(t)+2(A(t)-A(0)).
 \end{aligned}
$$
En efecto las entradas independientes de varianza dos son $L$ y $B+W+l\,\mathrm{id}$. En $[0,1]$ escribimos $P_t F(u)=F(t+u)-F(t)$ y usamos las variables
$$
       Z(t)=2(A(t+1)-A(t)),\qquad
       D(t)=f(P_t L,P_t U)\,\mathbf1_{\{Z(t)>0\}}.
$$
El test $f$ sobre dos perfiles continuos tiene módulo y constante Lipschitz a lo sumo uno, con la distancia máxima uniforme. Por estacionariedad de $Q$, de ley exponencial de parámetro $2l$ como en [horizonte §4](manuscrito_paisaje.md#capitulo-33), $\mathbb E Z(t)=2l$. Ponemos
$$
  c_l(f)=\frac{\mathbb E D(0)}{2l},\qquad
  M_l(u)=\sup_{0\le v\le u}(W(v)+lv).
$$
Como $Q(0)$ es independiente del futuro,
$$
 c_l(f)=\mathbb E\int_0^{M_l(1)} e^{-2l q}
          f(L,L+2(M_l-q)^+)\,dq .
$$
En este integrando se restringen los perfiles a $[0,1]$. La expresión a $l=0$ define $c_0(f)$, sin invocar un máximo finito sobre todo el pasado con deriva nula. Se cumple
$$
 |c_l(f)-c_0(f)|\le C l,\qquad
 |c_l(f)|\le C,\qquad c_0(1)=\sqrt{2/\pi}.
 \tag{CoeficienteVisible}
$$
Se usa $\|M_l-M_0\|_\infty\le l$, $1-e^{-2lq}\le2lq$ y los momentos del máximo, que a deriva cero tiene ley normal plegada.

### 2. Un segundo momento lineal en la deriva

Definimos $F(t)=D(t)-c_l(f)Z(t)$. Para todo intervalo determinista $I$ de longitud $m\ge1$,
$$
                  \mathbb E\left(\int_I F(t)\,dt\right)^2\le C l m .
 \tag{LinealDeriva}
$$
La constante se mantiene cuando $l$ baja a cero. Dada la historia de los incrementos hasta $t$, la esperanza de $F(t)$ es una función $k(Q(t))$, usando sólo los dos incrementos brownianos futuros sobre una unidad para calcularla. Podemos tomar $t\ge0$ por estacionariedad. La función $k$ es continua en la semirrecta cerrada pues $M_l(1)$ carece de átomos, y
$$
 |k(q)|+\mathbb E(F(t)^2\mid Q(t)=q)\le C e^{-d q^2},\qquad q\ge0,
$$
en esta versión. En efecto para una contribución no nula es necesario que el máximo futuro supere $q$ y $Z(t)\le2M_l(1)$ en la representación de los incrementos. La reflexión y Cauchy–Schwarz bastan. En particular $\mathbb E F(t)^2\le C l$. Para $F(t)-k(Q(t))$ la correlación es cero a distancias $\ge1$, por adaptación al tiempo $t+1$ y media condicional nula al tiempo $t$. Integrando la covarianza se obtiene (LinealDeriva) para esa parte.

Para la otra parte, como $\int_0^\infty e^{-2l q}k(q)\,dq=0$, tomamos
$$
  g'(q)=-2e^{2l q}\int_q^\infty e^{-2l y} k(y)\,dy,\qquad
  g(q)=-\int_q^\infty g'(y)\,dy .
$$
Así $g'(0)=0$, $g''/2-lg'=k$ y $|g(q)|+|g'(q)|\le C e^{-d' q^2}$. En el browniano reflejado $dQ=-dW-l\,dt+dA$ el aumento continuo $dA$ se apoya en $Q=0$. La fórmula de Itô da para $I=[a,b]$
$$
 \int_I k(Q(t))\,dt
      =g(Q(b))-g(Q(a))+\int_I g'(Q(t))\,dW(t).
$$
En cada instante $\mathbb E(g^2+(g')^2)(Q(t))\le C l$ por la densidad exponencial. La isometría y $m\ge1$ concluyen.

### 3. Elección arbitraria de intervalos

Sean $M,K\ge1$ enteros y $\mathcal I(M,K)$ las uniones de a lo sumo $K$ intervalos en $[0,M]$. Entonces
$$
 \mathbb E\sup_{E\in\mathcal I(M,K)}
     \left|\int_E F(t)\,dt\right|
 \le C\log(2M)\sqrt{K l M},\qquad
 \mathbb E\left(\int_0^M |F(t)|\,dt\right)^2\le C((lM)^2+lM^{3/2}).
 \tag{ElegirIntervalos}
$$
Para la primera, reducimos a intervalos disjuntos y agrupamos las partes de celdas unitarias no cubiertas en su totalidad. A lo sumo $2K$ celdas contribuyen con partes de este tipo y por Cauchy–Schwarz el costo en media es $\le C\sqrt{K M l}$ usando la segunda norma de $F(t)$. Los intervalos de celdas enteras restantes se descomponen en diádicos maximales, a lo sumo $2K$ por escala. Para cada escala el máximo de la suma de los módulos se acota por la raíz de $2K$ veces la raíz de la suma de cuadrados de las integrales sobre **todos** los diádicos de la escala contenidos en $[0,M]$. (LinealDeriva) y Jensen dan otra vez $C\sqrt{K M l}$. El supremo es medible por continuidad de la primitiva.

Para la segunda desigualdad se domina $|F|$ por la contribución sin centrar de $f=1$ más $C Z$. Aquella es una suma de un término que cumple (LinealDeriva) y un múltiplo acotado de $Z$. Por monotonía de $A$,
$$
  \int_0^M Z(t)\,dt\le 2(A(M+1)-A(0)).
$$
La cota requerida para este incremento sale de condicionar en el máximo futuro $V=M_l(M+1)$. Se tiene
$\mathbb E[(V-Q(0))_+^2\mid V]\le V^2\min(1,2l V)$.
Si $l\sqrt M\ge1$, $\mathbb E V^2\le C(lM)^2$. Si $l\sqrt M<1$, usamos $2l\mathbb E V^3\le C l M^{3/2}$. En particular cuando $l\sqrt M$ está acotado inferiormente por una constante positiva la segunda norma es $O(lM)$.

<a id="capitulo-192"></a>

## 192 · Aplicación del centrado a dos equilibrios auxiliares

[Nota original](unidades/comparadores.md) · [Índice](#índice-de-la-demostración)

### 1. Bloques en la ley ordinaria

Bajo (CU), fijemos una pendiente $\rho$ en un compacto interior. Para un par de alturas $h^+,h^-$ de pendientes mayor y menor respectivamente y un entero $n$, usamos la escala
$$
                s_n=\sqrt{\chi(\rho)n/2}.
$$
Para $x$ entero ponemos
$$
   X^\pm_x(j/n)=\frac{h^\pm_{x+j}-h^\pm_x+\rho j}{s_n},
    \qquad 0\le j\le n,\qquad
       Z_x=X^-_x(1)-X^+_x(1).
$$
Interpolamos linealmente en la malla. $Z_x$ es la masa del bloque en unidades de $s_n$. Cada par de esta nota se toma en la ley ordinaria simultánea, con tiempo de observación prefijado. Escribimos
$$
 D_x=f(X^+_x,X^-_x)\mathbf1_{\{Z_x>0\}}
$$
para los tests de [reflejado §1](#capitulo-191), y mantenemos $c_l(f)$ de allí.

Tomamos $T'=(n/\tau)^{3/2}$, $S=S_{T'}=\exp(\xi_*(\log T')^{1/40})$, con la constante de [semillas remotas](manuscrito_campo.md#capitulo-162). Para el par auxiliar usamos las pendientes
$$
             \rho\pm\frac{H}{\sqrt{M n}},\qquad
             l=\frac{2H}{\sqrt{2\chi(\rho)M}}\le1,\qquad H\ge1 .
$$
Así $l\sqrt M$ está separado de cero. Fijamos $M,K$ enteros positivos. Para $t\in[0,M]$ definimos
$$
                F_n(t)=D_{\lfloor nt\rfloor}-c_l(f) Z_{\lfloor nt\rfloor}.
$$
Existe $\kappa>0$ localmente uniforme tal que, para $n$ grande y $1\le M\le S^\kappa$,
$$
 \begin{aligned}
 \mathbb E\sup_{E\in\mathcal I(M,K)}
     \left|\int_E F_n(t)\,dt\right|
       &\le C\log(2M)\sqrt{K l M}+C S^{-\kappa},\\
 \left\|\int_0^M |F_n(t)|\,dt\right\|_2
       &\le C l M .
 \end{aligned}
 \tag{Comparadores}
$$
El supremo es sobre uniones de a lo sumo $K$ intervalos. En particular al usar la primera cota el conjunto puede depender de todos los relojes.

### 2. Justificación de la sustitución

Por $\tau=2\sigma^2/\chi$ se tiene $\sigma (T')^{1/3}=s_n$. Los dos índices en (ListaFuerte) son $-l/2,l/2$. Acoplamos ambos perfiles de OSBD con los del horizonte de esos índices sobre $[0,M+2]$. Por (ListaFuerte), si $\kappa<1/2000$, el error de cada lectura cruda es $\le 2S^{-4}$ salvo probabilidad $C S^{-1/20}$. Las oscilaciones de los dos brownianos marginales con deriva acotada sobre distancias $\le 2/n$ en ese compacto creciente son $\le S^{-4}$ salvo probabilidad $\le C_p n^{-p}$ por reflexión y unión en la malla. Por ello para todos los $t\in[0,M]$ a la vez, reanclar en $\lfloor nt\rfloor$ e interpolar los nodos para la variable $u$ da
$$
  \max(\|X^+_{\lfloor nt\rfloor}-P_t L\|_\infty,
       \|X^-_{\lfloor nt\rfloor}-P_t U\|_\infty)\le C S^{-4}.
$$
No se exige en el acoplamiento la representación de $L,U$ por los brownianos independientes de la nota anterior. Basta su ley.

Si hay desacuerdo de indicadores en un $t$ determinista, fuera de los fallos anteriores tiene que haber masa estrictamente positiva $\le C S^{-4}$ en una de las dos leyes. La probabilidad es $\le C l(S^{-4b}+S^{-4})$ por (PequenaPotencia) de [pequeña masa](manuscrito_saltos.md#capitulo-183) y (MasaReferencia) de [visibles §2](manuscrito_saltos.md#capitulo-184). Aquí $b>0$ es localmente uniforme y para (PequenaPotencia) la separación multiplicada por $\sqrt n$ es $\sqrt{2\chi}\,l$. Los términos $Z_x,Z(t)$ tienen cuarta norma acotada por (EspP) y las marginales brownianas, incluyendo la deriva acotada. Por Hölder en los fallos y la propiedad Lipschitz en el éxito, para algún $d>0$,
$$
               \sup_{0\le t\le M}\|F_n(t)-F(t)\|_2\le C S^{-d}.
$$
Se reduce $\kappa$ por debajo de $d/3$. La segunda norma de la integral del módulo de la diferencia es $\le C M S^{-d}$ por Minkowski. Ahora (ElegirIntervalos) da las dos afirmaciones. El tratamiento de los indicadores usó sólo un costo integrado, sin sumar sobre los $M n$ lugares de observación.

<a id="capitulo-193"></a>

## 193 · Localizar en presencia de una discrepancia anterior

[Nota original](unidades/ventana.md) · [Índice](#índice-de-la-demostración)

### 1. Dos recortes a tiempos distintos

Bajo (CU) tomamos la pareja ordinaria simultánea $\rho,\rho+\delta$ en un compacto interior. Usamos los perfiles $h^-,h^+$ en ese orden, y la diferencia no decreciente $D=h^- -h^+$. Las dos alturas se reanclan por separado en una fila fija al tiempo $-T$ antes de consultar los relojes posteriores. Se propagan esas anclas en la losa. La estacionariedad se refiere a los gradientes o a los perfiles reanclados y los niveles aditivos no intervienen en las elecciones. Ponemos
$$
 n\ge1,\quad M\ge1,\quad R=Mn,\quad T=R^{3/2},\quad
 z=\delta\sqrt n,\quad \delta\sqrt R\le1 .
$$
Aquí $n,M$ son enteros. Tomamos $D_0$ suficientemente grande con $D_0/\sqrt R$ suficientemente pequeño y $W$ la ventana de filas de radio $C_0 D_0 R$ alrededor de $-cT$, $c=v'(\rho)$, con $C_0$ fijo grande. Sean
$$
 \begin{aligned}
 U&=\{\operatorname{osc}_W D(-T)>0\},\\
 G&=\{\text{ambos elegidos a cada entero de }[0,2R]
                \text{ a tiempo cero parten en }W\text{ a tiempo }-T\}.
 \end{aligned}
$$
Cada elegido es el inferior para su propia pendiente. Se tiene
$$
 \begin{aligned}
 \mathbb P(U)&\le C z\sqrt{D_0 M},\\
 \mathbb P(U\cap G^c)&\le C_q D_0^{-q} z\sqrt{D_0 M},\\
 \sup_{0\le x<R}\mathbb P\{Z_x>0,\ U^c\}
                  &\le C_q D_0^{-q} z\sqrt{D_0 M}\qquad(q>0),
 \end{aligned}
 \tag{RecorteRaro}
$$
donde $Z_x$ es la masa normalizada del bloque $(x,x+n]$ como en [comparadores](#capitulo-192). Los supremos sobre $x$ se toman en enteros.

La primera cota es (Corto) de [bloque](manuscrito_paisaje.md#capitulo-35). Para la tercera aplicamos (Fuera) a los elegidos exteriores del bloque con $t=T$. Si están en sus respectivos radios $D_0 R$ alrededor de sus características, ambos están en $W$ pues $\delta T\le R$ y $v'$ es localmente Lipschitz. Por (Rastro) el suceso positivo implica entonces $U$. Esto da la cota con el factor indicado.

Para la segunda, por orden en cada árbol basta probar los dos destinos extremos. Para cualquiera de las dos pendientes y cualquiera de estos destinos usamos (HaciaAtras) de [celdas §3](manuscrito_equilibrio.md#capitulo-7) con $t_0=T$, $a_0=D_0 R$. El fallo se cubre, salvo un nulo, por pruebas $E_j$ de sólo los relojes en $[-2^{j+1}T,0]$ con costos $\le C_p (2^{j/12}D_0)^{-p}$, para $j\ge0$ y cualquier $p>0$. Aplicamos (Raro) de [bloque §1](manuscrito_paisaje.md#capitulo-35) al suceso positivo **en $W$ al tiempo $-T$**, con horizonte $(2^{j+1}-1)T$ hacia su pasado. La prueba $E_j$ puede usar también el futuro de $-T$. Sólo se pide su cota condicional dado el pasado hasta $-2^{j+1}T$, aquí igual a la incondicional. Así
$$
  \mathbb P(U\cap E_j)
     \le C_p (2^{j/12}D_0)^{-p/2}
             \delta\sqrt{D_0 R+2^{2j/3}R+2^j\delta T}.
$$
Al sumar se obtiene (RecorteRaro). Se usaron $\delta T\le R$ y la constante uniforme de (Corto). La segunda línea controla incluso los destinos cuya discrepancia presente sea nula. Para ellos no serviría aplicar (Fuera) al bloque presente.

### 2. Dos comparadores con un pasado independiente

Fijemos $H\ge C_1 D_0$ con $H/\sqrt R$ suficientemente pequeño. En el tiempo $-T$ tomamos **otra pareja** ordinaria simultánea de pendientes $\rho\pm H/\sqrt R$, independiente del pasado original y de los relojes futuros. La hacemos evolucionar con los mismos relojes que la pareja original hasta cero. Su ley conjunta al final es estacionaria y es independiente de $U$. Dentro de cada par el orden se conserva. Entre pares no se presupone orden global.

Sea $\widehat G$ el suceso de que para cada destino de $[0,2R]$ los dos elegidos auxiliares parten en una ventana $\widehat W$ de radio $C_2 H R$ alrededor de $-cT$ y a lados estrictamente opuestos de $W$, el de mayor pendiente a la izquierda. Para constantes $C_1,C_2$ grandes,
$$
            \mathbb P(U\cap\widehat G^c)\le C e^{-d H^3}\mathbb P(U).
 \tag{Flancos}
$$
En efecto la distancia de las respectivas características a la central en el corte anterior es entre $\kappa H R$ y $\Gamma H R$ por (CU). Aplicamos (TuboLosa) de [losa §1](manuscrito_tasas.md#capitulo-109) a cada una en su propia dirección, en los dos destinos extremos, con parámetro $\epsilon H^2$ para $\epsilon$ fijo suficientemente pequeño. La independencia de la pareja auxiliar completa respecto de $U$ da el factor anunciado.

En $G\cap\widehat G$ los elegidos hacia **el mismo destino** quedan ordenados en todos los cortes, de izquierda a derecha,
$$
             \widehat h^+,\quad h^+,\quad h^-,\quad \widehat h^- .
 \tag{OrdenCuatro}
$$
Los dos internos están ordenados en el origen por el crecimiento de $D$. En efecto si el origen de $h^+$ estuviera más a la derecha, intercambiar las trayectorias no disminuiría la suma por ese crecimiento. Serían también óptimas en la otra asignación, contradiciendo la elección inferior para $h^+$. Los dos externos están ordenados por construcción en el origen. El orden se conserva porque las líneas no se pueden invertir sin encuentro y, hacia el mismo destino, un encuentro obliga a un sufijo común por el desempate inferior.

Para realizar consultas condicionales se recortan de antemano las dos entradas verdaderas a $W$ y las dos auxiliares a $\widehat W$. En $G\cap\widehat G$ se conservan todos los elegidos sin recorte en esos destinos. Las consultas desde las cuatro entradas recortadas tienen relojes frescos dado el pasado de las dos parejas. La afirmación no incluye condicionar en $G$ o $\widehat G$.

<a id="capitulo-194"></a>

## 194 · Ley relativa de los dos perfiles en una discrepancia rara

[Nota original](unidades/relativa.md) · [Índice](#índice-de-la-demostración)

### 1. Resultado

Bajo (CU), para $\rho,\rho+\delta$ en un compacto interior tomamos el par ordinario simultáneo de equilibrios, a tiempo y sitio fijos. Usamos $h^+$ para la pendiente mayor, $h^-$ para la menor y $s_n=\sqrt{\chi(\rho)n/2}$. Escribimos
$$
       X^\pm_x(j/n)=\frac{h^\pm_{x+j}-h^\pm_x+\rho j}{s_n},
       \qquad Z_x=X^-_x(1)-X^+_x(1),
$$
con interpolación lineal en $[0,1]$. Sea $z=\delta\sqrt n$ y
$$
    \Lambda_n=\exp\{(\log(2+n))^{1/40}\}.
$$
Para $f$ de módulo y constante Lipschitz a lo sumo uno en la pareja de perfiles con la norma máxima uniforme, ponemos
$$
 \begin{aligned}
 L&=B-W,\qquad M_0(u)=\sup_{0\le v\le u}W(v),\\
 c_0(f)&=\mathbb E\!\int_0^{M_0(1)} f(L,L+2(M_0-q)^+)\,dq ,
 \end{aligned}
$$
con $B,W$ brownianos estándar independientes en $[0,1]$. Entonces, para algún $e>0$ localmente uniforme y todo $0<z\le1$,
$$
 \boxed{\displaystyle
 \left| \frac{s_n}{\delta n}\,
      \mathbb E[f(X^+_0,X^-_0)\mathbf1_{\{Z_0>0\}}]-c_0(f)\right|
          \le C\big(\Lambda_n^{-e}+z^e\big).}
 \tag{Relativa}
$$
En particular si $p_n=\mathbb P(Z_0>0)$,
$$
 \left|\frac{p_n}{\delta\sqrt n}
             -\frac{2}{\sqrt{\pi\chi(\rho)}}\right|
          \le C\big(\Lambda_n^{-e}+z^e\big).
 \tag{CortoExacto}
$$
Al condicionar en $Z_0>0$ se obtiene con el mismo orden de error en distancia acotada Lipschitz la ley $c_0/c_0(1)$. Se admiten intervalos de pendientes arbitrariamente pequeños respecto de $n^{-1/2}$. El centrado en ambos perfiles usa la pendiente menor.

### 2. Parámetros de la comparación

Usamos [tres antepasados](#capitulo-190) con $\epsilon=1/8$ y margen $a<1/100$. Fijamos $0<\nu<\min(1/1000,a/20)$ y tomamos
$$
 \begin{aligned}
 M&=\left\lfloor\min(S^\kappa,z^{-1})\right\rfloor,
   & D_0&=M^\nu,\qquad H=M^{2\nu},\\
 R&=M n,\quad T=R^{3/2},& r&=M^{-1/5},\quad s=r^3T,
 \end{aligned}
$$
con $S,\kappa$ de [comparadores](#capitulo-192) para $n$ grande. Para $n$ o $M$ acotados las conclusiones resultan de (Corto) aumentando la constante. Suponemos que ambos superan umbrales fijos suficientemente grandes. Así $T\ge r^{-100}$ pues $S^\kappa=n^{o(1)}$. Además $\delta\sqrt R\le1$, $H\ge C_1 D_0$, $H/\sqrt R=o(1)$ y $C H\le r^{-a}$ para toda constante prefijada y $M$ suficientemente grande.

Aplicamos [ventana](#capitulo-193), con sus sucesos $U,G,\widehat G$ y sus dos equilibrios auxiliares. Denotamos su conjunción por $A$. La ley de los auxiliares a tiempo cero es independiente de $U$, que depende del pasado original hasta $-T$. En las unidades del bloque de longitud $n$ ponemos
$$
      l=\frac{2H}{\sqrt{2\chi M}},\qquad
      F(t)=f(X^+_x,X^-_x)\mathbf1_{\{Z_x>0\}}-c_l(f) Z_x,
                \qquad x=\lfloor n t\rfloor,\quad 0\le t<M .
$$
En el modelo auxiliar usamos la misma fórmula con los perfiles centrados también por $\rho$, y sombreros para $X,Z,F$. Aquí $c_l(f)$ es el coeficiente de [reflejado](#capitulo-191).

Queremos controlar la esperanza de $\int_0^M F(t)\,dt$ con su signo. Podemos introducir $\mathbf1_A$ a un costo en valor absoluto $\le C_q z M^{-q}$ para todo $q>0$. En efecto, uniformemente en cada $x$ indicado,
$$
 \mathbb P(Z_x>0,A^c)\le C_p z\sqrt{D_0 M}
                   \left(D_0^{-p}+ e^{-dH^3}\right)
$$
por (RecorteRaro) y (Flancos). Por (MasaCorta) de [bloque](manuscrito_paisaje.md#capitulo-35), $\mathbb E F(t)^2\le C z$. Aplicamos Cauchy–Schwarz y elegimos $p$ según $q$ y $\nu$ antes de integrar.

### 3. Una selección por intervalos

Usamos los cuatro árboles de las entradas recortadas a tiempo $-T$, y en cada uno leemos para cada destino $y$ de $[0,2R]$ la posición elegida a tiempo $-s$. Se pueden trasladar las filas por un entero próximo a $cT$ para usar (TresRamas) y (Cambios). En esas estimaciones el radio inicial en unidades de $\tau R$ es $O(H)$ y el de los destinos está acotado. Denotamos por $N$ la suma de sus cuentas de posiciones distintas. En $A$ hay acceso para todos los destinos y las elecciones coinciden con las originales. Definimos en ese suceso
$$
 E=\{t\in[0,M):\ \text{las dos posiciones de las entradas verdaderas en }
                           x=\lfloor nt\rfloor\text{ son distintas}\}.
$$
Es unión de a lo sumo $1+N$ intervalos, por orden en cada lista. Fuera de $A$ puede tomarse vacío.

Marcamos un $t$ si en alguna lista las posiciones hacia $x,x+n$ difieren o si hacia $x$ entre las cuatro listas hay tres o más posiciones distintas. Escribimos $B_t$ para esta condición en $A$. Entonces
$$
             F(t)=\mathbf1_E(t)\widehat F(t)\qquad
                        \text{en }A\setminus B_t .
 \tag{Copiar}
$$
En efecto hacia todos los destinos entre $x$ y $x+n$ cada lista tiene la misma posición de corte por monotonía. Si las dos verdaderas coinciden, las dos alturas tienen en todo el bloque los mismos incrementos, pues sólo difieren en el valor anterior a ese sitio de corte. Si son distintas, por (OrdenCuatro) y porque hay a lo sumo dos sitios, las posiciones de cada verdadera y su auxiliar del mismo signo coinciden. Se copian todos sus incrementos por la misma composición.

También en los bloques marcados tenemos en $A$
$$
                           0\le Z_x\le\widehat Z_x .
$$
En efecto para $x<y$ en la ventana, el elegido auxiliar de mayor pendiente hacia $y$ parte estrictamente a la izquierda del verdadero de mayor pendiente hacia $x$ y por tanto se encuentran. El intercambio en el encuentro da que el incremento auxiliar es menor o igual que el verdadero. Con las dos pendientes menores se usa el auxiliar hacia $x$ y el verdadero hacia $y$ para la desigualdad opuesta. Esto usa sólo los flancos en el corte inicial y vale en las dos lecturas de las marcas.

### 4. Pérdidas por los bloques marcados

Dados los dos pasados hasta $-T$, los cuatro datos recortados son deterministas para la losa fresca. Por (TresRamas) el costo de tres posiciones hacia $x$ es $\le C r^{3-1/8}$. Para el otro tipo de marca, en $A$ cada cambio de grupo en la lista de destinos aporta a lo sumo $n$ valores de $x$, es decir longitud a lo sumo uno en $t$. (Cambios) da un mayorante $N_*$ con esperanza condicional $\le C r^{-2-a}$ y fallo $\le C_p r^p$ en la prueba condicional para estos datos. Al promediar sin condicionar en las localizaciones,
$$
 \frac1M\int_0^M\mathbb P(B_t\mid U)\,dt
       \le C(r^{3-1/8}+M^{-1} r^{-2-a})+C_p r^p
       \le C M^{-23/40}.
$$
Si $U$ es nulo se omiten los términos que lo contienen. Por independencia de los auxiliares respecto de $U$, $\widehat Z_x$ tiene condicionalmente a $U$ su ley ordinaria con momentos acotados de todo orden fijo, por (EspP) y $l\le1$. En $A$ la diferencia de (Copiar) se acota por $C(1+\widehat Z_x)$ y se anula fuera de las marcas. Por Hölder con exponente $100$ para ese mayorante en el producto de la ley dada $U$ y el promedio en $t$,
$$
 \mathbb E\!\left[\mathbf1_A\int_0^M
         |F(t)-\mathbf1_E(t)\widehat F(t)|\,dt\right]
     \le C \mathbb P(U) M^{1-(23/40)(99/100)}
     \le C z M^{0.94}.
$$
Se usó $\mathbb P(U)\le C z M^{(1+\nu)/2}$.

### 5. Centrar sin fijar de antemano los intervalos

Tomamos $K=\lceil M^{0.45}\rceil$. En $A$ con $1+N\le K$, el módulo de $\int_E\widehat F$ se domina por el supremo de (Comparadores). Esta cota depende sólo de las salidas auxiliares, independientes de $U$. Su aporte en esperanza es a lo sumo
$$
 C\mathbb P(U)\left(\log(2M)\sqrt{K l M}+ S^{-\kappa}\right)
       \le C z M^{0.99},
$$
pues $l M\le C M^{1/2+2\nu}$. Para el resto usamos
$$
   \mathbb P(A,\ 1+N>K\mid U)
           \le C M^{(2+a)/5-0.45}+C_p r^p
           \le C M^{-0.048}
$$
por (Cambios) y Markov. Por la segunda cota de (Comparadores) y Cauchy–Schwarz dada $U$, el costo es $\le C\mathbb P(U) l M\, M^{-0.024}\le C z M^{0.99}$. Ninguna de estas pruebas requiere independencia de la selección respecto del par auxiliar.

Finalmente $\mathbb E\int_0^M F(t)\,dt=M\mathbb E F(0)$ por estacionariedad de la pareja verdadera y $\mathbb E Z_0=\delta n/s_n$. Hemos probado
$$
  \left|\mathbb E[f(X^+_0,X^-_0)\mathbf1_{\{Z_0>0\}}]
                 - c_l(f)\,\delta n/s_n\right|\le C z M^{-0.01}.
$$
Por (CoeficienteVisible), $|c_l(f)-c_0(f)|\le C M^{-1/2+2\nu}$. Como $S\ge \Lambda_n^{d}$ para algún $d>0$ localmente uniforme y $n$ grande, concluimos (Relativa). Usar $c_0(1)=\sqrt{2/\pi}$ da (CortoExacto), y el minorante de (Corto) permite dividir por la probabilidad sin perder el orden relativo.

<a id="capitulo-195"></a>

## 195 · Transición uniforme desde la primera masa hasta la escala crítica

[Nota original](unidades/uniforme.md) · [Índice](#índice-de-la-demostración)

### 1. Perfiles y átomo

Usamos las hipótesis de [relativa](#capitulo-194). Sea $A>0$ fijo y pongamos
$$
     N=2\chi(\rho)/\delta^2,\qquad l=\sqrt{n/N}
         =\frac{\delta n}{2s_n},\qquad
     Y^\pm(u)=X^\pm_0(u)+l u,\qquad 0\le u\le1 .
$$
Esto centra los dos perfiles por la pendiente media del par. Las unidades $\chi,\tau,\sigma$ y la dirección $c$ siguen evaluadas en la menor $\rho$. Para $0<l\le A$ usamos la definición integral de $c_l$ de [reflejado](#capitulo-191),
$$
  c_l(f)=\mathbb E\!\int_0^{M_l(1)} e^{-2l q}
              f(B-W-l\,\mathrm{id},B-W-l\,\mathrm{id}+2(M_l-q)^+)\,dq .
$$
Para cualquier $A$ fijo y algún $e>0$, uniformemente en ese rango y en los tests de (Relativa),
$$
 \left| \frac{\mathbb E[f(Y^+,Y^-)\mathbf1_{\{Z_0>0\}}]}{2l}
                       -c_l(f)\right|\le C_A\Lambda_n^{-e}.
 \tag{PerfilRelativo}
$$
Las constantes se toman locales uniformes en la pendiente. En particular con $S_0(x)=2(1+x)\Phi(-\sqrt x)-2\sqrt x\,\phi(\sqrt x)$ de (Cola) en [horizonte §4](manuscrito_paisaje.md#capitulo-33),
$$
          \big|p_n-(1-S_0(n/N))\big|
                           \le C_A\sqrt{n/N}\,\Lambda_n^{-e}.
 \tag{AtomoRelativo}
$$
En efecto $2l\,c_l(1)=1-S_0(l^2)$ por escala browniana. Este valor es comparable a $l$ para $0<l\le A$. Se puede por tanto normalizar (PerfilRelativo) como una ley de probabilidad condicional.

### 2. Solapar dos regímenes

Para $l\le\Lambda_n^{-d}$ con $d>0$ fijo, (Relativa) da (PerfilRelativo) para $n$ suficientemente grande. El cambio de centrado en los tests altera el cociente por $O(l)$ gracias a (Corto), y $c_l(f)-c_0(f)=O(l)$ por (CoeficienteVisible).


Para $l\ge\Lambda_n^{-d}$ volvemos al acoplamiento (ListaFuerte) a duración $(n/\tau)^{3/2}$ como en [comparadores §2](#capitulo-192). Usamos esta vez los índices $-l,0$. Al sumar la función $l\,\mathrm{id}$ a los dos miembros del par límite se obtiene la misma ley que para $-l/2,l/2$, por la fórmula de BSS. Con el mismo error de malla y la misma prueba del indicador para $t=0$ en aquella nota,
$$
       \left|\mathbb E[f(Y^+,Y^-)\mathbf1_{\{Z_0>0\}}]-2l\,c_l(f)\right|
                \le C_A \Lambda_n^{-d_0}
$$
para algún $d_0>0$. En efecto las derivas están acotadas y el costo de una masa en $(0,h]$ en las unidades de $s_n$ es $\le C_A h^b$ en OSBD por (PequenaPotencia) y $\le A h$ en la referencia por el exponencial independiente. La potencia $d_0$ es independiente de $d$. Se elige $0<d<d_0/2$ y se divide por $2l$. Los tamaños restantes se cubren por (Corto) aumentando las constantes.

### 3. Qué ley se identifica

Cuando $n\to\infty$ y $l\downarrow0$ la ley condicional de los dos perfiles se aproxima a $c_0/c_0(1)$, con error $\le C_A(l+\Lambda_n^{-e})$ para $l\le A$. Para la masa $Z_0$ la probabilidad límite en este régimen tiene densidad
$$
                       \sqrt{\pi/2}\,\Phi(-u/2),\qquad u>0 .
$$
En efecto para $c_0$ se integra $u=2(M_0(1)-q)$ en $0<q<M_0(1)$ y $\mathbb P(M_0(1)>u/2)=2\Phi(-u/2)$. El coeficiente para la normalización de probabilidad es $1/c_0(1)=\sqrt{\pi/2}$. Se recupera así la marca de [visibles §5](manuscrito_saltos.md#capitulo-184) observando un intervalo prefijado, aunque su longitud reescalada sea arbitrariamente pequeña.

<a id="capitulo-196"></a>

## 196 · El horizonte visto desde una unidad del aumento

[Nota original](unidades/palm_browniano.md) · [Índice](#índice-de-la-demostración)

### 1. Las dos mitades

Consideramos los procesos $L,U,Q,A$ de [reflejado](#capitulo-191) con $l>0$. Sus incrementos satisfacen
$$
           dL=dB+dQ-dA,\qquad dU=dB+dQ+dA.
$$
Sea $\theta_t F(u)=F(t+u)-F(t)$ para $u$ de ambos signos. Para una función continua acotada $\psi$ de la pareja en $[-b,b]$, $b>0$, y un intervalo determinista $I$ de longitud finita positiva, tenemos
$$
 \frac{1}{2l|I|}
     \mathbb E\int_I \psi(\theta_t L,\theta_t U)\,d(U-L)(t)
                     =\mathbb E\psi(\mathcal P_l).
 \tag{PalmBrowniano}
$$
La pareja $\mathcal P_l$ está anclada en cero. A cada lado se usan dos brownianos $B_\pm,W_\pm$ estándar independientes, con independencia de los cuatro, y para $u\ge0$ se pone
$$
  C_\pm(u)=B_\pm(u)-W_\pm(u)-lu,\qquad
  M_\pm(u)=\sup_{0\le v\le u}(W_\pm(v)+lv).
$$
La ley explícita es
$$
 \begin{aligned}
    \mathcal P_l(u)&=(C_+(u), C_+(u)+2M_+(u)),\\
    \mathcal P_l(-u)&=(C_-(u)+2M_-(u), C_-(u)).
 \end{aligned}
 \tag{DosMitades}
$$
La fórmula de la derecha define también $\mathcal P_0$. Al bajar $l$ a cero, usando los mismos brownianos, el cambio uniforme de las dos funciones en ese intervalo es a lo sumo $3 b l$.

### 2. Reversibilidad a tiempos deterministas

Hacia adelante desde $t$, dado $Q(t)=x$, el proceso es la reflexión en cero de $x-W_+(u)-lu$, con regulador
$$
       A(t+u)-A(t)=(M_+(u)-x)^+ .
$$
Su densidad estacionaria es $2le^{-2lx}$. Verificamos balance detallado. Sea $p_s$ la densidad gaussiana centrada de varianza $s$. En tiempo $s$, para llegar a $y>0$ desde $x>0$, la parte sin reflexión tiene densidad
$$
    e^{-l(y-x)-l^2s/2}\big[p_s(y-x)-p_s(y+x)\big].
$$
La parte con regulador $a>0$, en $dy\,da$, tiene densidad
$$
       e^{-l(y-a-x)-l^2s/2}
                     \frac{2(x+y+a)}{s}p_s(x+y+a).
$$
En efecto, primero sin deriva se refleja en $-a$ y se deriva respecto de $a$ con posición final libre fija, sustituyendo después esa posición por $y-a$. A continuación se inclina por el desplazamiento libre para poner deriva $-l$. Ambas expresiones multiplicadas por $e^{-2lx}$ son simétricas en $x,y$. Las fórmulas no dejan átomos en la posición final, por la densidad del mínimo y el extremo y la probabilidad nula de terminar en el mínimo.

Por la propiedad de Markov y ese balance, dado $Q(t)=x$, la trayectoria pasada invertida y la futura de $Q$ son independientes con la misma transición desde $x$. Para recuperar en la parte pasada el regulador con signo de tiempo invertido verificamos que se lee en la trayectoria de $Q$.

### 3. Aproximar el aumento por tiempo de ocupación

Para $\epsilon>0$ tomamos $g_\epsilon(x)=(\epsilon-x)_+^2/(2\epsilon)$ en $x\ge0$. Tiene derivada continua y absolutamente continua en compactos, $g_\epsilon'(0)=-1$ y segunda derivada $\epsilon^{-1}\mathbf1_{\{x<\epsilon\}}$ casi en todas partes. Por Itô en $dQ=-dW-l\,dt+dA$, sobre un intervalo compacto de origen $t_0$,
$$
 \frac1{2\epsilon}\int_{t_0}^{t}\mathbf1_{\{Q(v)<\epsilon\}}\,dv
              \longrightarrow A(t)-A(t_0)
$$
uniformemente en $t$ en segunda norma. En efecto el término de borde es $\le\epsilon$, y la martingala y la deriva de $g_\epsilon'$ tienen segundos momentos de sus supremos acotados por $C_{l,I}\mathbb P(Q(0)<\epsilon)$ por Doob, isometría y Cauchy–Schwarz. La fórmula de Itô se puede aplicar por aproximación suave extendiendo la misma parábola a la izquierda de cero. En el punto $\epsilon$ el conjunto de tiempos de igualdad tiene medida nula por estacionariedad.

Esto identifica $A(t)-A(t-u)$ como el mismo funcional de ocupación de la parte pasada invertida que $A(t+u)-A(t)$ para la futura. Se puede, por ejemplo, tomar una subsucesión con convergencia uniforme casi segura en ambas mitades a cada $t$ fijo. La conclusión condicional del §2 vale para casi todo $x$ en la ley exponencial, con las dos copias del regulador también incluidas. Los incrementos de $B$ alrededor de $t$ son independientes de todo esto.

Para integrar una función acotada continua de las trayectorias trasladadas contra $dA(t)$ en $I$, podemos sustituir esta medida por $\mathbf1_{\{Q(t)<\epsilon\}}\,dt/(2\epsilon)$ y tomar límite de esperanzas. En efecto las primitivas convergen uniformemente en probabilidad y el integrando es casi seguramente continuo en $t$, con masas de las medidas acotadas en segunda norma. A cada $t$ determinista, condicionado en $Q(t)<\epsilon$, usamos la descripción con $x<\epsilon$ en las dos mitades. Acoplando con $x=0$ en ambas por los mismos brownianos, los reguladores cambian a lo sumo $\epsilon$ y los incrementos de $Q$ a lo sumo $\epsilon$. Cuando $x=0$ el incremento hacia adelante de $Q$ es $M_+-W_+-l\,\mathrm{id}$ y el de $A$ es $M_+$. Hacia el pasado se usa la otra copia para $Q$, con incremento de $A$ igual a $-M_-$. Se obtiene (DosMitades). Finalmente $\mathbb P(Q(t)<\epsilon)/(2\epsilon)\to l$ y $d(U-L)=2\,dA$. Esto prueba (PalmBrowniano).

<a id="capitulo-197"></a>

## 197 · Palm por unidad en OSBD

[Nota original](unidades/unidad.md) · [Índice](#índice-de-la-demostración)

### 1. Ley y convergencia

Suponemos (CU) y tomamos la pareja de [transición uniforme](#capitulo-195). Escribimos $\omega_i=\eta_i^{\rho+\delta}-\eta_i^\rho$ para la masa en el sitio $i$ y definimos
$$
                    d\mathbb P^{\rm u}=\frac{\omega_0}{\delta}\,d\mathbb P.
$$
Aquí se pondera por la masa. El condicionamiento en $\omega_0>0$ es la ley de Palm por sitio, en general distinta. Para sitios enteros $j$ de ambos signos se toman
$$
   Y^\pm_n(j/n)=
    \frac{h^\pm_j-h^\pm_0+(\rho+\delta/2)j}{s_n},\qquad
   s_n=\sqrt{\chi(\rho)n/2},\qquad l=\delta n/(2s_n).
$$
Interpolamos linealmente. Bajo $\mathbb P^{\rm u}$ y uniformemente en $0<l\le A$ fijo, en cada $[-b,b]$ la distancia acotada Lipschitz verifica
$$
   d_{\rm BL}\big(\operatorname{Ley}_{\rm u}(Y^+_n,Y^-_n),
                    \operatorname{Ley}(\mathcal P_l)\big)
           \le C_{A,b}\Lambda_n^{-e}
 \tag{Unidad}
$$
para algún $e>0$, localmente uniforme en la pendiente. La pareja explícita [DosMitades](#capitulo-196) tiene dos lados independientes, con intercambio de los papeles al invertir el espacio. Si $n\to\infty$ y $\delta\sqrt n\to0$ el límite en compactos es $\mathcal P_0$. Por ejemplo, las masas normalizadas en $(0,n]$ y en $(-n,0]$ en este régimen convergen conjuntamente bajo $\mathbb P^{\rm u}$ a dos copias independientes de $2|Z|$ con $Z$ normal estándar. Aunque la segunda cuenta incluya el sitio de observación, la aplicación a los perfiles es continua en norma uniforme.

### 2. Una medida finita anterior al sesgo

Probamos primero $b=1$. En $[0,3]$ usamos la pareja $Y_n=(Y^+_n,Y^-_n)$ en la ley ordinaria y la pareja browniana $(L,U)$ de [reflejado](#capitulo-191) con ese $l$. Para una pareja $P=(P_1,P_2)$ pongamos $D=P_2-P_1$. En las dos leyes $D$ es no decreciente, $D(0)=0$. Sean $\mu_n,\mu_l^*$ las leyes respectivas restringidas a $D(3)>0$ y divididas por $2l$. Tienen masas totales y segundos momentos de $D(3)$ acotados uniformemente en el rango. Para OSBD se usa (Corto) y (MasaCorta) de [bloque](manuscrito_paisaje.md#capitulo-35) a tamaño $3n$, o (EspP) cuando $\delta\sqrt{3n}>1$. En la referencia se integra el exponencial como en [reflejado §1](#capitulo-191), hasta el máximo de $W(u)+lu$ para $0\le u\le3$, de momentos acotados. Por (PerfilRelativo) a tamaño $3n$,
$$
            d_{\rm BL}(\mu_n,\mu_l^*)\le C_A\Lambda_n^{-e_0}.
$$
En efecto el cambio de escala de la entrada multiplica los perfiles por $\sqrt3$ y pasa del argumento $u$ a $u/3$, el parámetro en la fórmula para la unidad es $\sqrt3\,l$ y ambas medidas se multiplican por $\sqrt3$. La misma correspondencia en la referencia es escala browniana.

La normalización buscada se lee en el intervalo central. Para un test $\psi$ de módulo y constante Lipschitz a lo sumo uno sobre parejas en $[-1,1]$, se tiene exactamente
$$
 \mathbb E^{\rm u}\psi(Y_n)=
 \int\sum_{j=n+1}^{2n}
   \psi(\theta_{j/n}P)\,[D(j/n)-D((j-1)/n)]\,d\mu_n(P)
$$
por traslación de la pareja de gradientes, pues la diferencia de cada celda es $\omega_j/s_n$ y $2l=n\delta/s_n$. En la referencia la integral contra $\mu_l^*$ de
$$
                 \int_{(1,2]}\psi(\theta_t P)\,dD(t)
$$
da $\mathbb E\psi(\mathcal P_l)$ por (PalmBrowniano). Fuera de la restricción de ambas medidas la diferencia $D$ es constante en toda la ventana y ninguna suma o integral pierde contribuciones.

### 3. Error en las integrales

Tomamos $h=\Lambda_n^{-e_0/6}$ para $n$ grande. Partimos $[1,2]$ en $O(1/h)$ intervalos de longitud $\le2h$ con puntas en la malla $1/n$, usando que $1/n=o(h)$. En cada trozo $(u,v]$ usamos el test en el extremo derecho y como peso $D(v)-D(u)$. El error de esta aproximación en cada ley está acotado por la integral de
$$
             2 D(3)\min(1,\operatorname{osc}_{2h}P),
$$
donde el módulo es el máximo de las dos oscilaciones sobre parejas de puntos a distancia $\le2h$ en $[0,3]$. Esto vale también para la suma discreta pues respetamos sus nodos. Bajo $\mu_l^*$ el costo en medida de $\operatorname{osc}_{2h}P>h^{1/4}/2$ es $\le C_{A,p} h^p$ para cada $p>0$. En la representación por el exponencial del §2 se integra en la altura inicial sobre un intervalo de largo a lo sumo el máximo con deriva en $[0,3]$. Los incrementos del aumento se acotan por las oscilaciones de $W+l\,\mathrm{id}$ en cada intervalo. Se usa reflexión, unión sobre $O(1/h)$ celdas y Cauchy–Schwarz para el factor de longitud. Para $\mu_n$ al umbral $h^{1/4}$ basta sumar $C_A h^{-1/4}\Lambda_n^{-e_0}$ por un corte Lipschitz del módulo. Por las cotas de segundo momento el error total en las dos leyes es $\le C_A h^{1/4}$.

En la suma gruesa truncamos los pesos a $[0,h^{-1}]$. El costo en cada ley es $\le \int D(3)\mathbf1_{\{D(3)>h^{-1}\}}\le C_A h$. La suma truncada tiene norma acotada Lipschitz $\le C h^{-2}$ en el espacio de parejas, ya que cada $\theta_t$ tiene norma a lo sumo dos y la diferencia de incrementos tiene norma a lo sumo cuatro. Comparando por §2 se obtiene (Unidad) en $[-1,1]$.

Para $b$ arbitrario aplicamos este resultado con $n'=k n$, $k\ge\max(1,b)$ entero fijo. Se multiplican los perfiles por $\sqrt k$ y se usa el argumento $u/k$. El parámetro $\sqrt k\,l$ corresponde exactamente por escala browniana a $l$ tras este cambio. Las unidades de la ley $\mathbb P^{\rm u}$ no dependen del tamaño usado en el perfil. Esto da la afirmación.

<a id="capitulo-198"></a>

## 198 · Una discrepancia rara en el corte temporal

[Nota original](unidades/tiempo.md) · [Índice](#índice-de-la-demostración)

### 1. Transporte con costo relativo

Bajo (CU), en el equilibrio ordinario de la recta y para pendientes $\rho,\rho+\delta$ en un compacto interior, escribimos $h^-,h^+$ respectivamente para las dos alturas, con nivel fijado en el sitio cero a tiempo cero. Sea
$$
 \begin{gathered}
     D_i(s)=h^-_i(s)-h^+_i(s),\qquad c=v'(\rho),\qquad
     s_n=\sqrt{\chi(\rho)n/2},\quad l=\delta n/(2s_n),\\
     r=\rho+\delta/2,\qquad
       Y^\pm(i,s)=h_i^\pm(s)-h_0^\pm(0)+ri-v(r)s .
 \end{gathered}
$$
En esta nota $n\ge1$ es entero, $0<l\le A$ con $A$ fijo. Las constantes son locales uniformes en la pendiente y admiten dependencia de $A$. No se pone cota inferior a $\delta$.

Sea $B\ge2$ fijo y sea $E$ la presencia de una discrepancia espacial a tiempo cero en $[-Bn,Bn]$. Dados $0<\epsilon<1/12$ y $p>0$, hay un evento bueno cuyo complemento intersectado con $E$ cuesta $\le C_{B,p,\epsilon} l n^{-p}$. En el evento bueno, para todos los enteros $|i|\le Bn$ y reales $0\le s\le Bn/c$,
$$
  \begin{aligned}
    D_{\lfloor i-cs-w\rfloor}(0)&\le D_i(s)
                            \le D_{\lceil i-cs+w\rceil}(0),\\
    |Y^\pm(i,s)-Y^\pm(j,0)|&\le C n^{1/3+\epsilon}
                        \qquad(|j-i+cs|\le w),\qquad
                             w=n^{2/3+\epsilon}.
  \end{aligned}
 \tag{TransporteRaro}
$$
Se toma $n$ suficientemente grande. Son lecturas crudas y las cotas valen también para límites temporales por izquierda, ampliando el margen de la primera si hace falta en redondeos. El evento se construye con margen estricto para evitar esa ampliación.

El punto delicado es que una excepción absoluta de costo $n^{-p}$ puede ser mucho más probable que $E$. Emplearemos (Raro) y (Corto) de [bloque §1](manuscrito_paisaje.md#capitulo-35). Si una prueba de fallo $F$ depende sólo de los relojes desde $-t$ en adelante, $t$ suficientemente grande y determinista, estas estimaciones dan
$$
           \mathbb P(E\cap F)
            \le C_B\, l\sqrt{\mathbb P(F)}
                      \sqrt{1+(t^{2/3}+\delta t)/n}.
 \tag{PruebaRara}
$$
En efecto la condición exigida dado el pasado hasta $-t$ es la probabilidad ordinaria de la prueba, y el bloque de $E$ se escribe con sus dos puntas enteras. Para un suceso de los relojes del futuro desde cero basta independencia y $\mathbb P(E)\le C_B l$.

### 2. Orígenes y oscilación de la entrada

Primero miramos todos los tiempos físicos enteros $n^{1/6}\le m\le Bn/c+1$. Para las dos pendientes y cada fila indicada, a tiempo cero todos los orígenes de óptimos hacia $(i,m)$ están en $i-cm\pm w/4$ con el costo requerido. En efecto usamos (HaciaAtras) de [celdas §3](manuscrito_equilibrio.md#capitulo-7) desde el destino con duración inicial $m$ y radio
$$
                   a_0=\epsilon_1 n^{\epsilon/2}m^{2/3}.
$$
La constante $\epsilon_1>0$ se toma fija y $a_0/m\to0$ uniformemente pues $\epsilon/2<1/18$. La corrección de centro es $O(\delta m)=O_A(\sqrt n)$ en toda la caja. Cada infracción se cubre por pruebas de los relojes desde $m-2^{k+1}m$ con costos $\le C_q (2^{k/12}n^{\epsilon/2})^{-q}$, $k\ge0$, de orden arbitrario. Usando (PruebaRara) con $t=2^{k+1}m$ la raíz final de esa cota cuesta a lo sumo $C_{A,B}2^{k/2}$. Podemos sumar en $k$ y en la lista de $O_B(n^2)$ consultas eligiendo $q$ grande. Para tiempos enteros menores basta el cono de Poisson de [espera §3](manuscrito_saltos.md#capitulo-187), que desde cada fila tiene radio $\le 3 n^{1/6}$ para todos esos tiempos, con excepción exponencial en $n^{1/6}$ independiente de $E$. Por (Entre) de [transporte §1](manuscrito_paisaje.md#capitulo-34) y monotonía de $D$ en tiempo se obtiene la primera cota de (TransporteRaro).

Pedimos además que en $|j|\le(2B+3)n$ el perfil $Y^\pm(j,0)$ oscile a lo sumo $C n^{1/3+\epsilon}$ entre cualesquiera dos filas a distancia $\le 3w+5$. Usamos (Oscilación) de [celdas §3](manuscrito_equilibrio.md#capitulo-7) en ventanas de longitud $L=\lceil 8w\rceil$ con parámetro $z=n^{\epsilon/2}$. Se usan $O_B(n)$ ventanas con centros enteros que cubren todas esas parejas. La corrección del centrado por la pendiente de cada perfil a $r$ cuesta $O(\delta w)$, menor que el umbral. Las pruebas de fallo se miden en los últimos $t=2^{k+1} z L^{3/2}$ con costos $\le C_q z^{-q}2^{-kq}$. En (PruebaRara) el último factor se acota por $C_B n^2 2^{k/2}$, suficiente para la suma. Esto da la oscilación anunciada.

### 3. Alturas

Para los tiempos enteros $m\ge n^{1/6}$ de §2 usamos el piso desde $j_0=i-\lfloor cm\rfloor$ y el techo de origen libre
$$
       W_m^i(r)=\max_j\{H_{0,m}(j,i)+r(i-j)\}.
$$
Uniformemente en la lista, con costo $\le C_p n^{-p}$ para cada $p$ y usando sólo el futuro,
$$
  -C n^{1/3+\epsilon}
      \le H_{0,m}(j_0,i)+r(i-j_0)-m v(r)
      \le W_m^i(r)-m v(r)\le C n^{1/3+\epsilon}.
$$
Para el techo usamos (UC) de [coeficiente §1](manuscrito_equilibrio.md#capitulo-23) con parámetro $n^{-1/3}$. Para el piso usamos [F, (Pu)](../../notas/F/OSBD_Bernstein_apertura.md) a potencia tres en la característica de $\rho$, con sus momentos de todo orden y la excepción de falta de acceso exponencial en $m$. En (Pu) se usa (PresionFinal) con constante $M$ fija y parámetro mínimo $b=\kappa n^{-1/3}$, donde $\kappa$ se toma pequeño para que $M m b^3\le1$ en toda la lista, con margen de velocidad fijo en un compacto ampliado. El cambio a $r$ cuesta $O(1+m\delta^2)$ por (CU). Para tiempos menores sólo necesitamos el techo y el piso vertical de premio no negativo, a costo en el centrado de $O(n^{1/6})$. En el máximo de cada equilibrio comparamos los valores $Y^\pm(j,0)$ de los orígenes óptimos y del piso con el de la fila consultada, usando §2. Así se obtiene la cota de alturas a tiempos enteros, con margen para mover $j$ unas pocas filas. Se pasa a tiempos reales por monotonía de las alturas sin centrar y costo acotado de la corrección temporal. Esto demuestra (TransporteRaro).

### 4. Sustituir la presencia de una discrepancia

Sea $t>0$, $n=\lfloor ct\rfloor\ge1$, $l$ como antes. Comparemos los dos eventos
$$
   E_n=\{D_n(0)>D_0(0)\},\qquad
   F_t=\{D_n(t)<D_n(0)\}.
$$
El primero dice que hay masa en $(0,n]$ a tiempo cero. El segundo pide el primer envío discrepante en la fila $n$ antes de $t$ o en $t$. Para $0<\epsilon<1/12$,
$$
            \mathbb P(E_n\mathbin{\triangle}F_t)
                   \le C_{A,\epsilon} l\,n^{-1/3+\epsilon}.
 \tag{MismaPresencia}
$$
En efecto fijemos $B$ grande. Fuera del evento $E$ de §1 la contribución de $F_t$ es exponencialmente pequeña con el factor $l$. Como en [espera §3](manuscrito_saltos.md#capitulo-187), si hay un evento debe haber masa a la entrada en $(n-P_t,n]$, con $P_t$ Poisson independiente de la entrada. Fuera de $E$ se requiere $P_t>Bn$, por lo cual basta por (Corto)
$$
       C\delta\,\mathbb E[\sqrt{P_t}\,\mathbf1_{\{P_t>Bn\}}]
                                          \le C_B l e^{-d_B n}.
$$
Tomamos $B>4/\inf c$ con el ínfimo en el compacto. Dentro de $E$ aplicamos (TransporteRaro). Para $m=\lceil w\rceil+3<n/2$ y $n$ grande queda
$$
       \{D_n(0)>D_m(0)\}\ \subset\ F_t\
                     \subset\ \{D_n(0)>D_{-m}(0)\}
$$
al restringir los tres sucesos al éxito de la banda. La misma inclusión vale para $E_n$. Así, con $p_j=\mathbb P(E_j)$ para el par de pendientes y manteniendo el significado espacial de $E_j$, el costo se acota por
$$
    C l n^{-2}+p_{n+m}-p_{n-m}\le C l n^{-2}+C m\delta/\sqrt n.
$$
Se usaron la concavidad discreta por [Palm](manuscrito_paisaje.md#capitulo-36) y (Corto), que acotan cada incremento desde $n-m$ por $p_{n-m}/(n-m)$. Esto prueba (MismaPresencia) para $n$ grande, y para $n$ acotado basta (Corto) y la misma cota con el cono sin restricción.

Por traslación la probabilidad de $F_t$ es $\mathbb P(\mathcal T_\delta\le t)$ de [transporte](manuscrito_paisaje.md#capitulo-34). Para $N=2\chi/\delta^2$ y $1\le t\le A N/c$ obtenemos, con $\Lambda_t=\exp((\log(2+t))^{1/40})$ y algún $e>0$,
$$
  \left|\mathbb P(\mathcal T_\delta\le t)-
                     \left(1-S_0(ct/N)\right)\right|
            \le C_A \sqrt{ct/N}\,\Lambda_t^{-e}.
 \tag{TiempoRelativo}
$$
En efecto se usa (AtomoRelativo) de [uniforme](#capitulo-195) con la cota adecuada para $l$. Pasar de $n$ a $ct$ en $S_0$ cuesta a lo sumo $C/\sqrt{n N}$ cuando $n\ge1$ por la derivada de (Cola). Para $t$ acotado, incluso si $n=0$, basta la cota superior con el cono y $1-S_0(x)\le C\sqrt x$. Se puede tomar el mismo $e$ para los dos tipos de esperas en el rango escrito. La constante es local uniforme en $\rho$.

El uso de la diferencia de dos probabilidades anidadas en (MismaPresencia) evita pagar la probabilidad de una masa en un intervalo aislado de ancho $w$, que sólo daría una ganancia de orden $(w/n)^{1/2}$.

<a id="capitulo-199"></a>

## 199 · Dos campos transportados bajo un condicionamiento de presencia

[Nota original](unidades/euler.md) · [Índice](#índice-de-la-demostración)

### 1. Una ley explícita para el par a tiempo cero

En [tiempo](#capitulo-198) tomamos $E_n$ o $F_t$ con $\lfloor ct\rfloor=n$ y $0<l=\delta\sqrt{n/(2\chi)}\le A$. Recordemos que $E_n$ pide masa en $(0,n]$ al inicio y $F_t$ algún envío discrepante de la fila $n$ en $(0,t]$. Dado $B\ge2$ entero, en $[-B,B]$ tomamos el par de entrada interpolado
$$
               P_n(x)=(Y^+(nx,0),Y^-(nx,0))/s_n .
$$
Como referencia a $l>0$ usamos el par $(L,U)$ de [reflejado §1](#capitulo-191) anclado en cero, condicionado en $U(1)-L(1)>0$. Denotemos por $\mathcal C_l$ esa ley. Entonces, en distancia acotada Lipschitz sobre los pares de perfiles con la norma uniforme,
$$
       d_{\rm BL}\big(\operatorname{Ley}(P_n\mid E_n),\mathcal C_l\big)
                                     \le C_{A,B}\Lambda_n^{-e}
 \tag{VisibleAmpliado}
$$
para algún $e>0$, con $\Lambda_n=\exp((\log(2+n))^{1/40})$. Esta referencia tiene extensión continua a $l=0$ sin invocar el máximo del browniano sin deriva en todo el pasado.

Para comprobarlo, sea $D_P=P_2-P_1$ para un par $P$. Consideremos en ambas leyes originales las medidas restringidas a $D_P(B)>D_P(-B)$ y divididas por $2l$, con reanclaje en cero. Sus masas son acotadas y su distancia acotada Lipschitz es $\le C_{A,B}\Lambda_n^{-e_0}$ por (PerfilRelativo) de [uniforme](#capitulo-195) a tamaño $2Bn$ y traslación. El cambio de parámetro es $l\mapsto\sqrt{2B}\,l$ y se multiplican ambas medidas por $\sqrt{2B}$. Se restan las dos alturas en el punto medio de los perfiles reescalados a longitud uno y se multiplica la altura por $\sqrt{2B}$. En la referencia son exactamente los cambios de escala brownianos del máximo con exponencial independiente.

En esas medidas pedimos además $D_P(1)>0$. Podemos probar primero con el factor continuo $\min(1,(D_P(1))^+/\theta)$. El costo de cambiar el indicador por ese factor es $\le C\theta^b$ para $0<\theta<1$ y algún $0<b\le1$, por (PequenaPotencia) de [masas pequeñas](manuscrito_saltos.md#capitulo-183) y (MasaReferencia) de [visibles](manuscrito_saltos.md#capitulo-184) en la subventana. En efecto el indicador de la ventana grande es redundante si la pequeña tiene masa positiva y el numerador tiene costo $\le C l\theta^b$ antes de dividir. La comparación de los tests multiplicados por el factor cuesta $\le C\theta^{-1}\Lambda_n^{-e_0}$. Se toma $\theta=\Lambda_n^{-e_0/2}$ y se normaliza por las masas resultantes, separadas de cero por (Corto) y (Cola) uniformemente en $0<l\le A$.

La medida de referencia en la ventana grande antes del segundo indicador es la imagen de
$$
       \mathbb E\int_0^{M_l(2B)} e^{-2lq}\,
                          \mathbf1_{\{(L,L+2(M_l-q)^+)\in\cdot\}}\,dq
$$
por la traslación de $[0,2B]$ a $[-B,B]$ y reanclaje. Aquí $M_l(u)=\sup_{0\le v\le u}(W(v)+lv)$ y $L=B_0-W-l\,\mathrm{id}$ con $B_0,W$ brownianos independientes. Esa medida converge en distancia acotada Lipschitz a la expresión con $l=0$, con error $O_B(l)$ por el mismo cálculo de [reflejado §1](#capitulo-191). El costo de quitar el segundo indicador con tolerancia $\theta$ sigue acotado por $C\theta$ a $l=0$. En efecto para el intervalo abierto de masas $(0,2\theta)$ se puede pasar por la desigualdad de abiertos y el mayorante uniforme del intervalo. Así el mismo argumento da convergencia de $\mathcal C_l$ al condicionar la expresión de deriva cero, incluso con error $O_B(\sqrt l)$. Las restricciones a distintas ventanas son compatibles por límite, lo que define $\mathcal C_0$.

### 2. Transporte y corrientes

Definimos $P_n(x,u)$ por los valores
$$
       P_n(x,u)=\frac{1}{s_n}
         \left(Y^+(\lfloor nx\rfloor,nu/c),Y^-(\lfloor nx\rfloor,nu/c)\right).
$$
En $u=0$ su interpolación espacial coincide con el par de §1. Bajo cualquiera de los dos condicionamientos, para $|x|\le R$, $0\le u\le R$ con $R$ fijo, tenemos
$$
      d_{\rm BL}\big(\operatorname{Ley}\big(P_n(\cdot,\cdot)\mid E_n\big),
                       \operatorname{Ley}\big(P(x-u)\big)\big)
                              \le C_{A,R}\Lambda_n^{-e},
                          \qquad P\sim\mathcal C_l ,
 \tag{EulerVisible}
$$
y lo mismo con $F_t$ en lugar de $E_n$. Se interpola bilinealmente desde las mallas de filas y tiempos físicos enteros, con norma uniforme. La diferencia uniforme respecto de las lecturas crudas tiende a cero con la misma tasa en esperanza truncada en uno.

En efecto elegimos $B>2R+4$ entero en §1 y en (TransporteRaro). En el éxito el par crudo y la interpolación distan a lo sumo $C n^{-1/6+\epsilon}$ del valor $P_n(x-u)$ del perfil inicial interpolado, pues tanto las filas adyacentes a la evaluación del argumento como sus correspondientes tiempos enteros caben en el margen de la segunda cota. La probabilidad del fallo dado $E_n$ es $\le C_p n^{-p}$ para todo $p$ al usar (Corto). La aplicación $P\mapsto P(x-u)$ tiene constante Lipschitz uno en la caja. Por (MismaPresencia) y $\mathbb P(E_n)\ge c_A l$, las dos leyes condicionadas de todo el ambiente difieren a lo sumo en $C n^{-1/3+\epsilon}$ en variación total para $n$ grande. Esto termina (EulerVisible).

En particular bajo $F_{n/c}$ el par de corrientes de la fila $n$, centradas por $v(r)s$, dividido por $s_n$ y leído en tiempos $s=nu/c$, $0\le u\le1$, se aproxima con esa tasa por
$$
                         P(1-u)-P(1).
$$
Al restar la segunda corriente de la primera obtenemos la masa acumulada de envíos discrepantes en esas unidades. Su referencia es $D_P(1)-D_P(1-u)$, de ley dada por
$$
       2\big(M_l(1)-q-(M_l(1-u)-q)^+\big)
$$
bajo la probabilidad proporcional a $\mathbb P(dW)\,e^{-2lq}\,\mathbf1_{\{0\le q<M_l(1)\}}\,dq$. Si $n\to\infty$ y $l\to0$ la ley límite al tiempo uno tiene densidad en $z>0$ igual a
$$
           \frac{\mathbb P(2|Z|>z)}{2\mathbb E|Z|},\qquad Z\sim N(0,1).
$$
En efecto a deriva cero se integra en $q$ desde cero hasta el máximo de ley $|Z|$. Esto es muestreo por presencia, distinto del sesgo por una unidad de [unidad](#capitulo-197).

### 3. Emparejar los soportes dentro del intervalo

Trabajamos a $t=n/c$. Sean
$$
 \begin{aligned}
   K_n&=\{i/n:1\le i\le n,\ D_i(0)>D_{i-1}(0)\},\\
   L_n&=\{cs/n:0<s\le n/c,\ D_n(s)<D_n(s-)\},\\
   K&=\operatorname{supp}\big(dD_P|_{[0,1]}\big),
                                     \qquad P\sim\mathcal C_l .
 \end{aligned}
$$
Se usa la distancia de Hausdorff en $[0,1]$, con distancia uno entre el vacío y cualquier conjunto no vacío y cero entre dos vacíos. Para cada uno de los condicionamientos de §2 existe un acoplamiento de los campos con la misma referencia tal que, simultáneamente,
$$
     \left\|P_n(x,u)-P(x-u)\right\|_{\rm caja}
               +d_{\rm H}(K_n,K)+d_{\rm H}(L_n,1-K)
                                               \le C\Lambda_n^{-e}
 \tag{SoporteVisible}
$$
salvo probabilidad $\le C\Lambda_n^{-e}$ para algún $e>0$. La primera cota es para la caja de §2 y se admiten las mediciones crudas. El conjunto de la referencia es no vacío casi seguramente.

Basta el condicionamiento en $E_n$ por (MismaPresencia) y acoplamiento maximal de las leyes condicionadas de todo el ambiente. Usamos primero (VisibleAmpliado) en el espacio polaco de los pares continuos. Para algún $a>0$ hay un acoplamiento tal que el error uniforme de los perfiles es $\le h=\Lambda_n^{-a}$ salvo costo $\le h$. En efecto ensayar una función lineal de la distancia a un cerrado, de uno a cero en radio $h$, da la desigualdad de Prokhorov a ese radio al elegir $2a<e$ de (VisibleAmpliado), y basta el teorema de Strassen. Se completa el resto del modelo dado el perfil. El argumento de §2 con (TransporteRaro) da la afirmación de alturas, ajustando constantes.

Partimos $[0,1]$ en $\lceil h^{-b/4}\rceil$ intervalos aproximadamente iguales con puntas en la malla de paso $1/n$. Escribimos $v=h^{b/4}$ para la escala del paso y $b\le1$ como en §1. En cada celda, abierta por la izquierda, los aumentos espaciales de las dos leyes difieren en $\le4h$ en el éxito. Por (PequenaPotencia) y (MasaReferencia) la probabilidad de un aumento en $(0,5h]$ en las respectivas unidades es, bajo los condicionamientos, a lo sumo
$$
                  C\left(\sqrt v\,(h/\sqrt v)^b+h\right)
$$
por celda, dividiendo por las probabilidades de presencia $\ge c_A l$. Se suma sobre $O(v^{-1})$ celdas, con costo $\le C h^{b/2}$. Las celdas de aumento positivo coinciden entonces y la distancia de los soportes es $\le C v$, porque la referencia es continua y una celda de medida positiva contiene soporte en su clausura. La unión de las clausuras de las celdas de aumento positivo cubre el soporte.

Por (Corto) en la ley original, dado $E_n$ podemos excluir toda masa inicial en las dos ventanas de radio $3v n$ centradas en las filas $0,n$ con costo $\le C\sqrt v$. En el éxito y con la primera banda de (TransporteRaro), las lecturas $D_n(s)$ quedan entre las de la entrada en $n-cs\pm (w+1)$. Un evento en la fila $n$ requiere masa dentro de $w+3$ filas del centro correspondiente, aplicando la banda a los dos lados de la marca. Recíprocamente para cualquier aumento en $i$ contado en $K_n$, en los dos instantes con centro $i\pm(w+3)$ los valores temporales se diferencian al menos en ese aumento. Ambos instantes entran en el intervalo porque $w+3=o(vn)$ y se han excluido las puntas. Hay un evento temporal entre ellos. De aquí $d_{\rm H}(L_n,1-K_n)\le (w+4)/n$. Esto concluye (SoporteVisible), bajando $e$ si es necesario.

<a id="capitulo-200"></a>

## 200 · El primer y el último desacuerdo de una ventana ocupada

[Nota original](unidades/extremos.md) · [Índice](#índice-de-la-demostración)

### 1. Las tres longitudes y la masa

Sea $P\sim\mathcal C_l$ de [Euler visible](#capitulo-199) y $K=\operatorname{supp}(dD_P|_{[0,1]})$. En esta nota se permite $l=0$ usando la extensión allí construida. Definamos
$$
           X=\min K,\qquad Y=\max K-\min K,\qquad
          Z=1-\max K,\qquad M=D_P(1)/2.
$$
Para $t,q>0$ y $a\in\mathbb R$ sean
$$
   f_a(t,q)=\frac{q\,e^{-(q-at)^2/(2t)}}{\sqrt{2\pi}\,t^{3/2}},
          \qquad g_a(t)=\frac{\phi(a\sqrt t)}{\sqrt t}
                                          -a\Phi(-a\sqrt t) .
$$
Recordemos $c_l(1)$ de [reflejado](#capitulo-191). La densidad conjunta, con $z=1-x-y$, es
$$
 \boxed{\displaystyle
     \mathbb P(X\in dx,Y\in dy,M\in dm)=
        \frac{2g_l(x) f_l(y,m) g_l(z)}{c_l(1)}\,dx\,dy\,dm ,
       \qquad x,y,z,m>0 .}
 \tag{ExtremosVisibles}
$$
Integrar en $m$ reemplaza $f_l(y,m)$ por $g_{-l}(y)$. En particular hay simetría entre los dos extremos. Cuando $l=0$,
$$
        (X,Y,Z)\sim\operatorname{Dirichlet}(1/2,1/2,1/2),
                \qquad M/\sqrt Y\ \text{es independiente de }(X,Y,Z)
 \tag{TresLongitudes}
$$
y $M/\sqrt Y$ tiene densidad $u e^{-u^2/2}$ en $u>0$.

Así, en OSBD con las hipótesis de [tiempo](#capitulo-198), condicionado en que en la fila $n$ haya un evento en $(0,n/c]$, la ley de la espera desde el inicio hasta el primero, el lapso desde el primero al último y la espera final, los tres divididos por $n/c$, junto con la masa total enviada **de discrepancia** dividida por $2s_n$, dista de la de $(Z,Y,X,M)$ a lo sumo $C_A\Lambda_n^{-e}$ en distancia acotada Lipschitz. Vale lo mismo en el bloque espacial $(0,n]$ condicionado en presencia, en el orden $(X,Y,Z,M)$ y usando la escala $n$ para las tres distancias. Se trata de afirmaciones conjuntas por (SoporteVisible), con cualquiera de los dos condicionamientos y convención arbitraria si la otra ventana está vacía, por (MismaPresencia). La continuidad Lipschitz de mínimo y máximo de un compacto no vacío para la distancia de Hausdorff y la lectura del precio en los dos extremos dan la tasa. En particular el régimen $n\to\infty$, $\delta\sqrt n\to0$ da (TresLongitudes). Para el cociente discreto que divide por la raíz del lapso puede asignarse cualquier valor a lapso cero, ya que $\mathbb P(Y=0)=0$ en el límite. La tasa afirmada es para el vector antes de tomar ese cociente.

### 2. Instante y valor de un máximo browniano

El primer cruce $\tau_q$ del nivel $q>0$ por $W(t)+at$ tiene en tiempos finitos densidad $f_a(t,q)$. En efecto para $a=0$ basta reflexión y al introducir la deriva se multiplica la densidad por $\exp(aq-a^2t/2)$ por el martingala exponencial detenido a horizonte acotado. Una integración gaussiana da
$$
      \int_0^\infty f_a(t,q)\,dq=g_{-a}(t),\qquad
      e^{-2a q} f_a(t,q)=f_{-a}(t,q).
$$
Para el máximo $M_a(b)=\sup_{0\le s\le b}(W(s)+as)$ se tiene por reflexión con deriva
$$
 \begin{aligned}
     \mathbb P(M_a(b)\le h)
       &=\Phi((h-ab)/\sqrt b)-e^{2ah}\Phi((-h-ab)/\sqrt b),\\
     \frac1h\mathbb P(M_a(b)\le h)&\longrightarrow 2g_a(b)
                                                  \qquad(h\downarrow0),
 \end{aligned}
$$
donde la convergencia es uniforme en compactos de $b>0$ a deriva fija.

Sea $T_a(b)$ el instante del máximo, único casi seguramente. En efecto para dos intervalos cerrados disjuntos con extremos racionales, permitiendo también $0,b$, los máximos no coinciden casi seguramente por el incremento independiente de densidad continua en la separación. Ambos extremos temporales se descartan por reflexión y reversión de incrementos. Para $0<y<b$ y $m>0$ la densidad en $dy\,dm$ de $(T_a(b),M_a(b))$ es
$$
                            2 f_a(y,m)g_a(b-y).
 \tag{MaximoConDeriva}
$$
Para verlo tomamos el mayor múltiplo $kh$ de $h$ por debajo del máximo y la primera visita a ese múltiplo. Si el múltiplo es positivo, su contribución a la ley del instante en $dy$ es exactamente
$$
               f_a(y,kh)\,\mathbb P(M_a(b-y)<h)\,dy
$$
por Markov fuerte. A paso tendiendo a cero el múltiplo y su tiempo tienden al máximo y a su instante, por continuidad y unicidad. Con tests continuos de soporte compacto en el abierto se pasa por sumas de Riemann usando la derivada de arriba. Como la pareja está en el abierto casi seguramente se obtiene la fórmula completa.

### 3. La primera visita y el resto del intervalo

En $[0,1]$ la ley buscada de la diferencia de perfiles es la imagen de
$$
         \frac{1}{c_l(1)}\mathbb P(dW)
                    \mathbf1_{\{0<q<M_l(1)\}}e^{-2l q}\,dq
$$
por el camino $2(M_l-q)^+$. Casi seguramente en esta ley, el primer punto de su soporte de aumento es $\tau_q$ y el último es el instante del máximo. Para la primera afirmación se usa que el movimiento a partir de la primera visita a $q$ toma valores mayores inmediatamente, por Markov fuerte a $q$ fijo e integración en $q$. La segunda se deduce de unicidad del máximo. El máximo sobre el tramo desde $\tau_q$ medido por encima de $q$ vale $M$.

Para $q>0$ fijo, al integrar el instante $x=\tau_q$ hasta uno, el tramo restante es un browniano con deriva $l$ de longitud $1-x$ a partir de ese nivel. Su máximo es positivo casi seguramente, de modo que ya se cumple la restricción $q<M_l(1)$. Por (MaximoConDeriva) la contribución es proporcional a
$$
          e^{-2lq} f_l(x,q)\,2 f_l(y,m)g_l(1-x-y)\,dx\,dq\,dy\,dm.
$$
La primera integral en $q$ da $g_l(x)$, lo que prueba (ExtremosVisibles). Para $l=0$, $g_0(t)=(2\pi t)^{-1/2}$ y $c_0(1)=\sqrt{2/\pi}$, luego la densidad de longitudes es $(2\pi\sqrt{xyz})^{-1}$ y la condicional de $M$ dado el triple es $(m/y)e^{-m^2/(2y)}$. Esto prueba (TresLongitudes). En el paso $l\downarrow0$ se puede usar directamente la convergencia de las densidades en variación total por convergencia puntual y conservación de sus masas.

<a id="capitulo-201"></a>

## 201 · Los intervalos sin discrepancias y un puente browniano

[Nota original](unidades/intervalos.md) · [Índice](#índice-de-la-demostración)

### 1. La partición por los puntos del soporte

Sea $K$ el conjunto cerrado de [extremos](#capitulo-200) en $[0,1]$, con $l\ge0$, tres longitudes $(X,Y,Z)$ y media masa $M$. Consideremos las componentes abiertas de
$$
                         (X,X+Y)\setminus K .
$$
Ordenamos sus longitudes en forma no creciente como $(V_i)_{i\ge1}$, con ceros si hace falta. Se tiene $\sum_i V_i=Y$ casi seguramente. La ley condicional de los tamaños y del cerrado interior tiene una construcción que, dados $Y,M$, no depende de $X,Z$ ni de $l$.

Usaremos la siguiente convención para la ley condicionada. Sea una nube de Poisson de puntos $(a,s)$ en $(0,m)\times(0,\infty)$ con intensidad
$$
                             da\,\frac{ds}{\sqrt{2\pi}s^{3/2}}.
$$
La suma $T(v)$ de las marcas $s$ hasta nivel $v$ es finita casi seguramente en $0\le v\le m$. Condicionamos en $T(m)=y$ por desintegración respecto de la densidad $f_0(y,m)$ de [extremos](#capitulo-200). Entonces para casi todo $(x,y,z,m)$ de (ExtremosVisibles),
$$
 \begin{aligned}
        K-X &\ \stackrel{\rm ley}{=}\ 
                        \overline{\{T(v):0\le v\le m\}},\\
        (V_i)_{i\ge1}&\ \stackrel{\rm ley}{=}\ 
                        \operatorname{ordenar}\{s:(a,s)\text{ en la nube}\}
 \end{aligned}
 \tag{PuentePositivo}
$$
con la misma nube condicionada y conjuntamente. La medida $dD_P/2$ se transporta en esta representación desde Lebesgue en $(0,m)$ por $v\mapsto X+T(v)$.

Para $l=0$, dado el triple de longitudes, la pareja
$$
             \left((V_i/Y)_{i\ge1},\, M/\sqrt Y\right)
 \tag{ParticionInterior}
$$
tiene la ley de las longitudes ordenadas de las excursiones de un puente browniano estándar en $[0,1]$ y su tiempo local en cero al final. En particular es independiente del triple y la primera marginal es $\operatorname{PD}(1/2,1/2)$, en la convención de [Pitman, §8, fórmulas (90)–(92)](https://arxiv.org/pdf/math/0210396#page=23). El segundo componente se puede recuperar casi seguramente del primero, como veremos en §4.

### 2. El inverso de los tiempos de récord

Después de la primera visita a $q$ de la representación de [extremos §3](#capitulo-200), el movimiento es un browniano fresco con deriva $l$ desde ese nivel. Para el movimiento fresco sea $\tau(v)$ la primera vez que supera $v\ge0$, usando el ínfimo y la versión continua por derecha en $v$. Para cada nivel fijo positivo coincide casi seguramente con la primera visita y $\tau(0)=0$. Las visitas son casi seguramente finitas pues $l\ge0$. Por Markov fuerte tiene incrementos estacionarios independientes en el nivel. Para $b\ge0$ la transformada es
$$
   \mathbb E e^{-b\tau(v)}
      =\exp\{-v(\sqrt{l^2+2b}-l)\}.
$$
Se obtiene por el martingala exponencial de parámetro $\sqrt{l^2+2b}-l$ detenido al visitar $v$, primero a tiempo acotado, y convergencia dominada por el valor del factor espacial en el nivel. Además
$$
    \sqrt{l^2+2b}-l=\int_0^\infty(1-e^{-bs})\,\nu_l(ds),\qquad
     \nu_l(ds)=\frac{e^{-l^2s/2}}{\sqrt{2\pi}s^{3/2}}\,ds .
$$
Basta derivar en $b>0$ e integrar desde cero. Así $\tau$ tiene la ley de la suma de marcas de una nube de Poisson de intensidad $da\,\nu_l(ds)$ hasta nivel $v$. En efecto la fórmula exponencial se obtiene primero con restricciones a cajas de intensidad finita y luego por monotonía. La suma pequeña es finita en intervalos de niveles acotados porque $\int_0^1 s\,\nu_l(ds)<\infty$, y las marcas grandes son localmente finitas en el nivel. La igualdad en ley se determina en los niveles racionales positivos por continuidad a derecha. La suma es estrictamente creciente porque la intensidad es infinita en cualquier intervalo no degenerado de niveles.

La longitud total de los saltos hasta nivel fijo $a$ es la suma completa $\tau(a)$, por lo que el complemento de los intervalos de salto tiene medida nula en la recta temporal, casi seguramente. Se agota por $a$ enteros, usando que $\tau(a)\to\infty$ casi seguramente. Para el horizonte restante $1-x$ podemos despreciar ese conjunto, porque el primer tiempo $x$ tiene una densidad e integramos el movimiento futuro fresco con ella. Hay por tanto un único punto $(m,s)$ de la nube cuyo salto contiene estrictamente $1-x$, es decir
$$
                     y=\tau(m-)<1-x<y+s .
$$
El máximo adicional es $m$. Por inversión monótona su medida de aumento es la imagen de Lebesgue en $(0,m)$ por $\tau$. En efecto hasta cualquier instante $b$ anterior al horizonte, los niveles que cruzaron hasta $b$ tienen longitud igual al máximo en ese instante. Por continuidad lateral y crecimiento estricto, el soporte es la clausura de los valores desde el cero hasta el límite izquierdo $y$. El complemento en $(0,y)$ son exactamente los intervalos abiertos de los saltos anteriores a $m$. Estos hechos incluyen el traslado por $X=x$ al volver a la ventana de observación.

### 3. La ley anterior al salto que cruza el extremo

En la fórmula de esperanza sumamos sobre el único salto que atraviesa el horizonte. Por la identidad de Campbell–Mecke para Poisson podemos integrar $(m,s)$ contra $dm\,\nu_l(ds)$ y usar la nube ordinaria hasta $m$ sin ese punto. La identidad para funciones no negativas de un punto y del resto de la nube se demuestra en una caja de intensidad finita condicionando en el exterior y en el número de puntos interiores. El factor de selección $k$ en la probabilidad de $k$ puntos deja la intensidad por la probabilidad de $k-1$ puntos. Se agota después por cajas para el punto sumado.

La integración de $q$ en la primera visita da $g_l(x)\,dx/c_l(1)$ como en [extremos §3](#capitulo-200). Para cada $m$ la suma anterior al salto tiene densidad $f_l(y,m)$ y el costo de integrar la marca de cruce es
$$
                   \int_{1-x-y}^{\infty}\nu_l(ds)=2g_l(1-x-y),
                                    \qquad y<1-x,
$$
por integración por partes. Se recupera exactamente (ExtremosVisibles), esta vez con el proceso anterior condicionado por la suma $y$. La nube posterior a $m$ no interviene. Para cada $m>0$ la ley de la nube de deriva $l$ en $(0,m)$ se obtiene de la de deriva cero por el factor
$$
                             \exp(lm-l^2 T(m)/2).
$$
Tiene media uno por la transformada de §2 a deriva cero. La fórmula exponencial aplicada a cualquier función simple no negativa en la nube da con ese factor la intensidad $da\,\nu_l(ds)$, lo que verifica la identidad de leyes sin truncamiento en las marcas pequeñas. El factor se cancela al fijar la suma y obtenemos (PuentePositivo). En las desintegraciones variables en $m$ también se puede pasar siempre a la nube de nivel uno por escala, como sigue.

### 4. La diversidad de las componentes

Para casi toda nube de deriva cero en $(0,m)$,
$$
       \sqrt u\,\#\{s>u\}\ \longrightarrow\ \sqrt{2/\pi}\,m
                                                 \qquad(u\downarrow0)
$$
contando las marcas. En efecto al parametrizar por su media $\sqrt{2/\pi}\,m/\sqrt u$ esta cuenta es un proceso de Poisson de tasa uno, por independencia en franjas de marcas. Se aplica su ley fuerte de los grandes números. Para cada $m$ la propiedad se preserva al condicionar por la suma para casi todo $y$, por lo tanto también en (PuentePositivo). Se obtiene así
$$
              \lim_{v\downarrow0}\sqrt v\,
                   \#\{i:V_i/Y>v\}
                        =\sqrt{2/\pi}\ M/\sqrt Y
                   \quad\text{casi seguramente}.
 \tag{Diversidad}
$$

Usamos [Pitman, §§5.3 y 8](https://arxiv.org/pdf/math/0210396#page=14) como referencia para las convenciones de Poisson–Dirichlet. Para evitar ambigüedad de escala al condicionar, comprobamos directamente las dos identificaciones de (ParticionInterior). En (51)–(54) de ese trabajo el exponente de Laplace de la suma estable es $\sqrt b$. Aquí el exponente a nivel uno es $\sqrt{2b}$. Por escala la suma de la convención con exponente $\sqrt b$ corresponde aquí a $T(m)/(2m^2)$, mientras que la lectura del tiempo local corresponde a $m/\sqrt y$.

### 5. Identificación por selección proporcional al tamaño

Fijemos las tres longitudes a $l=0$. Por (TresLongitudes), $m$ tiene densidad $(m/y)e^{-m^2/(2y)}$ dado el triple. A $m$ fijo, elegimos sucesivamente $k$ marcas sin reemplazo con probabilidad proporcional a su longitud entre las restantes. Sea $r_0=y$, $r_i=y-\sum_{j\le i}s_j$, $v_i=s_i/r_{i-1}$. Por la fórmula de Poisson de §3 repetida para puntos distintos, la densidad de las elecciones en las variables $s_i$ antes de mezclar $m$ es
$$
     \frac{f_0(r_k,m)}{f_0(y,m)}
       \prod_{i=1}^k \frac{m}{\sqrt{2\pi}\,r_{i-1}\sqrt{s_i}},
                   \qquad s_i>0,\quad r_k>0 .
$$
En efecto los $k$ puntos retiran esas marcas de la suma y la nube restante tiene densidad de suma $f_0(\cdot,m)$. Para mezclar, el término de las densidades junto con la densidad en $m$ da
$$
          (y/r_k)^{3/2}(m/y)e^{-m^2/(2r_k)} .
$$
El jacobiano en las $v_i$ es $\prod r_{i-1}$. Al integrar $m^{k+1}e^{-m^2/(2r_k)}$ resulta un múltiplo de $r_k^{(k+2)/2}$. Por tanto la densidad final es proporcional a
$$
        y^{1/2}r_k^{(k-1)/2}
                   \prod_{i=1}^k v_i^{-1/2} r_{i-1}^{-1/2}
             = \prod_{i=1}^k v_i^{-1/2}(1-v_i)^{(i-1)/2}.
$$
Las fracciones sucesivas independientes son $\operatorname{Beta}(1/2,(i+1)/2)$. Cada marca positiva acaba siendo elegida casi seguramente pues su probabilidad en cada turno previo es al menos su fracción inicial. Por tanto ordenar los productos $v_i\prod_{j<i}(1-v_j)$ da exactamente $(V_i/Y)$, lo que comprueba la identificación con $\operatorname{PD}(1/2,1/2)$ por su definición por fracciones independientes.

### 6. Identificación conjunta con el tiempo local

Sea $B$ un browniano estándar de origen cero y $L_b$ su tiempo local en cero, normalizado por la densidad de ocupación respecto de Lebesgue. Por Tanaka,
$$
                  |B_b|=\int_0^b\operatorname{sgn}(B_s)\,dB_s+L_b .
$$
El martingala continuo es un browniano por su variación cuadrática $b$, pues el conjunto de ceros tiene medida nula casi seguramente por Fubini. El término creciente $L$ es el regulador en cero, por lo que es el máximo corrido del opuesto de ese browniano. De hecho $L$ crece sólo en los ceros y debe mantener la suma no negativa, lo que determina ese máximo. El soporte de $dL$ es todo el conjunto de ceros casi seguramente. En cada intervalo abierto racional que contenga algún cero, desde la primera visita tras la punta izquierda hay crecimiento inmediato de $L$ por Markov fuerte y la ley del máximo. Se agota por tales intervalos.

El inverso continuo por derecha del tiempo local tiene pues la ley de §2 a deriva cero. Para toda prueba medible no negativa del tiempo, la longitud local y las longitudes ordenadas de las componentes internas entre ceros hasta ese tiempo, se puede integrar contra $dL_b$ o, por inversión, contra $dm$ en el inverso. Para $dm$ casi todo $m$, el inverso es continuo en $m$ y el instante $b$ es un cero, de modo que las componentes son las marcas anteriores en la nube de nivel $m$.

La esperanza de la medida $dL_b$ con el camino hasta $b$ es
$$
            \frac{db}{\sqrt{2\pi b}}\,
                  \operatorname{Ley}(\text{puente de }0\text{ a }0
                                                   \text{ de largo } b).
 \tag{OcupacionPuente}
$$
Para verificarlo tomamos $b$ en un intervalo compacto positivo y tests continuos acotados del tiempo y del camino parado en $b$ en un horizonte fijo mayor. Reemplazamos $dL_b$ por $(2\epsilon)^{-1}\mathbf1_{\{|B_b|\le\epsilon\}}db$. La ocupación y la continuidad conjunta del tiempo local dan convergencia casi segura débil de medidas. Las masas son uniformemente integrables por la cota de segundo momento que integra $C s^{-1/2}(t-s)^{-1/2}$ en $0<s<t$ en el horizonte, usando las densidades gaussianas. Por otra parte, condicionando en $B_b$ y haciéndolo tender a cero obtenemos la fórmula por continuidad de la interpolación lineal que se suma al puente. La igualdad de medidas se extiende a tests medibles. En particular se recupera el tiempo local final por el límite de ocupación del camino parado **hasta** $b$, no incluyendo el tramo constante posterior. Los ceros y las longitudes son medibles por los mínimos del módulo en intervalos racionales.

Comparando con la inversión, bajo el puente de largo $b$ la densidad de $m=L_b$ es $\sqrt{2\pi b}\,f_0(b,m)=(m/b)e^{-m^2/(2b)}$ y condicionalmente las longitudes tienen la ley de (PuentePositivo) a suma $b$. Esto vale para casi todo $b$ y basta escalar un puente de ese conjunto a longitud uno. En efecto en la nube de $(0,m)$ el cambio $(a,s)\mapsto(a/\sqrt b,s/b)$ da la nube de $(0,m/\sqrt b)$ y suma normalizada uno. Rigurosamente se puede desintegrar siempre la nube de $(0,1)$ respecto de su suma, usando $(a,s)\mapsto(a/m,s/m^2)$, de modo que sólo interviene el parámetro $b/m^2$ en la ley condicionada normalizada. Al variar $m$ con densidad positiva las excepciones en ese parámetro son nulas. El tiempo local del puente escala por la raíz del largo por la fórmula de ocupación. Usando $b=y$ en la mezcla de §5 resulta la afirmación conjunta de (ParticionInterior).

<a id="capitulo-202"></a>

## 202 · Convergencia de la lista completa de brechas

[Nota original](unidades/particion.md) · [Índice](#índice-de-la-demostración)

### 1. El resultado en OSBD

Tomemos las hipótesis y cualquiera de las dos leyes condicionadas de [Euler visible §3](#capitulo-199) y el acoplamiento (SoporteVisible). Una vez normalizada la ventana a longitud uno, escribimos $V^n$ para las longitudes de las brechas **entre** los puntos de discrepancia de $K_n$, ordenadas de mayor a menor y completadas con ceros. Análogamente $\widehat V^n$ usa los tiempos de $L_n$. Cuando haya menos de dos puntos se toman todos los términos cero. Sea $V$ la lista de [intervalos](#capitulo-201) para el mismo $K$ de ese acoplamiento. Entonces para todo $p>1/2$ y algún $e_p>0$,
$$
     \mathbb E\sum_{i\ge1}
                \left(|V_i^n-V_i|^p+|\widehat V_i^n-V_i|^p\right)
                              \le C_{A,p}\Lambda_n^{-e_p}.
 \tag{BrechasInteriores}
$$
Se usa $0<l\le A$, con uniformidad local en la pendiente. En particular, si $n\to\infty$ y $\delta\sqrt n\to0$, las dos listas tienden a una misma lista $Y\mathcal V$ en ley en $\ell^p$ para todo $p>1/2$. Para $p<1$ se usa la distancia suma de las potencias de orden $p$. Se tiene
$$
   \mathcal V\sim\operatorname{PD}(1/2,1/2),\qquad
   (X,Y,Z)\sim\operatorname{Dirichlet}(1/2,1/2,1/2),
 \tag{IntervalosOSBD}
$$
con independencia entre $\mathcal V$ y el triple. El límite es conjunto con las esperas de ambos extremos y la masa total de [extremos](#capitulo-200), que a través de (Diversidad) determina el coeficiente del número de brechas grandes de la lista límite al bajar el umbral. Se puede dividir cada lista por su propio lapso para obtener directamente $\mathcal V$ en el límite, con una convención arbitraria a lapso cero, pues $Y>0$ casi seguramente.

### 2. Una cota de conteo en todos los tamaños

Para cada lista $v$ en §1 normalizada por la longitud de la ventana completa, incluidos los dos condicionamientos y el límite continuo a $l=0$, se cumple
$$
            \mathbb E\#\{i:v_i>u\}\le C_A u^{-1/2}
                                 \qquad(0<u\le1).
 \tag{CuentaBrechas}
$$
En efecto esas brechas tienen puntas izquierdas separadas entre sí por más de $u$. Partimos $[0,1]$ en $\lceil 2/u\rceil$ celdas de longitud igual, y sumamos las probabilidades de presencia de algún punto en cada celda. Para el espacio discreto, con $k$ filas en una celda se paga a lo sumo $C_A\delta\sqrt k/l\le C_A'\sqrt{k/n}$ por (Corto) en la ley original, pues el costo de cualquiera de los dos condicionamientos es dividir por una probabilidad $\ge c_A l$ para $n$ grande. Se suma por Cauchy–Schwarz usando que el total de filas es $n$. Para el tiempo discreto en las marcas de OSBD, una celda de duración física $b$ tiene costo $\le C_A\delta\sqrt b/l$ por el cono de [espera §3](manuscrito_saltos.md#capitulo-187) y traslación. La suma es del mismo orden.

En el continuo con $l>0$ se usa antes del condicionamiento que la probabilidad de presencia en una celda de largo $d$ es a lo sumo $C_A l\sqrt d$ por (Cola) de [horizonte](manuscrito_paisaje.md#capitulo-33). El soporte no contiene los extremos deterministas casi seguramente por la misma cota en intervalos decrecientes. El caso $l=0$ se obtiene también del cambio de ley de §4.

### 3. De cercanía de cerrados a cercanía de longitudes

Sean dos cerrados no vacíos en $[0,1]$ a distancia de Hausdorff $\le h$. Sus listas de longitudes internas $v,w$ satisfacen $\sup_i|v_i-w_i|\le2h$. En efecto para una componente interna $(a,b)$ de longitud $>2h$ del primer complemento, $(a+h,b-h)$ no contiene punto del segundo cerrado. Queda dentro de una componente interna de éste porque hay puntos correspondientes a $a,b$ dentro de distancia $h$. Dos componentes distintas que superan el umbral dan componentes distintas, al quedar un punto del segundo cerrado entre las dos versiones recortadas. Esto acota el término de cada rango en un sentido y se invierten los papeles. La reflexión de un cerrado preserva su lista.

Por (SoporteVisible), con $h=C\Lambda_n^{-e}$, en el éxito se tiene esta cota para las dos listas discretas frente a $V$. Por (CuentaBrechas), para cada lista $v$,
$$
        \mathbb E\sum_i v_i^p\mathbf1_{\{v_i\le h\}}
                        \le C_{p,A}h^{p-1/2}
$$
sumando las capas diádicas bajo $h$. En el éxito y en los rangos donde alguna longitud supera $h$, multiplicamos el número de esos rangos por $(2h)^p$ y obtenemos el mismo orden en esperanza. En el fallo, de probabilidad $\le h$ ajustando constantes, basta usar la suma de longitudes $\le1$ en cada lista para acotar la suma de potencias de las longitudes mayores que $h$ por $\max(1,h^{p-1})$. Esto demuestra (BrechasInteriores).

### 4. Deriva que tiende a cero

La ley conjunta de $K$ y la función $D_P$ en $[0,1]$ para $0<l\le1$ difiere en variación total de la de deriva cero en a lo sumo $C l$. Usamos la representación de [extremos §3](#capitulo-200) teniendo ahora como variable canónica el movimiento $W$ ya con la deriva incorporada. Respecto de la ley a cero del par movimiento y umbral $q$, se multiplica por
$$
        \frac{c_0(1)}{c_l(1)}
                 \exp\{l W(1)-l^2/2-2l q\}.
$$
Se usa Cameron–Martin en el intervalo unitario. El cambio de la constante es $O(l)$ por [reflejado §1](#capitulo-191) y la diferencia con uno se integra a costo $O(l)$ por $0\le q\le\sup W$ y los momentos exponenciales del supremo en módulo del browniano. Así vale la afirmación por imagen medible. En particular (CuentaBrechas) se conserva al llegar a cero, por truncación de la cuenta o usando que es $\le 1/u$. Las convergencias de §1 se siguen de (BrechasInteriores), (SoporteVisible), esta estimación y (ParticionInterior) de [intervalos](#capitulo-201). No se afirma convergencia en variación total de las listas discretas al continuo.

El corte $p>1/2$ es necesario para que la lista límite pertenezca a $\ell^p$, por (Diversidad) y $M>0$. Esto también revela la escala crítica para sumar las raíces de las brechas.

<a id="capitulo-203"></a>

## 203 · Brechas largas en escalas intermedias

[Nota original](unidades/cuenta.md) · [Índice](#índice-de-la-demostración)

### 1. El número de brechas interiores

Bajo (CU) fijamos las dos pendientes $\rho,\rho+\delta$ en un compacto interior. Medimos la longitud $r$ de un intervalo en filas o en tiempo multiplicado por $c=v'(\rho)$, según estemos observando los sitios con discrepancia a tiempo cero o las marcas con envíos discrepantes en una fila fija. El origen del intervalo es ordinario. Escribimos para $r$ entero
$$
    Z_r=\text{masa total de discrepancia en el intervalo},\qquad
    M_r=\frac{Z_r}{\sqrt{2\chi(\rho) r}},
         \qquad l_r=\delta\sqrt{r/(2\chi(\rho))}.
$$
En espacio se usa $(0,r]$ y en tiempo $(0,r/c]$. Para la masa temporal se suman las diferencias de los envíos. Usamos $C_r(m)$ para el número de brechas de longitud estrictamente mayor que $m$ entre puntos consecutivos del intervalo, sin las dos brechas parciales de las puntas. Esta cuenta y la masa se anulan si el intervalo está vacío.

Para $n$ entero, $0<l_n\le A$ y todo $1\le m\le n$ real se tiene
$$
   \boxed{\displaystyle
     \mathbb E\left[\left|
         \sqrt{m/n}\ C_n(m)-\sqrt{2/\pi}\ M_n
                      \right|\ \middle|\ Z_n>0\right]
           \le C_A\left(\Lambda_m^{-e}+(m/n)^e\right)}
 \tag{CuentaIntermedia}
$$
para algún $e>0$, $\Lambda_m=\exp((\log(2+m))^{1/40})$. Las constantes son locales uniformes en la pendiente. Se aplica por separado en cada uno de los dos cortes sin suponer independencia entre brechas. A diferencia de pasar primero al límite de la partición y luego bajar el umbral, esta cota permite todo $m\to\infty$ con $m/n\to0$.

### 2. Una estimación en el continuo

Para la lista $V$ de [intervalos](#capitulo-201), sea $C(u)=\#\{i:V_i>u\}$. Bajo la referencia de presencia $\mathcal C_l$, con $M=D_P(1)/2$, se cumple
$$
              \left\|\sqrt u\, C(u)-\sqrt{2/\pi}\,M\right\|_2
                                      \le C_A u^{1/4}
                       \qquad(0<u\le1,\ 0\le l\le A).
 \tag{CuentaContinua}
$$
En efecto en la representación de [intervalos §2](#capitulo-201), dado el primer punto $x$, el movimiento fresco se detiene al horizonte $1-x$. En la nube de intensidad $da\,\nu_l(ds)$, la primera coordenada $M$ del salto que atraviesa ese horizonte es tiempo de parada en el parámetro de nivel. Vale esta afirmación para casi todo $x$, con la filtración usual, por $\{M\le b\}=\{\tau(b)>1-x\}$ salvo nulos. Tiene momentos de todo orden acotados uniformemente por los del máximo en duración uno.

La cuenta $N_u(a)$ hasta nivel $a$ de marcas de tamaño $>u$ es Poisson de tasa $\lambda_u=2g_l(u)$ de [extremos](#capitulo-200). El compensado $N_u(a)-\lambda_u a$ y su cuadrado menos $\lambda_u a$ son martingalas en la filtración de la nube completa, pues los incrementos en el nivel son independientes. Parando en $M\wedge k$ y usando Fatou al crecer $k$ se obtiene
$$
              \mathbb E|N_u(M)-\lambda_u M|^2\le\lambda_u\mathbb E M.
$$
El salto final sólo altera la cuenta interior en una unidad a lo sumo. Como $\lambda_u=\sqrt{2/\pi}\,u^{-1/2}+O_A(1)$ por la fórmula de $g_l$, resulta (CuentaContinua) tras integrar en $x$.

### 3. Una sola longitud de bloque

Para los dos tipos de intervalos se tiene
$$
       c_A l_r\le\mathbb P(Z_r>0)\le C_A l_r,\qquad
                      \mathbb E M_r^p\le C_{A,p} l_r \quad(p\ge1),
                     \qquad l_r\le A.
 \tag{MasaDosCortes}
$$
Para espacio es (Corto) y (MasaCorta) de [bloque](manuscrito_paisaje.md#capitulo-35), completando el rango $\delta\sqrt r>1$ con (EspP) y el desplazamiento determinista. Para tiempo y $r$ grande se usa además (MismaPresencia) de [tiempo](#capitulo-198). La cota inferior en $r$ acotado se obtiene por unión. En efecto eligiendo $r_0$ grande fijo para (TiempoRelativo), con $\delta$ suficientemente pequeña, la probabilidad de presencia en tiempo $r_0/c$ es al menos $k\delta$ y se cubre con $r_0$ segmentos de tiempo $1/c$. Para $\delta$ separada de cero se puede reducir a esa separación pequeña por orden de envíos. Para los momentos temporales se usa el cono independiente $P$ de media $r/c$ de [espera §3](manuscrito_saltos.md#capitulo-187). Por (Entre) la masa temporal está dominada por la masa de las $P$ filas de la entrada. Condicionando en $P=j$ el momento sin normalizar está acotado por
$$
             C_p\,\delta\sqrt j\,j^{p/2}
                                (1+(\delta\sqrt j)^{p-1})
$$
para $j\ge1$, por el cálculo espacial, usando directamente (EspP) para $\delta\sqrt j>1$. Para $j=0$ vale cero. Las cotas de momentos del Poisson dan (MasaDosCortes), incluida la cota superior de presencia temporal por el primer argumento del cono con (Corto).

Escribamos $h=C_A\Lambda_r^{-a}$ para la precisión de (SoporteVisible) de [Euler visible](#capitulo-199) con la probabilidad de fallo incluida, disminuyendo $a>0$ si es necesario. Para $4h\le u\le1/2$ en el éxito,
$$
       C(u+2h)\le C_r(ru)\le C(u-2h),\qquad |M_r-M|\le C h .
$$
Se usó el argumento determinista de [partición §3](#capitulo-202) y la lectura de las alturas en los extremos del intervalo, incluyendo la versión reflejada para el tiempo. Por (CuentaContinua), en norma uno, cada extremo multiplicado por $\sqrt u$ dista de $\sqrt{2/\pi}\,M$ en a lo sumo $C_A(u^{1/4}+h/u)$. En el fallo basta $C_r(ru)\le1/u$ y Cauchy–Schwarz para $M_r$ bajo presencia usando (MasaDosCortes). En conjunto
$$
  \mathbb E\big[|\sqrt u\, C_r(ru)-\sqrt{2/\pi}\,M_r|\mid Z_r>0\big]
                           \le C_A(u^{1/4}+h/u+\sqrt h).
 \tag{UnBloque}
$$

### 4. Sumar los bloques

Elegimos
$$
              R=\min(n,m\Lambda_m^{a/2}).
$$
Dividimos el intervalo de largo $n$ en $\lceil n/R\rceil$ bloques de longitudes enteras casi iguales $r_i$, cada una entre $R/3$ y $2R$ para $R$ grande. Podemos suponer $m$ grande y $m/n$ pequeño, de modo que $m/r_i\le1/2$ y $4C_A\Lambda_{r_i}^{-a}\le m/r_i$. Los demás casos se cubren por (CuentaBrechas) de [partición](#capitulo-202) y (MasaDosCortes). Los bloques se toman abiertos por izquierda y cerrados por derecha.

En cada bloque aplicamos (UnBloque) sin condicionar en los otros. El costo para la suma en la normalización de (CuentaIntermedia), al condicionar en que el intervalo total esté ocupado, se acota por
$$
     C_A\sum_i \sqrt{r_i/n}\frac{l_{r_i}}{l_n}
            \left((m/r_i)^{1/4}+\Lambda_{r_i}^{-a}r_i/m
                                          +\Lambda_{r_i}^{-a/2}\right).
$$
En efecto cada error sin condicionar se anula si su bloque está vacío. El factor exterior en la suma es $r_i/n$. Las masas se suman exactamente y las brechas que cruzan un corte son a lo sumo tantas como bloques ocupados, contando una por su bloque de partida. Su costo condicionado es $\le C_A\sqrt{m/n}\sum_i l_{r_i}/l_n\le C_A'\sqrt{m/R}$. Esto da (CuentaIntermedia), por ejemplo con $e=\min(1/4,a/8)$, pues $r_i\ge m$ y $r_i/m\le 2\Lambda_m^{a/2}$.

<a id="capitulo-204"></a>

## 204 · La raíz de la longitud en el exponente crítico

[Nota original](unidades/critico.md) · [Índice](#índice-de-la-demostración)

### 1. Un resto de orden uno para la suma aleatoria

Usamos [cuenta](#capitulo-203), con los dos tipos de intervalo y con la unidad de tiempo que convierte una duración física $b$ en longitud $cb$. Tomemos el condicionamiento $Z_n>0$ con $0<l_n\le A$. Para las longitudes $G_j$ entre puntos consecutivos del intervalo, sin contar las dos fracciones de las puntas, se tiene
$$
       \mathbb E\left[
        \sup_{1\le L\le H\le n}
        \left|
         \frac1{\sqrt n}\sum_{L<G_j\le H}\sqrt{G_j}
                    -\frac{M_n}{\sqrt{2\pi}}\log(H/L)
                    \right|\,\middle|\, Z_n>0\right]\le C_A .
 \tag{RaicesUniformes}
$$
El caso que toma **todas** las brechas internas también vale con el término principal $(M_n/\sqrt{2\pi})\log n$. Las constantes son locales uniformes en $\rho$. El mismo resultado con cualquiera de los dos condicionamientos de [Euler visible](#capitulo-199) vale para **ambas** listas de esa nota, usando la masa $M_n$ de cada una.

Para la prueba ponemos $D_n=\sqrt{2/\pi}\,M_n$, $R_n(u)=\sqrt{u/n} C_n(u)-D_n$. Por (CuentaIntermedia)
$$
       \mathbb E\left[\int_1^n |R_n(u)|\frac{du}u
                             \ \middle|\ Z_n>0\right]\le C_A .
$$
Se usó que $\int_1^\infty\Lambda_u^{-e}du/u<\infty$ y $\int_1^n(u/n)^e du/u\le1/e$. Además
$$
     \mathbb E\big[\sup_{1\le u\le n}|R_n(u)|\mid Z_n>0\big]\le C_A.
$$
En efecto $\sqrt{u/n} C_n(u)$ se acota por $\sqrt2$ veces su valor en el diádico inmediatamente anterior o igual. Por (MasaDosCortes) la esperanza condicionada de $D_n$ es acotada y con el mismo argumento de suma diádica se controlan todos los $|R_n(2^k)|$. Finalmente,
$$
    \frac{1}{\sqrt n}\sum_{L<G_j\le H}\sqrt{G_j}
     = R_n(L)-R_n(H)
           +\frac12\int_L^H R_n(u)\frac{du}u
           +\frac{D_n}{2}\log(H/L).
$$
Se obtiene integrando la cuenta de excedencias estrictas. Las brechas de longitud $\le1$ aportan en esperanza condicionada una cantidad acotada tras dividir por $\sqrt n$, pues su número es a lo sumo la masa entera $Z_n$. El error para cada lista es no negativo tras tomar el supremo y vale cero si su propia ventana está vacía. Por (MasaDosCortes) cambiar a la otra condición de presencia sólo puede aumentar su esperanza por un factor acotado. Así queda probada (RaicesUniformes).

Una consecuencia es que, con probabilidad tendiendo a uno, la medida que en cada $\log G_j/\log n$ pone peso proporcional a $\sqrt{G_j}$ tiene función de distribución uniformemente cercana a la de la ley uniforme en $[0,1]$. Se admite cualquier convención para la medida vacía. En efecto el error en §1 dividido por $\log n$ converge a cero en primera media, incluidos los términos de tamaño $\le1$. La variable $M_n$ está separada de cero en probabilidad en el sentido de
$$
       \lim_{\eta\downarrow0}\limsup_{n\to\infty}
                             \mathbb P(M_n<\eta\mid Z_n>0)=0
$$
uniformemente en $0<l_n\le A$. Por (SoporteVisible) se aproxima por $M$ de (ExtremosVisibles), cuya ley no tiene átomo en cero y es continua en variación total en $l\in[0,A]$ por las densidades. Basta extraer un límite de $l_n$ de cualquier sucesión. Lo mismo vale bajo la otra condición por (MismaPresencia). Luego se divide por la suma total, restringiendo primero a $M_n\ge\eta$ y dejando después bajar $\eta$.

### 2. Cuenta simultánea a umbrales intermedios

Se puede pedir una versión simultánea de (CuentaIntermedia). Para $m_0\ge2$, $0<b_0\le1/2$ y el mismo condicionamiento, existe $d>0$ tal que
$$
      \mathbb E\big[\sup_{m_0\le u\le b_0 n}|R_n(u)|\mid Z_n>0\big]
                        \le C_A(\Lambda_{m_0}^{-d}+b_0^d),
 \tag{DiversidadDiscreta}
$$
con valor cero en rango vacío. En cada intervalo diádico $[m,2m]$ con $m=2^k$ que toca el rango, ponemos
$$
                    a_m=\Lambda_m^{-e}+(2m/n)^e.
$$
Lo dividimos en $\lceil a_m^{-1/2}\rceil$ tramos iguales. La suma de los costos de (CuentaIntermedia) en los nodos es $\le C_A\sqrt{a_m}$. Por monotonía de la cuenta entre sus valores en las puntas y cambio relativo de la raíz de a lo sumo $C\sqrt{a_m}$, el costo del supremo en ese intervalo queda acotado por la misma expresión, usando el primer momento de $D_n$. Sumamos en $k$ desde $2^k\ge m_0/2$ hasta $2^k\le b_0 n$. La cola de la suma de $\exp(-e(\log(2+2^k))^{1/40}/2)$ está acotada por $C\Lambda_{m_0}^{-e/4}$. Así basta $d=e/4$.

### 3. La ley de Palm y la constante del logaritmo

Volvemos a las unidades físicas de [espera §2](manuscrito_saltos.md#capitulo-187). Ponemos $d_0=1$ en espacio y $d_0=c$ en tiempo. Ahora $p$ es la intensidad por sitio o por tiempo físico, $P^\circ$ es Palm por sitio o por evento de discrepancia y $G$ es la correspondiente brecha siguiente en esas unidades. Definimos
$$
      H=N/d_0,\quad K=\delta\sqrt H=\sqrt{2\chi/d_0},\quad
      B=\sqrt{d_0/(\pi\chi)},\qquad
      \psi(v)=e^{-v/2}-\sqrt{2\pi v}\,\Phi(-\sqrt v).
$$
La letra $B$ es una constante en esta sección. Para algún $e>0$, localmente uniforme en la pendiente, se obtiene para $s\ge1$
$$
 \left|\frac p\delta P^\circ(G>s)-
                    \frac B{\sqrt s}\,\psi(s/H)\right|
              \le C s^{-1/2}\Lambda_s^{-e}.
 \tag{ColaPalmRelativa}
$$
En particular
$$
            \boxed{\quad \frac p\delta\,\mathbb E^\circ\sqrt G
                          = B\log(1/\delta)+O(1) .\quad}
 \tag{LogPalm}
$$
Los dos enunciados se refieren a $\delta$ suficientemente pequeña según el compacto.

En efecto escribamos
$$
       F_\delta(s)=\frac p\delta\mathbb E^\circ\min(G,s),
                 \qquad f_\delta(s)=\frac{1-S_0(s/H)}{\delta}.
$$
En tiempo, $\delta F_\delta$ es la probabilidad de presencia en duración $s$ a sitio ordinario. En espacio es la interpolación lineal de la misma probabilidad en intervalos enteros. Por (TiempoRelativo) de [tiempo](#capitulo-198) y (AtomoRelativo) de [uniforme](#capitulo-195), para $1\le s\le 2H$,
$$
               |F_\delta(s)-f_\delta(s)|\le C\sqrt s\,\Lambda_s^{-a}
$$
para algún $a>0$. En la interpolación basta la derivada de $f_\delta$ para pagar a lo sumo $C s^{-1/2}$ adicional. Directamente por (Cola),
$$
       f_\delta'(s)= B s^{-1/2}\psi(s/H),
                         \qquad |f_\delta''(s)|\le C s^{-3/2}.
$$
La derivada derecha de $F_\delta$ es $(p/\delta) P^\circ(G>s)$ incluso para $s$ entero. Para $2\le s\le H$ usamos la concavidad y las dos secantes a distancia $s\Lambda_s^{-a/2}/2$. El error de comparación dividido por esa distancia y el error por la segunda derivada son ambos $\le C s^{-1/2}\Lambda_s^{-a/2}$. El rango acotado se ajusta usando $p\le C\delta$, consecuencia de la masa media por sitio $\delta$ o por tiempo $v(\rho+\delta)-v(\rho)$.

Para $s>H$ usamos (BrechaConTasa) y la cota uniforme de la espera del mismo [§2](manuscrito_saltos.md#capitulo-187). Por la identidad exacta que resta la probabilidad de espera a la cola sesgada, con $x=s/H$, obtenemos
$$
             |F'_{\delta,+}(s)-f_\delta'(s)|
                         \le C\,\Lambda_H^{-a'}/(\delta s)
$$
para algún $a'>0$. Aquí $T=(N/\tau)^{3/2}$, por lo que toda potencia negativa fija de $S_T$ se acota por una potencia negativa de $\Lambda_H$. Como $K$ está acotada por arriba y por abajo, el costo es $\le C s^{-1/2}\Lambda_H^{-a'}\sqrt{H/s}$, suficiente para (ColaPalmRelativa). Para $H<s\le H^2$ se comparan los logaritmos, y para $s>H^2$ la raíz es $\le s^{-1/4}$. Esto prueba también, para $s\ge1$,
$$
               |F_\delta(s)-f_\delta(s)|
                             \le C\sqrt s\,\Lambda_s^{-e}
 \tag{PrimitivaRelativa}
$$
por integración, reduciendo $e$ si hace falta y usando el control en $s=1$.

Finalmente $(p/\delta)\mathbb E^\circ\sqrt G$ se calcula integrando la cola contra $ds/(2\sqrt s)$. Hasta uno el costo es acotado y el error desde uno también, por la integrabilidad usada en §1. En el término principal se puede reemplazar $\psi(s/H)$ por $\mathbf1_{\{s\le H\}}$ a costo acotado, pues $\psi(v)=1+O(\sqrt v)$ en cero y $0\le\psi(v)\le e^{-v/2}$ en infinito, por la representación como derivada de la probabilidad de presencia. Queda $(B/2)\log H=B\log(1/\delta)+O(1)$, como se afirmó.
