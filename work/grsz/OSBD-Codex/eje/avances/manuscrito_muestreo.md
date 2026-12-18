# Dos leyes de muestreo en OSBD y el modelo libre

**Acoplamientos por unidad de masa y observación desde un sitio ocupado**

**Manuscrito de investigación · Tomo VI · 14 de diciembre de 2026**

## Resumen

Comparamos dos observaciones de las discrepancias entre perfiles ordenados. Una elige una unidad de la diferencia acumulada. La otra elige un sitio con incremento positivo de la diferencia. Si la masa varía entre sitios ocupados, la ley por unidad da mayor peso a los de masa más alta.

En OSBD obtenemos un acoplamiento común para las observaciones por unidad en el espacio y en el tiempo. El error permite tomar dos pendientes de separación reducida arbitrariamente pequeña en el rango de las ventanas de comparación. La aproximación incluye los perfiles y los soportes. Para el modelo libre de Poisson damos una construcción exacta por sitio ocupado y pruebas que permiten promediar en intervalos elegidos después de observar el ambiente.

Este suplemento del tomo V conserva las pruebas de los capítulos [241] a [246]. Los dos resultados de muestreo tienen alcances distintos. Sigue pendiente obtener por este método la ley microscópica de OSBD vista desde un sitio ocupado.

## Modelo y dos maneras de observar

En la recta de columnas, los relojes independientes de Poisson de tasa uno actualizan $h_i$ a $1+\max(h_i,h_{i-1})$. La pendiente es la media de $h_{i-1}-h_i$. Tomamos el equilibrio acoplado de [211]–[212] a pendientes $r$ y $r+\delta$, con $\delta>0$, $r=r(1/\ell)$ y $\ell\to\infty$. Escribimos $h^-,h^+$ en ese orden, $Z_i=h_i^--h_i^+$ y $\omega_i=Z_i-Z_{i-1}\ge0$. El flujo estacionario es $v$ de [208] y $\Delta v=v(r+\delta)-v(r)$.

En el espacio la ley por unidad multiplica la probabilidad ordinaria por $\omega_0/\delta$. La ley por sitio condiciona a $\omega_0>0$. En el tiempo, sobre una columna fija, la primera ley multiplica por el pago en cada salto decreciente de $Z$ y normaliza por la corriente de masa. Para la segunda se cuenta cada evento una sola vez. En [242, §1] se precisan la traslación y el ancla.

## Alcance de la aproximación

Usamos $N=2\ell/\delta^2\to\infty$ con $N\le\ell^\nu$, $\nu\ge1$ fijo, y $n\to\infty$ entero con $A\ge1$ fijo y
$$
         0<z=\sqrt{n/N}\le A,\qquad T=\ell n,\qquad
                         D=\sqrt{\ell n/2}.
$$
El tiempo se mide en unidades $T$ y las alturas en unidades $D$. La corrección lineal usa la pendiente media $r+\delta/2$ y la velocidad $v(r)+\delta/(2\ell)$. El parámetro $z$ puede tender a cero. Los resultados de ley ordinaria retienen la probabilidad de presencia como factor en los fallos. La hipótesis de grado fijo sobre $N$ permanece.

## Los campos bajo el sesgo por masa

En [241] se aproxima la evolución de los soportes por el transporte del soporte del horizonte estacionario. Con $b=\lceil n^\theta\rceil$ para $\theta>0$ suficientemente chico, la localización de los soportes en las ventanas de [241, (1)] cuesta a lo sumo $4b^{-8}$ salvo probabilidad $O(zb^{-80})$. El control de perfiles de [241, (2)] en la ley ordinaria se exige en presencia.

La estimación relativa permite en [242] cambiar la ley al muestreo por unidad. Las dos observaciones comparten una misma pareja límite dependiente de $z$, construida a partir de cuatro brownianos. En ambas el error de los perfiles sobre el dominio de radio $b$ es $O(b^{-3})$ salvo fallo $O(b^{-40})$. La aproximación se realiza antes de tomar un eventual límite de $z$.

## Renovación en el libre

En [243] el camino puede omitir filas y cobra las marcas en orden de tiempos y de filas. Para $0<a<b$ se construyen dos perfiles de gradientes derechos marginales geométricos de medias $a,b$. El acoplamiento conserva la ley a cada tiempo determinista. Los sitios ocupados tienen intensidad
$$
                   p_*=\frac{b-a}{1+b}.
$$
Vistos desde un sitio ocupado forman una renovación bilateral. Dado el soporte, las marcas tienen leyes independientes de la forma $1+Y$, con $Y$ geométrica en los enteros no negativos de media $b$. La ley por unidad de masa cambia la distribución de esa marca. La renovación aquí pertenece al modelo libre.

## Cortes y pruebas en una vecindad

En [244] y [245] se toma $T=\ell K$. En [244] se compara el libre con dos entradas auxiliares de OSBD restringidas a ventanas deterministas. Para $M=\sqrt\ell$ y $K=(m/2)^{3/2}\le M^{1/1000}$, con la elección precisa de [244, §1], se paga $M^{1/10}$ en las alturas y se conservan exactamente los indicadores de discrepancia positiva en los sitios del $1$ al $2m$ a tiempo $T$. La excepción cuesta $O_{p,\beta}(m^{-p})+O(M^{-1/25})$.

En [245] se controla por entrada y por regla extrema el número de antepasados distintos a distancia temporal $q^3T$ del final cuando $q^{-(3+\sigma)}\le K\le\min(q^{-B},\ell^\nu)$. Las constantes y los radios permitidos se indican allí. La prueba de [246] parte de la renovación y construye las dos ramas bajo el condicionamiento por sitio. En [246, (3)–(4)] se fijan la prueba local, un intervalo y el número máximo de componentes. Dentro de ese intervalo se puede elegir con los datos la unión de tramos de la suma centrada. Para el promedio se divide por el largo del intervalo prefijado.

## Dependencias y límite del traslado

Los capítulos iniciales prolongan las comparaciones del tomo V. En el cambio de medida se usa la restricción a una ventana mayor del tomo IX de densidad fija, con la ley y la versión especificadas en [241]–[242]. El orden de elección de sitios, marcas y pruebas se conserva durante la comparación.

Las igualdades de indicadores en [244] conciernen a entradas auxiliares. Trasladarlas a la pareja de equilibrios original exigiría además acoplar los dos conjuntos de antepasados y controlar las fronteras de los intervalos seleccionados. Por ello la intensidad exacta del libre no identifica todavía la constante de presencia espacial de OSBD. Los capítulos siguientes de la colección estudian la forma física y la uniformidad de las leyes de altura.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[DFU]** OSBD a densidad fija, tomo IX y revisión, `manuscrito_unidades.md` y `unidades/revision.md`, versiones cbb0d2d5999dbbb7 y e23b126057749b63 en `../avances/objetivo_2/`. Los capítulos [241]–[242] precisan los usos del cambio de medida.

## Índice de la demostración

### I. Presencia y ley por unidad

