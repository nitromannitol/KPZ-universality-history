# OSBD a densidad fija · V. La ley de la semilla

Tasas de potencia para el proceso de Airy en una sección, el origen de una corriente estacionaria y la posición de los caminos en cortes interiores.

## Resultados del quinto tomo

En una dirección interior $c=v'(r_0)$, ponemos
$$
   \sigma^3=\chi(r_0)^2 v''(r_0)/2,\qquad \tau=2\sigma^2/\chi(r_0).
$$
Sea $m$ un redondeo entero de $cT$ con error acotado. Para la semilla desde cero se consideran las posiciones y los valores
$$
       y_j=\frac{j-m}{\tau T^{2/3}},\qquad
       Z_j=\frac{H_{0,T}(0,j)+r_0 j-Tv(r_0)}{\sigma T^{1/3}} .
$$
Existen $a,\nu>0$ tales que en el conjunto $I_T$ de filas con $|y_j|\le\nu(\log T)^{1/3}$,
$$
 \begin{aligned}
     \sup_g\Big|\mathbb P\{Z_j\le g_j,\ j\in I_T\}
       -\mathbb P\{\mathcal A_2(y_j)-y_j^2\le g_j,\ j\in I_T\}\Big|
          \le C T^{-a}.
 \end{aligned}
$$
Aquí $\mathcal A_2$ es el proceso Airy$_2$. Se permiten todos los umbrales simultáneos. Se obtienen tasas de potencia para la ley de Tracy–Widom GUE y para los momentos a posiciones fijas. Los exponentes y cotas se eligen uniformemente en compactos de pendientes interiores.

También se tratan la ley GOE con inicio afín, la distribución de Baik–Rains, la posición del origen en equilibrio y la de una geodésica en un corte interior. Se acota el diámetro de todos los caminos casi óptimos en la norma uniforme dentro de una misma realización. Para las correlaciones de gradientes en tiempos distintos se obtienen tasas en ventanas mesoscópicas que siguen la característica.

## Modelo y dependencias

**Modelo.** En cada fila $i\in\mathbb Z$ suena un reloj de Poisson de tasa uno, independiente por fila. Cada vez se actualiza $h_i\gets 1+\max(h_i,h_{i-1})$. Los caminos cobran una marca quedándose en su fila o llegando desde la fila anterior. El premio de la semilla $H$ vale $-\infty$ si no hay acceso. Para momentos puntuales e interpolación, $H^+$ usa cero en ese caso. El equilibrio de pendiente $r_0$ es la ley ordinaria de los gradientes $h_{i-1}-h_i$ en la recta, de media $r_0$, con relojes futuros independientes.