- [241 · Acoplamiento relativo de los campos y sus soportes en un dominio creciente](#capitulo-241)
- [242 · Dos campos de Palm por masa sin umbral inferior de separación](#capitulo-242)

### II. El modelo libre y las igualdades

- [243 · Dos perfiles geométricos y sus sitios ocupados en el modelo libre](#capitulo-243)
- [244 · Igualdades del libre en dos ventanas auxiliares de OSBD](#capitulo-244)

### III. Cortes y observaciones locales

- [245 · Cortes cuando el último tramo tiene tamaño polinómico](#capitulo-245)
- [246 · Pruebas alrededor de un sitio ocupado del libre](#capitulo-246)

---

<a id="capitulo-241"></a>

## [241] Acoplamiento relativo de los campos y sus soportes en un dominio creciente

La comparación incluye los dos perfiles bajo presencia, todos los pagos de una unidad o más y la ubicación de los sitios ocupados en cada tiempo. Los errores se suman antes de condicionar. Se separa el costo de acoplar la masa de un bloque grande y el de reconocer el átomo en cada intervalo corto.

### 1. Resultado

Usamos la ley ordinaria bilateral de [219]. Sean $N=2\ell/\delta^2\to\infty$, $N\le\ell^\nu$ para $\nu\ge1$ fijo, $\ell\to\infty$, $n\to\infty$ entero y
$$
      0<z=\sqrt{n/N}\le A,\qquad
      D=\sqrt{\ell n/2},\quad T=\ell n,\qquad
      \rho=r+\delta/2,\quad w=v(r)+\delta/(2\ell)
$$
con $A\ge1$ fijo y $r=r(1/\ell)$. Las dos alturas son las de [238], con anclas $h_0^\pm(0)=0$. Definimos
$$
 \begin{split}
   P_n(x,t)&=\left(\frac{h_i^\pm(Tt)+\rho i-w Tt}{D}\right)_{\pm},
                            \qquad i=\lfloor nx\rfloor,\\
   F_t^n&=\{i/n:Z_i(Tt)>Z_{i-1}(Tt)\},\\
   E_j^n&=\{u/T:Z_j(u-)>Z_j(u)\},\qquad Z_i=h_i^- -h_i^+.
 \end{split}
$$
Sea $P=(L,U)$ el par del horizonte de [220, §2] con $l=z$, derivas $-z,z$, y $F=\operatorname{supp} d(U-L)$. Para cerrados $C,C'$ escribimos $C\sim_{b,h} C'$ si todo punto de cualquiera de los dos en $[-b,b]$ dista a lo sumo $h$ del otro cerrado completo.

Hay $\theta>0$ según $\nu$ tal que para $b=\lceil n^\theta\rceil$ se pueden acoplar los dos ambientes con las siguientes propiedades. Escribamos
$$
       I=(-8b,8b],\qquad
       A_n=\{F_0^n\cap I\ne\varnothing\},\qquad
       A_*=\{(U-L)(8b)>(U-L)(-8b)\}.
$$
Fuera de un solo fallo de probabilidad $\le C_{A,\nu} z b^{-80}$,

* $A_n=A_*$ en el sentido de indicadores, y para cada celda de longitud $b^{-8}$ de la partición regular de $I$, abierta a izquierda y cerrada a derecha, coinciden los indicadores de presencia de $F_0^n$ y $F$.
* Simultáneamente en todos los cortes,
$$
       F_t^n\sim_{2b,\,4b^{-8}}t+F \quad (|t|\le 2b),\qquad
       E_j^n\sim_{2b,\,4b^{-8}} j/n-F\quad (|j|\le 2bn).           \tag{1}
$$
* Si ocurre $A_n$ o $A_*$,
$$
 \begin{split}
  \sup_{|x|,|t|\le 2b}|P_n(x,t)-P(x-t)|&\le b^{-100},\\
  \sup_{\substack{u,v\in[-6b,6b]\\ |u-v|\le 2b^{-8}}}
                                 |P(u)-P(v)|&\le b^{-3}.
 \end{split}                                                       \tag{2}
$$
Se admiten lecturas de $P_n$ a izquierda en tiempo e interpolación espacial. En (1) se puede tomar también $F_{t-}^n$. Los supremos de parejas usan la norma máxima. Fuera de la ventana de presencia común no se exige proximidad de las alturas. Más precisamente, en el acierto, si no ocurre ninguno de $A_n,A_*$, no hay discrepancia espacial ni pago en la caja de (1).

### 2. La ventana grande en el corte inicial

En $[-8b,8b]$ leemos primero la interpolación espacial de $P_n(\cdot,0)$, que denotamos $P_n^0$. Vamos a obtener un acoplamiento donde, salvo probabilidad $\le C z b^{-160}$, los dos indicadores grandes coinciden y en presencia común
$$
                \|P_n^0-P\|_{[-8b,8b]}\le b^{-200}.              \tag{3}
$$
Tomamos $\theta>0$ tal que
$$
       2000\theta<\min(e,\gamma,1/50),
$$
con $e$ de [237] y $\gamma$ de [222] para grado $\nu+2$. Así todos los exponentes que se usan abajo tienen margen fijo.

Sea $n'=16bn$, $z'=4\sqrt b\,z$. Si $n'\le N$, aplicamos [237] a la ventana de $n'$ sitios reanclada en su extremo izquierdo, con divisor $4\sqrt b\,D$. La diferencia entre probabilidades de presencia es $\le C z' (n')^{-e}$ y ambas son $\le C z'$. La ley de la referencia condicionada es la de [236, (1)] dividida por $c_{z'}(1)$ en las unidades grandes. En efecto la identidad se obtiene por estacionariedad de incrementos del par, $Q$ exponencial de tasa $2z$ en el extremo izquierdo y el cambio browniano $t\mapsto16bt$ con divisor $4\sqrt b$. Las pendientes y el centro discreto son exactamente los de [237] para $n'$. En estas unidades la distancia acotada Lipschitz de las dos leyes condicionadas es $\le C(n')^{-e}$.

Recordamos una conversión elemental del error de pruebas. Si dos probabilidades en el espacio separable de perfiles continuos difieren en distancia acotada Lipschitz a lo sumo $0<d<1$, para todo conjunto medible $S$ se tiene
$$
                  \mu(S)\le \nu(S^{2\sqrt d})+\sqrt d
$$
donde $S^h$ es el entorno abierto de radio $h$. Basta usar $(\sqrt d-\operatorname{dist}(\cdot,S))^+$. Cubrimos salvo masa $\sqrt d$ de cada ley por una misma unión finita de bolas de radio $\sqrt d/2$, disjuntándolas por orden. Unimos dos celdas si distan menos de $2\sqrt d$. Para toda subfamilia en el primer lado su masa excede la de su vecindad en el segundo en a lo sumo $2\sqrt d$. Se puede enviar por las aristas masa al menos $1-3\sqrt d$ con cada capacidad de celda dada por su propia masa. En efecto se maximiza el flujo en el grafo finito, con fuente de arcos a las primeras celdas, aristas de capacidad dos y arcos desde las segundas al sumidero. No hay camino residual de aumento. Las primeras celdas alcanzables desde la fuente tienen todos sus vecinos alcanzables, las demás reciben toda su capacidad y las segundas alcanzables la envían toda al sumidero. No hay flujo positivo desde una primera no alcanzable a una segunda alcanzable. El costo de masa faltante es por lo tanto el de fuera de las bolas del primer lado más el exceso de las primeras alcanzables sobre los vecinos. Acoplamos en cada arista las leyes condicionales y completamos por producto de restos normalizado. Fuera de masa $3\sqrt d$ la distancia es $\le4\sqrt d$.

Con esa construcción y $d=C(n')^{-e}$ acoplamos las leyes condicionadas, tras igualar en lo posible los indicadores $A_n,A_*$. En la parte de ausencia común y en los restos se usa cualquier acoplamiento con las marginales correctas. El costo de fallo para (3) es $O(z'\sqrt d)$ y la distancia en el acierto se multiplica a lo sumo por $8\sqrt b$ al reanclar en cero y restaurar las unidades de $n$. Esto basta con la elección de $\theta$.

Si $n'>N$, tenemos $z>1/(4\sqrt b)$. Aplicamos [222, (1)] con escala $n$, índices $-z,0$ y una consulta del átomo en $[-8b,8b]$. Se centra añadiendo $z\,\mathrm{id}$ a cada perfil, como en [237, §2]. El error $n^{-10\gamma}$ y fallo $C n^{-4\gamma}$ sirven para (3). En ambos casos se completa el acoplamiento con los ambientes por leyes condicionales regulares, pues las marcas y alturas se codifican en espacios borelianos estándar. El procedimiento sólo requiere acoplar una escala cada vez.

### 3. Átomos de las celdas y módulos del horizonte

Sea $J=b^8$, y $I_j=(j/J,(j+1)/J]$ una celda de la partición. Por [215, §4], un extremo determinista no pertenece a $F$ casi seguramente. La presencia equivale a un incremento positivo de $U-L$. El número de sitios de la celda es $k=n/J+O(1)$, entero, y para $n$ grande $1\le k\le N$. El costo marginal de desacuerdo entre las probabilidades de presencia es por [237, (2)]
$$
       C\big(\sqrt{k/N}\ k^{-e}+z\sqrt J/n\big).                 \tag{4}
$$
Para el término de redondeo se usa que $1-S_*(x)$ tiene derivada $\Pi(x)\le C/\sqrt x$ por [239, §2], con $x$ entre $k/N$ y $n/(JN)$. Las masas continuas positivas en una celda y menores que $h$ tienen probabilidad $\le z h$, por la representación como $2(M-Q)^+$ con $Q$ exponencial de tasa $2z$ independiente del máximo futuro $M$ medido desde la punta izquierda.

Para el paso de (3) a los indicadores necesitamos módulos en presencia. Para $0<\lambda\le1$ y $h>0$ escribimos $\mathcal M(\lambda,h)$ para el fallo de que todas las oscilaciones de $P$ en distancias $\le\lambda$ en $[-8b,8b]$ sean $\le h$. En la representación de [236, §2] iniciada en $-8b$ con $l=z$, para todo valor del exceso inicial $Q$ los módulos están dominados por una constante veces la suma de los módulos de dos brownianos estándar y $A\lambda$. En efecto el aumento de un máximo en un intervalo es a lo sumo la oscilación del proceso en ese intervalo. Además para $A_*$ es necesario que $Q$ esté bajo el máximo $M$ de uno de esos brownianos con deriva $z$ en duración $16b$. Por integración en $Q$, Cauchy–Schwarz y reflexión en una malla, para $h\ge C A\lambda$,
$$
      \Pr(A_*\cap\mathcal M(\lambda,h))
            \le C_A z b\big(1+b/\lambda\big)^{1/2}
                                            e^{-c h^2/\lambda}.  \tag{5}
$$
Usamos $\Pr(Q<M\mid M)\le 2z M$ y $\|M\|_2\le C_A b$. La representación vale para $0<z\le A$ por [220, §2]. Pedimos el módulo con $(\lambda,h)=(2b^{-8},b^{-3})$ y con $(n^{-1/4}, b^{-180})$. Los dos fallos en $A_*$ cuestan en conjunto $\le C_A z b^{-160}$ para $n$ grande.

En el acierto de (3) y de esos módulos, si una celda tiene presencia continua y no discreta, ocurre $A_*$. Hay presencia grande en ambos lados. En las dos puntas de la celda se puede comparar con los sitios enteros inferiores de la malla a distancia $\le1/n$, por lo que la masa continua en ella es $\le C b^{-180}$. Para estimar el desacuerdo contrario se usa (4) y la identidad de probabilidades de [236, (6)]. Sumando sobre $16bJ$ celdas, el fallo total es $\le C_A z b^{-150}$, ajustando la constante. La cota es sobre indicadores de masa estrictamente positiva, incluso para la mínima masa discreta.

### 4. Tiempo bilateral

Volvemos a $n'=16bn$ y tomamos
$$
       a'=(n')^{2/3+1/96},\qquad
        V'=\{ Z_{3bn}(-3bT)>Z_{-3bn}(3bT)\}.
$$
Por [238, (1)] con $\epsilon=1/24$ y caja de tamaño $n'$ con constante dos, pedimos los dos controles de ese resultado en $A_n\cup V'$. Cada evento es un testigo determinista en la caja. Para $n'\le N$ el costo es $C_p z\sqrt{16b}\,(n')^{-p}$ para cada $p$.

Justificamos el uso cuando $n'>N$ puede superar todo múltiplo fijo de $N$. En ese caso $n'\le N^{1+1/20}$ para $n$ suficientemente grande según $A$, y $z\sqrt{16b}\ge1$. Basta probar una excepción ordinaria de cualquier potencia en $n'$. En [238, §2] localizamos directamente por [217, (1)] en la malla y con el grado ampliado. El cambio de centro de los orígenes es $O(n'/\sqrt N)=O((n')^{1/2+1/40})$, que cabe en el radio pedido. En [238, §3] el costo de cambiar el centro en (4) es ahora $\le3\delta a'=O(M (n')^{1/6+1/96+1/40})$ con $M=\sqrt\ell$. Esto sigue siendo menor que el umbral $M(n')^{1/3+1/24}$. Los restantes ensayos de semilla y del Poisson compensado de [238, §§3–4] usan los relojes ordinarios sin condicionar. Al pasar entre tiempos sigue valiendo $\ell|w-1|\le C M$. Se obtiene el costo afirmado también aquí. No se necesita extender la afirmación de momentos de esa nota a la caja mayor.

Por orden de $Z$ en ambas variables, si hay un cambio en la caja central, los dos puntos de $V'$ lo detectan. Queda margen para una marca en un borde de la caja. En el acierto de transporte $V'$ implica $A_n$, pues ambos niveles están encerrados por los valores en $-8bn,8bn$ a tiempo cero por [238, (1)]. Ningún testigo se elige mirando la realización.

Si ocurre $A_n$, la segunda cota de [238, (1)] nos da, para $|t|\le 2b$ y $|i|\le 2bn+1$,
$$
 \left|\left(\frac{h_i^\pm(Tt)+\rho i-wTt}D\right)_{\pm}
                             -P_n^0(\lfloor i-nt\rfloor/n)\right|
                 \le C(n')^{1/3+1/24}/\sqrt n .
$$
El error es $o(b^{-100})$. Por (3), el segundo módulo de §3 y la distancia de a lo sumo $2/n$ por redondeo se sigue (2), también interpolando. En el acierto el evento $A_*$ coincide con $A_n$.

### 5. Todos los cortes

En el caso de $A_n$ se tiene la banda de [224, §3] con $n,T$ en lugar de $N,H$ y $d=\lceil2a'\rceil$,
$$
       Z_{\lfloor j-nt\rfloor-d}(0)\le Z_j(Tt)
                                  \le Z_{\lfloor j-nt\rfloor+d}(0)
                         \qquad (|t|\le3b,\ |j|\le3bn).
$$
Se sigue de la primera línea de [238, (1)] en la caja ampliada. El razonamiento es de orden y conserva ambas lecturas laterales. Un aumento en espacio entre $j-1,j$ obliga a uno en la unión de sus bandas en el corte inicial ampliada para incluir el intervalo entre ambas. Una caída en tiempo implica el mismo hecho usando las dos lecturas en ese tiempo. Recíprocamente, si hay aumento inicial en $k$, en el corte de tiempo $t$ lo detecta la diferencia entre los sitios $\lfloor k+nt\rfloor\pm(d+3)$. En la columna $j$ lo detecta la diferencia entre tiempos normalizados $(j-k\pm(d+3))/n$. En las aplicaciones inversas se exigen sólo posiciones o tiempos predichos dentro de $[-2b-1,2b+1]$, por lo que esos ensayos caben en la banda para $n$ grande.

Estos argumentos dan errores a lo sumo $(2d+6)/n=o(b^{-8})$ al identificar cualquiera de los cortes centrales con la imagen de $F_0^n$. Para comparar con $F$ se usan las celdas de §3 en el intervalo $I$. Las coordenadas de referencia que se consultan tienen módulo $\le4b+2$, lejos de los bordes de $I$. La coincidencia de los indicadores en cada celda cuesta en posición a lo sumo $b^{-8}$. Resulta (1). En ausencia de $A_n,A_*$, el control con $V'$ ya excluye todo cambio en la caja central y la definición de $A_*$ excluye el soporte continuo requerido, salvo extremos deterministas nulos. Sumando las excepciones se tiene el costo de §1.

### 6. Dependencias

Se retoma la idea de restringir la medida a una ventana mayor del tomo IX, caps. 197 §2 y 199 §1 [DFU], versión cbb0d2d5999dbbb7, dictámenes §§5, 7 y 10 [DFU], e23b126057749b63. Aquí la ventana puede crecer como potencia. El error relativo de [237] y el transporte bilateral de [238] permiten mantener el factor $z$ en un acoplamiento ordinario y en los soportes de todos los cortes. El uso de [220] se restringe a su §2, identidad browniana a $z>0$ fijo en cada aplicación. No se aplica su comparación discreta para separaciones por debajo de su umbral.

---

<a id="capitulo-242"></a>

## [242] Dos campos de Palm por masa sin umbral inferior de separación

En [220] el error de comparar las masas de las celdas se dividía por la separación reducida. La comparación relativa de [241] permite conservar la tasa de potencia para cualquier separación del régimen y aproximar simultáneamente los soportes bajo esos cambios de ley.

### 1. Resultado

Tomamos $N,\ell\to\infty$, $N=2\ell/\delta^2\le\ell^\nu$, $n\to\infty$ entero y $0<z=\sqrt{n/N}\le A$ con $\nu,A\ge1$ fijos. Conservamos las convenciones de [241, §1], $T=\ell n$, $D=\sqrt{\ell n/2}$, $\rho=r+\delta/2$, $w=v(r)+\delta/(2\ell)$. Consideramos las dos leyes de [220, §1].

* Bajo $\mathbb P^{\rm s}$ se toma la ley estacionaria con densidad $\omega_0(0)/\delta$.
* Bajo $\mathbb P^{\rm t}$ se traslada un pago al origen. Para toda prueba medible acotada $f$ del ambiente, con traslación $\Theta_{j,a}$ que coloca en cero el sitio $j$ y tiempo $a$ y reancla cada altura,
$$
       \mathbb E^{\rm t} f
          =\frac1{T\Delta v}\mathbb E
             \sum_{\substack{0<u\le T\\d(u)>0}}d(u) f(\Theta_{0,u}).
$$
Aquí $\omega_0=Z_0-Z_{-1}$, $d(u)=Z_0(u-)-Z_0(u)$ y $\Delta v=v(r+\delta)-v(r)$. Se conservan estados y lecturas de ambos lados del pago.

En cada ambiente trasladado se leen $P_n,F_t^n,E_j^n$ de [241]. Denotemos por $(\mathcal P_z^+,\mathcal P_z^-)=\mathcal P_z$ la pareja de [220, (4)] con $l=z$. En concreto, si $B_+,W_+,B_-,W_-$ son cuatro brownianos estándar independientes en el semieje positivo y
$$
        C_\pm(v)=B_\pm(v)-W_\pm(v)-zv,\qquad
        M_\pm(v)=\max_{0\le h\le v}\{W_\pm(h)+zh\},
$$
entonces, para $v\ge0$,
$$
    \mathcal P_z(v)=(C_+(v),C_+(v)+2M_+(v)),\qquad
    \mathcal P_z(-v)=(C_-(v)+2M_-(v),C_-(v)).
$$
Sea $\mathcal F_z=\operatorname{supp}d(\mathcal P_z^--\mathcal P_z^+)$. Con $b=\lceil n^\theta\rceil$ de [241] se puede acoplar cada una de las dos observaciones con **una misma** pareja $\mathcal P_z$ de modo que, con fallo $\le C b^{-40}$, en ambas a la vez
$$
 \begin{split}
       \sup_{|x|,|t|\le b}|P_n(x,t)-\mathcal P_z(x-t)|
                          &\le C b^{-3},\\
       F_t^n&\sim_{b,\,6b^{-8}} t+\mathcal F_z
                                        \qquad(|t|\le b),\\
       E_j^n&\sim_{b,\,6b^{-8}} j/n-\mathcal F_z
                                        \qquad(|j|\le bn).
 \end{split}                                                       \tag{1}
$$
La notación de cercanía entre cerrados es la de [241, §1]. Para cada $B\ge1$, $p\ge1$ fijos, en las dos observaciones,
$$
 \left\|\sup_{|x|,|t|\le B}|P_n(x,t)-\mathcal P_z(x-t)|\right\|_p
                                 \le C_{A,B,p,\nu}\, b^{-3/p}.    \tag{2}
$$
Se permite interpolación espacial y también leer por izquierda en tiempo sin cambiar el anclaje del campo en el origen, que usa el valor posterior. En particular si $z\to0$ el campo en recuadros fijos admite $\mathcal P_0$ con error adicional $\le C_B z$ por las fórmulas anteriores.

### 2. Acoplar los dos muestreos con sus referencias

Partimos del acoplamiento ordinario de [241] con la pareja $P=(L,U)$, $F=\operatorname{supp}d(U-L)$. Se define para cada observación una pareja de medidas positivas $\alpha,\beta$ en $(0,1]$ por
$$
 \begin{array}{c|cc}
     &\alpha((0,u])&\beta((0,u])\\ \hline
 \text{espacial}&(Z_{\lfloor nu\rfloor}(0)-Z_0(0))/D&(U-L)(u)\\
 \text{temporal}&(Z_0(0)-Z_0(Tu))/D&-(U-L)(-u).
 \end{array}
$$
Escribimos $|\alpha|,|\beta|$ para sus masas y $m_\alpha,m_\beta$ para las medias de esas masas. Como en [220, (3)] tenemos
$$
     m_\beta=2z,\qquad m_\alpha=2z
       \ \text{ en espacio},\qquad
     m_\alpha=2z(1+O_A(n^{-1/2}))\ \text{ en tiempo}.
$$
La aproximación de $\Delta v$ en [220, (3)] se deduce de [218, (3)] multiplicando por la separación, sin hipótesis inferior sobre $z$. En ambas filas
$$
              \mathbb E(|\alpha|^2+|\beta|^2)\le C_A z.           \tag{3}
$$
Para $n\le N$ es [228, (2)] en el primer caso de cada fila. Si $N<n\le A^2N$, usamos [228, (1)] con tamaño $\lfloor N\rfloor$ y ventana ampliada, testigo la positividad de $|\alpha|$. Las correcciones de las medias cuestan $O_A(D)$ y $z\ge1$. Para $\beta$ en cualquiera de las dos orientaciones basta condicionar en el máximo $M$ futuro en una unidad de un browniano de deriva $z$. El segundo momento condicional de la masa es $\le 4M^2\min(1,2zM)$ por el exceso exponencial pasado.

En el espacio del acoplamiento ordinario, ampliado por un origen de muestreo $s\in(0,1]$, la medida ponderada por $\alpha(ds)/m_\alpha$ da exactamente la ley pedida en §1 al trasladar el ambiente discreto a $(ns,0)$ o $(0,Ts)$, respectivamente. En espacio $ns$ es entero y se usa estacionariedad por traslaciones enteras para las $n$ lecturas. En el lado continuo con coordenada $s'$ y medida $\beta(ds')/m_\beta$, se usa el perfil
$$
             \theta_{\varsigma s'}P=P(\varsigma s'+\cdot)-P(\varsigma s'),
      \qquad \varsigma=1\ \text{en espacio},\quad
             \varsigma=-1\ \text{en tiempo}.
$$
Su ley es $\mathcal P_z$ por [220, (6)] sobre el intervalo correspondiente. También su soporte de discrepancias es exactamente $F-\varsigma s'$.

Sea $G_*$ el acierto de [241]. Por (3) el costo del fallo en cada probabilidad ponderada es
$$
       \frac{\mathbb E[|\alpha|\mathbf1_{G_*^c}]}{m_\alpha}
                   \le C z^{-1}\sqrt{z}\sqrt{z b^{-80}}
                   \le C b^{-40},
$$
e igualmente para $\beta$. En $G_*$, si al menos una de las masas es positiva, ocurren $A_n,A_*$ de [241]. También en la fila temporal, porque un evento en el intervalo de muestreo es un cambio en la caja central. Por [241, (2)] las dos primitivas difieren en norma uniforme a lo sumo $C b^{-100}$. Para esta comparación se restan las componentes del campo, con los mismos centros, y se usa su anclaje en cero.

Dividimos $(0,1]$ en $b^8$ celdas iguales $J$ abiertas a izquierda. De [227] se tiene $\Pr(A_n)\le C z\sqrt b$. Luego
$$
 \begin{split}
 \mathbb E\left[\mathbf1_{G_*}\sum_J
      \left|\frac{\alpha(J)}{m_\alpha}-\frac{\beta(J)}{m_\beta}\right|\right]
      &\le C z^{-1} b^8 b^{-100}\Pr(A_n)
                     +|m_\beta/m_\alpha-1|\\
      &\le C (b^{-91}+n^{-1/2}).
 \end{split}                                                       \tag{4}
$$
Por tanto, reteniendo en $G_*$ el mínimo en cada celda de las dos masas normalizadas, se acopla una parte de probabilidad $\ge1-C b^{-40}$. Concretamente, para cada realización del acoplamiento ordinario se multiplica cada mínimo por las restricciones normalizadas de las dos medidas en esa celda, en producto, omitiendo mínimos nulos. Se integra y se acoplan también los restos de las dos probabilidades mediante producto normalizado cuando hace falta. El mismo argumento de [220, §3] suministra ahora el error sin pérdida en $z$.

### 3. Efecto de las traslaciones

En la parte retenida se cumple $|s-s'|\le b^{-8}$. Para el sitio muestreado el nuevo campo es $P_n(x+s,t)-P_n(s,0)$, ya que $ns$ es entero. Para el pago muestreado es $P_n(x,t+s)-P_n(0,s)$. La segunda identidad conserva el salto en caso de que se lea el límite por izquierda del primer término. Las consultas están en la caja de [241, (2)]. Las dos comparaciones con el perfil y su módulo dan la primera línea de (1). Para interpolar en espacio basta usar la afirmación correspondiente de [241].

En espacio el traslado convierte los soportes en $F_t^n-s$ y $E_{j+ns}^n$, leídos en el ambiente original. En tiempo los convierte en $F_{t+s}^n$ y $E_j^n-s$. Al aplicar [241, (1)] se obtiene en cada caso la aproximación por
$$
                   t+(F-\varsigma s),\qquad j/n-(F-\varsigma s).
$$
Se usa que el intervalo de prueba de radio $b$ se traslada dentro del de radio $2b$, con margen mayor que $b^{-8}$ para $b$ grande. Así se puede cambiar $s$ por $s'$ con el error adicional $b^{-8}$, primero trasladando el punto que se quiere aproximar si es del lado continuo. Esto prueba (1) para cada observación. Se pegan los dos acoplamientos por leyes condicionales dada la pareja $\mathcal P_z$ en el espacio de perfiles. Su soporte se determina por los incrementos en intervalos racionales. No se afirma independencia entre las observaciones obtenidas ni que estén centradas en un mismo evento discreto.

### 4. Momentos en cada compacto

Sea $B$ fijo y $V=\{|\alpha|>0\}$ en la fila que corresponda. Es un testigo sobre dos puntos deterministas. Para todo $q\ge1$ fijo en ley ordinaria se tiene
$$
       \mathbb E\big[\mathbf1_V
             \sup_{|x|,|t|\le B+3}|P_n(x,t)|^{2q}\big]
                                     \le C_{B,A,q} n^2 z.         \tag{5}
$$
En efecto es la cota de malla del §5 de [238] con la caja ampliada y con origen de anclaje fijo. Para cada sitio y tiempo múltiplo de $\ell$ se aplica [228, (1)] con traslación hasta el menor tiempo y restando las dos alturas en la misma ancla. Entre mallas se usa [238, (5)] y el exceso no decreciente de corriente. Al dividir por $D$, cada consulta cuesta $C z$ y se suman $O_B(n^2)$ términos. Para $N<n\le A^2N$ se usa tamaño $\lfloor N\rfloor$ con caja ampliada y $z\ge1$ como en [238]. También se controla el interpolado.

En el ambiente de muestreo discreto la norma de orden $q$ elevada a $q$ del supremo en $[-B,B]^2$ es por tanto $\le C_{B,A,q} n$, por Cauchy–Schwarz entre (3) y (5) antes de dividir por $m_\alpha$, y por la resta de dos consultas en la caja ampliada. El perfil de referencia tiene momentos uniformes de todo orden en los compactos por su fórmula explícita. Escribiendo $D_B$ para el error de (2), por Hölder y (1) para $q>p$ se obtiene
$$
        \mathbb E D_B^p\le C_{B,A,p,q}
                      (b^{-3p}+n^{p/q} b^{-40(1-p/q)}).
$$
Se escoge $q> 2p/\theta$ para que esto sea $O(b^{-3})$, lo que prueba (2).

En particular, en cada observación las dos masas en los intervalos espaciales $(-n,0]$ y $(0,n]$, divididas por $D$, se acoplan en todas las normas fijas con $(2M_-(1),2M_+(1))$. El signo en la primera se obtiene restando el valor a la izquierda al valor en el origen. La unidad elegida en la ley espacial está incluida en la primera masa. Si $z\to0$, el límite es un par de copias independientes del doble de una normal plegada.

### 5. Dependencias

Se usó del tomo IX, cap. 197 §§2–3 [DFU], cbb0d2d5999dbbb7, la restricción a presencia en una ventana mayor, trasladada en [241], con revisión §§5 y 10 [DFU], e23b126057749b63, favorable. La comparación de medidas normalizadas se hace mediante un acoplamiento y conserva en ambas filas el costo relativo. Los insumos sobre el paisaje y la ley browniana son los de [220, §2] y [241]. La cota espacial no presupone la ley temporal ni a la inversa. La observación por punto de [240] es distinta de las de esta nota.

---

<a id="capitulo-243"></a>

## [243] Dos perfiles geométricos y sus sitios ocupados en el modelo libre

Construcción auxiliar para la escala de un sitio. Usamos el libre de [231, §2], ahora en toda la recta. Los aumentos de columna son gratuitos y no consumen tiempo. La prueba es independiente de las estimaciones de equilibrio de OSBD.

### 1. Resultado

Escribimos $\mathcal G(a)$ para la geométrica de media $a>0$ en $\{0,1,\ldots\}$, de razón $z_a=a/(1+a)$. Dados $0<a<b$, sean $(A_i),(B_i)$ dos listas independientes en $\mathbb Z$, cada una de variables independientes de leyes $\mathcal G(a),\mathcal G(b)$, respectivamente. Escribimos $\bar A,\bar B$ para sus primitivas con valor cero en cero y $\nabla f_i=f_i-f_{i-1}$. Para una fila $C$ no negativa definimos
$$
        T_C f(j)=\sup_{i\le j}\left\{f(i)+\sum_{h=i}^j C_h\right\}.
$$
Tomamos la pareja
$$
                  f^+=\bar A,\qquad f^-=T_A\bar B.                \tag{1}
$$
Se admite reanclar cada altura. El supremo es un máximo finito por las derivas estrictamente ordenadas en $-\infty$.

Propagamos ambos perfiles por los mismos Poisson unitarios independientes de las entradas e independientes entre columnas. Se suma al precio de partida el máximo número de marcas que se puede cobrar en orden temporal con índices no decrecientes, entre las columnas de partida y llegada incluidas, en la duración dada.

* En todo tiempo determinista finito se conserva la ley conjunta de los gradientes de (1). Cada marginal es producto de geométricas, de medias $a,b$ respectivamente.
* La diferencia de gradientes $\xi_i=\nabla f_i^--\nabla f_i^+$ es no negativa. En un corte determinista
$$
   p_*=\Pr(\xi_i>0)=\frac{b-a}{1+b},\qquad
   \mathcal L(\xi_i\mid \xi_i>0)=\mathcal L(1+Y),\quad Y\sim\mathcal G(b).
                                                                    \tag{2}
$$
* Condicional a que cero esté ocupado, los sitios ocupados constituyen una renovación bilateral con distancias independientes de ley
$$
              \inf\left\{j\ge1:\sum_{h=1}^j(B_h-A_{h-1})>0\right\} \tag{3}
$$
calculada en las listas originales sin condicionar. Sus masas son independientes con la ley de (2) e independientes de las distancias. En el corte ordinario, dado todo el conjunto de sitios ocupados, las masas en los sitios ocupados tienen ley producto de marginal $1+Y$ como en (2).

El símbolo $+$ designa el de menor aumento de altura por columna. Esto concuerda con el signo de la mayor pendiente de OSBD al usar $\eta_i=h_{i-1}-h_i$. La afirmación de renovación concierne al **libre**.

### 2. Una fila y el intercambio de dos filas

Supongamos que $C$ es una fila independiente de $A$ con ley producto de marginal $\mathcal G(c)$, $0<c<a$. Ponemos
$$
 I_i=T_C\bar A(i)-\bar A(i),\qquad
 D_i=\nabla(T_C\bar A)_i,\qquad R_i=\min(I_{i-1},A_i).
$$
En un paso de la recurrencia del máximo,
$$
 D_i=C_i+(A_i-I_{i-1})^+,\qquad I_i=C_i+(I_{i-1}-A_i)^+.
                                                                    \tag{4}
$$
El mapa de $(A_i,C_i,I_{i-1})$ a $(D_i,R_i,I_i)$ es su propio inverso. Se conservan $A_i-I_{i-1}=D_i-I_i$ y $C_i+I_{i-1}=R_i+I_i$. Por tanto preserva el producto de geométricas de razones $z_a,z_c,z_c/z_a$ en ese orden.

Para comprobar la ley de $I$, empezamos en $-L-1$ con una variable de la tercera ley independiente de ambas filas. La recurrencia da esa misma ley en cada índice posterior. A índice $i$ fijo, al enviar $L$ a infinito la contribución de la condición inicial desaparece en probabilidad, pues se le suma $\sum_{h=-L}^i(C_h-A_h)$ que tiende a $-\infty$. El máximo de los demás términos crece hasta la expresión de $I_i$ por el supremo. Así $I_i$ tiene la tercera ley y por su fórmula depende sólo de entradas hasta $i$. Aplicando el paso a cualquier segmento finito desde su extremo izquierdo, las listas $D,R$ son independientes, con las leyes producto de $A,C$.

Afirmamos además la identidad determinista
$$
                    T_C T_A f=T_D T_R f .                         \tag{5}
$$
Para un origen $i$ y destino $j\ge i$, el precio de las dos filas en la izquierda es la suma de ambas en $[i,j]$ menos
$$
        m_j=\min_{i\le k\le j}\bigg\{\sum_{h=i}^{k-1}C_h+
                                                 \sum_{h=k+1}^j A_h\bigg\}.
$$
La suma total es la misma para $R,D$ por (4). Con $C[i,j]=\sum_{h=i}^j C_h$ y notación análoga, tenemos $m_i=0$ y $m_{j+1}=\min(m_j+A_{j+1},C[i,j])$. Para el otro par hay que sustituir $A_{j+1}$ por $\min(A_{j+1},I_j)$ y $C[i,j]$ por $D[i,j]$. Basta
$$
             \min(m_j+I_j,D[i,j])=C[i,j].
$$
En efecto $D\ge C$ y
$$
 C[i,j]-m_j=\max_{i\le k\le j}\{C[k,j]-A[k+1,j]\}\le I_j
$$
por (4). Si algún $D_h>C_h$ en el intervalo, $I_h=C_h$, de modo que el máximo truncado ya da $I_j$ por la recurrencia desde $h$. Si no, $D[i,j]=C[i,j]$. Esto prueba la identidad por inducción y después (5) tomando supremos.

La segunda marginal de (1) tiene la ley anunciada por el cálculo de una fila aplicado a $B,A$ en lugar de $A,C$. Si $C$ es independiente del par $(A,B)$, las primitivas de la pareja después de esa fila son, salvo constantes,
$$
                     \bar D,\qquad T_D(T_R\bar B).
$$
Los gradientes de $T_R\bar B$ tienen la ley de $B$ y son independientes de $D$. Se recupera (1). Este argumento para el cambio de filas tiene como antecedente el entrelazamiento exponencial de [Fan y Seppäläinen, §5.4, (5.8)](https://arxiv.org/pdf/1808.09069). Aquí todos los cálculos para la versión geométrica y el orden de los índices son directos.

### 3. Evolución de Poisson

Fijemos duración $t>0$. Usamos $m$ filas nuevas independientes, de razón $p=t/m<z_a$, para propagar la pareja con los mismos operadores. Los gradientes son estacionarios por §2. Para un rectángulo fijo de columnas, se pueden acoplar las filas con los Poisson en $m$ intervalos iguales de duración $t/m$. La probabilidad de que en una celda el número geométrico difiera del conteo Poisson es $O(p^2)$ por comparación en cero, uno y la cola restante. Se usa un acoplamiento independiente por celda. Con probabilidad tendiente a uno hay acuerdo en todo el rectángulo y cada intervalo contiene a lo sumo una marca contando todas sus columnas. Entonces coinciden todos los precios entre columnas de ese rectángulo por la descripción mediante cadenas. Para filas discretas se pueden cobrar todos los pesos de una misma fila en orden espacial creciente.

Verificamos el recorte de orígenes para un destino $j$ fijo. Por la ley fuerte, para ambos perfiles y con probabilidad tendiente a uno cuando $d_0\to\infty$,
$$
             f(j-d)-f(j)\le-ad/2\qquad(d\ge d_0).
$$
No se necesita independencia entre esos sucesos. En las filas, para alcanzar $k=\lceil ad/2\rceil$ cobros desde $j-d$, debe existir una lista no decreciente de $k$ columnas y otra de $k$ filas que los realicen. Admitiendo repeticiones en una celda, la probabilidad para dos listas fijas es $p^k$ por la cola geométrica. Así la probabilidad de algún éxito es a lo sumo
$$
     \binom{d+k}{k}\binom{m+k-1}{k}p^k
                  \le \big[e^2(1+d/k)(t/k+t/m)\big]^k .
$$
La cota es sumable en $d$ con cola uniforme para $m$ grande a $a,t$ fijos. Para los Poisson se tiene la misma conclusión pasando al límite para cada $d$ por la comparación en rectángulo fijo. Eso prueba también existencia de máximos y finitud de las familias de orígenes ganadores. Comparar con quedarse en $j$ permite el recorte. Se concluye la igualdad de leyes sobre toda lista finita de gradientes y por tanto en toda la recta.

En particular para cada corte intermedio determinista los gradientes de un perfil tienen ley producto e independencia de los Poisson futuros. Podemos usar varios cortes a la vez por unión de excepciones, sin independencia entre cortes. La composición a través de un corte resulta de concatenar cadenas. Si hay saltos gratuitos en el corte, cada columna intermedia compatible puede usarse como columna de corte.

### 4. Las marcas de una renovación

Con $Q_i=T_A\bar B(i)-\bar B(i)$ se tiene
$$
     \xi_i=(B_i-Q_{i-1})^+,\qquad Q_i=A_i+(Q_{i-1}-B_i)^+ .
$$
En presencia, dado el pasado de las filas hasta $i-1$, $B_i-Q_{i-1}$ tiene por falta de memoria la ley de $1+Y$. Las variables $A_i$ y las filas posteriores quedan con sus leyes independientes originales. Por $\mathbb E\xi_i=b-a$ sigue (2). Tras ese éxito $Q_i=A_i$. Hasta el próximo éxito, el exceso se calcula acumulando los $A$ anteriores y restando los $B$ nuevos, de donde (3). Su finitud sigue de la ley fuerte. Aplicando de nuevo el cálculo en el índice de éxito por partición en sus valores, las distancias hacia la derecha son independientes, las masas también y ambas listas son independientes entre sí. La masa inicial es independiente del futuro y del pasado condicionales a la ocupación, porque al revelar el exceso se usa la misma ley cualquiera que sea el pasado.

Para justificar la afirmación bilateral, los sitios ocupados son infinitos en ambos sentidos casi seguramente por ergodicidad espacial de las dos filas y (2). Sean $J_1,J_{-1}$ los vecinos ocupados del cero en el condicionamiento por presencia y $\theta_j$ la traslación del origen a $j$. Por estacionariedad, para cada prueba acotada $\varphi$ del proceso marcado,
$$
 \sum_{k\ge1}\mathbb E[\mathbf1_{\{\xi_0>0,J_1=k\}}\varphi(\theta_k\xi)]
     =\sum_{k\ge1}\mathbb E[\mathbf1_{\{\xi_0>0,J_{-1}=-k\}}\varphi(\xi)] .
$$
Luego la ley por sitio ocupado es invariante por traslado al siguiente. Se obtiene la independencia bilateral trasladando cualquier bloque finito de índices al semieje positivo. Para la ley ordinaria se particiona según el último sitio ocupado $\le0$. Al trasladarlo al origen la restricción restante sólo concierne a la distancia siguiente. La afirmación condicional sobre las masas se sigue primero para cilindros y después para la lista entera.

---

<a id="capitulo-244"></a>

## [244] Igualdades del libre en dos ventanas auxiliares de OSBD

El error de alturas entre los dos modelos puede ser mayor que una discrepancia positiva. Para copiar las igualdades se conservan también columnas de paso en una malla.

### 1. Dos entradas laterales

Sean $M=\sqrt\ell\to\infty$, $m\to\infty$ entero, $K=(m/2)^{3/2}\le M^{1/1000}$, $T=M^2K$. Fijemos $0<\beta<1/100$. Definimos
$$
 \gamma=m^{-1/2+2\beta},\quad a=M(1-\gamma),\quad b=M(1+\gamma),
$$
$$
       d_+=T/a^2,\quad d_-=T/b^2,\quad
       I_\pm=\{i\in\mathbb Z: |i+d_\pm|\le m^{1+\beta}\}.
$$
Sean $f^\pm$ las entradas de [243, (1)], independientes de los relojes de $[0,T)$.

* Denotamos por $F^\pm$ las alturas del libre desde esas entradas en toda la recta. Escribimos $\xi_j=\nabla F^-_j(T)-\nabla F^+_j(T)$.
* Denotamos por $h^{\pm,*}$ las alturas de OSBD **en los mismos relojes** desde $f^\pm$ restringidas a $I_\pm$, poniendo $-\infty$ afuera. Escribimos $\omega_j^*=\nabla h^{-,*}_j(T)-\nabla h^{+,*}_j(T)$ donde haya acceso.

Para todo $p>0$ hay un evento de fallo de probabilidad $\le C_{p,\beta}m^{-p}+C M^{-1/25}$ tal que en su complemento, para los dos signos y todos los destinos enteros $0\le j\le 2m$, hay acceso y
$$
       0\le F^\pm_j(T)-h^{\pm,*}_j(T)\le M^{1/10}=E.              \tag{1}
$$
Además para $1\le j\le2m$ se cumple simultáneamente
$$
       0\le\omega_j^*,\qquad |\omega_j^*-\xi_j|\le4E,\qquad
          \mathbf1_{\{\omega_j^*>0\}}=\mathbf1_{\{\xi_j>0\}} .     \tag{2}
$$
La afirmación se refiere a la ley ordinaria de las entradas auxiliares y de los relojes. Las ventanas son deterministas y no se presupone que las pendientes originales de OSBD coincidan con esos datos.

### 2. Orígenes del libre y reparación de columnas

Para un signo escribamos $A=a$ o $b$, $d_0=T/A^2$ y $d_*$ un entero más próximo a $d_0$. El premio desde $j-d$ con $d\ge0$ se compara con el de $d_*$. Su centro, tomando diferencias respecto de la misma altura en $j$, es
$$
             T+2\sqrt{T(d+1)}-A d.
$$
La pérdida de este centro respecto del máximo real en $d_0-1$ es $A(\sqrt{d+1}-\sqrt{d_0})^2$. En $d_*$ es $O(M/K)$. Ponemos $D=m^{1+\beta}/2$. Para $D\le |d-d_*|=u$ y $K/2\le d\le 2K$, la pérdida relativa a $d_*$ es $\ge c M u^2/K$. Fuera de $[K/2,2K]$ es $\ge c M(K+d)$ para $m$ suficientemente grande.

En el primer rango el incremento de entrada sobre $u$ columnas, tras restar su media, tiene norma de orden $2q$ a lo sumo $C_q M\sqrt u$ para todo entero $q\ge1$ por [243] y expansión del momento, pues cada índice que aparece debe repetirse. El precio libre desde cada origen, sin la entrada, tiene alrededor de su centro norma de error de orden $2q$ a lo sumo $C_q M K^{1/3}$ por [113, (1)]. Los cocientes de la pérdida por esas dos escalas dominan respectivamente $c m^{3\beta/2}$ y $c m^{2\beta}$. Se suman los fallos sobre $O(mK)$ pares a orden arbitrariamente alto, incluyendo el ensayo en $d_*$.

En el segundo rango, si $d+1\le T$, basta la escala $M\sqrt K$ en [113, (1)]. Si $d+1>T$, se aumenta la duración del libre a $d+1$. Se puede prolongar el ambiente independientemente para esa cota marginal. El nuevo centro $3(d+1)-A d$ sigue por debajo del de $d_*$ en al menos $c M(K+d)$ y la escala $(d+1)^{1/3}$ es $\le C M\sqrt{K+d}$. En ambos casos la pérdida domina $c\sqrt{K+d}$ veces las escalas de error, incluyendo la del incremento de entrada. Así la suma de probabilidades sobre todos esos $d$ y destinos cuesta $\le C_{p,\beta}m^{-p}$. Se sigue que todo ganador parte de $I_\pm$, pues $2m+1+D\le m^{1+\beta}$. Todas las columnas de esos caminos están en $\Lambda=[-4K,4K]\cap\mathbb Z$ para $m$ grande.

Para reparar los caminos, sea $L=\log^2 M$. Salvo costo $O_q(M^{-q})$ para todo $q>0$, cada intervalo de longitud $L$ dentro de $[0,T)$ en cada columna de $\Lambda$ tiene al menos una marca y a lo sumo $C L$. Basta usar una malla de paso $L/4$, los intervalos enteros de malla para la cota inferior y los que tocan el intervalo para la superior, incluyendo el resto final. Se usan las colas de Poisson y una unión polinómica en $M$.

Un camino libre desde $j-d$ se representa por tiempos no decrecientes $0\le s_1\le\cdots\le s_d\le T$ de entrada en las columnas sucesivas, incluso para columnas omitidas, ubicando cada cobro en su columna. Los avances pueden realizarse entre marcas. Para $1\le k\le d$ tomamos una marca de la nueva columna en
$$
     [r_k,r_k+L),\qquad r_k=(1-(d+1)L/T)s_k+kL .
$$
Son marcas en orden estricto, a distancia $\le(d+2)L$ de las entradas anteriores. Ahora se avanza cobrando esas marcas y se cobra todo lo posible en las permanencias. Los cobros de la cadena original que se pierden están en los intervalos barridos por los dos bordes de la permanencia respectiva, incluidos sus extremos. Por la cota uniforme de cuentas, se pierden a lo sumo $C(d+1)^2 L$ en total. Esto también vale para $d=0$. Por [59, §2] la nueva cadena es admisible en OSBD y $C(K+1)^2 L\le E$ para $M$ grande. La cota opuesta es la inclusión de cadenas. Queda probado (1).

### 3. Dos avances en un intervalo pequeño

Partimos $[0,T]$ en $J=\lceil K M^{1/4}\rceil$ intervalos de longitud $h=T/J\asymp M^{2-1/4}$. Sean
$$
                 H=M^{2-1/8},\qquad B=M^{1/256}.
$$
Afirmamos que con fallo $\le C M^{-1/25}$, ningún óptimo de ninguna de las dos entradas libres, con trayectoria en $\Lambda$ y destino a tiempo $T$, puede avanzar dos columnas en un intervalo de la malla. Basta probarlo para trayectorias representadas como en §2, asignando en cada nodo una columna compatible con los cobros. Los nodos deterministas no contienen marcas casi seguramente. En particular se admite escoger en los extremos las columnas de origen y destino.

Para cada nodo izquierdo $t$ y columna $i$ de $\Lambda$, denotemos por $P_i(u,v)$ la cuenta de Poisson en $[u,v)$. Pedimos que las oscilaciones de la cuenta compensada desde $t$ hasta $t+h$ sean $\le B\sqrt h$ y hasta $\min(t+H,T)$ sean $\le B\sqrt H$. Se puede incluir ambas lecturas en cada marca. La excepción es $O_q(M^{-q})$ para todo $q>0$ por la desigualdad maximal para el Poisson compensado a cualquier orden fijo suficientemente grande y la unión polinómica. En efecto, a orden $2k$ la norma de la cuenta centrada para duración $v\ge1$ es $\le C_k\sqrt v$ por expansión de su función generadora $\exp(v(e^s-1-s))$.

Supongamos que un óptimo está en $i$ en $t$ y en una columna $\ge i+2$ en $t+h$. Usamos el mismo signo y lo omitimos. En el evento de oscilaciones acotadas,
$$
              0\le F_{i+2}(t)-F_i(t)\le C B\sqrt h .              \tag{3}
$$
Hasta alcanzar $i+2$ la trayectoria usa sólo las tres columnas. Compararla con partir del óptimo en $i+2$ a tiempo $t$ y permanecer allí hasta el encuentro da la cota, porque las duraciones suman lo mismo. Se puede cortar al entrar en $i+2$ antes de su primer cobro. Si llega además a $i+3$ antes de $\min(t+H,T)$, o en ese extremo, el mismo argumento con cuatro columnas da
$$
                    0\le F_{i+3}(t)-F_{i+2}(t)\le C B\sqrt H.    \tag{4}
$$

Si $t+H\le T$ y no llega a $i+3$ hasta entonces, permanece en $i+2$ entre $t+h$ y $t+H$. Para cada $v$ en ese intervalo se compara con partir de $F_{i+1}(t)\ge F_i(t)$, cobrar en $i+1$ hasta $v$ y saltar a $i+2$ en $v$ para copiar el resto. Como antes el error de oscilaciones hasta $t+h$ es $\le C B\sqrt h$. Resulta
$$
          \sup_{t+h\le v\le t+H}
          (P_{i+1}(t+h,v)-P_{i+2}(t+h,v))\le C B\sqrt h .         \tag{5}
$$
Bastan los tiempos racionales del intervalo y las lecturas extremas. La probabilidad ordinaria de (5) es $\le C B\sqrt{h/H}$. Condicionando por el total de ambas cuentas hasta $t+H$ desde $t+h$, el recorrido es simple simétrico. A $n$ pasos la probabilidad de máximo $\le x$, $x\ge0$, es $\le C(1+x)/\sqrt{n+1}$ por reflexión en $\lfloor x\rfloor+1$ y la cota del mayor coeficiente binomial normalizado. Se integra usando la cola inferior del Poisson de media $2(H-h)$.

Por [243], (3) obliga a dos huecos geométricos independientes de medias comparables a $M$ a estar debajo de $C B\sqrt h$. El costo es $\le C B^2 h/M^2$. Exigir (4) multiplica la cota por $C B\sqrt H/M$, y exigir (5) en lugar de (4) la multiplica por $C B\sqrt{h/H}$ por independencia de los relojes posteriores a $t$. **No** se condiciona en el acierto de las oscilaciones. Para $t+H>T$ usamos sólo (3). Hay $O(T/h)$ nodos y $O(H/h)$ de estos últimos. Sumando sobre columnas y signos obtenemos, además de los fallos de oscilación,
$$
 C K B^2\left(\frac H{M^2}
           +K B\left(\frac{\sqrt H}M+\sqrt{\frac hH}\right)\right)
           \le C M^{-1/25}.
$$
Esto prueba la afirmación. Sumar sólo (3) sobre toda la duración no habría dado una potencia pequeña.

### 4. Columnas de paso y copia exacta

En cada nodo intermedio determinista $t$ y para un signo y destino $j$ fijos, los valores libres forzando el paso por $i\in\Lambda$, $i\le j$, son
$$
                      F_i(t)+L_{t,T}(i,j)
$$
donde $L$ cuenta las marcas en la caja restante del libre. Para $i<i'$ la diferencia de las primeras sumandas en valor absoluto es una suma de geométricas independientes, independiente de las segundas sumandas. Su mayor átomo es $\le C/M$ por convolución con uno de los huecos. Por ello la probabilidad de que **algún** par de esos valores difiera en módulo a lo sumo $2E$, uniendo sobre ambos signos, los destinos y los nodos, es
$$
                 \le C K^4 M^{1/4}(1+E)/M\le C M^{-1/25}.
$$
Es una prueba por cada signo, sin condicionar en el otro. En el acierto de §2 todo óptimo de OSBD desde las entradas restringidas, considerado como cadena libre, queda dentro de $E$ del máximo libre. Así pasa por la misma columna que cualquier óptimo libre en cada nodo intermedio, para el mismo signo y destino. Todos esos caminos quedan en $\Lambda$ por §2 y la restricción de orígenes de OSBD.

Fijemos $1\le j\le 2m$. Las ventanas iniciales están estrictamente ordenadas, pues
$$
         d_+-K,\ K-d_-=(1+o(1))\,2\gamma K
                    =(1+o(1))\,m^{1+2\beta}/\sqrt2
$$
para ambas expresiones. Tomamos un óptimo libre del signo $+$ hacia $j$ y otro del $-$ hacia $j-1$. En el origen el primero está estrictamente a la izquierda y al final estrictamente a la derecha. Por §3 las posiciones en nodos consecutivos aumentan cero o uno. Hay un nodo intermedio de coincidencia. Por §4 la coincidencia vale también para los dos óptimos de OSBD con las mismas etiquetas. Intercambiando sufijos en ese nodo en OSBD se obtiene
$$
             h^{+,*}_{j-1}(T)+h^{-,*}_{j}(T)
                        \ge h^{+,*}_{j}(T)+h^{-,*}_{j-1}(T),
$$
es decir $\omega_j^*\ge0$.

Si $\xi_j=0$, intercambiar en el libre esos sufijos produce dos óptimos para los destinos opuestos. En efecto se conserva la suma, que bajo la igualdad ya es la suma de los dos máximos opuestos. Los nuevos óptimos pasan por el mismo nodo común. Aplicando otra vez la unicidad en malla para cada signo y destino, los óptimos de OSBD del $+$ hacia $j-1$ y del $-$ hacia $j$ también coinciden en él. El intercambio da la desigualdad opuesta en OSBD y por tanto $\omega_j^*=0$. Por (1) basta excluir $0<\xi_j\le4E$ para terminar. El costo total es $\le C m E/M$ por [243, (2)]. Esto prueba (2), sin ninguna hipótesis sobre la probabilidad de una masa pequeña en OSBD.

---

<a id="capitulo-245"></a>

## [245] Cortes cuando el último tramo tiene tamaño polinómico

Extendemos [234]–[235]. El tamaño que permite usar el signo de la media de un paso no tiene que dar por sí solo una probabilidad de fallo sumable sobre todas las ventanas.

### 1. Alcance

Sean $K,\ell,T,W$ de [235, §1] y $\nu\ge1$, $0<\epsilon<1$, $p\ge1$, $C_0\ge1$, $\sigma>0$ y $B>3+\sigma$ fijos. Para $0<q<1/2$ suponemos
$$
             q^{-(3+\sigma)}\le K\le \min(q^{-B},\ell^\nu).
                                                                    \tag{1}
$$
Entonces existe $a>0$ que se puede reducir, con las dos propiedades siguientes.

* Vale [234, (1)] con $r=q$ y costo $\le C q^{3-\epsilon}$. Esto cubre tres óptimos de semilla desde radio $C_0 q^{-a} W$ a radio $C_0 q^{2-a} W$ disjuntos en posiciones hasta el tiempo $T-s$, $s=q^3T$. Los centros siguen la característica de esa nota. También vale el corolario hacia un destino común.
* Salvo probabilidad $\le C q^p$ de los relojes de la losa, para toda entrada de [235, §1], desde la ventana de radio $C_0 q^{-a} W$ a la ventana de radio $C_0 W$, el número de posiciones distintas a tiempo $T-s$ de los elegidos inferiores es $\le C q^{-2-\epsilon}$. Lo mismo para los superiores. Se conserva la simultaneidad respecto de precios que pueden depender de los relojes.

Las constantes pueden depender de todos los parámetros fijos. Nos basta demostrarlo para $q$ suficientemente pequeño. Para los demás $q$ las cotas de probabilidad se hacen triviales por la elección de constantes.

### 2. Última escala y ternas

Ponemos $K_*=q^3 K$, $W_*=2K_*^{2/3}$, $S_*=\sqrt\ell K_*^{1/3}$. En [234, §§2–3] se puede reemplazar $K_l\ge q^{-7}$ por $K_l\ge q^{-\sigma}$ y tomar $a<\min(1/10,\sigma/20)$. En efecto la diferencia de radios está acotada por $C q^{-a} W_l=o(K_l)$ en cada aplicación de [226, (1)], incluyendo los dos radios vecinos hasta el redondeo. Los órdenes de los momentos para la banda simultánea se eligen después de $a$. La contracción de [234, (4)] y la pérdida de franjas en su §4 no usan la potencia siete. En §5 de esa nota se requiere que para cada parámetro fijo $\lambda=2^{-J}$ el menor tamaño tienda a infinito con $\ell$ grande. Se cumple por (1). En particular en la iteración se fija primero $J$ y después se hace $q$ pequeño. El paso de potencias de $\lambda$ a $q$ arbitrario se hace hacia $q'\ge q$ como en esa prueba, sólo usando el límite inferior sobre $K$ que sigue valiendo con $q'$. Se disminuye $a$ para absorber los factores fijos. Esto da la primera afirmación.

De la misma forma vale [235, §2] con (1). Partimos los destinos en $O(q^{-2})$ ventanas de radio $W_*$ centradas en $x$. La banda preliminar de [234, (2)] y el puente final se aplican porque $q^{-a}W_*=o(K_*)$. La subdivisión en mitades con radios iguales de [235, §2] no requiere una potencia mínima adicional. Salvo costo total $O(q^p)$ tenemos para todos los óptimos en cada ventana, en la última franja y en todos sus tiempos $u\in[0,1]$ relativos a ella,
$$
          |\pi(T-s+su)-(x-K_*+u K_*)|\le C q^{-a} W_* .           \tag{2}
$$
En efecto para cada nivel $j$ con $2^{-j} K_*\ge8$ el costo por ventana es $C_h q^{ah}2^{j(1-h/3)}$ con $h$ arbitrario, y el aumento de radio es $C q^{-a} 2^{-j/3}W_*$. La fluctuación adicional entre los nodos finales cuesta a lo sumo ocho columnas por monotonía.

### 3. Piso de los premios y tope para cada paso

Sea $\delta$ de [213, §1] con el mismo grado. Elegimos también
$$
          4a<\sigma\delta/2,\qquad 23a/3<\epsilon,\qquad
                    J=\lceil q^{-4a}\rceil .
$$
Se cumple $\log^2 K_*\le J\le K_*^\delta$ y $C q^{-a}\le K_*^\delta/2$ para $q$ pequeño. Usamos el tercio medio de la última franja, partido en $J$ pasos iguales. Para una subduración $V$ escribimos $k=V/\ell$, $M=\sqrt\ell$. El premio centrado de una pareja con avance $d$ resta $Vv-rd$, con el apoyo $r=r(1/\ell)$ y $v=v(r)$.

Consideremos primero todo el tercio, $k=K_*/3$. Entre extremos en (2) vale $|d-k|\le Cq^{-a} K_*^{2/3}=o(k)$. Por [208, (6)], con parámetro de comparación $\max(1/\ell,d/V)$ y $P>\nu+1$,
$$
           V D(1/\ell,d/V)
              \le C M\left(\frac{(d-k)^2}{k}+k\ell^{-2P}\right)
              \le C q^{-2a} S_* .
$$
El error de [217, (3)] tiene norma de cualquier orden fijo $\le C_h S_*$. Para una pareja con acceso se usa $H=H^+$. La pérdida adicional mayor que $q^{-2a}S_*$ cuesta $\le C_h q^{2ah}$, exigiendo la cota sólo donde hay acceso. Por (1) los pares enteros a ensayar sobre todas las ventanas son de cantidad a lo sumo polinómica en $1/q$. Por ello, con fallo total $O(q^p)$, cada óptimo del tercio entre esas puntas tiene premio centrado $\ge-C q^{-2a} S_*$.

Por paso $k=K_*/(3J)$ tiende a infinito. Para toda pareja de los cortes consecutivos dentro de (2), aun ampliando el radio por $W_*$, tenemos
$$
          |d-k|/k\le C q^{-a}J K_*^{-1/3}=o(1)
$$
pues $5a<\sigma/3$. Por [217, (3)] y $D\ge0$, la parte positiva del premio centrado en unidades $M k^{1/3}$ tiene momentos acotados de todo orden. Basta imponer el tope $J^{2/5}$ en esas unidades. La probabilidad de una infracción con acceso es $\le C_h J^{-2h/5}$ por pareja. Sumando sobre las ventanas, pasos y parejas, en número a lo sumo polinómico en $1/q$, tenemos el tope simultáneo con fallo total $O(q^p)$. Esta parte de la prueba usa que $J$ crece como una potencia positiva de $1/q$.

### 4. Separación y cuenta

Para cada franja trasladada en columnas por $\lfloor x-K_*\rfloor$ se usa [213, (2)] a tamaño $K_*$ y longitud relativa $1/3$. Las bandas (2) caben en su dominio. Se mantienen las constantes $\lambda_0,d_0$ que dan esperanza estrictamente negativa de la variable recortada y su segundo momento acotado. La aplicación de [209] en **esa** estimación se hace en esperanza para cada lista fija, sin sumar sobre listas ni ventanas sus probabilidades de fallo.

Repetimos [213, §§3–4] con el tope simultáneo que acabamos de probar. Precisamente, para centros fijos en los cortes del tercio se maximiza por paso entre ventanas de radio $\lambda_0 W_*(3J)^{-2/3}$. Se recorta por abajo en $-D_0$ y por arriba en $J^{2/5}$ en unidades del paso. Por [213, (3)] la prueba creciente de suma recortada $\ge-d_0 J$ cuesta $\le e^{-d_0 J^{3/5}}$ en relojes frescos. Para las posiciones de un elegido de semilla se insertan las marcas de su lista. La regla inferior o superior de [235, §3] es estable al quitar marcas no usadas. Así la elección de esa lista es decreciente en el fondo y la prueba creciente usa sólo el fondo. La asociación y la reintegración de Mecke de [213, §4] cuestan a lo sumo $e^{-d_0 J^{3/5}}$ por pareja de puntas de la franja y regla. Se suma sobre una cantidad polinómica de ensayos en $1/q$, pues las puntas entran en $[-K_*^2,K_*^2]$ tras la traslación. No se condiciona en (2) ni en los topes.

En efecto un rival sin cobros comunes que permanezca cerca en los cortes y tenga premio centrado $\ge-d_0 J M k^{1/3}$ en el tercio, con $k=K_*/(3J)$, realiza la prueba creciente en el fondo cuando rige el tope. Cada tramo del rival usa sólo el fondo y su premio está bajo el tope por la cota simultánea en la muestra entera. Se puede entonces recortar el máximo del fondo sin perder ese premio. El costo total de excepciones sigue siendo $O(q^p)$. El piso del tercio excluye tal cercanía entre dos óptimos de la franja disjuntos del tipo de [235, §3], pues
$$
         d_0 J M k^{1/3}
                   =d_0 3^{-1/3} J^{2/3} S_* > C q^{-2a} S_*
$$
para $q$ pequeño. Se usó $8a/3>2a$. Cada camino es en esta franja el óptimo de semilla elegido para sus puntas. El desempate adicional de listas con posiciones idénticas no cambia los cobros de un óptimo, pues en cada permanencia debe cobrar todas las marcas.

Elegimos un representante por cada posición en $T-s$ de una misma entrada y ventana final. Por [235, §1] los representantes están ordenados y son disjuntos en ese tramo. Cada par consecutivo tiene en algún corte distancia superior a $\lambda_0 W_*(3J)^{-2/3}$. En cada corte la suma de las distancias de vecinos es $\le 2 C q^{-a} W_*$ por (2). Se obtienen $\le C q^{-a}J^{5/3}$ representantes por ventana y $\le C q^{-2-23a/3}$ en total. Todos los sucesos utilizados se establecen sobre los relojes, sin condicionar en los precios de entrada.

Aplicar directamente [235, (1)] con $K=(m/2)^{3/2}$ y $q=m^{-1/5}$ no estaba justificado, ya que requería $K\ge q^{-A}$ con $A\ge10$. Ahora sirven, por ejemplo, $\sigma=4$ y $B=8$ para esos valores.

---

<a id="capitulo-246"></a>

## [246] Pruebas alrededor de un sitio ocupado del libre

Usamos [243] en un corte determinista. Derivamos dos fórmulas bajo condicionamiento por sitio, una cota para intervalos elegidos con los datos y una referencia exponencial a separación relativa pequeña.

### 1. Pareja bajo la ley por sitio

En la ley ordinaria de [243], con $0<a<b$, escribimos $g_i^\pm=\nabla f_i^\pm$, $\xi_i=g_i^--g_i^+$ y $p_*=(b-a)/(1+b)$. La ley por sitio $\mathbb P_*^\circ$ es la ley condicional a $\xi_0>0$, sin ponderar por su masa.

Bajo esta ley se puede construir toda la pareja como sigue. Las variables frescas de tipo $A$ tienen ley $\mathcal G(a)$ y las de tipo $B$ ley $\mathcal G(b)$. Todas las variables frescas en los tres renglones son independientes. Los subíndices de las dos ramas son los de las fórmulas.

* Con $A_0$ y $B_0'$ frescas, se pone $g_0^+=A_0,\ g_0^-=A_0+1+B_0'$.
* Hacia la derecha se parte de $Q_0=A_0$. Para $i=1,2,\ldots$ se toman $A_i,B_i$ frescas y se pone
$$
  \xi_i=(B_i-Q_{i-1})^+,\quad
  (g_i^+,g_i^-)=(A_i,A_i+\xi_i),\quad Q_i=A_i+(Q_{i-1}-B_i)^+.
                                                                    \tag{1}
$$
* Hacia la izquierda se parte de $\widetilde Q_{-1}$ fresca de tipo $A$. Para $i=-1,-2,\ldots$ se toman $R_i$ de tipo $A$ y $D_i$ de tipo $B$, frescas, y se pone
$$
  \xi_i=(D_i-\widetilde Q_i)^+,\quad
  (g_i^+,g_i^-)=(D_i-\xi_i,D_i),\quad
  \widetilde Q_{i-1}=R_i+(\widetilde Q_i-D_i)^+.                   \tag{2}
$$

Para la demostración usamos el estado $Q$ de [243, §4] en la ley ordinaria. La involución de [243, §2] aplicada a $(B_i,A_i,Q_{i-1})$ da $(D_i,R_i,Q_i)$ con $D_i=g_i^-$ y $R_i=\min(B_i,Q_{i-1})$. En cada intervalo finito el estado final es independiente de todas las salidas de las dos filas en ese intervalo, por iteración de la conservación producto. Así $Q_{-1}$ de razón $z_a/z_b$ es independiente de las filas de salida hasta $-1$, que tienen la ley producto indicada. La condición en cero pesa ese estado por $z_b^{Q_{-1}+1}$, de modo que su razón pasa a $z_a$. El exceso $B_0-Q_{-1}$ tiene ley $1+\mathcal G(b)$ independiente del estado y de esas filas en el condicionamiento. La variable $A_0$ y las entradas posteriores permanecen libres. La recurrencia hacia la derecha da (1). Invirtiendo la involución desde $\widetilde Q_{-1}=Q_{-1}$ se obtiene (2), pues $g_i^+=A_i=\min(D_i,Q_i)$.

### 2. Ciclos completos

En $\mathbb P_*^\circ$ enumeramos los sitios ocupados $S_j$, $j\in\mathbb Z$, en orden creciente con $S_0=0$. Los ciclos
$$
        \mathcal C_j=\big((g_i^+,g_i^-): S_j\le i<S_{j+1}\big)
$$
son elementos aleatorios independientes de la misma ley en el espacio de listas finitas. En efecto para los índices no negativos, al llegar al siguiente sitio la información de los ciclos ya completados incluye la distancia y sólo requiere del último $B_i$ la condición $B_i>Q_{i-1}$. Al fijar el valor del índice $i$ y las entradas anteriores, el exceso positivo adquiere la ley de $1+B_0'$ por falta de memoria. Es independiente de $A_i$ y de las entradas futuras, que se mantienen frescas. Como $Q_i=A_i$, el nuevo ciclo arranca siempre con la misma ley y sin dependencia de los completados. Se itera, usando la finitud de las distancias de [243, §4]. La identidad de invariancia por traslado al siguiente sitio de esa sección vale también al incluir los dos gradientes en la prueba, por la misma suma y su estacionariedad conjunta. Trasladando índices se obtiene la afirmación bilateral.

### 3. Promedio en intervalos aleatorios

Sean $M\ge1$, $M/2\le a<b\le2M$, $w\ge0$ entero y $f$ una prueba real medible determinista de módulo $\le1$ de la lista de pares de gradientes y sus indicadores de discrepancia en $[-w,w]$. Denotemos por $f_i$ la misma prueba reanclada en $i$ y definamos en la ley ordinaria
$$
   c_f=\frac{M}{1+b}\mathbb E_*^\circ f_0,\qquad
   Y_i=\mathbf1_{\{\xi_i>0\}}f_i-c_f\,\xi_i/M .
$$
Entonces para todo intervalo determinista finito de enteros $I$,
$$
               \mathbb E\left(\sum_{i\in I}Y_i\right)^2
                                 \le C p_* (w+1)|I| .             \tag{3}
$$
La media de cada sumando es cero por (2) de [243]. Para $m,k\ge1$ enteros y un intervalo determinista $I$ de $m$ enteros se deduce
$$
    \mathbb E\sup_{E}\left|\sum_{i\in E}Y_i\right|
               \le C\log(2m)\sqrt{k p_* (w+1)m},                 \tag{4}
$$
donde $E\subset I$ recorre las uniones de a lo sumo $k$ intervalos. No se exige independencia de la selección.

Para (3) sean $V_j=Y_{S_j}$ bajo $\mathbb P_*^\circ$. La variable $V_j$ es centrada, tiene segunda norma acotada por (2) de [243] y depende sólo de los ciclos con índices en $[j-w,j+w]$, porque sus longitudes son al menos uno. Para cada $i\in I$ la contribución del término diagonal y dos veces los de su derecha en la expansión del cuadrado es
$$
     p_*\,\mathbb E_*^\circ\left[
       V_0^2+2\sum_{j=1}^{|I|} V_0 V_j
                             \mathbf1_{\{S_j\le \max I-i\}}\right].
$$
Escribimos $d=\max I-i$. Los $j\le2w$ cuestan $O(w)$ dentro de la esperanza por Cauchy–Schwarz. Para $j>2w$ se tiene
$$
         \mathbb E_*^\circ[V_0 V_j\mathbf1_{\{S_{j-w}\le d\}}]=0
$$
por §2, ya que $S_{j-w}$ sólo usa longitudes de los ciclos de cero a $j-w-1$. La diferencia de indicadores exige $S_{j-w}\le d<S_j$. Se usa
$$
        |V_j|\le 1+\xi_{S_j}/(1+b).
$$
El mayorante es independiente de los ciclos de índice $<j$ y tiene media dos. Tanto $V_0$ como la diferencia de indicadores usan sólo esos ciclos. Por cada realización hay a lo sumo $w$ índices $j$ de la diferencia, al ubicar el último $S_l\le d$. Queda un costo $\le 2w\mathbb E_*^\circ|V_0|$ antes de duplicar los términos cruzados, que prueba (3) al sumar. Para (4) usamos en cada intervalo elegido los subintervalos diádicos maximales con la malla entera anclada al extremo izquierdo de $I$. Hay a lo sumo $2k$ por nivel tras reunir solapamientos. Por Cauchy–Schwarz basta en cada nivel la raíz de $2k$ por la suma de cuadrados de las sumas en todos los diádicos del nivel, bajo la misma raíz. Sus longitudes suman a lo sumo $m$. Así (3) y Jensen dan (4).

### 4. Referencia exponencial en un radio creciente

Sea $\mathcal R$ la ley de la pareja $(G_i^+,G_i^-)$ definida por §1 con variables frescas todas exponenciales de media uno y ninguna unidad añadida en cero. En particular
$$
            G_0^+=A_0,\qquad G_0^-=A_0+B_0'
$$
con las dos exponenciales independientes, y se usan (1)–(2) con esas leyes nuevas. Se puede acoplar $\mathbb P_*^\circ$ con $\mathcal R$ de modo que, para todo $L\ge1$ y $w\ge0$ entero, salvo costo
$$
        C(w+1)e^{-L}+ C(w+1)^2(1+L)\eta,\qquad
              \eta=|a/M-1|+|b/M-1|+1/M ,
$$
se cumplan simultáneamente
$$
 \begin{split}
   \max_{|i|\le w,\,\pm}|g_i^\pm/M-G_i^\pm|
                                &\le C(w+1)(1+L)\eta,\\
   \mathbf1_{\{\xi_i>0\}}&=\mathbf1_{\{G_i^->G_i^+\}}
                                       \qquad(|i|\le w).          
 \end{split} \tag{5}
$$
Para construir cada variable geométrica de media $u$ desde su exponencial $X$, se usa $\lfloor X/\log(1+1/u)\rfloor$. El inverso del logaritmo está en $[u,u+1]$ por integración. Excluyendo que alguna exponencial utilizada supere $L$, el error tras dividir por $M$ es $\le C(1+L)\eta$ por variable, incluso con el desplazamiento en cero. En las dos recurrencias el error de estado aumenta por paso en a lo sumo la suma de los dos errores nuevos, por la contracción de la parte positiva. Esto da la primera desigualdad. Para el signo de una comparación, fuera del recorte haría falta contabilizar el primer sumando del costo. Dentro de él basta excluir que la exponencial fresca comparada en (1) o (2) esté a distancia $\le C(w+1)(1+L)\eta$ del estado de la referencia. Antes del recorte la exponencial tiene densidad acotada por uno e independencia de ese estado. Sumando las probabilidades ordinarias se concluye (5). El origen está ocupado en las dos listas.