**Hipótesis.** Se usa (CU) en un intervalo abierto o la verificación para todas las direcciones interiores del [tomo III](manuscrito_forma.md#capitulo-103). La velocidad temporal es $v(r_0)$ y la forma de la semilla en la dirección $c$ es $g(c)=v(r_0)-cr_0$. El coeficiente de la varianza espacial $\chi(r_0)$ y el coeficiente cúbico de la presión $\sigma^3/12$ se identifican en el [tomo I](manuscrito_equilibrio.md#capitulo-23).

**Insumos.** Se utilizan la identificación cualitativa del paisaje dirigido del [tomo II](manuscrito_paisaje.md#capitulo-31) y las estimaciones cuantitativas de [perfiles](manuscrito_tasas.md#capitulo-107), [curvatura](manuscrito_tasas.md#capitulo-108), [colas](manuscrito_tasas.md#capitulo-109) y [balance](manuscrito_tasas.md#capitulo-110) del tomo IV. La tasa para la ley de semilla a niveles fijos requiere una comparación de distribuciones a escala de fluctuaciones.

**Consulta.** Los capítulos continúan la numeración del tomo IV. Los superíndices remiten a otro tomo y capítulo. El [mapa](../../MAPA.md) identifica las referencias A a I y los [dictámenes](cuantitativo/revision.md) documentan las revisiones de los argumentos de este tomo. La edición en Markdown conserva los enlaces a las notas de investigación.

## Ruta de la prueba

**1. Una prueba de barreras con tasa de potencia.** Los capítulos 114–115 usan el perfil estacionario para comparar las leyes de lecturas de salida rodeadas por dos huecos. Un ruido pequeño e independiente en las lecturas y la expansión de dos densidades gaussianas permiten usar variación total para esos datos. En el 116 se leen las dos barreras por turnos. El 117 interpola sobre una partición temporal, con una de las restricciones en los nodos de OSBD y la otra en toda la recta.

**2. Una sección de Airy como entrada.** El capítulo 118 obtiene pisos y techos en ventanas crecientes. El 119 aplica la representación de un puente libre condicionado en la evitación de otra línea. Se transforma así el cambio de entrada en una mezcla de pruebas de barreras. La probabilidad global de aceptación cuesta una exponencial del cubo del radio de la ventana.

**3. Secciones de duración doble.** En los capítulos 120–121 se empieza con un tramo de paisaje dirigido que se prolonga con OSBD hasta el destino. Se compara su ley al duplicar la duración del primer tramo. Las estimaciones del tramo posterior, leído en sentido inverso, permiten hacer el cambio para todas las filas de destino a la vez. El 122 verifica las oscilaciones y el desplazamiento de una fila al invertir los caminos.

**4. Posiciones.** Los capítulos 123–125 controlan las probabilidades de un casi empate y transfieren la ley del máximo y de su posición a partir de los rectángulos. El 126 trata el diámetro de todos los caminos de déficit pequeño, incluyendo la proximidad a los extremos temporales.

**5. Varianza y posición en equilibrio.** Los capítulos 127–128 estiman la segunda diferencia de la varianza contra funciones de prueba y estudian la densidad del origen estacionario límite por inclinación del browniano en ventanas finitas.

## Índice de la demostración

### I. Una comparación en equilibrio

- [114 · Una transición discreta en unidades del paisaje](#capitulo-114)
- [115 · Huecos largos y lecturas con un pequeño ruido](#capitulo-115)
- [116 · Un paso entre barreras, una de ellas en la red](#capitulo-116)
- [117 · Comparación cuantitativa de las integrales de dos barreras](#capitulo-117)

### II. La sección de Airy

- [118 · Precios simultáneos en ventanas crecientes](#capitulo-118)
- [119 · Una entrada de Airy en la comparación de barreras](#capitulo-119)
- [120 · Comparación del tramo posterior desde un ancla](#capitulo-120)
- [121 · Tasa de potencia para la sección de semilla](#capitulo-121)
- [122 · Oscilaciones, inversión y momentos de la semilla](#capitulo-122)

### III. Máximos, orígenes y caminos

- [123 · Posición del máximo y separación entre dos zonas](#capitulo-123)
- [124 · Transferencia a la posición elegida y al premio](#capitulo-124)
- [125 · Corriente estacionaria, inicio plano y corte de un camino](#capitulo-125)
- [126 · Diámetro uniforme de los caminos casi óptimos](#capitulo-126)

### IV. Las correlaciones a lo largo de la característica

- [127 · Varianzas y correlaciones en la ventana característica](#capitulo-127)
- [128 · Densidad analítica del origen con un sumando browniano](#capitulo-128)

---

<a id="capitulo-114"></a>

## 114 · Una transición discreta en unidades del paisaje

[Nota original](cuantitativo/entrada.md) · [Índice](#índice-de-la-demostración)

Trabajamos en un compacto de direcciones interiores de OSBD. Usamos $r_0$ para la pendiente, $c=v'(r_0)$ para la dirección y las constantes locales
$$
             \sigma^3=\tfrac12\chi^2 v''(r_0),\qquad
             \tau=2\sigma^2/\chi,\qquad \chi=\chi(r_0).
$$
Tomamos (CU) como en el tomo II, o aplicamos el tomo III. Necesitamos [las tasas del tomo IV](manuscrito_tasas.md). La letra $s$ será aquí una duración física grande. Los resultados son uniformes si el desplazamiento central entero $m$ satisface $|m-cs|\le C_0$ con $C_0$ fijo.

### 1. Acción en la malla y fuera de ella

Sea $\Delta_s=1/(\tau s^{2/3})$, $x_j=j\Delta_s$, y sea $\beta$ un browniano bilateral anclado en cero, con varianza dos, independiente de los relojes. Ponemos
$$
   D_s(x_i;x_k)=\frac{H_{0,s}(i,m+k)+r_0(m+k-i)-s v(r_0)}
                            {\sigma s^{1/3}} .
$$
Los premios ausentes valen $-\infty$. Para una entrada $f$ en la malla, se usa $(D_sf)(x_k)=\max_i(f(x_i)+D_s(x_i;x_k))$. Cuando $f$ se da en toda la recta, para $y$ entre nodos usamos la extensión auxiliar
$$
 \begin{aligned}
       X_s(f;y)&=(D_s f)(x_k)-f(x_k),\quad
            x_k\text{ el nodo más próximo a }y,\\
       (D_s f)(y)&=f(y)+X_s(f;y).
 \end{aligned}
$$
Se desempata a la izquierda. La composición entre transiciones de OSBD se hará exclusivamente en la malla. La extensión permite usar huecos de longitud real en observaciones auxiliares. Se escribe $X_s(y)$ para la entrada $\beta$.

Por [losa §§1–2](manuscrito_tasas.md#capitulo-109), para entradas $\beta$ con deriva de constante Lipschitz acotada, los momentos de $e^{p|X_s(f;y)|}$ están uniformemente acotados para $p$ fijo y $s$ suficientemente grande. Lo mismo vale para la entrada $f(x_i)=(h_i-h_0+r_0 i)/(\sigma s^{1/3})$ del equilibrio ordinario. Todas las estimaciones de aquella nota con $b=s^{-1/3}$ admiten el presente $m$. En efecto la única corrección en el argumento de oscilación de los caminos es el sumando acotado en $b^2|i(0)-k_0|$ procedente del redondeo, y el resto en la media de una entrada con deriva se multiplica a lo sumo por $1+C_0$. La reescritura en estas unidades divide la altura por $\sigma$ y la posición transversal por $\tau$, ambos factores acotados y separados de cero. La entrada gaussiana anclada tiene la varianza requerida por $\chi\tau/\sigma^2=2$.

Para $1\le D\le s^{1/8}$, la corriente con entrada $\beta$ en $y$ puede sustituirse por $\widehat X_s(y)$ de módulo $\le D$, calculada con los incrementos de $\beta$ en $[y-D,y+D]$ y los relojes en el tubo
$$
              |(i(u)-cu)\Delta_s-y|\le D
$$
con probabilidad de modificación $\le C_jD^{-j}$ para cada $j>0$. La misma afirmación vale con las derivas anteriores. Se restringe al tubo y se recorta la corriente en $\pm D$, usando $-D$ para el vacío. En (TuboLosa) y (ColaLosa) basta usar nivel $dD$ con $d$ suficientemente chico. El radio resultante $C\sqrt D$ más el error de malla cabe en $D$ para $D$ grande. Los tubos a distancia entre centros mayor que $2D$ son disjuntos. Las afirmaciones valen simultáneamente para una lista de $l$ puntos con costo $C_j l D^{-j}$.

### 2. La salida anclada en un intervalo amplio

Hay $a>0$ tal que se puede realizar conjuntamente $D_s\beta$ con otro browniano bilateral $\widetilde\beta$ de varianza dos, sin exigir independencia entre ellos, de modo que
$$
    \mathbb E\min\left(1,\ \sup_{|y|\le s^a}
     |(D_s\beta)(y)-(D_s\beta)(0)-\widetilde\beta(y)|\right)
                               \le C s^{-a} .
 \tag{SalidaAmplia}
$$
Fijemos $0<\xi<\min(a_0/4,1/16)$, siendo $a_0$ el exponente de (PerfilPotencia) de [perfil](manuscrito_tasas.md#capitulo-107). En radio $4s^\xi$ acoplamos la entrada $\beta$ y la del equilibrio usando la dualidad de (EntradaVecina) en los nodos, con $n=\lceil4\tau s^{2/3+\xi}\rceil$. En la métrica truncada en uno el error medio es
$$
                     C s^{\xi/2} n^{-a_0}\le C s^{-\xi}.
$$
El mismo costo permite acoplar por desintegración la salida anclada en los nodos para esa entrada de equilibrio con otro browniano. En efecto los gradientes de salida tienen la misma ley. Para la primera comparación se usan los mismos relojes de la losa, independientes de la pareja de entradas. Por §1 con $D=s^\xi$, en ambas realizaciones todos los ganadores hacia los nodos de radio $2s^\xi$ usan entradas en el primer intervalo salvo probabilidad menor que toda potencia inversa de $s$, por unión sobre el número polinómico de nodos. Por contracción y anclaje el costo de la comparación de salidas en esos nodos es a lo sumo el doble del de las entradas más el costo de ese fallo. La extensión de §1 sólo agrega oscilaciones de los dos brownianos en los intervalos de malla, de máximo en primera norma $\le C s^{-1/3}\sqrt{\log s}$ por la desigualdad maximal gaussiana y unión. Se obtiene (SalidaAmplia), por ejemplo con $a=\xi$.

Se tiene además para cada $p$ fijo y $1\le H\le 2s^\xi$,
$$
      \left\|\sup_{|y|\le H}|(D_s\beta)(y)|\right\|_p
                                \le C_p(\sqrt H+\log(2+s)).
$$
Basta sumar el máximo browniano y el máximo de las corrientes en una lista polinómica de sitios usando sus momentos exponenciales. En el uso posterior $H$ crecerá como una potencia pequeña de $s$.

### 3. Un salto a parámetros reales en un punto arbitrario

Para $|p|,|q|\le1$ y centro $y$ cualquiera sea $f$ la entrada $\beta$ más una función lineal a trozos continua de pendientes $2p,2q$ a izquierda y derecha de $y$. Para algún $\gamma>0$,
$$
            \mathbb E e^{(p-q)X_s(f;y)}
                   =e^{(p^3-q^3)/3}+O(s^{-\gamma}).
 \tag{SaltoMalla}
$$
En un nodo se traslada el sistema y se ancla allí. Es (SaltoPotencia) de [balance §2](manuscrito_tasas.md#capitulo-110) con $b=s^{-1/3}$ y parámetros $p/\sigma,q/\sigma$, en un compacto fijo. Las pendientes de la entrada cambian según $\chi\tau/\sigma^2=2$ y el coeficiente de la diferencia de cubos es $\chi^2 v''(r_0)/(6\sigma^3)=1/3$. La prueba se conserva para el presente redondeo por §1. En un punto intermedio basta trasladar la esquina de la función de deriva hasta el nodo más próximo, con costo uniforme en la entrada $O(\Delta_s)$ y el doble en la corriente. La expectativa exponencial satisface por ello la misma estimación, disminuyendo el exponente si hace falta.

<a id="capitulo-115"></a>

## 115 · Huecos largos y lecturas con un pequeño ruido

[Nota original](cuantitativo/huecos.md) · [Índice](#índice-de-la-demostración)

Usamos [entrada](#capitulo-114) para la transición de OSBD a tiempo físico $s$ y [referencia](manuscrito_paisaje.md#capitulo-30) para una losa unitaria del paisaje dirigido. Ambas se aplican a un browniano bilateral $\beta$ de varianza dos independiente. Escribimos $h'$ para la salida, $X(y)=h'(y)-\beta(y)$. En OSBD usamos la extensión auxiliar de la nota anterior.

El parámetro pequeño de esta prueba será $r>0$ y
$$
             Q=r^{-1/100},\qquad L=\sqrt Q,\qquad D=L/8 .
$$
Cuando pedimos $s\ge r^{-K}$ será para un exponente fijo $K$ suficientemente grande. Precisamos el orden de elección. Los exponentes en las potencias de $r$ y los órdenes de momentos se eligen primero, y $K$ se elige al final. Se permite aumentarlo y disminuir el umbral de $r$ a lo largo de la prueba.

### 1. Dos huecos cortos

Sea $\mathcal Y\subset[a,b]\subset[-2r^{-2},2r^{-2}]$ una lista de sitios distintos de tamaño $\le r^{-12}$, con $a,b\in\mathcal Y$. Puede ser un solo sitio. Ponemos
$$
     U=h'(a)-\beta(a-L),\quad V=\beta(b+L)-h'(b),\quad
                    W=(h'(y)-h'(a):y\in\mathcal Y).
$$
Para cualquier orden fijo $m$, cualesquiera $B,P>0$ fijos y $K$ suficientemente grande, si $\|\phi\|_\infty\le1$ y $\operatorname{Lip}_\infty\phi\le r^{-B}$, vale para ambas leyes
$$
 \begin{aligned}
  [\mathbb E e^{uU+wV}\phi(W)]_{\le m}
    ={}&[e^{L(u^2+w^2)+(u^3-w^3)/3}]_{\le m}\\
       &\cdot\mathbb E\phi((\beta(y)-\beta(a))_{y\in\mathcal Y})
                                      +O(r^P).
 \end{aligned}
 \tag{DosHuecosMalla}
$$
La notación es la de [interfaces §3](manuscrito_paisaje.md#capitulo-27), con truncación formal al grado total $m$ y error coeficiente a coeficiente. Para el paisaje es (DosHuecos) con orden de error suficientemente alto en $L$. Sólo se verificará la losa discreta.

**Los dos factores de borde.** Para un centro $y$ y parámetros formales $p,q$ usamos
$$
 T_y(p,q)=\exp\{p(\beta(y)-\beta(y-L))
        +q(\beta(y+L)-\beta(y))-L(p^2+q^2)\}.
$$
A grado fijo, para cualquier $P_1>0$ aumentando $K$, tenemos
$$
       [\mathbb E T_y(p,q)e^{(p-q)X(y)}]_{\le m}
              =[e^{(p^3-q^3)/3}]_{\le m}+O(r^{P_1}) .
 \tag{FactorMalla}
$$
En efecto para parámetros reales en $[-1,1]$ la inclinación de la entrada tiene las dos derivas $2p,2q$ hasta distancia $L$, y cero más allá. Aplicamos (SaltoMalla) prolongándolas hasta infinito. Al usar el mismo browniano, las dos corrientes coinciden tras restringirse al tubo de radio $D$ y recortarse. El cambio en el promedio exponencial es $\le C_j L^{-j}$ para todo $j$ por [entrada §1](#capitulo-114) y Cauchy–Schwarz en cada ley con deriva. Así el error en el cuadrado real es $O(s^{-\gamma}+C_j L^{-j})$.

Para pasar a coeficientes, en el cuadrado de radio $1/L$ todas las derivadas de orden hasta $m+1$ de los dos miembros antes de truncar son de orden a lo sumo $C_m(1+L)^{C_m}$. Se deriva en la ley original. Los polinomios involucran los dos incrementos gaussianos, $L$ y la corriente, con momentos de tamaño polinómico en $L$. La segunda norma de la exponencial está acotada por Hölder, pues $L(p^2+q^2)\le 2/L$ y (ColaLosa) controla la corriente. Para cada derivada mixta se usa la diferencia hacia adelante con paso $r^H$, exacta en el origen para la derivada en los polinomios de grado total hasta su orden. El costo de Taylor es $\le C_m r^H(1+L)^{C_m}$ y el de la comparación de valores $\le C_m r^{-mH}(s^{-\gamma}+C_j L^{-j})$. Se toma $H$ grande según $P_1,m$ y después $j,K$ grandes. Esto prueba (FactorMalla) sin suponer que una aproximación real se pueda derivar directamente.

**La identidad central.** Consideramos la expectativa
$$
  \mathbb E\left[
    e^{u(h'(a)-h'(a-L))+w(h'(b+L)-h'(b))-L(u^2+w^2)}\phi(W)\right]
$$
a grado $\le m$. Por (SalidaAmplia) coincide con el test promediado sobre incrementos brownianos internos, como serie constante, con error $O(r^{P_1})$ para cualquier $P_1$ aumentando $K$. En detalle, en esa realización conjunta la distancia entre las listas de incrementos, truncada en uno, tiene primera norma $O(s^{-a_*})$ con $a_*>0$ del acoplamiento. Cada coeficiente es un polinomio de grado fijo en $L$ y los dos incrementos de los huecos multiplicado por el test. La diferencia se acota por la distancia truncada, por $C_m(1+r^{-B})$ y por un polinomio de grado acotado según $m$ en los módulos de esos cuatro incrementos y en $L$. Los incrementos cuestan $O_p(\sqrt L)$ en cada norma fija por la entrada y los momentos de $X$ en dos puntos. Cauchy–Schwarz y $s\ge r^{-K}$ dan el error, pues el radio del acoplamiento cubre la lista. El promedio gaussiano en los huecos exteriores da uno.

Por identidad algebraica esa exponencial es
$$
    e^{-u X(a-L)+w X(b+L)}
                  e^{uU+wV-L(u^2+w^2)} .
$$
Se localizan todas las corrientes a radio $D$ con el recorte a $\pm D$. Al grado fijo el costo es $O(r^{P_1})$ para $P_1$ arbitrario. En efecto, las normas segundas de los coeficientes originales y localizados son polinómicas en $L$, y la probabilidad de modificar algún valor es $\le C_j(2+|\mathcal Y|)D^{-j}$. Los factores centrales usan incrementos de entrada entre $a-L$ y $b+L$, impidiendo una factorización inmediata. Reescribimos
$$
 e^{uU+wV-L(u^2+w^2)}
 = e^{u(\beta(a)-\beta(a-L))+w(\beta(b+L)-\beta(b))-L(u^2+w^2)}
                         e^{uX(a)-wX(b)} .
$$
Ahora partimos las inclinaciones normalizadas en los dos huecos en intervalos disjuntos. Los datos localizados en $a-L$ y $b+L$ se separan de los centrales por los tubos y los incrementos de entrada. Las partes de la inclinación no usadas por cada factor se pueden reintegrar en él con media uno, usando copias independientes. Por tanto los factores exteriores son (FactorMalla) con parámetros $(0,u)$ y $(w,0)$, y el central conserva $e^{uU+wV-L(u^2+w^2)}\phi(W)$. El mismo argumento es válido en $a=b$. Se puede deshacer la localización en cada factor por la misma cota de momentos. El producto exterior da $[e^{(-u^3+w^3)/3}]_{\le m}$ a precisión arbitraria de potencia. Invertir ese polinomio formal de término constante uno y restituir el factor cuadrático gaussiano sólo cuesta potencias fijas de $L$ a este orden. Esto prueba (DosHuecosMalla). Se conserva la fórmula para las tres variables centrales formadas con $\widehat h=\beta+\widehat X$, también en la referencia.

### 2. Observación con ruido en los huecos largos

En una lista finita de sitios que contiene a $\mathcal Y$ tomamos una versión localizada de una vez para toda la lista. En la salida localizada sumamos ruidos $\xi_y$ independientes uniformes en $[-r^5,r^5]$, independientes del resto, un valor por sitio. Escribimos $h^*(y)=\widehat h(y)+\xi_y$ y consideramos
$$
 \left(
 h^*(a)-\beta(a-Q),\
 (h^*(y)-h^*(a):y\in\mathcal Y),\
 \beta(b+Q)-h^*(b)
 \right).
$$
Entonces para $s\ge r^{-K}$ con $K$ suficientemente grande, las leyes de este vector en OSBD y en el paisaje dirigido distan en variación total
$$
                                 \le C r^{30}.
 \tag{LecturaMalla}
$$
La constante es uniforme en las listas mayores. Para la referencia usamos [interfaces §4](manuscrito_paisaje.md#capitulo-27) y las localizaciones de [referencia §3](manuscrito_paisaje.md#capitulo-30) en la familia completa.

**Prueba.** Las extensiones de longitud $Q-L$ en los dos huecos dan incrementos gaussianos independientes del vector $(U_0,W_0,V_0)$ definido a continuación, de las corrientes localizadas en $\mathcal Y$ y de los ruidos, conjuntamente. En efecto se usan sólo incrementos de $\beta$ en $[a-L,b+L]$, pues $D<L$, y auxiliares independientes de $\beta$. La independencia no se afirma para las alturas absolutas ancladas en cero. Sea $g$ la densidad bidimensional centrada de covarianza $2(Q-L)\operatorname{Id}$. Denotemos por $(U_0,W_0,V_0)$ las variables de §1 antes de añadir el ruido, formadas con $\widehat h$. Para un test boreliano $\psi$ de módulo $\le1$ escribimos la esperanza como
$$
 \mathbb E\int_{\mathbb R^2}
  \psi(z_1,W_0+(\xi_y-\xi_a)_y,z_2)\,
       g(z-(\xi_a,-\xi_b)-(U_0,V_0))\,dz .
$$
Desarrollamos la densidad por traslación en $(U_0,V_0)$ hasta grado $m-1$. El costo del resto es $\le C_m Q^{-m/2} L^{m/2}=C_m r^{m/400}$, pues las normas integrales de las derivadas de orden $m$ cuestan $C_m Q^{-m/2}$ y las normas de orden $m$ de los dos escalares son $O_m(\sqrt L)$. Esta última cota usa las colas del recorte para controlar los momentos de las corrientes localizadas, también en el paisaje.

Para el término de índices $i,j$, $d=i+j<m$, queda por comparar el promedio de $U_0^i V_0^j\phi(W_0)$, salvo signo y factoriales, con
$$
  \phi(w)=\int_{\mathbb R^2}\mathbb E_\xi
     \left[\psi(z_1,w+(\xi_y-\xi_a)_y,z_2)
               \partial_1^i\partial_2^j g(z-(\xi_a,-\xi_b))\right]dz.
$$
Se fija $w_a=0$, ignorando ese argumento en $\phi$. Por las mismas estimaciones gaussianas su norma uniforme está acotada por $C_m Q^{-d/2}$. Su constante Lipschitz para la distancia uniforme es a lo sumo
$$
                C_m Q^{-d/2}(|\mathcal Y|r^{-5}+Q^{-1/2}) .
$$
En efecto compensamos cada cambio en $w_y$, $y\ne a$, trasladando el ruido $\xi_y$. El cambio en la medida producto se acota por la suma de los costos de traslación de las uniformes. Si $b\ne a$, el cambio en el último ruido dentro de la derivada gaussiana cuesta la norma integral de una derivada más por el módulo de ese cambio. Para $b=a$ no se necesita traslación alguna.

Tomamos $m=16000$. Tras dividir por una constante sólo dependiente de $m$, los tests son admisibles en §1 con $B=20$, $P=40$. Los coeficientes principales coinciden para ambas leyes y el resto de Taylor cuesta $O(r^{40})$. Sumando la lista fija de términos y escogiendo $K$ suficientemente grande se obtiene (LecturaMalla), con margen. Esta comparación no demanda que el vector de las lecturas discretas sin ruido tenga densidad.

<a id="capitulo-116"></a>

## 116 · Un paso entre barreras, una de ellas en la red

[Nota original](cuantitativo/barreras.md) · [Índice](#índice-de-la-demostración)

Adaptamos el [argumento de las dos barreras del tomo II](manuscrito_paisaje.md#capitulo-28). La red discreta de OSBD y la de lecturas auxiliares serán distintas. Se verifica aquí el costo cuantitativo cuando el promedio de las traslaciones se concentra en el origen.

### 1. Parámetros y enunciado

Sea $r>0$ pequeño, $\delta=r^{3/2}$, $s\ge r^{-K}$ con $K$ fijo suficientemente grande. Ponemos
$$
    \Delta=r\Delta_s,\quad q=r^{.99},\quad
    \alpha=q^{.49},\quad L=r^{-.01},\quad M=L^2,\quad
    x_0=-q\lceil L/q\rceil,\quad \ell=r^{.01}.
$$
En unidades del paso se tiene $Q=q/r$, igual al $Q$ de [huecos](#capitulo-115). La letra $L$ **aquí** denota el radio de la ventana grande, numéricamente igual a $Q$. El núcleo $A$ actúa en $\Delta\mathbb Z$ con premios
$$
                   A(x;y)=\sqrt r\,D_s(x/r;y/r),
$$
con $D_s$ y redondeo de [entrada](#capitulo-114). En la referencia usamos $R=R_\delta$, paisaje de duración $\delta$. Por escala su reescalado es el de [huecos](#capitulo-115). La medida $\mu$ es la ley de $h=z+\beta$ integrada en $dz$, con $\beta$ browniano bilateral de varianza dos. $\mu_M$ la restringe a $|h(x_0)|\le M$. El perfil es independiente del núcleo. Si $P=A$ consideramos $Ph$ sólo en $\Delta\mathbb Z$ para el enunciado. Usamos fuera de esa red la extensión auxiliar de [entrada §1](#capitulo-114) a escala $r,\sqrt r$ para las lecturas de la prueba.

Sean $f$ semicontinua superior, $g$ semicontinua inferior, con valores permitidos $-\infty$ y $+\infty$ respectivamente. Son inactivas, es decir, toman estos valores, fuera de $[-L/2,L/2]$. Además $g$ es inactiva fuera de $\Delta\mathbb Z$. Se pueden suponer finitas cada una en al menos un punto. Ponemos
$$
 \begin{aligned}
    F(x)&=f(x-a)+u,\qquad G(x)=g(x-b)+v,\\
    K^M(P;F,G)&=\int \mathbf1_{\{h\ge F\}}\,\mathbb P(Ph\le G)\,\mu_M(dh).
 \end{aligned}
$$
El promedio $\mathbb E_*$ toma $a,u,v$ uniformes en $[0,\ell]$ y $b$ uniforme en $[0,\ell]\cap\Delta\mathbb Z$, los cuatro independientes. Entonces
$$
    \mathbb E_* |K^M(A;F,G)-K^M(R;F,G)|
                                      \le C r^{9/5}.
 \tag{BarrerasMalla}
$$
La estimación es uniforme en las barreras y podemos condicionar en sus formas aleatorias medibles independientes del núcleo, las traslaciones y la entrada.

### 2. Localización de dos casi contactos

Para $x$ fijo, $J=[x,x+2q]$ y $f_a=f(\cdot-a)$, usamos el evento
$$
 \beta(y)-\beta(x)\ge f_a(y)-\sup_J f_a-C_0\alpha
                    \qquad\text{para todo }y,
$$
declarado vacío si $\sup_J f_a=-\infty$. Para $g_b$ se invierte la desigualdad y se usa $\inf_J g_b$ y $+C_0\alpha$, con la convención correspondiente. La probabilidad, promediada también en su traslación, es para cada uno de los dos eventos a lo sumo
$$
                 C_{p,C_0}\ell^{-1}\alpha^2(1+L/\alpha^2)^{1/p}
                 \qquad (p>1).
$$
En efecto, por (Lugar) y su prueba, al expresar el evento en las coordenadas de la barrera el intervalo de longitud $2q$ toca una celda de lado $d=\alpha^2$ con un punto a distancia vertical $\le (C_0+1)\alpha$ del máximo del perfil perturbado por el browniano. La excepción por oscilación tiene probabilidad menor que toda potencia de $r$ para cada traslación. El argumento de levantar una celda en $(C_0+2)\alpha$, con dos rampas de longitud $d$ y energía acotada, da por Hölder una esperanza del número de tales celdas a lo sumo $C_{p,C_0}(1+L/d)^{1/p}$, también para $-g$ con soporte discreto. Por estacionariedad de incrementos se usa un solo browniano en esas coordenadas al integrar. Para la traslación real la fracción correspondiente a cada celda es $\le (d+2q)/\ell$. Para la de red es $\le(d+2q+2\Delta)/\ell$, y $\Delta\le d$. La prueba de (Opuestos), por Harris para los incrementos hacia afuera desde $x$, acota la probabilidad conjunta promediada por el producto. Da
$$
                    C_{p,C_0}\ell^{-2}\alpha^4(1+L/\alpha^2)^{2/p}.
 \tag{OpuestosMalla}
$$
El argumento utiliza únicamente los incrementos de entrada.

### 3. La ley del historial de las lecturas

En $[x_0,-x_0]$ usamos las $N=2\lceil L/q\rceil$ celdas cerradas de largo $q$ y las subdividimos en $\lceil q/r^{10}\rceil$ subintervalos iguales por celda. Esta malla auxiliar, con todos sus extremos, tiene a lo sumo $r^{-12}$ puntos para $r$ pequeño. Al dividir sus posiciones por $r$ queda en el dominio de (LecturaMalla). En la salida suministrada en tales puntos sumamos ruidos independientes uniformes en $[-\sqrt r\,r^5,\sqrt r\,r^5]$, un solo ruido por punto, independiente del resto. La entrada se lee exacta. Bajo $\mu_M/(2M)$ se empieza en modo entrada con el valor uniforme e independiente de los incrementos en $x_0$. Al comienzo de cada celda se puede, usando sólo el historial y las barreras fijadas,

* detenerse,
* leer el tipo actual en toda la malla de la celda y conservarlo,
* omitir la celda salvo la lectura del otro tipo en su extremo derecho y cambiar a éste.

La diferencia en variación total de los historiales para los dos núcleos es $O(r^{26})$, uniformemente en reglas comunes. Para verlo localizamos todas las corrientes en unidades naturales a radio $\sqrt Q/8$ y truncamos a ese nivel como en [huecos](#capitulo-115). Cambiar al menos un dato cuesta $O(r^{40})$ por unión y elección de un orden de momentos grande. Agrupamos las excursiones en modo salida como en [barreras §3](manuscrito_paisaje.md#capitulo-28). Si desde $a_0-q$ se cambia a salida y se lee hasta $b_0$, agregando siempre la vuelta a entrada en $b_0+q$, la ley del segmento para $a_0,b_0$ prefijados es la de (LecturaMalla) con la escala de posiciones $r$ y de alturas $\sqrt r$. Esto incluye la excursión de un punto y la vuelta ficticia al terminar en salida. La regla de parada en $b_0$ sólo restringe esa ley a un evento en el prefijo observado. Por ello cambiar de núcleo cuesta por excursión a lo sumo $C(N+1) r^{30}$, sumando sobre los posibles finales.

La independencia necesaria se conserva con los ruidos. Para un itinerario fijo los incrementos brownianos usados por esta excursión están en $[a_0-q,b_0+q]$, con interiores disjuntos de los demás intervalos. Los centros de los auxiliares anteriores son $\le a_0-2q$ y los posteriores $\ge b_0+2q$. La separación supera dos veces el radio de localización en estas unidades. Los ruidos se usan sólo dentro de una excursión. Así las leyes con itinerario prefijado son productos restringidos por las decisiones sucesivas. Las restricciones de parada son compatibles pues se trabaja sobre una localización única en toda la lista. Las lecturas absolutas se recuperan con el valor inicial de cada segmento. El telescopio sobre $\le N+1$ transiciones de probabilidad, intercalando las lecturas exactas de entrada y agregando pasos inertes si hace falta, da la cota ya que $N=O(r^{-1})$.

### 4. De la malla auxiliar a la prueba en la red original

Con probabilidad de excepción $O(r^{40})$ y aumentando $K$, la oscilación conjunta de las dos alturas en cada par de celdas consecutivas es $\le\alpha$, incluyendo las lecturas con ruido y los valores verdaderos. En cada subintervalo de malla auxiliar la oscilación de cada perfil por separado, incluyendo sus lecturas, es $\le r^3$. Para la salida discreta esto se verifica en su extensión a la recta. En efecto, en unidades naturales, (SalidaAmplia) permite que sus incrementos desde cero disten uniformemente a lo sumo $r^4$ de los brownianos en toda la lista y entre los puntos, con dicho costo, eligiendo $K$ de modo que $s^{a_*}\ge 3r^{-2}$ y $s^{-a_*}\le r^{45}$ con $a_*$ el exponente del acoplamiento. Para la referencia vale (Est). Se aplican el máximo browniano en las celdas dobles y en los subintervalos y unión, usando que $\alpha/\sqrt q$ y $r^3/r^5$ crecen como potencias de $1/r$. Para comparar entre sí los dos perfiles en los extremos de celda se usan momentos arbitrarios de la corriente, de escala $\sqrt r=o(\alpha)$ con ahorro de potencia. Las oscilaciones por separado y las diferencias se pueden exigir con margen fijo, por ejemplo de un cuarto del umbral.

En cada subintervalo comparamos la entrada leída a la izquierda con el supremo de $F$ en él y la salida leída a la izquierda con el ínfimo de $G$. El ínfimo tiene en cuenta sólo los nodos de la red original donde se impone la barrera. En las buenas oscilaciones los dos umbrales globales de $u,v$ cambian a lo sumo en $r^3$ cada uno frente al test verdadero, incluso si hay muchos nodos en cada subintervalo. El costo tras promediar es $O(r^3/\ell+r^{40})$.

Aplicamos el algoritmo de [barreras §4](manuscrito_paisaje.md#capitulo-28). Desde el valor $z_j$ al comienzo $x$ de la celda, la entrada es segura en una celda si $z_j>\sup F+2\alpha$ allí y la salida si $z_j<\inf G-2\alpha$ allí. Si en la celda siguiente el otro tipo es seguro, se lee el actual en la presente y se verifican sus pruebas de malla auxiliar. Si no lo es, se exige seguridad del actual en ambas celdas y se cambia al otro omitiendo la presente. Todo fallo da rechazo, completar el recorrido da aceptación. Se agrega una celda final vacía. La seguridad en la celda presente del tipo que no se lee se conserva por inducción desde el borde vacío. Todas las certificaciones son válidas en las buenas oscilaciones.

Si ambos tests globales, verdadero y auxiliar, pasan y se rechaza por seguridad, se tiene con $J=[x,x+2q]$
$$
                 \inf_J G-2\alpha\le z_j\le\sup_J F+2\alpha.
$$
Como $|z_j-h(x)|\le\alpha$ y las dos barreras se cumplen para sus perfiles respectivos, ocurren los dos eventos de §2 con $C_0=4$. Además, dados $h,a,b$, se necesita
$$
 \begin{aligned}
       h(x)-\sup_J f_a-3\alpha&\le u\le h(x)-\sup_J f_a+\alpha,\\
       h(x)-\inf_J g_b-\alpha&\le v\le h(x)-\inf_J g_b+3\alpha .
 \end{aligned}
$$
Para las cotas por la verdad de las pruebas se usan los puntos de máximo y mínimo y la oscilación conjunta. Por (OpuestosMalla), la unión sobre celdas, §3 y la masa $2M$, el costo total es
$$
       C_p M\left[r^{26}+r^3/\ell+
                     N\ell^{-4}\alpha^6(1+L/\alpha^2)^{2/p}\right].
$$
Para $p=100$, el exponente del último término es $2.9106-1-.04-.02-.019604>1.8$. Esto prueba (BarrerasMalla).

<a id="capitulo-117"></a>

## 117 · Comparación cuantitativa de las integrales de dos barreras

[Nota original](cuantitativo/transicion.md) · [Índice](#índice-de-la-demostración)

### 1. La estimación que se va a iterar

A tiempo físico $S$ grande tomamos $A=D_S$ de [entrada](#capitulo-114) y $R=R_1$ la referencia de duración uno. Sea
$$
       K(P;f,g)=\int\mathbf1_{\{h\ge f\}}\,
                               \mathbb P(Ph\le g)\,\mu(dh),
$$
con la medida sin restricción vertical de [barreras](#capitulo-116). Para $C_1$ fijo, $B=(\log S)^{C_1}$ y $C_1\ge1$ suponemos

* $f,-g$ semicontinuas superiores con valores en $[-\infty,B]$, ambas inactivas fuera de $[-B,B]$, y $g$ inactiva fuera de $\Delta_S\mathbb Z$,
* cada una de $f,-g$ es al menos $-B$ en algún punto.

Hay $\kappa>0$ tal que uniformemente en esos datos, en direcciones interiores en compacto y en redondeos acotados como en [entrada §1](#capitulo-114),
$$
             |K(A;f,g)-K(R;f,g)|\le C S^{-\kappa}.
 \tag{PruebasPotencia}
$$
No se restringe el número de puntos de prueba. La primera barrera se comprueba en todo el continuo incluso en el término de OSBD.

### 2. El telescopio

Fijamos $n=\lceil S^\lambda\rceil$, $\delta=1/n$, $r=\delta^{2/3}$, $s=S\delta$. Se toma $\lambda>0$ tan pequeño que $s\ge r^{-K}$ con todas las elecciones de [barreras](#capitulo-116). Tras aumentar $K$ si hace falta, basta $0<\lambda<\min(1/10,3/(3+2K))$. En $u=j\delta$, $0\le j\le n$, usamos el origen entero $m(u)=\lfloor cSu\rfloor$ salvo $m(1)=m$ el entero prescrito para $A$. Para $u<w$ en esta partición, $A_{u,w}$ usa los relojes entre $Su$ y $Sw$, posiciones $i$ respecto de $m(u)$ y $k$ respecto de $m(w)$, en la red $\Delta_S\mathbb Z$, con altura centrada como en $D_S$ usando en el centrado el avance total y la duración del tramo, y divisor $\sigma S^{1/3}$. En particular $A_{u,u+\delta}$ tiene la forma de [barreras §1](#capitulo-116), con $\Delta=r\Delta_s=\Delta_S$. Los desplazamientos centrales de cada tramo tienen errores acotados. La composición es exacta en la red porque los términos del centrado son aditivos. Para la referencia usamos $R_{u,w}$ y composición en $\mathbb R$.

Trasponemos intercambiando los dos argumentos espaciales, con acción por máximo de sumas, e identidad a duración cero. El campo $A$ se entiende independiente de la referencia y del perfil integrado. Definimos, con barrera superior sólo en la red,
$$
    J(u)=\mathbb E\mu\{h\ge R_{1-u,1}^{\top} f,\
                             h\le - A_{u,1}^{\top}(-g)\}.
$$
La elección del tramo de la referencia sólo fija su duración. Por [identificación §3](manuscrito_paisaje.md#capitulo-29), (Adj) e (Invertir) para la referencia,
$$
 J(0)=K(A;f,g),\qquad J(1)=K(R;f,g).
$$
Para $F=R_{1-u,1}^{\top} f$ y $G=-A_{u+\delta,1}^{\top}(-g)$ tenemos
$$
  J(u)-J(u+\delta)
    = \mathbb E\big[K(A_{u,u+\delta};F,G)-K(R_\delta;F,G)\big].
 \tag{PasoMalla}
$$
Ambos pasos centrales son independientes de $F,G$ y de la entrada. Para el primer término se usa $A_{u,u+\delta}h\le G$ si y sólo si $h\le-A_{u,u+\delta}^{\top}(-G)$ sobre los nodos. En el segundo (Invertir) transforma la condición en $k\ge R_\delta^\top F$, $k\le G$ para $k$ integrado en $\mu$. Se toma entonces el tramo de referencia inmediatamente anterior a $1-u$. La igualdad se aplica a eventos medibles por semicontinuidad, restricción a compactos y listas numerables. En §3 verificamos la finitud.

En (PasoMalla) trasladamos $f,g$ como en (BarrerasMalla) con parámetros $a,b,u_*,v_*$, reservando $u$ para el tiempo. Por estacionariedad espacial de los campos, equivarianza vertical e independencia de los tramos exteriores, se pueden trasladar directamente $F,G$ con esos mismos parámetros para cada esperanza. Es aquí donde se necesita que $b$ sea múltiplo de $\Delta_S$.


### 3. Restricciones a una ventana y a un intervalo vertical

Recortamos $F,G$ antes de trasladarlas a $[-L/2,L/2]$ con $L=r^{-.01}$, extendemos por los valores inactivos y usamos $\mu_M$ de [barreras](#capitulo-116). El error integrado en cada término del paso es menor que toda potencia de $r$. Damos los detalles para poder aplicarlo con muchas observaciones.

Sea $Y=L^{1/20}$. Entonces $B=o(Y)$ y una pérdida polinómica fija en $S$ se absorbe en la elección de una potencia de $Y^{-1}$ suficientemente alta. En lo que sigue una excepción despreciable significa de probabilidad $\le C_p Y^{-p}$ para todo $p>0$. Los sucesos buenos no dependen de la variable vertical $z$ en $h=z+\beta$.

**Barreras exteriores.** Por (Global) de [identificación §2](manuscrito_paisaje.md#capitulo-29), salvo excepción despreciable la referencia da
$$
         F(x)\le B+Y(1+B+|x|)^{1/4}-(|x|-B)_+^2 .
$$
En un punto original $x_f$ con $f(x_f)\ge-B$ tenemos $F(x_f)\ge-B-Y(1+2B)^{1/4}$ usando el tránsito de $x_f$ al mismo lugar. Esto incluye duración cero.

Para $G$ sea $w=1-u-\delta$. Si $w>0$, en las unidades propias de $Sw\ge s$ aplicamos (TechoLosa) de [losa §1](manuscrito_tasas.md#capitulo-109) con $y=Y$. Para cada $y_0$ en la red original de soporte de $g$ y simultáneamente en todos los orígenes $x$,
$$
        A_{u+\delta,1}(x;y_0)
            \le C w^{1/3}Y-d\sqrt Y\,w^{-1/3}|x-y_0|.
 \tag{ExteriorMalla}
$$
En efecto, la oscilación de la fila menos el desplazamiento característico domina la distancia neta salvo el redondeo, y la conversión usa las escalas $w^{2/3},w^{1/3}$. La potencia de $S$ en $Y$ es pequeña, de modo que $Y\le (Sw)^{2/3}$, el error de redondeo se absorbe en el primer término y la probabilidad de fallo es $\le C e^{-dY^{3/2}}$ por punto. Se unen a lo sumo $C(1+B)S^{2/3}$ puntos. Además, hacia un punto $y_g$ con $-g(y_g)\ge-B$, el máximo sobre los orígenes es al menos $-C w^{1/3}Y$ por (ColaLosa) para entrada cero con el mismo tipo de excepción. Se alcanza en un origen $x_g$ con $|x_g-y_g|\le C\sqrt Y$ por (ExteriorMalla). Por consiguiente, también para $w=0$ con $x_g=y_g$, salvo excepción despreciable
$$
 \begin{aligned}
       -G(x)&\le B+CY-d\sqrt Y (|x|-B)_+,\\
       -G(x_g)&\ge-B-CY,\qquad |x_g|\le B+C\sqrt Y .
 \end{aligned}
$$
Aquí se extiende $G$ por $+\infty$ fuera de la red.

**Paso central.** Para cada uno de los dos núcleos $P$ del paso, salvo excepción despreciable,
$$
         |\beta(x)|+|(P\beta)(x)|\le C Y(1+|x|)^{3/4}
$$
en la red, y vale la parte de entrada en toda la recta. Para la referencia se aplica (Salida) de [identificación](manuscrito_paisaje.md#capitulo-29). Para la salida de OSBD basta usar la cota browniana de la entrada y los momentos arbitrarios de la corriente en un nodo, uniformemente acotados por (ColaLosa) y el factor $\sqrt r$. Se suman las probabilidades sobre la red con pesos $(1+|x|)^{-3p/4}$ y $p$ arbitrariamente grande, pagando $O(S^{2/3})$ por unidad de longitud.

**Integración.** Tras las traslaciones de módulo a lo sumo uno, los dos puntos de control pertenecen a la ventana recortada y en ellos se requiere $|z|\le C Y^2$ para satisfacer las dos pruebas, incluso con las barreras recortadas. En este intervalo vertical, $|h(x_0)|\le M=L^2$ para $L$ grande. Además todas las restricciones omitidas se cumplen. Para $|x|\ge L/2-1$ los términos de caída cuadrática y lineal dominan los términos de orden $Y(1+|x|)^{3/4}+Y^2$, pues $\sqrt Y L^{-1/4}\to0$. Por tanto ambos recortes son inocuos en el suceso bueno.

En la excepción, la integral recortada es a lo sumo $2M$, aun si desaparece una barrera. La longitud vertical admisible original tiene segunda norma acotada por un polinomio en $S$. En efecto para $F$ usamos el punto $x_f$ como arriba con el control aleatorio de (Global) en vez de $Y$. Para $-G$ podemos tomar el origen de la vertical hacia $y_g$ en el tramo de OSBD. Es determinista, está a distancia $O(1+S^{1/3})$ de $y_g$ y su precio centrado es al menos $-C S^{2/3}$, pues cobra una cantidad no negativa. Aún trasladando los puntos, la entrada y la salida correspondientes tienen segundas normas polinómicas por el browniano y los momentos de las corrientes. Esto prueba la afirmación de finitud, también para $J$ sin paso central, y por Cauchy–Schwarz el error de los recortes. Si alguna barrera recortada resulta vacía tratamos el caso por la misma cota de excepción.


### 4. Retirar las traslaciones

En cada (PasoMalla) aplicamos (BarrerasMalla) condicionalmente en las barreras recortadas y usamos §3. La suma da
$$
        \mathbb E_*|K(A;f_*,g_*)-K(R;f_*,g_*)|
                    \le C n r^{9/5}=C r^{3/10}.
$$
Aquí $f_*,g_*$ denotan los datos originales trasladados. En cada extremo del telescopio usamos (Longitud)
$$
       K(P;f,g)=
        \mathbb E\left[\inf_y(g(y)-(P\beta)(y))
                           -\sup_x(f(x)-\beta(x))\right]_+ ,
$$
con la parte positiva dentro de la esperanza. Por la biyección de los nodos al trasladar $g$, la diferencia respecto del valor sin traslaciones se domina por $2\ell$ más las medias de los módulos de continuidad a distancia $\ell=r^{.01}$ en $[-B-1,B+1]$ de la entrada y de la salida, esta última sólo en nodos. Para un browniano esas medias son $\le C\sqrt{\ell\log(2+B/\ell)}$ por las colas del máximo y unión sobre intervalos de largo $2\ell$. Esto cubre la salida de referencia por (Est).

Para la salida de OSBD en esta ventana se puede restar su valor en cero y aplicar (SalidaAmplia) de [entrada](#capitulo-114). El error en media de la distancia uniforme sin truncar es $\le C(\sqrt{B+1}+\log(2+S)) S^{-a_*/2}$ por Cauchy–Schwarz con la segunda norma de aquella nota y la del browniano. Se usa $d\le\min(1,d)(1+d)$ para la distancia $d$. Ambos costos son $O(S^{-\kappa})$ para cualquier $0<\kappa<\min(\lambda/300,a_*/2)$ porque $\lambda$ es ahora fijo positivo. Resulta (PruebasPotencia). No se ha pedido continuidad de las barreras ni aproximación de sus valores con una malla menos fina.

<a id="capitulo-118"></a>

## 118 · Precios simultáneos en ventanas crecientes

[Nota original](cuantitativo/techos.md) · [Índice](#índice-de-la-demostración)

### 1. Un techo con un único error en toda la recta

Sea $P=D_s$ de [entrada](#capitulo-114) o $P=R_1$ de la referencia. Para $D\ge1$ y OSBD suponemos $D\le d_0 s^{1/3}$ con $d_0>0$ suficientemente pequeño. Para el paisaje no se impone cota superior. Hay $k>0$ tal que, para todo $\eta>0$ fijo, con costo de excepción $\le C_\eta e^{-d_\eta D^3}$ se tiene
$$
             P(x;y)\le C_\eta D^2
                            +\eta D\min(|x|,|y|)-kD|x-y|
                   \quad\text{para todo }x,y .
 \tag{TechoRecta}
$$
Aquí y en lo que sigue las condiciones sobre $x,y$ se toman en la red propia para OSBD y en el continuo para la referencia.

En efecto, para OSBD aplicamos (Multiescala) de [premio superior §3](manuscrito_forma.md#capitulo-87) con unidad de altura $s^{1/3}/D$, a partir de cada celda de ancho uno en las unidades de [entrada](#capitulo-114). Se necesitan a lo sumo $C$ celdas de aquella prueba para cubrir una celda de éstas pues $R_s\asymp s^{2/3}$. El tiempo de la unidad es comparable a $s/D^3$ y queda entre uno y $s$ para $D$ suficientemente grande y $d_0$ suficientemente pequeño, por (CU). En la celda de índice entero $j$ usamos $u=D^3+\epsilon D^2 |j|$. En la notación de esa prueba el premio dividido por la unidad es $\sigma D$ veces el actual y la oscilación penalizada domina la distancia $|x-y|$ multiplicada por $\tau D^2$, salvo un error $O(D^2 s^{-2/3})$ por redondeo. Tras dividir por $\sigma D$, ajustar el intercepto y escoger $\epsilon$ pequeño según $\eta$, se obtiene la cota con $|x|$ en vez del mínimo, salvo costo
$$
             C\sum_{j\in\mathbb Z}\exp(-d(D^3+\epsilon D^2|j|))
                                    \le C_\eta e^{-d_\eta D^3}.
$$
La misma aplicación por celdas de salida da $|y|$. Para $D$ acotado se puede aumentar la constante de la probabilidad.

### 2. Piso en una caja

Para $A>0$ fijo, reduciendo $d_0$ según $A$ en OSBD, salvo probabilidad $C_Ae^{-d_A D^3}$,
$$
                 P(x;y)\ge-C_A D^2
                       \qquad (|x|,|y|\le A D).
 \tag{PisoCaja}
$$
Esto incluye acceso simultáneo. Para demostrarlo usamos [puentes §1](manuscrito_forma.md#capitulo-86) con los controles de [losa §1](manuscrito_tasas.md#capitulo-109). Damos la verificación con la probabilidad requerida. Trabajamos en filas enteras para los cruces. Con $c=v'(r_0)$ y $m=cs+O(1)$, las ventanas tienen centro $0,m$ y radio $\tau A D s^{2/3}$.

Tomamos $z_\pm=r_0\pm H D s^{-1/3}$ con $H$ fijo grande según $A$, y después $d_0$ pequeño para mantener ambas pendientes en un compacto ampliado. Entonces $|v'(z_\pm)-c|s$ está entre $\kappa H D s^{2/3}$ y $\Gamma H D s^{2/3}$. En el equilibrio ordinario a $z_-$, independiente al empezar de los relojes de la losa, todos los destinos $j$ de la segunda ventana tienen óptimos que parten en filas $i'(j)$ en
$$
            [(\tau A+1)D s^{2/3},\ C_A D s^{2/3}]
$$
salvo costo $C_A e^{-d_A D^3}$. En efecto en los dos destinos extremos (TuboLosa) en su propia dirección con $y=D^2$ da que el origen dista de $j-v'(z_-)s$ a lo sumo $C D s^{2/3}$ con constante del compacto ampliado. Se escoge $H$ para dejar el margen anunciado y se usa la monotonía de los orígenes mínimos, consecuencia del intercambio entre dos óptimos del mismo perfil al encontrarse.

Para todos estos caminos simultáneamente el premio centrado al precio $z_-$, en unidades originales, es $\ge-C_A D^2s^{1/3}$ con el mismo tipo de excepción. En efecto ese premio vale
$$
       h_j(s)-h_{i'(j)}(0)+z_-(j-i'(j))-s v(z_-).
$$
Se controla primero la corriente de equilibrio hacia $m$ desde su ancla característica $m-\lfloor v'(z_-)s\rfloor$ por (ColaLosa) con $y=D^2$. Se resta la oscilación respecto de las dos anclas espaciales a tiempos cero y $s$ de las alturas centradas por la pendiente. En radios $C_A D s^{2/3}$ y con umbral $D^2 s^{1/3}$, (Ventanas) de [coeficiente §2](manuscrito_equilibrio.md#capitulo-23) da el costo buscado porque $\min(D^3,D^2 s^{1/3})\ge D^3$ al tomar $d_0\le1$. Al volver a precio $r_0$,
$$
 |(r_0-z_-)(j-i'(j))-s(v(r_0)-v(z_-))|\le C_A D^2 s^{1/3}
$$
por el control del avance y (CU).


En el ambiente reflejado, negando las filas e invirtiendo el tiempo, repetimos el argumento a $z_+$ y con destinos $-i$ para $i$ en la primera ventana. Los orígenes quedan a la izquierda de $-m-(\tau A+1)D s^{2/3}$ con desvíos respecto de $-m$ de módulo $\le C_A D s^{2/3}$, ajustando el margen en $H$. La inversión de las listas de cobros da caminos originales desde $i$ hasta filas $j'(i)$ a la derecha de la segunda ventana con $|j'(i)-m|\le C_A D s^{2/3}$. En detalle, si el origen reflejado es $-j'$, la primera marca de esa lista está en $-j'$ o $-j'+1$, y la última en $-i$. Invirtiendo se puede terminar en $j'$ o $j'-1$, y se toma ese destino como $j'(i)$. Los avances son positivos para $s$ grande por el margen interior y la elección de $d_0$. Se conservan al menos los cobros de la lista y se pierde a lo sumo $|r_0|$ en precio. Esto prueba el mismo piso para los nuevos caminos.

Para cada $i,j$ las trayectorias desde $i$ hasta $j'(i)$ y desde $i'(j)$ hasta $j$ deben encontrarse. Se intercambian sus continuaciones conservando la suma de precios centrados, como en [puentes](manuscrito_forma.md#capitulo-86). El premio de la otra pareja, $i'(j)$ hasta $j'(i)$, está acotado por $C_A D^2s^{1/3}$ por (TechoRecta) con $\eta=1$, sin condicionar en las filas seleccionadas. Tras volver a las unidades de [entrada](#capitulo-114) resulta (PisoCaja).

### 3. Transferencia al paisaje

Fijamos una dirección interior y $D$ y usamos la convergencia cualitativa (Paisaje) de [OSBD](manuscrito_paisaje.md#capitulo-31), ya demostrada antes de las tasas del tomo IV. Para cada lista finita de pares las cotas (TechoRecta) y (PisoCaja) pasan al límite por convergencia conjunta y el carácter cerrado de las desigualdades. Se redondea hacia el interior de la caja en los puntos de borde. La probabilidad de inaccesibilidad de algún par de una lista fija tiende a cero, de modo que no afecta la convención $H^+$. Los costos no dependen de la lista. Por agotamiento de conjuntos densos numerables y continuidad se obtienen ambas estimaciones en la referencia, para todo $D$ en el rango indicado. Usar esa convergencia sin tasa en este punto no presupone una estimación cuantitativa de las leyes.

En particular, para la primera línea parabólica $U(x)=R_1(0;x)$,
$$
 \begin{aligned}
       U(x)&\le C D^2-kD |x| \quad (x\in\mathbb R),\\
       U(x)&\ge-C_A D^2 \quad (|x|\le A D)
 \end{aligned}
 \tag{CajaAiry}
$$
simultáneamente salvo probabilidad $C_Ae^{-d_A D^3}$. Para cada compacto fijo, la norma uniforme de $U$ tiene momentos exponenciales a todo parámetro. En el caso de OSBD, para obtener la misma conclusión de integrabilidad uniforme a medida que $s$ crece a parámetro fijo sobre una caja fija, en el lado negativo de $H^+$ por encima del último nivel de (PisoCaja) basta la cota determinista $Cs^{2/3}$ y el fallo $Ce^{-ds}$. En el positivo, para el verdadero $H$ se usa (ColaLosa) con entrada cero y un número acotado de celdas de salida. En fallo de acceso para $H^+$ basta de nuevo el control determinista con ese costo.

<a id="capitulo-119"></a>

## 119 · Una entrada de Airy en la comparación de barreras

[Nota original](cuantitativo/aire.md) · [Índice](#índice-de-la-demostración)

### 1. Sustitución de la evolución de una sección

Sea $U(x)=R_1(0;x)$, primera línea de Airy parabólica, independiente del núcleo siguiente $P$, que es bien $A=D_S$ o bien una copia de $R=R_1$. Para $C_0\ge1$ fijo y $1\le D\le(\log S)^{1/3}$, consideremos cualquier barrera superior $g$ en la red $\Delta_S\mathbb Z$ activa sólo en $[-C_0D,C_0D]$. Los umbrales son arbitrarios. Hay constantes $C,d,\kappa>0$ uniformes en las direcciones interiores de un compacto, los redondeos acotados y la barrera, tales que
$$
      \big|\mathbb P(AU\le g)-\mathbb P(RU\le g)\big|
                          \le C e^{-dD^3}+C S^{-\kappa} e^{C D^3}.
 \tag{CambiarAiry}
$$
El segundo evento también se lee sólo en los nodos activos. En particular para $D^3$ comparable a $\log S$ con coeficiente suficientemente pequeño obtenemos error de potencia.

Sea $W=J D$ para $J$ grande fijo según $C_0$. Reemplazamos $U$ fuera de $[-W,W]$ por dos brownianos libres de varianza dos con incrementos independientes, pegados a las alturas en los extremos. Llamamos $U^*$ al perfil resultante. Salvo costo $C e^{-dD^3}$ el resultado de $P$ coincide para las dos entradas en todos los puntos de prueba. En efecto el camino desde cero da un piso $-C D^2$ por (PisoCaja) y (CajaAiry) de [techos](#capitulo-118). Para el precio desde $x$ a cualquier $y$ de la ventana, (TechoRecta) da el techo $C D^2-kD |x|$. Además $U(x)\le C D^2$ en toda la recta. Las dos prolongaciones quedan por debajo de $C' D^2+(k/2)D (|x|-W)$ fuera de la ventana de entrada al costo anunciado, por la martingala exponencial browniana. Las constantes de estas cotas se eligen antes de $J$. Se toma $J$ de modo que ninguna contribución exterior alcance el piso. Los valores de salida de $U$ quedan simultáneamente en $[-C D^2,C D^2]$ con esa probabilidad. Por lo tanto, si hay un umbral menor que $-2C D^2$ ambas probabilidades originales son pequeñas, y se pueden suprimir umbrales mayores que $2C D^2$ al mismo costo. Admitimos en lo que sigue que queda al menos un umbral y que todos los activos son de ese orden. Las barreras vacías se comparan directamente.


### 2. El puente libre en la ventana ampliada

Usamos [Dauvergne, *Wiener densities for the Airy line ensemble*, teorema 1.8](https://arxiv.org/pdf/2302.00097#page=6), con una línea liberada y longitud $4W$. Precisamos la forma en que se usa. Existe una ley auxiliar de líneas tales que, dados los datos exteriores de la primera en $[-2W,2W]$ y las demás líneas, la primera dentro de ese intervalo es un puente browniano libre de varianza dos entre sus dos alturas exteriores $l,r'$. Fuera del interior liberado ya se cumple el orden estricto. La probabilidad $\pi_W$ de que la primera supere también en el interior a la segunda, que llamamos $V$, cumple
$$
                         \pi_W\ge \exp(-C W^3).
$$
Condicionalmente a ese evento se obtiene la ley de las líneas de Airy parabólicas, con primera línea de ley $U$. Para mover el enunciado de $[0,4W]$ sumamos a todas las líneas evaluadas en $x+2W$ la función afín $(x+2W)^2-x^2$, que conserva el orden y el carácter libre de los puentes. Se usa la estacionariedad de las líneas después de retirar la parábola. La varianza dos está en la convención de [la introducción del mismo trabajo](https://arxiv.org/pdf/2302.00097#page=2).

En la ley aceptada podemos exigir
$$
       |l|,|r'|,\ |U(-W)|,|U(W)|\le M_0,\qquad
       \sup_{[-W,W]} V\le M_0,\qquad M_0=C_J D^2,
$$
con costo $\le C_J e^{-d_J D^3}$ por (CajaAiry) en radio $2J D$ y el orden. El costo se estima en la ley aceptada, de modo que no recibe el factor $\pi_W^{-1}$. En la ley auxiliar previa a aceptar conservamos ahora estos indicadores, sin normalizarlos. Las restricciones sobre $l,r',V$ se leen en los datos condicionantes. Las otras dos se aplican dentro de la integral de la línea libre. Las prolongaciones brownianas de §1 se sortean siempre independientemente de los datos de las líneas.

### 3. Una mezcla con signo de pruebas inferiores

Sea $p_t(z)=(4\pi t)^{-1/2}e^{-z^2/(4t)}$. Para extremos y segunda curva fijados como en §2, sea $a_-(v)$ la probabilidad de que el puente libre en $[-2W,-W]$ desde $l$ a $v$ quede estrictamente por arriba de $V$. Análogamente sea $a_+(w)$ la de la derecha desde $w$ a $r'$. Son funciones no decrecientes entre cero y uno por traslación lineal del puente. Sea
$$
 \begin{aligned}
       b_-(v)&=\mathbf1_{\{|v|\le M_0\}}p_W(v-l)a_-(v),\\
       b_+(w)&=\mathbf1_{\{|w|\le M_0\}}p_W(r'-w)a_+(w),
 \end{aligned}
$$
con $p_W$ la densidad $p_t$ a tiempo $W$. Por desintegración del puente en los dos cortes interiores, el promedio restringido de la prueba de salida para la ley auxiliar, incluyendo el indicador de aceptación y dados los exteriores, es
$$
 \frac{1}{p_{4W}(r'-l)}
 \int b_-(h(-W))\,b_+(h(W))\,
        \mathbf1_{\{h>V\ {\rm en}\ [-W,W]\}}
           \mathbb P(Ph\le g)\,\mu(dh).
 \tag{PuenteLibre}
$$
En efecto la restricción de $\mu$ al intervalo interior empieza en Lebesgue en $-W$ y tiene los incrementos libres hasta $W$. Las dos prolongaciones son las requeridas. Las densidades de los dos tramos restantes son las de los numeradores, y las evitaciones laterales son independientes condicionalmente a los valores en los cortes y la curva interior. El denominador es la densidad de toda la conexión libre.

Los factores $b_\pm$ son de variación total $\le C W^{-1/2}$ por la monotonía de $a_\pm$ y las cotas de norma uniforme y variación de la densidad gaussiana. Se pueden elegir versiones continuas por la derecha pues las alturas de los dos cortes tienen marginales Lebesgue para $\mu$. Cada uno es por tanto una integral de $\mathbf1_{\{v\ge z\}}$ contra una medida con signo en $[-M_0,M_0]$ de dicha norma. Además la desigualdad estricta interior se puede sustituir por la débil. Para cada trayectoria anclada hay a lo sumo una traslación vertical donde la diferencia con $V$ toca cero por abajo sin tomar valores negativos.

Se obtiene (PuenteLibre) como combinación de las integrales $K(P;f,g)$ de [transición](#capitulo-117). La barrera $f$ es $V$ en el intervalo interior elevando por máximo los dos valores extremos a los umbrales de la mezcla, e inactiva fuera. Es semicontinua superior, acotada superiormente por $M_0$ y tiene al menos un punto por encima de $-M_0$ en sentido amplio. El teorema (PruebasPotencia) aplica con $B=(\log S)^2$ para $S$ suficientemente grande. Se justifica Fubini para las medidas con signo por la integrabilidad de cada longitud vertical con cota uniforme en la mezcla a $S$ fijo, pues con un punto activo $y$ de $g$ queda dominada por $[g(y)-(P\beta)(y)+M_0+\beta(-W)]_+$.

Por último $p_{4W}(r'-l)^{-1}\le C\sqrt W\exp(C_J D^3)$ por la restricción de los extremos exteriores. Así el costo de comparar las dos integrales es $\le C S^{-\kappa} e^{C_J D^3}$, aun después de promediar en los exteriores y dividir por la probabilidad de aceptación. Sumando los errores en la ley aceptada y §1 queda (CambiarAiry). El pago de la aceptación es global. No se ha supuesto una cota uniforme para la probabilidad condicional de evitar una segunda curva arbitraria.


### 4. Anticoncentración uniforme respecto de los umbrales

Para $A\ge1$ y $g$ determinista en una familia finita no vacía de posiciones de $[-A,A]$, con valores finitos en ella, ponemos $M_g=\max_y(U(y)-g(y))$. Para todo $a\in\mathbb R$ y $h\ge0$ vale
$$
             \mathbb P\{a\le M_g\le a+h\}\le C(1+A)h .
 \tag{NivelAiry}
$$
Sirve igualmente para un supremo medible y finito sobre cualquier familia determinista en la ventana. La constante no depende del tamaño de la familia.

En la propiedad de Gibbs browniana de la línea superior parabólica en $[-A-1,A+1]$, condicionada en la segunda línea y el exterior como en [Dauvergne, introducción](https://arxiv.org/pdf/2302.00097#page=2), usemos una función $\phi$ igual a uno en $[-A,A]$, con rampas lineales en los dos tramos exteriores de longitud uno y valor cero en los bordes de la ventana grande. La traslación hacia arriba por $t\phi$, $t\ge0$, preserva toda trayectoria aceptada en el conjunto de aceptación. La ley trasladada está dominada, respecto de la original condicionada, por la densidad de la traslación gaussiana del puente libre. En efecto en el numerador se restringe a que la curva trasladada hacia abajo también esté aceptada, y la normalización condicional se cancela. Para un perfil $u$ la densidad libre es
$$
     \exp(t L_A(u)-t^2/2),\qquad
     L_A(u)=\tfrac12[u(-A)-u(-A-1)+u(A)-u(A+1)] .
$$
Esto se obtiene trasladando las alturas en $\pm A$ en las densidades de transición, pues los puentes entre los cortes se trasladan linealmente. En la ley sin condicionar, la estacionariedad de $U(y)+y^2$, (CajaAiry) en cero y Hölder dan
$$
           \mathbb E e^{|L_A(U)|/(1+A)}\le C
$$
ya que la parte parabólica de $L_A$ es $2A+1$. Para $0\le t\le 1/(1+A)$ la probabilidad de la izquierda de (NivelAiry) es por tanto a lo sumo
$$
       \mathbb E\left[e^{|L_A(U)|/(1+A)}
                  \mathbf1_{\{a+t\le M_g\le a+t+h\}}\right].
$$
Al integrar en $t$ el indicador contribuye a lo sumo $h$ en cada trayectoria. Esto demuestra la cota, incluyendo los extremos cerrados.

<a id="capitulo-120"></a>

## 120 · Comparación del tramo posterior desde un ancla

[Nota original](cuantitativo/futuro.md) · [Índice](#índice-de-la-demostración)

### 1. Una sola comparación para muchos destinos

Sea $S$ grande y $t\ge S$ una duración física posterior. Se miden las filas en el origen del corte de empalme y se toma una familia de destinos
$$
                   |j-ct|\le A t^{2/3},\qquad A\ge1.
$$
Con $r_0,c,\sigma,\tau$ como en [entrada](#capitulo-114), para $y=i/(\tau S^{2/3})$ escribimos
$$
              G_j(y)=
        \frac{H_{0,t}(i,j)+r_0(j-i)-t v(r_0)}{\sigma S^{1/3}} .
$$
La división usa $S$, aunque el tramo tiene duración $t$. Fijemos $\epsilon>0$. Hay $C_\epsilon,d_\epsilon>0$ tales que si
$$
           C_\epsilon A\le D\le d_\epsilon S^{1/3},
$$
salvo probabilidad $\le C_\epsilon e^{-d_\epsilon D^3}$ se tiene acceso desde cero a todos esos destinos y simultáneamente para todos ellos y todas las filas $i\in\mathbb Z$
$$
          G_j(y)-G_j(0)\le D^2+\epsilon D|y|.
 \tag{Futuro}
$$
Sólo se usa este régimen de $D$ grande frente a $A$. Las constantes son locales uniformes para direcciones interiores.

### 2. Inversión y orden en el ancla

Adaptamos [C, §§13.1–13.2, (Rev) y (Anc)](../../notas/C/OSBD_covarianzas_KPZ.md) al equilibrio ordinario y a las dos duraciones. Sea $B(p,q)$ el premio en los relojes reflejados en tiempo y espacio de la lista más larga de marcas en orden temporal, empezando en $p$, terminando en $q$ y visitando las filas en pasos cero o uno, con valor $-\infty$ sin lista. Es una semilla que nace en la primera marca de $p$ con premio uno. Por inversión de las palabras,
$$
                     H_{0,t}(i,j)=\max_{q=0,-1} B(-j,q-i)
                           \qquad (i<j).
$$
En efecto la primera marca puede cobrarse en $i$ o en $i+1$ y la última está en $j$. Las listas permiten completar cobros verticales. Para $i>j$ ambos lados son $-\infty$. Para $i=j$ la igualdad vale salvo que no haya ninguna marca en la fila. Con costo $\le C e^{-dt}$ podemos suponer al menos una marca en cada fila $j$ consultada y acceso de $-j$ a $q=0,-1$ para $B$, pues $A t^{2/3}\le(d_\epsilon/C_\epsilon)t$ y se mantiene un margen interior al elegir estas constantes. Se requieren a lo sumo $(1-\nu)t$ anillos sucesivos con esperas exponenciales independientes de media uno para algún $\nu>0$. Basta unión sobre $O(t)$ filas.

Tomamos en los relojes reflejados dos equilibrios ordinarios a pendientes $r_\pm=r_0\pm a$, con $a=\gamma D S^{-1/3}$ y $\gamma>0$ pequeño fijo según $\epsilon$. Escribimos $h^\pm$ para las alturas finales. Las entradas son independientes de los relojes. Con probabilidad de fallo $\le C_\epsilon e^{-d_\epsilon D^3}$, para $q=0,-1$ cada óptimo de $h^+$ en $q$ parte estrictamente a la izquierda de **todos** los $-j$, y cada óptimo de $h^-$ en $q$ parte estrictamente a la derecha de todos ellos.

En efecto (CU) da $|v'(r_\pm)-c|t\ge \kappa a t$. Por (TuboLosa) de [losa](manuscrito_tasas.md#capitulo-109) en cada dirección propia y $y=(b a t^{1/3})^2$ con $b>0$ fijo suficientemente pequeño, los orígenes respectivos distan de $q-v'(r_\pm)t$ a lo sumo $\kappa a t/3$, incluyendo el redondeo, salvo costo $C e^{-d b^3 a^3t}$. Se usa $a t^{1/3}=\gamma D(t/S)^{1/3}$ grande frente a $A$ y $a$ pequeño en el compacto ampliado. Sólo se han controlado cuatro ganadores o familias de ganadores. La estimación no requiere unión sobre los $j$ a este costo.


### 3. Incrementos estacionarios después del cruce

Si $i\ge0$ y $B(-j,q-i)$ es finito, cruzamos uno de sus caminos con el del equilibrio $+$ hacia $q$. El camino de equilibrio se origina a la izquierda de $-j$ y termina a la derecha en sentido amplio del destino de la semilla. No puede entrar en $-j$ antes de la primera marca de esa fila. En el nacimiento está a la izquierda o coincide con la semilla, y desde allí hay un encuentro. Para $i\le0$ se cruza con el equilibrio $-$, que empieza estrictamente a la derecha de la semilla y sigue a su derecha al nacimiento. El intercambio en el encuentro da
$$
       B(-j,q-i)-B(-j,q)\le h^\pm_{q-i}-h^\pm_q
$$
con el signo correspondiente. Se conserva el convenio de la marca natal aun si el encuentro ocurre en esa misma marca, intercambiando los tramos posteriores. La desigualdad vale también si el primer precio es $-\infty$.

Para cada una de estas dos pendientes y cada ancla $q$, por estacionariedad y (Ventanas) de [coeficiente §2](manuscrito_equilibrio.md#capitulo-23), con el mismo tipo de excepción,
$$
          h^\pm_{q-i}-h^\pm_q-r_\pm i
                      \le \sigma D^2 S^{1/3}+a |i|
                 \qquad\text{para todo }i .
$$
En efecto $a \sigma D^2 S^{1/3}=\gamma\sigma D^3$. Restar $r_0 i$ en la comparación de los precios deja a lo sumo $\sigma D^2 S^{1/3}+2a|i|$. La desigualdad se conserva al tomar el máximo en $q$ en los dos miembros de la diferencia de precios de listas. Al dividir por $\sigma S^{1/3}$ se obtiene (Futuro) eligiendo $2\gamma\tau/\sigma\le\epsilon$ uniformemente. Así se evita cualquier hipótesis adicional de [C] sobre la ley de un perfil inclinado.

<a id="capitulo-121"></a>

## 121 · Tasa de potencia para la sección de semilla

[Nota original](cuantitativo/semilla.md) · [Índice](#índice-de-la-demostración)

### 1. Enunciado en una ventana de la escala del paisaje

En un compacto interior de pendientes $r_0$, con $c=v'(r_0)$, $\sigma,\tau$ como en [entrada](#capitulo-114), ponemos
$$
        y_j=\frac{j-m}{\tau T^{2/3}},\qquad
        Z_j=\frac{H_{0,T}(0,j)+r_0 j-T v(r_0)}{\sigma T^{1/3}},
                 \qquad m\in\mathbb Z,\quad |m-cT|\le C_0.
$$
Sea $U(y)=\mathcal L(0,0;y,1)$, de ley $\mathcal A_2(y)-y^2$ con $\mathcal A_2$ el proceso Airy$_2$ estacionario. Existen constantes positivas $a,\nu,C$ tales que, para $T$ grande y
$$
                          A_T=\nu(\log T)^{1/3},
$$
se tiene
$$
 \boxed{\displaystyle
   \sup_g \left|\mathbb P\{Z_j\le g_j\ \forall |y_j|\le A_T\}
       -\mathbb P\{U(y_j)\le g_j\ \forall |y_j|\le A_T\}\right|
                              \le C T^{-a}.}
 \tag{SemillaPotencia}
$$
Los umbrales pueden ser cualesquiera, incluso inactivos en parte de la red. Se permite $H^+$ en la definición de $Z_j$ al mismo costo. Se trabaja bajo (CU), o con su verificación del tomo III. Las constantes admiten uniformidad sobre el compacto y los redondeos indicados.


### 2. Secciones intermedias

Sea $l=\lfloor\frac12\log_2 T\rfloor$, $S_0=T/2^l$. Para $S=2^i S_0$, $0\le i\le l$, usamos el origen $m_S=\lfloor cS\rfloor$, reemplazando $m_T$ por $m$. Se tiene $\sqrt T\le S_0<2\sqrt T$. Definimos un vector $Z^{(S)}$ usando el paisaje dirigido desde la semilla hasta $S$, muestreándolo en la red de ese corte y continuando en los relojes de OSBD hasta $T$, independientes del paisaje. Precisamente, para $S<T$ es
$$
 Z^{(S)}_j=
    \max_{i\in\mathbb Z}\left[
      (S/T)^{1/3}U\!\left(\frac{i}{\tau S^{2/3}}\right)
     +\frac{H_{S,T}(m_S+i,j)+r_0(j-m_S-i)-(T-S)v(r_0)}
            {\sigma T^{1/3}}\right].
$$
A $S=T$ tomamos $Z^{(T)}_j=U(y_j)$. Casi seguramente hay sólo un número finito de orígenes accesibles para cada destino en cada tramo de duración finita, por el conteo factorial de listas de marcas. Las leyes que se comparan se pueden realizar de nuevo en cada paso.

Elegimos $D=(\zeta\log T)^{1/3}$ con $\zeta>0$ pequeño fijo. En las aplicaciones de (Futuro) escogeremos primero $\epsilon>0$ pequeño según las constantes de [techos](#capitulo-118), luego $\zeta$ y al final $\nu$ suficientemente pequeño. En efecto para cualquier corte de tiempo $S'$ usado con $t=T-S'\ge T/2$ tenemos $|j-m_{S'}-ct|\le C(1+A_T)t^{2/3}$ en toda la ventana final. Así $D\ge C_\epsilon C(1+A_T)$ para $T$ grande con esa elección y $D=o(S_0^{1/3})$.

### 3. Un paso de $S$ a $2S$

Si $2S<T$, se tiene $t=T-2S\ge 2S$. En el corte $2S$ conservamos las unidades de $S$, es decir $y=i/(\tau S^{2/3})$ y altura dividida por $\sigma S^{1/3}$. Sean $G_{j-m_{2S}}(y)$ los precios de [futuro](#capitulo-120) con los relojes posteriores a $2S$ trasladados en las filas por $m_{2S}$. Por composición, los vectores de los tiempos de empalme $S,2S$ son en ley
$$
           (S/T)^{1/3}\max_{y\in \Delta_S\mathbb Z}
                 [(PU)(y)+G_{j-m_{2S}}(y)]
$$
con $P=D_S$ de desplazamiento central $m_{2S}-m_S$, o bien $P=R_1$ independiente, respectivamente. Para la referencia la primera maximización, interna a $PU$, es en el continuo. Se usó que $R_1 U$ tiene ley $2^{1/3}U(\cdot/2^{2/3})$ por composición e independencia. La comparación de las leyes no sustituye la segunda transición continua por una transición en la red.

Con costo $\le Ce^{-dD^3}$ en cada realización tenemos
$$
            (PU)(0)\ge-CD^2,\qquad
            (PU)(y)\le CD^2-k' D |y|\quad\text{en toda la red}
 \tag{Seccion}
$$
para $k'>0$. Se usa la opción desde cero, (PisoCaja) y (CajaAiry). Para el techo se suma $U(x)\le CD^2-kD|x|$ a (TechoRecta) con $\eta\le k/2$ y se aplica $|x|+|x-y|\ge |y|$. Se fija $\epsilon<\min(k',k)/2$ en (Futuro). Comparando cada opción con la de $y=0$, quedan simultáneamente todos los máximos de interés en $|y|\le C_1D$ para $C_1$ fijo grande, salvo costo $Ce^{-dD^3}$.


Para la comparación se hace primero el recorte determinista en ambos eventos de los rectángulos superiores de umbrales $g_j$. Podemos suponer finitos los umbrales activos. Tras condicionar en todo el tramo posterior, el evento recortado es una prueba de barrera superior sobre $PU$ en esa ventana, con umbral
$$
      \inf_{j:\,g_j\text{ activo}}
                     \big((T/S)^{1/3}g_j-G_{j-m_{2S}}(y)\big).
$$
Los términos con precio ausente son inactivos. Por independencia de $P,U$ respecto del tramo posterior vale (CambiarAiry) de [aire](#capitulo-119). No se condiciona en el éxito de la localización que involucra $PU$. Para $2S=T$ se comparan directamente $2^{-1/3}(PU)(2^{2/3}y_j)$ con los dos núcleos, pues $2^{2/3}y_j\in\Delta_S\mathbb Z$ y $2^{2/3}A_T\le C_1D$ por elección de $\nu$. En conclusión para cada paso el costo de comparar las probabilidades es a lo sumo
$$
            C e^{-dD^3}+C S^{-\kappa} e^{C D^3}.
$$
Se elige $0<\zeta<1/2$ suficientemente pequeño para que $C\zeta<\kappa/4$, usando las constantes de la ventana fija $C_1$. Como $S\ge\sqrt T$ se respeta también $D^3\le\log S$. Al sumar los $l$ pasos queda un error $O(T^{-a_1})$ para algún $a_1>0$, uniforme en los umbrales.

### 4. El inicio del telescopio

Para los campos $Z,Z^{(S_0)}$ usamos los mismos relojes posteriores al corte $S_0$. En unidades de $S_0$, sus secciones en ese corte son $D_{S_0}(0;y)$ y $U(y)$. Ambas en cero están por encima de $-CD^2$ y en toda la red por debajo de $CD^2-kD|y|$ con costo total $C e^{-dD^3}$, por [techos](#capitulo-118). Por (Futuro) desde ese corte, sumando a cada una la misma continuación $G_{j-m_{S_0}}$, ambos óptimos, para cada $j$ simultáneamente, quedan entre $G_{j-m_{S_0}}(0)-CD^2$ y $G_{j-m_{S_0}}(0)+C'D^2$. En consecuencia, con esa probabilidad de excepción y acceso en todo el conjunto final,
$$
        \max_{|y_j|\le A_T}|Z_j-Z^{(S_0)}_j|
                \le C (S_0/T)^{1/3}D^2
                \le C T^{-1/6}(\log T)^{2/3}=:\omega_T .
$$
Al encerrar la distribución con umbrales $g_j\pm\omega_T$, usamos §3 en ambos extremos para llegar a $U(y_j)$ y (NivelAiry) para el máximo de $U(y_j)-g_j$. El costo adicional es $O((1+A_T)\omega_T)$, que conserva una potencia positiva. Sirve cualquier $0<a<\min\{d\zeta,\kappa/2-C\zeta,1/6\}$ con las constantes comunes de las cotas. Esto da (SemillaPotencia) y admite $H^+$ por el acceso simultáneo. Los umbrales infinitos se tratan por límites en esta familia finita.

La prueba sólo ha comparado probabilidades de rectángulos superiores. En particular no se postula un acoplamiento simultáneo con error de potencia en la norma uniforme.

<a id="capitulo-122"></a>

## 122 · Oscilaciones, inversión y momentos de la semilla

[Nota original](cuantitativo/modulo.md) · [Índice](#índice-de-la-demostración)

### 1. Oscilaciones simultáneas en las dos puntas

Sea $P=D_T$ en los nodos o $P=R_1$ en el continuo. Para $A\ge1$ y $0<h\le1$ sea $\omega_A(P,h)$ el supremo de $|P(x;y)-P(x';y')|$ para puntas dentro de $[-A,A]$ y $|x-x'|,|y-y'|\le h$. Para la red requerimos $h\ge\Delta_T$ y declaramos el módulo infinito ante algún fallo de acceso en la caja. Para constantes positivas $C,d$ uniformes en los parámetros habituales, $CA\le D\le d T^{1/3}$ y $u\ge1$,
$$
 \begin{split}
 &\mathbb P\{\omega_A(P,h)>C(D h+u\sqrt h+T^{-1/3}u^2)\}\\
 &\hspace{23mm}\le C e^{-dD^3}+C(1+A/h)e^{-d u^2}.
 \end{split}
 \tag{ModuloCaja}
$$
En la referencia se quita la cota superior sobre $D$ y el término con $T^{-1/3}$.

Usamos (Sand) y (Rev) de [C, §§12.1 y 13.1](../../notas/C/OSBD_covarianzas_KPZ.md), con las comprobaciones de [puentes §2](manuscrito_forma.md#capitulo-86) y [futuro](#capitulo-120). Para la salida en OSBD tomamos las pendientes $z_\pm=r_0\pm D T^{-1/3}$ y dos equilibrios ordinarios independientes de los relojes. Como en (Futuro), con costo $Ce^{-dD^3}$ los orígenes de todos los óptimos al mayor destino de la caja para $z_+$ están a la izquierda de todas las filas iniciales, y para $z_-$ los de todos los óptimos al menor destino están a la derecha de todas ellas. Se toma $C$ grande en $D\ge CA$ y se usa (TuboLosa) con nivel $\epsilon D^2$ y $\epsilon$ pequeño, en cada una de las dos pendientes, con el margen de (CU). Por orden de los orígenes mínimos se dispone de esas elecciones en todos los destinos de la caja. Los accesos simultáneos cuestan $Ce^{-dT}$ por la suma de esperas de anillos sucesivos y unión sobre las parejas, usando $A\le d T^{1/3}/C$.

Al cruzar caminos como en (Sand), para todo origen de la caja el incremento de premio a dos filas finales $j_1<j_2$ está entre los incrementos de las alturas finales de $z_+$ por abajo y de $z_-$ por arriba. En efecto se cruza el óptimo del primero a $j_2$ con el de la semilla a $j_1$, y el del segundo a $j_1$ con el de la semilla a $j_2$. En las alturas centradas por $r_0$ el cambio de pendientes aporta $O(Dh)$ en la escala de la fórmula. Para la entrada se invierten los relojes y se usan las listas $B$ de [futuro §2](#capitulo-120) hacia $-i$ y $-i-1$, ambas ventanas cubiertas por un ensanche de una fila. Todos los desplazamientos son interiores y el acceso de las listas cuesta también $Ce^{-dT}$ en probabilidad de fallo. El mismo argumento de orden de los orígenes de los equilibrios, y cruce con una semilla que nace al primer anillo, acota los incrementos al variar $i$ para cada una de las dos opciones de listas. La corrección fija de una fila en el centrado se cancela al tomar la diferencia para la misma opción. Se usa que la diferencia de dos máximos está entre los extremos de las diferencias correspondientes.

Para cada una de las cuatro alturas auxiliares centradas por su pendiente, se cubre el intervalo final por $O(1+A/h)$ ventanas solapadas de $O(hT^{2/3})$ filas que contienen toda pareja de interés en alguna de ellas. (Ventanas) de [coeficiente §2](manuscrito_equilibrio.md#capitulo-23), con umbral $u\sqrt h T^{1/3}+u^2$ por ancla, paga $Ce^{-du^2}$ por ventana. Se suman las dos variaciones de puntas. Se obtiene (ModuloCaja) para OSBD. Para la referencia se considera una lista finita de diferencias de puntas redondeadas, aplicando el resultado con $h+2\Delta_T$ (o su extensión inmediata hasta $2$). Se pasa al límite como en [techos §3](#capitulo-118), y luego a todas las diferencias por densidad y continuidad. Para distancias exactamente $h$ se puede aproximar por distancias menores.


### 2. Dos sentidos de lectura y umbrales continuos

En la ventana $A_T$ de [semilla](#capitulo-121), reduciendo $\nu$ y el exponente $a$ si hace falta, (SemillaPotencia) vale también para la sección de origen variable
$$
         (D_T(x;0): |x|\le A_T),\qquad
                 (R_1(x;0): |x|\le A_T)
 \tag{SeccionInversa}
$$
en los nodos. En efecto, en los relojes reflejados trasladados por $m$, con $H'$ su premio, para $x=i\Delta_T$ y las filas consideradas,
$$
    \max\{H_{0,T}(i,m),H_{0,T}(i,m-1)\}
                           =\max\{H'(0,m-i),H'(0,m-i-1)\}
$$
por (Reflejar) de [presión §1 del tomo I](manuscrito_equilibrio.md#capitulo-5) o directamente por las listas invertidas. Ambos máximos tienen el mismo centrado $r_0(m-i)-Tv(r_0)$ si se les agrega este valor común. Por (ModuloCaja) con $h=\Delta_T$, $D=C_1(\log T)^{1/3}$ y $u=C_1\sqrt{\log T}$, con costo $O(T^{-j})$ para cualquier $j$ prefijado el cambio por el vecino en las dos secciones es $O_j(T^{-1/3}\log T)$, incluyendo el ajuste del centrado. Se escoge $C_1$ suficientemente grande según $j$ y se amplía la caja una unidad. Así se aproxima la sección inversa por la directa reflejada, en el mismo acoplamiento de los relojes. La ley de la sección inversa de la referencia es la de $U(-x)$, bien por inversión del paisaje o pasando a un límite cualitativo en esta comparación para listas fijas. Se usa (SemillaPotencia) para las lecturas reflejadas y (NivelAiry) para los dos desplazamientos de umbrales. Esto prueba (SeccionInversa).

En ambas orientaciones el error de potencia se conserva con ventanas ligeramente reducidas para pruebas por barrera superior en todo el continuo, al interpolar linealmente la sección discreta con $H^+$ o al extenderla por nodos más próximos. En efecto, en el intervalo de consulta reemplazamos la prueba de cada celda por la del valor en un nodo de la celda contra el ínfimo de los umbrales consultados allí. Para las dos leyes los costos al encerrar el test entre pruebas de nodos son los de la oscilación a distancia $2\Delta_T$ en (ModuloCaja). El error de cambiar los umbrales en los nodos se paga con (NivelAiry), independientemente del número de celdas. El mismo argumento vale para una selección determinista arbitraria de posiciones e incluye redondeos de una cantidad acotada de filas, iterando el módulo un número acotado de veces. Todos estos eventos son medibles, por la descripción con valores en listas finitas y límites o por restricciones cerradas en la topología uniforme en compactos para las secciones continuas.

Al usar el centrado exacto por la forma en la sección directa, el resultado pasa a comparar con $\mathcal A_2$ en vez de $U$. En efecto, para $j=m+\tau T^{2/3} y_j$ y $c=v'(r_0)$,
$$
 \frac{Tg(j/T)+r_0 j-Tv(r_0)}{\sigma T^{1/3}}
     =-y_j^2+O\big((1+A_T)^3 T^{-\theta/3}\big)
$$
con $0<\theta\le1$ por (CurvaturaPotencia) de [curvatura](manuscrito_tasas.md#capitulo-108), $g''(c)=-1/v''(r_0)$ y $\tau^2=2\sigma v''(r_0)$. El redondeo del origen da $O((1+A_T)T^{-2/3})$. En las celdas se controla además la variación de la parábola. La misma anticoncentración sigue valiendo con una función determinista sumada a $U$.

### 3. Momentos y la marginal GUE

Para todo compacto espacial fijo, toda cantidad fija de nodos y todo polinomio fijo en los valores con $H^+$, los errores en las medias de los polinomios son de potencia positiva en $T^{-1}$. Se afirma por separado para cada orientación y también para las extensiones de §2. Basta recortar las coordenadas en $[-\log T,\log T]$. Los momentos exponenciales a parámetro fijo arbitrario en [techos §3](#capitulo-118) hacen despreciable el costo en la media, para cualquier potencia prefijada al elegir el parámetro. Para el monomio de las variables recortadas se escribe cada potencia como su valor en $-\log T$ más la integral de su derivada por el indicador de superar el umbral de integración. Al multiplicar, las intersecciones de superaciones se calculan por inclusión y exclusión con los rectángulos. El error es por tanto $O((1+\log T)^d T^{-a})$ para grado $d$ con constantes dependientes del polinomio y del número de coordenadas. Esto da la conclusión.

Con $j=k-1$, $c=j/T$ en un compacto interior y $r_0=(v')^{-1}(c)$, la ley de
$$
                       \frac{H^+(T,j)-Tg(c)}{\sigma T^{1/3}}
$$
dista de Tracy–Widom GUE en distancia de Kolmogórov a lo sumo $C T^{-a}$, por (SemillaPotencia) y la identificación puntual de [consecuencias §1 del tomo II](manuscrito_paisaje.md#capitulo-32). Para $X$ de esa ley límite tenemos además, para algún $a'>0$,
$$
 \begin{aligned}
          \mathbb E H^+(T,j)&=Tg(c)+\sigma T^{1/3}
                                 \big(\mathbb E X+O(T^{-a'})\big),\\
          \operatorname{Var}H^+(T,j)&=\sigma^2 T^{2/3}
                                 \big(\operatorname{Var}X+O(T^{-a'})\big).
 \end{aligned}
$$
Por el costo exponencial del fallo de acceso y las normas de momentos, las conclusiones se mantienen para el premio condicionado a acceso. Para el valor $-\infty$ sin acceso la afirmación directa concierne a la distribución.

<a id="capitulo-123"></a>

## 123 · Posición del máximo y separación entre dos zonas

[Nota original](cuantitativo/maximizador.md) · [Índice](#índice-de-la-demostración)

### 1. Clase de procesos

Consideraremos procesos continuos
$$
     X(x)=f(x)+\lambda \mathcal B(x)
                 +\sum_{i=1}^m t_i^{1/3}
                          U_i(e_i (x-b_i)/t_i^{2/3}),\quad x\in\mathbb R,
 \tag{SumasAiry}
$$
donde $m\ge1$ es fijo, $U_i$ son copias independientes de la primera línea parabólica, $\mathcal B$ es un browniano bilateral estándar independiente, $e_i\in\{1,-1\}$, $t_i>0$. Se trabaja con $t_i$ en un compacto de $(0,\infty)$ y con $|b_i|,|\lambda|$ acotados. Para el máximo en toda la recta, $f$ es determinista y Lipschitz con constante acotada. Una constante sumada a $f$ no afecta a las posiciones. Las cotas se entienden uniformes en estas restricciones.

Hay máximo alcanzado casi seguramente. Además, con excepción de probabilidad $\le C e^{-dD^3}$, todos los puntos de déficit a lo sumo uno respecto del máximo están en $[-C D,C D]$, para $D\ge1$. En efecto (CajaAiry) de [techos](#capitulo-118) da un piso en cero y techos en toda la recta que al sumarse, y ajustar las constantes para $D$ grande, dan
$$
    X(0)\ge f(0)-CD^2,\qquad X(x)\le f(0)+CD^2-kD |x|.
$$
Se absorbe el browniano por la martingala exponencial con pendiente de orden $D$. Esto da también existencia y localización cuando la maximización se restringe a un cerrado que contiene cero. El valor máximo menos $f(0)$ tiene cola $\le C e^{-d u^{3/2}}$ en módulo a nivel $u\ge1$.

### 2. Una cota de densidad para el lugar del máximo

Para un intervalo $I$ de longitud $w\le1$, incluso en cualquier posición trasladada,
$$
          \mathbb P\{\text{algún máximo global de }X
                                  \text{ pertenece a }I\}\le C w .
 \tag{LugarAiry}
$$
De hecho basta que $I$ contenga un máximo de $X$ sobre la ampliación por una unidad a cada lado.

**Reducción a un browniano con deriva arbitraria.** Llamemos $J$ a esa ampliación y, para cada $U_i$ reescalado, apliquemos la liberación de [aire §2](#capitulo-119) a un intervalo que contenga a $J$ en su mitad central. Puede tomarse centrado en el centro de $J$, de longitud fija suficientemente grande en las coordenadas originales de $X$. Se elige de modo que su longitud en cada coordenada Airy sea $\ge1$. El costo de quitar la aceptación es un factor constante porque las longitudes transformadas están acotadas y el número de curvas es fijo. Esta cota es uniforme en la posición del intervalo, por traslación afín. Tras condicionar en los datos exteriores de las leyes auxiliares independientes quedan puentes libres independientes, en cualquier orientación, de varianza dos en las unidades de $X$. Para un puente en un intervalo de largo $L$ con extremos fijados y deriva lineal $v$ dada por su cuerda, la ley de sus incrementos sobre $J$ de longitud $l\le L/2$ está dominada por $\sqrt{L/(L-l)}$ veces la de incrementos brownianos de la misma varianza con deriva $v$. En efecto, en la ley con tal deriva la densidad de completar el incremento exterior, dividida por la densidad del incremento total en su media, está acotada por ese factor. La condición de máximo sólo usa incrementos en $J$. Sumando los movimientos libres y el término browniano independiente basta por ello estudiar
$$
                 Y(x)=\sqrt V\,B(x)+v x+f(x),
                    \qquad V=2m+\lambda^2 ,
$$
con $B$ estándar y $v$ real arbitrario, uniformemente en $v$.


**Los dos lados de un intervalo.** Se traslada $I$ a $[0,w]$ y por reflexión se supone $v\ge0$. Sea $H$ la constante Lipschitz de $f$, $M=\max_I Y$, $a=M-Y(0)$ y $b=M-Y(w)$. Si $R$ es la oscilación de $\sqrt V B$ en $I$, entonces
$$
                 a\le R+(v+H)w,\qquad b\le R+H w .
$$
Dados los incrementos interiores, hacia afuera en cada lado hay movimientos brownianos independientes con derivas deterministas en valor de incremento al menos $-(v+H)s$ a la izquierda y $(v-H)s$ a la derecha, para distancia $s\in[0,1]$. Por tanto se multiplica la cota de que un movimiento de varianza $V$ y deriva $-(v+H)$ no supere $a$ hasta tiempo uno por la correspondiente a deriva $v-H$ con umbral $b$.

Para deriva $-d$, $d\ge0$, la probabilidad a nivel $z\ge0$ es a lo sumo $C(1+d)z$. Por reflexión con inclinación gaussiana es
$$
   \Phi((z+d)/\sqrt V)-e^{-2dz/V}\Phi((d-z)/\sqrt V)
$$
con $\Phi$ la distribución normal estándar. Se acota por la diferencia de los dos términos con factor exponencial uno, más $2dz/V$. Para deriva $d\ge0$ basta inclinar en el extremo final en el evento donde el máximo del movimiento sin deriva es $\le z$, de modo que la probabilidad es a lo sumo $C z e^{dz/V-d^2/(2V)}$.

Si $0\le v\le 2H+1$ basta entonces $C\mathbb E[(R+Cw)^2]\le C'w$. Si $v>2H+1$, con $d=v-H$, el producto que hay que promediar se acota por
$$
      C (1+v)(R+(v+H)w)(R+Hw)
                     e^{-d^2/(4V)+(R+Hw)^2/V}.
$$
Se usó $d b\le d^2/4+b^2$. El factor gaussiano en $d$ absorbe los polinomios en $v$. Para $w$ menor que una constante fija la esperanza de $(R+w)^2 e^{(R+Hw)^2/V}$ es $O(w)$ por escalamiento y la cola gaussiana de la oscilación en tiempo uno. Para $w$ mayor basta la cota uno ajustando la constante. Esto prueba (LugarAiry). Por cubrimiento la ley de cualquier selección de máximo global tiene densidad acotada.


### 3. Diferencia de máximos separados

Sean $A\ge1$, $0<\delta\le1$, $E\subset[-A,z]$, $F\subset[z+\delta,A]$ dos conjuntos compactos no vacíos. Para $M_E=\max_{x\in E} X(x)$ y análogamente $M_F$ se tiene
$$
        \mathbb P\{M_F-M_E\in [a,a+h]\}
              \le C h(1+A+\delta^{-1/2})\quad(h\ge0).
 \tag{DosZonas}
$$
Esta estimación y (UnNivel) valen para $X=V+G$ con $V$ la primera línea reescalada que se define abajo, siempre que **todo el sumando restante** $G$ sea independiente de $V$ y los supremos sean finitos y medibles. En particular vale con valores deterministas arbitrarios sobre una red finita. Se tiene asimismo
$$
          \mathbb P\{M_E\in[a,a+h]\}\le C(1+A)h
 \tag{UnNivel}
$$
por (NivelAiry) de [aire](#capitulo-119), tras condicionar en los demás sumandos y reescalar.

Para la segunda estimación sólo se necesita un corrimiento plano. Para la primera, llamemos $V(x)=t_1^{1/3}U_1(e_1(x-b_1)/t_1^{2/3})$. La corrección $V^\circ(x)=V(x)+(x-b_1)^2/t_1$ es estacionaria en ley. Para todo $p>0$ fijo y $0<l\le1$,
$$
          \mathbb E\exp\left(
              p\frac{|V^\circ(x+l)-V^\circ(x)|}{\sqrt l}\right)
                              \le C_p .
 \tag{IncrementoAiry}
$$
En efecto basta trasladar $x$ a $b_1$ en la ley corregida. Liberamos la línea en un intervalo fijo centrado en $b_1$ que contenga ambos puntos y sea de longitud al menos uno en la escala Airy. Restando la cuerda definida por los extremos de la ventana, los incrementos del resto en la ley auxiliar son gaussianos centrados de varianza $\le2 l$. En la ley aceptada sus momentos exponenciales a esa escala se pagan a lo sumo con el factor constante de aceptación de §2. Para la cuerda misma en la ley aceptada se usa (CajaAiry) en sus dos extremos fijos y la longitud $l$ del incremento. La corrección determinista es $O(l)$. Se aplica Cauchy–Schwarz.

Como en [aire §4](#capitulo-119), levantamos $V$ por una función igual a $t$ en $[z+\delta,A]$, cero a la izquierda de $z$ y a la derecha de $A+1$, lineal en los dos intervalos intermedios. La condición de Gibbs de varianza dos se conserva por el reescalado y la orientación. En el conjunto aceptado la densidad de la ley levantada está dominada por
$$
       \exp(t L),\qquad
          L=\tfrac12\big[(V(z+\delta)-V(z))/\delta+V(A)-V(A+1)\big],
$$
pues se puede omitir el costo cuadrático negativo. Si $z+\delta=A$ se usa una única punta levantada y la misma fórmula. Por (IncrementoAiry) y el costo de la parábola, con $B=1+A+\delta^{-1/2}$ se tiene $\mathbb E e^{|L|/B}\le C$. El levantamiento aumenta $M_F-M_E$ exactamente en $t$. Integrando para $0\le t\le1/B$ como en (NivelAiry) resulta (DosZonas).

En particular hay unicidad casi segura del máximo global de (SumasAiry). Dos máximos distintos producirían un empate entre dos subintervalos cerrados racionales separados de algún compacto, y basta la unión numerable de (DosZonas) a $h=0$. Se obtiene también para cada compacto fijo y $0<\delta\le1$ una cota $C_A h\delta^{-3/2}$ para la probabilidad de que dos puntos a distancia al menos $\delta$ tengan ambos déficit a lo sumo $h$ frente al máximo del compacto. Se usan $O_A(1/\delta)$ huecos de ancho $\delta/3$ en una red de paso $\delta/3$, tomando a ambos lados el resto del compacto. Un par de tales puntos deja uno de los huecos entre ellos y los dos máximos correspondientes difieren en módulo a lo sumo $h$.

<a id="capitulo-124"></a>

## 124 · Transferencia a la posición elegida y al premio

[Nota original](cuantitativo/posicion.md) · [Índice](#índice-de-la-demostración)

### 1. De rectángulos al máximo y su argumento

Sea $X$ de (SumasAiry) de [maximizador](#capitulo-123), con $|f(0)|$ acotado. Para $T$ grande consideremos una malla $x_i$ de paso $\asymp T^{-2/3}$ en la recta y un proceso $Y_i$ en ella, con valores permitidos $-\infty$. Sea
$$
      R=\nu(\log T)^{1/3},\qquad
      I=\{i: |x_i|\le R\}
$$
para $\nu>0$ fijo. Supongamos para algún $a>0$ las dos condiciones siguientes.

1. Para todo rectángulo superior en $I$, la diferencia de probabilidades para $Y_i$ y $X(x_i)$ es $\le C T^{-a}$.
2. Salvo probabilidad $\le C T^{-a}$ el máximo global $M_T$ de $Y$ es finito, se alcanza, y todos los puntos de déficit a lo sumo uno están en $|x_i|\le R/2$.

Sea $Z_T$ cualquier selección medible de punto con déficit $\le T^{-a}$ en el suceso de la segunda condición. Se permite definir arbitrariamente el par en la excepción. Sean $M,Z$ el máximo global y su posición para $X$. Para algún $a'>0$ se tiene
$$
      \sup_{v,z\in\mathbb R}
       |\mathbb P\{M_T\le v,Z_T\le z\}
                    -\mathbb P\{M\le v,Z\le z\}|\le C T^{-a'} .
 \tag{Elegido}
$$
La uniformidad incluye mallas trasladadas y las familias de parámetros de [maximizador](#capitulo-123). La conclusión admite reemplazar $M_T$ por el premio del punto elegido, reduciendo el exponente. Se admite también que la condición sobre el déficit de la elección falle con probabilidad $O(T^{-a})$.


**El premio.** Disminuimos $a$ si hace falta. Por [maximizador §1](#capitulo-123) el máximo de $X$ está en $[-R/2,R/2]$ con el costo de la segunda condición, ajustando $D$ allí a un múltiplo pequeño de $R$. El máximo de $X$ en la malla de $I$ está a distancia $\le T^{-1/4}$ del continuo salvo probabilidad $O(T^{-a})$. En efecto se aplica (ModuloCaja) de [módulo](#capitulo-122) a distancia $C T^{-2/3}$ en cada una de las coordenadas de la referencia, con $D=C_1(\log T)^{1/3}$ y $u=C_1\sqrt{\log T}$. Se usa la misma cota de oscilación para el sumando browniano por el máximo gaussiano y unión. El costo de los cambios de umbral se controla por (UnNivel) en $[-R,R]$ y la localización. La primera condición da por tanto error de potencia en la marginal del premio, incluso con un cambio de umbral de tamaño $T^{-a}$. Además en toda la malla de $I$ tenemos $|X(x_i)|\le C R^2$ salvo probabilidad $O(T^{-a})$, disminuyendo $a$ por (CajaAiry) con $D$ de orden $R$ y el máximo browniano. La misma cota sirve para el máximo de $Y$ en cualquier subconjunto determinista no vacío de $I$, con fallo $O(T^{-a})$ por subconjunto, por la primera condición.

**La posición.** Tomemos $0<b<\min(a/3,1/8)$ y $h=T^{-b}$. Para $|z|\le R/2$ usamos los conjuntos de malla
$$
               L=\{i\in I:x_i\le z\},\qquad
               J=\{i\in I:x_i\ge z+h\}.
$$
Si $M_T\le v$ y $Z_T\le z$, salvo el fallo permitido, el máximo de $Y$ en $I$ es $\le v$ y el de $J$ no supera al de $L$ en más de $h$. Partimos el rango $[-C R^2,C R^2]$ del máximo de $L$ en intervalos de largo $\le h$, disjuntos de tipo abierto por la izquierda y cerrado por la derecha, ensanchando el rango en los extremos. En cada uno con extremo derecho $w$ pedimos para el máximo de $J$ sólo la cota $w+h$. Esta condición, la del máximo de $L$ en el intervalo y la del máximo de $I$ se calculan por resta de dos rectángulos, aunque se solapen las familias de nodos. Por tanto
$$
 \begin{split}
 \mathbb P\{M_T\le v,Z_T\le z\}
    &\le \mathbb P\{M_I(X)\le v,\ M_J(X)\le M_L(X)+2h\}\\
    &\hspace{9mm}+C(1+R^2/h)T^{-a},
 \end{split}
$$
donde los subíndices en $M$ indican máximos sobre la malla correspondiente.


Por la estimación del premio se puede pedir $M\le v$ en el primer evento pagando una potencia. Si $Z>z+2h$, en las buenas oscilaciones y la localización anteriores tenemos $M_J(X)\ge M-T^{-1/4}$ por aproximación por el nodo más cercano. Sería entonces necesario $|M_J(X)-M_L(X)|\le 3h$, que cuesta $C h(1+R+h^{-1/2})$ por (DosZonas) con separación $h$. La alternativa $z<Z\le z+2h$ cuesta $O(h)$ por (LugarAiry). Esto da la cota superior de (Elegido). De manera simétrica se acota por arriba la probabilidad de $M_T\le v,Z_T>z$, usando los conjuntos a la derecha de $z$ y a la izquierda de $z-h$ y pagando por $Z$ en $[z-2h,z]$. Restando de la marginal se obtiene la cota inferior. Fuera del rango $|z|\le R/2$ basta la localización y la marginal. El cambio del premio hacia el elegido sólo exige la tolerancia de la primera parte.

Si las coordenadas consideradas tienen momentos uniformes de todo orden, (Elegido) implica error de potencia en las medias de cualquier polinomio fijo de las dos coordenadas. Basta el argumento de integración de [módulo §3](#capitulo-122) truncando a radio $T^\epsilon$ para $\epsilon>0$ suficientemente pequeño según el grado y usando momentos altos en la cola. Asimismo por (LugarAiry) y la localización el centro elegido admite
$$
             \sup_z\mathbb P\{Z_T\in[z,z+w]\}
                                \le C(w+T^{-a'})
                         \qquad(w\ge0),
$$
incluido el caso $w=0$.


Hay además control de **todas** las elecciones posibles. Salvo el costo de la segunda condición, el diámetro de los puntos con déficit $\le T^{-a}$ es $O(T^{-b_1})$ excepto con probabilidad $O(T^{-b_1})$ para algún $b_1>0$. En efecto elegimos el mínimo y el máximo de esos puntos en el éxito y los ponemos ambos en cero en el fallo. Son variables ordenadas de soporte en $[-R,R]$. La integral de la diferencia de sus funciones de distribución es la esperanza de su diferencia, a lo sumo $C R T^{-a'}$ por (Elegido). Se usa Markov. Esta prueba no exige unicidad en el modelo discreto.


### 2. Presupuesto variable de déficit

Bajo las mismas condiciones, para $0\le q\le1$, sea $d_T(q)$ el diámetro de las posiciones con premio a distancia $\le q$ del máximo, con valor infinito en la excepción de la segunda condición. Con algún $a_0>0$, para $0<h\le1$,
$$
            \mathbb P\{d_T(q)>h\}
                     \le C(1+R)^2 h^{-3/2}(q+T^{-a_0}).
 \tag{Diametro}
$$
En efecto en el éxito del recorte cubrimos el evento por $O((1+R)/h)$ parejas como al final de [maximizador](#capitulo-123), con zonas izquierda y derecha en $I$ a distancia al menos $h/3$. Se omiten las parejas con una zona vacía. Los dos máximos restringidos deben diferir en módulo a lo sumo $q$. Partimos el rango del primero en intervalos de largo $\le T^{-a/2}$ como en §1, utilizando el exponente ya disminuido para las colas de estos máximos. Se permite en el segundo toda la ampliación de ese intervalo por $q$ en cada lado, que se puede ensanchar otro $T^{-a/2}$ para usar intervalos abiertos por la izquierda. Por inclusión y exclusión y la primera condición, al transferir la unión disjunta se paga $C(1+R)^2 T^{-a/2}$, incluyendo el posible fallo del rango. La probabilidad transferida se acota por (DosZonas) con ancho $C(q+T^{-a/2})$. Esto da (Diametro) al sumar y reducir a $a_0<a/2$ para absorber un factor $1+R$ en el costo de transferencia.

<a id="capitulo-125"></a>

## 125 · Corriente estacionaria, inicio plano y corte de un camino

[Nota original](cuantitativo/aplicaciones.md) · [Índice](#índice-de-la-demostración)

Mantenemos las convenciones de [entrada](#capitulo-114) a tiempo físico $T$ y denotamos $x_i=i\Delta_T$, $m=cT+O(1)$ entero. Se admiten parámetros en los compactos interiores de las notas anteriores. En las aplicaciones siguientes "error de potencia" significa una cota $C T^{-a}$ con algún $a>0$ localmente uniforme. Para los pares se usa la distancia de las funciones de distribución en (Elegido) de [posición](#capitulo-124). Los errores para momentos pueden tener exponentes dependientes del orden.

### 1. Un destino común

Para una función determinista $f$ con $|f(0)|$ y constante Lipschitz acotados consideremos
$$
           Y_i=f(x_i)+E_i+D_T(x_i;0).
$$
Se toma $E=0$, o bien
$$
                  E_i=\frac{h_i(0)-h_0(0)+r_0 i}{\sigma T^{1/3}}
$$
en la ley ordinaria de equilibrio de pendiente $r_0$, independiente de los relojes posteriores. También se puede tomar el propio browniano $E_i=\beta(x_i)$ independiente, de varianza dos. Sea $\lambda=0$ en el primer caso y $\lambda=1$ en los otros dos. El factor uno ante $\beta$ de varianza dos equivale a $\sqrt2$ ante el browniano estándar de (SumasAiry). El máximo y el lugar de cualquier óptimo, en coordenadas $x_i$, tienen error de potencia respecto del máximo y su posición en
$$
                     X(x)=f(x)+\lambda\beta(x)+U(-x)
 \tag{EntradaDestino}
$$
con $U$ independiente de $\beta$. Se admiten óptimos aproximados de déficit $\le T^{-a}$ con cualquier $a>0$ fijo, ajustando el exponente. Se obtiene además (Diametro) para todo presupuesto $0\le q\le1$.

**Comparación de rectángulos.** En $|x_i|\le R=\nu(\log T)^{1/3}$, con $\nu$ suficientemente pequeño, fijando primero la entrada independiente, se cambia la sección de origen variable por la de referencia con error de potencia por (SeccionInversa) de [módulo](#capitulo-122). En esa ley la sección es $U(-x_i)$. Para $E$ de equilibrio, por el acoplamiento de [entrada §2](#capitulo-114) en las entradas, también válido en este radio, se puede exigir $\max|E_i-\beta(x_i)|\le T^{-b}$ con error de potencia, para algún $b>0$. Se usa independencia conjunta de las dos entradas acopladas respecto de $U$ y (NivelAiry) condicionalmente en ellas. Esto prueba la primera condición de (Elegido).

**Recorte.** Para $D$ grande con $D\le d T^{1/3}$ y $d$ suficientemente pequeño, salvo costo $C e^{-d'D^3}$,
$$
      Y_0\ge -C D^2,\qquad
               Y_i\le C D^2-k' D |x_i|\quad\text{en toda la red}.
$$
Se usan (PisoCaja) y (TechoRecta) de [techos](#capitulo-118). En el techo la parte determinista se absorbe para $D$ grande. La entrada de equilibrio satisface simultáneamente $|E_i|\le D^2+(k/4)D|x_i|$ por (Ventanas) de [coeficiente §2](manuscrito_equilibrio.md#capitulo-23) tomando penalización $k\sigma D T^{-1/3}/(4\tau)$ y umbral $\sigma D^2 T^{1/3}$ en la escala original. Para el browniano basta la martingala exponencial. Se obtiene la segunda condición de (Elegido) con $D$ múltiplo suficientemente pequeño de $R$, quedando de nuevo un error de potencia.

**Momentos.** Para $M_T=\max_i Y_i$ y la posición $Z_T$ de cualquier elección con déficit a lo sumo uno se tienen momentos uniformes de todo orden. En efecto las cotas anteriores dan por integración el control hasta el último $D$, y en el fallo a ese nivel usamos segundas normas de cada potencia de crecimiento polinómico en $T$. Para justificarlas, si $N$ es el máximo número de marcas cobradas por un camino que termina en $m$, $\mathbb P(N\ge l)\le (2T)^l/l!$ por conteo hacia atrás. Todo origen posible está en $[m-N,m]$. El precio centrado y el desplazamiento espacial son de tamaño polinómico en $1+T+N$ en ese conjunto entre las opciones finitas. Para las entradas se usan los máximos del equilibrio o del browniano condicionando en $N$, independiente de ellas. Siempre está la opción vertical. Con esto se pueden aplicar los resultados sobre momentos de [posición §1](#capitulo-124) para las elecciones de déficit permitido allí.

En particular para $f=0$ se obtienen las siguientes tasas en las identificaciones de [consecuencias §2 del tomo II](manuscrito_paisaje.md#capitulo-32).

* Con entrada afín $h_i(0)=-r_0 i$, la distribución del máximo en estas unidades se aproxima a $F_{\rm GOE}(4^{1/3}s)$ en el umbral $s$ con error de potencia uniforme.
* En el equilibrio ordinario, la corriente
$$
         \frac{h_m(T)-h_0(0)+r_0 m-Tv(r_0)}{\sigma T^{1/3}}
$$
se aproxima a Baik–Rains en distancia de Kolmogórov con error de potencia. Asintóticamente el origen reescalado tiene ley de
$$
            \mathcal Z=\arg\max_x\{\beta(x)+U(-x)\}
$$
con esa clase de tasa y lo mismo para la ley conjunta con el premio. En particular, para algún $a>0$, cualquier intervalo espacial de longitud $w$ en las unidades de $x_i$ contiene el origen con probabilidad $\le C(w+T^{-a})$ por (LugarAiry) y (Elegido).

Un cambio determinista o aleatorio en las alturas de entrada acotado uniformemente por una constante en unidades originales se admite en estas últimas dos conclusiones. Si el cambio es de módulo $\le C$, la altura final cambia a lo sumo en $C$, la corriente que resta también la altura del ancla inicial en a lo sumo $2C$, y el origen es un óptimo aproximado del problema anterior con déficit $\le 2C/(\sigma T^{1/3})$ en unidades reescaladas.


### 2. Un instante interior de un camino de semilla

Para $m=cT+O(1)$ entero y $0<p<1$ en un compacto interior, ponemos
$$
   T_1=pT,\quad T_2=(1-p)T,\quad m_1=\lfloor c T_1\rfloor,\quad
   m_2=m-m_1.
$$
Entre las puntas $(0,0)$ y $(m,T)$, sea $M_T$ el premio óptimo centrado en la escala de [semilla](#capitulo-121) y $Z_T$ la posición en el corte $T_1$ de cualquier óptimo, restando $m_1$ y dividiendo por $\tau T^{2/3}$. En fallo de acceso tomamos $H^+$ para el premio y posición cero para esta variable. Entonces $(M_T,Z_T)$ tiene error de potencia en el sentido de (Elegido), incluyendo los momentos polinómicos, respecto del máximo y la posición de máximo de
$$
     X_p(x)=p^{1/3} U_1\big(x/p^{2/3}\big)
                  +(1-p)^{1/3} U_2\big(-x/(1-p)^{2/3}\big).
 \tag{CorteAiry}
$$
Son el precio y la posición al tiempo $p$ de la geodésica del paisaje entre $(0,0)$ y $(0,1)$, por composición en dos losas independientes, existencia de la geodésica como en [consecuencias §4](manuscrito_paisaje.md#capitulo-32) y unicidad del máximo. Se admiten posiciones de caminos con pérdida $\le T^{-a}$ en estas unidades para cualquier $a>0$ fijo. Un cambio de ancla de $m_1$ a $c T_1$ cuesta $O(T^{-2/3})$ en posición y se absorbe por (LugarAiry).

En efecto la lista de premios por $m_1+i$ es, en la red $x_i=i\Delta_T$,
$$
          Y_i=p^{1/3} D_{T_1}^{(1)}(0;x_i/p^{2/3})
           +(1-p)^{1/3}D_{T_2}^{(2)}(x_i/(1-p)^{2/3};0),
$$
con dos campos independientes y desplazamientos centrales $m_1,m_2$. Los argumentos están en las dos redes propias. El máximo en $i$ da $M_T$ en acceso. Un camino de déficit $\le q$ sólo pasa por filas de déficit $\le q$ en esa maximización. Para comparar un rectángulo de $Y_i$ se condiciona en el segundo sumando y se cambia el primero por (SemillaPotencia). Luego se condiciona en la primera línea nueva y se cambia el segundo por (SeccionInversa). Una restricción que tiene un sumando ausente es inactiva para umbrales finitos. Se trabaja con $\nu$ reducido según el compacto de $p$ para que ambas ventanas cubran el radio $R$ de [posición](#capitulo-124).

El piso en $x_i=0$ y el techo global se obtienen sumando (PisoCaja) y (TechoRecta) en las dos escalas, como en §1. Esto da (Elegido) y (Diametro) con exponente uniforme para ese compacto. Las posiciones de los caminos con acceso están determinísticamente en una ventana de radio $CT^{1/3}$ y la probabilidad de fallo de acceso es exponencial en $T$. Por el recorte a todos los niveles $1\le D\le dT^{1/3}$ se obtienen momentos uniformes de todo orden de la posición, y para la altura ya se tienen por [techos](#capitulo-118). Esto concluye la comparación conjunta, también condicionando en el acceso.

<a id="capitulo-126"></a>

## 126 · Diámetro uniforme de los caminos casi óptimos

[Nota original](cuantitativo/caminos.md) · [Índice](#índice-de-la-demostración)

Bajo las hipótesis de [entrada](#capitulo-114), con $c=v'(r_0)$ y $\sigma,\tau$ de esa nota, trabajamos en un compacto interior de pendientes. Consideramos el modelo a tiempo físico $T$, destino entero $|m-cT|\le C_0$ con $C_0$ fijo y posiciones transversales de un camino en todo el intervalo
$$
             z_\pi(u)=\frac{\pi(Tu)-cTu}{\tau T^{2/3}},
                             \qquad 0\le u\le1 .
$$
Se toma uno de los dos problemas siguientes.

1. Semilla desde la fila cero.
2. Equilibrio ordinario de pendiente $r_0$ a tiempo cero, independiente de los relojes de la losa, incluyendo el premio de entrada.

Sea $\mathcal C_T(q)$ la familia de caminos cuya pérdida frente al mejor, en unidades $\sigma T^{1/3}$, es $\le q$. Para algún $\gamma>0$ localmente uniforme y $0\le q\le1$, poniendo $w=q+T^{-\gamma}$, vale
$$
      \mathbb P\left\{\sup_{\pi,\pi'\in\mathcal C_T(q)}
        \|z_\pi-z_{\pi'}\|_\infty>C w^{1/20}\right\}
                                       \le C w^{1/20}.
 \tag{TodosCaminos}
$$
En el caso de semilla se cuenta el fallo de acceso entre las excepciones. La comparación se realiza dentro de cada problema, en una única realización, y permite las dos posiciones laterales de un salto al tomar el supremo. Verificaremos que no se requiere un acoplamiento de todo el campo discreto con el paisaje a la tasa de (SemillaPotencia).

### 1. Un costo de separación independiente del otro sumando

Sea $P_s$ una sección $D_s(0;x)$ o $D_s(x;0)$ en la red propia a duración $s$ y en radio $1\le R\le R_*=\nu(\log s)^{1/3}$ con $\nu$ pequeño fijo. Sea $g$ cualquier función en esa parte de la red, con valores en $[-\infty,\infty)$, finita en algún punto. Consideremos el diámetro de las posiciones de déficit $\le l$ en el máximo de $g+P_s$ en esta ventana. Se cuenta como fallo que el máximo no sea finito. Para $0<h\le1$, $0\le l\le1$, la probabilidad de diámetro mayor que $h$ o fallo es
$$
                   \le C(1+R)^2 h^{-3/2}(l+s^{-a})
 \tag{OtraSeccion}
$$
para algún $a>0$ independiente de $g$. Es la prueba de (Diametro) de [posición §2](#capitulo-124) con dos precisiones. La primera es que por (PisoCaja) y (TechoRecta) de [techos](#capitulo-118) el módulo de todos los valores de $P_s$ es $\le C R_*^2$ salvo costo de potencia tomando allí $D$ de orden $R_*$. El factor polinómico en $R_*$ por la partición de este rango se absorbe en una reducción fija del exponente de $s$ en el término de transferencia, sin afectar el término proporcional a $l$. Para cada zona con algún valor de $g$ finito se usa el rango de su máximo trasladado por el máximo de $g$ en **esa** zona. No se paga por la distancia entre los dos rangos. Se omiten las parejas con alguna zona sin punto finito. La segunda es que al transferir por (SemillaPotencia) o (SeccionInversa) los rectángulos necesarios, (DosZonas) de [maximizador](#capitulo-123) vale para la línea de referencia más esa función arbitraria. El resultado admite condicionar en un $g$ aleatorio independiente de $P_s$.


### 2. Localización en las unidades del corte

Basta $w$ pequeño. Tomamos $n=\lceil w^{-1/4}\rceil$ y los cortes deterministas $u=i/n$, $1\le i<n$. Para semilla elegimos la menor duración $s=T\min(u,1-u)$ y para equilibrio $s=T(1-u)$. Usaremos $\gamma$ tan pequeño que $s\ge T^{1/2}$ para $T$ grande. En el corte usamos el origen $b=\lfloor cTu\rfloor$ y la posición $x=(j-b)/(\tau s^{2/3})$ de la fila $j$. Las alturas se dividen ahora por $\sigma s^{1/3}$. El presupuesto de déficit es
$$
                      l=q(T/s)^{1/3}\le C w^{11/12}.
$$
Los premios por fila de corte, salvo constante vertical, tienen la forma $P_s(x)+g(x)$ de §1, con $g$ independiente de la sección elegida. Para semilla se toma la sección correspondiente al tramo corto y $g$ es el precio centrado del largo. Para equilibrio la sección es la de origen variable desde el corte hasta el destino y $g$ son los incrementos centrados del perfil de equilibrio en el corte respecto de $b$. La aditividad del centrado permite estos cambios de escala. Todo camino considerado debe pasar por una fila de déficit $\le l$.

Sea $D\ge1$ grande con $D\le d s^{1/3}$. Por [techos](#capitulo-118) se tiene, salvo costo $C e^{-dD^3}$,
$$
                  P_s(0)\ge-CD^2,\qquad
                  P_s(x)\le CD^2-kD|x| .
$$
En los tres casos de $g$, al mismo tipo de costo vale $g(0)>-\infty$ y
$$
                         g(x)-g(0)\le D^2+(k/2)D|x| .
$$
Para el equilibrio esto sale de (Ventanas) como en [aplicaciones §1](#capitulo-125). Para el tramo largo posterior es (Futuro) de [futuro](#capitulo-120), con $S=s$ y error acotado en el desplazamiento central. Para el tramo largo anterior se usa la versión directa de (Anc). La detallamos para ese cambio de orientación.

En la duración $t=Tu\ge s$ con destino central $b$, tomamos equilibrios $r_0\pm a_*$ con $a_*=\epsilon D s^{-1/3}$. Los óptimos a $b$ parten para el signo positivo a la izquierda de cero y para el negativo a su derecha, salvo costo $Ce^{-d_\epsilon D^3}$ por (TuboLosa) en las pendientes propias con nivel $(d' a_* t^{1/3})^2$ como en [futuro §2](#capitulo-120). Hay acceso desde la semilla hacia $b$ salvo costo exponencial en $t$. Para un destino $j\le b$ cruzamos la semilla hacia $j$ con el primer óptimo a $b$ y para $j\ge b$ con el segundo. El incremento del premio de semilla desde $b$ hasta $j$ se acota por arriba por el incremento del equilibrio elegido. Por (Ventanas) en la salida, después del centrado y antes del escalamiento, estos dos incrementos están acotados por $\sigma D^2s^{1/3}+2a_*|j-b|$ simultáneamente para todo $j$, con el mismo tipo de excepción. Basta elegir $\epsilon$ pequeño para la cota de $g$.

Así todos los puntos de déficit $\le l$ están en $|x|\le C_0D$ por la opción en cero. Escogemos $D=C_1(\log(1/w))^{1/3}$ con $C_1$ suficientemente grande para que el costo por corte sea $\le C w^2$. Al tomar $\gamma$ pequeño según $C_0,C_1,\nu$, como $\log(1/w)\le\gamma\log T$ y $s\ge T^{1/2}$, podemos usar $R=C_0D$ en §1. Se aplica allí la comparación en esta ventana determinista, condicionando en $g$ sin exigir el éxito de la localización. Si no hay punto finito de $g$ en la ventana se paga con el fallo ya contado en cero. Se toma $\gamma$ también con $\gamma\le a/2$ para que $s^{-a}\le w$. Con $h=w^{1/20}$ se obtiene para el diámetro de los cortes de todos los caminos en esas unidades, simultáneamente en la malla de tiempos interiores, un costo de superar $h$ a lo sumo
$$
       C n\big[w^2+(1+D)^2 w^{-3/40}(w^{11/12}+w)\big]
                                                \le C w^{1/2}.
$$
Es asimismo un control en las unidades de $T$, pues el cambio de escala multiplica el diámetro por $(s/T)^{2/3}\le1$.


### 3. Entre tiempos de la malla

Para las dos familias hay una variable $V\ge1$ con todos los momentos uniformes tal que en acceso, para todo camino de déficit a lo sumo uno,
$$
      \operatorname{osc}_{[u,v]} z_\pi
                         \le V(v-u+1/T)^{1/3},\qquad 0\le u\le v\le1.
 \tag{CaminoModulo}
$$
Recordamos la prueba adaptando [consecuencias §4 del tomo II](manuscrito_paisaje.md#capitulo-32). Usamos las unidades normalizadas por $\sigma T^{1/3},\tau T^{2/3}$ en (Trayecto) de [coronas §1](manuscrito_equilibrio.md#capitulo-11), con los ajustes acotados de constantes. El precio total incluyendo entrada está acotado por abajo por $-V$, pues el valor óptimo tiene momentos de todo orden por [techos](#capitulo-118) en la semilla o [aplicaciones §1](#capitulo-125) en equilibrio. En la semilla se usa para definir $V$ el precio con $H^+$ y se trabaja en acceso. Cuando haya una entrada de equilibrio anclada, (Ventanas) permite acotarla desde arriba simultáneamente por $V+\epsilon|z_\pi(0)|$ en toda la red, para cualquier $\epsilon>0$ fijo. En efecto con penalización $\epsilon\sigma T^{-1/3}/\tau$ la cola del exceso en las unidades normalizadas es exponencial uniforme. Permitimos aumentar $V$ conservando sus momentos.

Aplicando (Trayecto) desde el extremo final de coordenada acotada al camino entero, su precio de tránsito está por arriba acotado por $C V-d\operatorname{osc}z_\pi$. Al escoger $\epsilon<d/2$, se absorbe el término espacial del inicio. Quedan el módulo de todas las posiciones y el déficit del precio de tránsito respecto de cero acotados por $C V$. En cualquier subintervalo, el precio de tránsito allí se acota por abajo restando al total los techos de los tramos complementarios en (Trayecto), desde las puntas exteriores. Son a lo sumo un polinomio en $V$. Volver a aplicar (Trayecto) ahora con la penalización del subintervalo prueba (CaminoModulo), aumentando la variable por otro polinomio si hace falta. El argumento incluye los tramos nulos por la convención lateral de (Trayecto).

Cada tiempo está a distancia a lo sumo $1/n$ de un corte interior para $n\ge2$. La oscilación en (CaminoModulo) en esa escala es $\le C V w^{1/12}$ si $\gamma\le1$. En $V\le w^{-1/30}$ es a lo sumo $C w^{1/20}$ y el fallo cuesta $\le C w^{1/20}$ por la segunda norma. Con §2 esto prueba (TodosCaminos), absorbiendo el fallo exponencial de acceso. En particular con $q=0$ se obtiene una tasa de potencia para el diámetro uniforme de los óptimos, aunque pueda haber muchos empates exactos de premios.


Para todo $0\le Q\le1$ determinista se puede pedir simultáneamente la cota de diámetro de (TodosCaminos) para todos los $0\le q\le Q$, con excepción $\le C(Q+T^{-\gamma})^{1/20}$. Se parte de $Q+T^{-\gamma}$ y se divide por dos hasta cubrir los valores de $q+T^{-\gamma}\ge T^{-\gamma}$. Se aplica (TodosCaminos) a los extremos superiores de estos intervalos en la variable $w$, usando la monotonía del diámetro en $q$ y sumando la progresión geométrica.

<a id="capitulo-127"></a>

## 127 · Varianzas y correlaciones en la ventana característica

[Nota original](cuantitativo/covarianza.md) · [Índice](#índice-de-la-demostración)

### 1. Una tasa para el variograma

Tomamos el equilibrio ordinario a pendiente $r_0$ y usamos
$$
 \begin{aligned}
      V_T(j)&=\operatorname{Var}(h_j(T)-h_0(0)),\\
      m&=\lfloor cT\rfloor,\qquad
      R=\tau T^{2/3},\qquad y_j=(j-m)/R .
 \end{aligned}
$$
Uniformemente en $|y_j|\le A$ con $A$ fijo y direcciones en compacto interior, hay $a>0$ tal que
$$
      \frac{V_T(j)}{\sigma^2 T^{2/3}}
         =\mathcal V(y_j)+O(T^{-a}),\qquad
      \mathcal V(y)=2\mathbb E|y+\mathcal Z|.
 \tag{VarCaracteristica}
$$
Aquí $\mathcal Z$ es la posición de (EntradaDestino) de [aplicaciones](#capitulo-125) para la entrada browniana sin función adicional.

En efecto la variable cuya varianza se calcula en las unidades del miembro izquierdo, después de centrar, es en ley
$$
                 \max_i \{E_{i+j-m}+D_T(x_i;0)\}.
$$
Usamos la traslación de los relojes por $j-m$ independiente de la entrada. Es el argumento de [aplicaciones §1](#capitulo-125) para el premio solo, acoplando ahora las entradas en radio aumentado en $A+1$. Contra los rectángulos se compara con $\beta(x_i+y_j)+U(-x_i)$. Para el recorte de los máximos tanto discretos como continuos se puede restar el valor de la entrada en $i=0$ o $x=0$, pues los incrementos tienen la ley de la entrada original, sin requerir independencia con el valor restado. Estos valores en el ancla adicional tienen momentos uniformes por (Ventanas) y el máximo gaussiano. La oscilación de la referencia para pasar al continuo se estima por (ModuloCaja) y la cota browniana, la anticoncentración por (UnNivel) condicionalmente en toda la entrada. Así se obtiene el error de potencia para la función de distribución del máximo y sus primeros dos momentos. La varianza de la referencia es la de $\mathfrak h_\beta(1,y_j)$ por traslación. Es $\mathcal V(y_j)$ por [consecuencias §3 del tomo II](manuscrito_paisaje.md#capitulo-32), (Variograma).

En particular para dos puntos de observación espacio-temporales anclados en cero, a tiempos $Ts,Tt$ con $s,t$ en compacto positivo y $t-s$ separado de cero, el error de la fórmula de covarianza de esa nota es asimismo de potencia. Basta polarizar las tres varianzas estacionarias, reescalar a cada duración y usar la constante Lipschitz dos de $\mathcal V$ para el redondeo. Para tiempos iguales se usa (PerfilPotencia) de [perfil](manuscrito_tasas.md#capitulo-107) para la tercera varianza, con la cota $C|i-j|$ para distancias $\le T^{1/3}$. En ambos casos se trabaja a posiciones transversales acotadas en las unidades de $T$.


### 2. Función de estructura en ventanas mesoscópicas

Sea $\eta_j=h_{j-1}-h_j$ y $C_T(j)=\operatorname{Cov}(\eta_j(T),\eta_0(0))$. Se tiene exactamente
$$
                2C_T(j)=V_T(j+1)+V_T(j-1)-2V_T(j)
$$
por polarización de las diferencias y estacionariedad espacial. Para $\phi$ continua, con soporte en $[-A,A]$ y segunda derivada distribucional de variación total finita, escribimos $\phi_R$ para su interpolación lineal en la red $R^{-1}\mathbb Z$. Entonces
$$
   \left|\sum_j C_T(j)\phi(y_j)
                         -\chi\,\mathbb E\phi_R(-\mathcal Z)\right|
                    \le C_A T^{-a}\|\phi''\|_{\rm TV}.
 \tag{Estructura}
$$
En efecto $2\sigma^2T^{2/3}=\chi R$. En la segunda diferencia del término principal $\chi R\mathbb E|y_j+\mathcal Z|$ aparece dos veces la función triangular que interpola el nodo $y_j$ en $-\mathcal Z$, multiplicada por $\chi$ y promediada. Para el error se traslada la diferencia a $\phi$. La suma de los módulos de las diferencias segundas es $\le R^{-1}\|\phi''\|_{\rm TV}$ porque cada una es la integral contra $\phi''$ de un triángulo de altura $R^{-1}$ y los triángulos suman $R^{-1}$. Se aplica (VarCaracteristica) en la ventana ampliada.

Por (LugarAiry) la ley de $-\mathcal Z$ tiene densidad acotada $p$. Si $\psi$ es de clase $C^2$, de soporte compacto y de integral uno, sea $\phi(y)=b^{-1}\psi((y-z)/b)$ para $0<b\le1$ y $z$ en un compacto fijo. Se obtiene uniformemente
$$
 \begin{split}
    \sum_j C_T(j)\, b^{-1}\psi((y_j-z)/b)
         =\chi\int\psi(u)p(z+bu)\,du
                     + O\left((T^{-a}+R^{-2})b^{-2}\right).
 \end{split}
 \tag{VentanaEstructura}
$$
Para retirar la interpolación basta la densidad acotada y $\|\phi_R-\phi\|_1\le(8R^2)^{-1}\|\phi''\|_{\rm TV}$. En cada celda $[l,r]$ la diferencia se expresa mediante el núcleo de Green de la segunda derivada con bordes nulos contra $\phi''$. La integral en la primera variable del módulo del núcleo a fuente $s$ es $(s-l)(r-s)/2\le 1/(8R^2)$. Se suman las celdas, sin contribución de las masas en los bordes. Por tanto en cada punto de Lebesgue de $p$ el promedio converge a $\chi p(z)$ aun tomando $b=T^{-\theta}$ para $0<\theta<\min(a/2,2/3)$. Esta conclusión admite covarianzas individuales de cualquier signo. No es una afirmación de límite local en una sola fila.

<a id="capitulo-128"></a>

## 128 · Densidad analítica del origen con un sumando browniano

[Nota original](cuantitativo/densidad.md) · [Índice](#índice-de-la-demostración)

Para una sola línea de Airy y una entrada browniana la relación entre la densidad de la posición y la segunda derivada de la varianza se estudia en [*Integration by Parts and the KPZ Two-Point Function*, fórmulas (1.6)–(1.7)](https://arxiv.org/pdf/2007.07726#page=4). Aquí damos un control de regularidad por una inclinación en ventanas finitas. Usaremos solamente estacionariedad, la localización y la unicidad de [maximizador](#capitulo-123). La aplicación a OSBD es la regularidad del perfil límite en [covarianza](#capitulo-127).

### 1. Inclinación y extensión compleja

Tomamos $X$ de (SumasAiry) con $f=0$, $|\lambda|$ separado de cero y las demás restricciones compactas de aquella nota. Sea $Z$ la posición del máximo, $F$ su función de distribución. Entonces $F$ se extiende a una función entera, con
$$
     |F(z)|\le C \exp(C|z|^3),\qquad
             |F^{(j)}(x)|\le C_j e^{-d|x|^3}
                     \quad (x\in\mathbb R,\ j\ge1).
 \tag{Entera}
$$
Escribamos $a=\sum_i 1/t_i$, $\alpha=2a/\lambda$. En $X$ aparte del browniano hay una parte estacionaria y una parábola de término cuadrático $-a x^2$ y parte lineal determinista. Agregar $2a u x$ desplaza el máximo en ley en $u$. En efecto al evaluar el proceso modificado en $x+u$ se recupera la misma parábola salvo una constante y el browniano reanclado tiene la misma ley e independencia de la parte estacionaria. Basta preservar las diferencias.

Para entero $N\ge1$ sea $Z_N$ el lugar del máximo sin inclinar en $[-N,N]$, y definamos
$$
 \begin{aligned}
    L_N(z)&=\exp\{\alpha z(\mathcal B(N)-\mathcal B(-N))
                                      -N\alpha^2 z^2\},\\
    G_N(z)&=\mathbb E[L_N(z)\mathbf1_{\{Z_N\le0\}}].
 \end{aligned}
$$
Son $G_N$ enteras por la integrabilidad gaussiana localmente uniforme. Se tiene $\mathbb E L_N(z)=1$. Para $u$ real, $G_N(u)$ es la probabilidad de que el máximo del proceso inclinado en ese intervalo esté a la izquierda de cero en sentido amplio. Por localización y el desplazamiento recién demostrado, para $N\ge C_0(1+|u|)$ y $C_0$ suficientemente grande,
$$
      |G_N(u)-F(-u)|\le C e^{-dN^3}.
$$
Para $z=u+iv$, $\mathbb E[L_{N+1}(z)\mid X\text{ construido en }[-N,N]]=L_N(z)$, entendiendo la condición como los datos del browniano en ese intervalo y de todas las líneas independientes. Además $|L_N(z)|=e^{N\alpha^2v^2} L_N(u)$. Al comparar los eventos de los dos máximos restringidos bajo la inclinación real a radio $N+1$, un desacuerdo implica que el máximo inclinado global en la recta queda fuera de $[-N,N]$ en la realización con deriva prolongada. Se obtiene
$$
    |G_{N+1}(z)-G_N(z)|
            \le C\exp\big((N+1)\alpha^2 v^2-dN^3\big)
                      \qquad (N\ge C_0(1+|u|)).
 \tag{Capas}
$$
Por convergencia uniforme en compactos $G(z)=\lim_N G_N(z)$ es entera y extiende $F(-z)$. Tomando como radio inicial $N=\lceil C_1(1+|z|)\rceil$ con $C_1$ grande, la suma posterior es acotada y $|G_N(z)|\le e^{N\alpha^2v^2}$. Esto da la primera cota de (Entera).

Para $u>0$ grande y $|v|\le1$, con $N$ de orden $C_1(1+u)$, resulta
$$
      |G_N(u+iv)|\le e^{C N}G_N(u)\le C e^{-d' u^3}
$$
por la cola cúbica de $Z$. Se suma (Capas). Para $u<0$ grande en módulo se procede igual con $1-G_N$. Las estimaciones de Cauchy en discos de radio fijo dan las de todas las derivadas en la recta. En particular $Z$ tiene densidad analítica $p=F'$.


### 2. Cotas cúbicas por ambos lados

En todos los parámetros anteriores hay constantes uniformes positivas tales que
$$
                 c e^{-C |x|^3}\le p(x)\le C e^{-c |x|^3}
                                \quad (x\in\mathbb R).
 \tag{DensidadOrigen}
$$
Por §1 sólo falta el minorante. Hay $x_0$ en un compacto fijo con $p(x_0)\ge c_0>0$ por la cola de $Z$. Como $p'$ está uniformemente acotada, para todo $0<h\le h_0$ y constantes fijas pequeñas,
$$
               \mathbb P\{Z\in[x_0,x_0+h]\}\ge c_1 h .
$$
Fijemos $x$, tomemos $u=x_0-x$ y $N$ grande respecto de $1+|u|$. Para $E=\{Z_N\in[x_0,x_0+h]\}$ la probabilidad real inclinada difiere de $\mathbb P\{Z\in[x,x+h]\}$ en a lo sumo $C e^{-d N^3}$ por desplazamiento y localización. La probabilidad sin inclinar de $E$ es $\ge c_1 h-Ce^{-dN^3}$. Siempre que $Ce^{-dN^3}\le c_1 h/2$, Hölder aplicado al cambio inverso de ley con exponente tres para la densidad da
$$
 \begin{split}
       \mathbb P\{Z\in[x,x+h]\}
         &\ge c_2 h^{3/2}\exp(-C_2 N u^2)-Ce^{-d N^3}.
 \end{split}
$$
En efecto bajo la ley inclinada el tercer momento de $1/L_N(u)$ es $\mathbb E L_N(u)^{-2}=\exp(6N\alpha^2 u^2)$. Eligiendo $M$ fijo grande, $R=1+|x|$, $N=\lceil M R\rceil$, $h=\exp(-M^2 R^3)$ se cumple la condición sobre $h$. Al dividir por $h$, el primer término inferior es al menos
$$
                  c_2 \exp\big(-(M^2/2+C_3 M)R^3\big).
$$
El segundo cuesta $\le C\exp(-(dM^3-M^2)R^3)$. Pasar de la media en $[x,x+h]$ a $p(x)$ cuesta a lo sumo $\|p'\|_\infty h$. Para $M$ grande estos dos costos suman menos que la mitad de la cota del primer término uniformemente en $R\ge1$. Esto concluye (DensidadOrigen).

### 3. Consecuencias para la característica

En [covarianza](#capitulo-127) la ley de $-\mathcal Z$ es de este tipo, con una línea y $|\lambda|=\sqrt2$, reflejando el espacio si hace falta. Así $\mathcal V''(y)=4p(y)$ en sentido clásico y la identidad se extiende por primitivas a funciones enteras. Para $\psi$ de (VentanaEstructura), se obtiene además
$$
       \sum_j C_T(j)\, b^{-1}\psi((y_j-z)/b)
          =\chi p(z)+O\big(b+(T^{-a}+T^{-4/3})b^{-2}\big)
 \tag{PerfilEstructura}
$$
uniformemente en cada compacto de $z$. Si $\int u\psi(u)\,du=0$ se puede cambiar $b$ en el error por $b^2$, usando Taylor y la cota de $p''$. En particular hay una tasa de potencia y un límite estrictamente positivo en todo compacto interior de coordenadas para anchos $b=T^{-\theta}$ como allí.

Para el origen discreto en equilibrio de [aplicaciones §1](#capitulo-125), denotemos por $O_T$ su posición en unidades de $\tau T^{2/3}$ en las convenciones de esa nota y por $\widetilde p(y)=p(-y)$ la densidad de $\mathcal Z$. Si $a'>0$ es el exponente de (Elegido), se sigue que
$$
        b^{-1}\mathbb P\{O_T\in[z,z+b]\}
             =\widetilde p(z)+O(b+b^{-1}T^{-a'})
$$
por comparación de distribuciones en ambos extremos, admitiendo átomos en la ley discreta. El error es uniforme en $z$ y se tiene convergencia relativa incluso en $|z|\le\epsilon(\log T)^{1/3}$ para $b=T^{-\theta}$, $0<\theta<a'$, escogiendo $\epsilon$ suficientemente pequeño según $\theta,a'$ y (DensidadOrigen).
