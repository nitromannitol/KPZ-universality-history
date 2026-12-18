# OSBD a densidad fija · VII. Aproximaciones fuertes

El perfil ordinario y un browniano bilateral en todas las escalas. Los precios de un mismo ambiente y el paisaje dirigido. Extremos de las alturas a lo largo de la característica.

## Resultados del séptimo tomo

Sea $X(i)=h_i(0)-h_0(0)+\rho i$ en el equilibrio ordinario, extendido por interpolación lineal. Para cada pendiente interior existe un acoplamiento con un browniano bilateral estándar $\mathcal B$ y hay $a>0$ tal que
$$
      \sup_{|x|\le n}|X(x)-\sqrt{\chi(\rho)}\,\mathcal B(x)|
                        \le n^{1/2-a}
$$
casi seguramente para todo $n$ suficientemente grande. Hay también ahorro de potencia en cada norma de momentos fija.

Por otra construcción se realizan los relojes de OSBD junto con un paisaje dirigido $\mathcal L$ de modo que los precios normalizados $A_T$ satisfacen casi seguramente desde cierto $T$ en adelante
$$
   \sup_{\mathcal K_{S_T}}
    \left| A_T(x,s;y,t)-
       T^{-1/3}\mathcal L(T^{2/3}x,Ts;T^{2/3}y,Tt)\right|\le S_T^{-4}.
$$
Aquí $\mathcal K_M$ usa $|x|,|s|,|y|,|t|\le M$ y $t-s\ge1/M$, y $S_T=\exp(\xi_*(\log T)^{1/40})$ con $\xi_*>0$ pequeño. Se incluyen tiempos reales. En el mismo acoplamiento la altura estacionaria reescalada de la pendiente central se aproxima por la del paisaje con error $\le S_T^{-3}$ en radio $S_T^{1/2000}$.

Para la altura de equilibrio a lo largo de la característica, centrada y en unidades de $\sigma t^{1/3}$, el límite superior al dividir por $(\log\log t)^{2/3}$ es $(3/2)^{2/3}$ y el inferior al dividir por $(\log\log t)^{1/3}$ es $-12^{1/3}$. Se estudian también la semilla y las entradas de amplitud variable.

## Modelo y dependencias

**Relojes y alturas.** En cada fila $i\in\mathbb Z$ suena un reloj de Poisson de tasa uno, independiente por fila. La actualización es $h_i\gets 1+\max(h_i,h_{i-1})$. Una conexión desde la fila $i$ a la $j$ cobra un punto por cada marca que usa quedándose en su fila o llegando desde la fila anterior. El premio máximo $H$ vale $-\infty$ sin acceso y $H^+$ usa cero en ese caso.

**Unidades.** La pendiente $\rho$ se denota también por $r_0$. La media de $h_{i-1}-h_i$ en el equilibrio ordinario de la recta es $\rho$. Con velocidad de crecimiento $v=v(\rho)$ y dirección $c=v'(\rho)$ tomamos
$$
       \sigma^3=\chi(\rho)^2v''(\rho)/2,\qquad
       \tau=2\sigma^2/\chi(\rho).
$$
Se escribe $i=\lfloor cTs+\tau T^{2/3}x\rfloor$ y $j=\lfloor cTt+\tau T^{2/3}y\rfloor$. El precio normalizado es
$$
       A_T(x,s;y,t)=
        \frac{H^+_{Ts,Tt}(i,j)+\rho(j-i)-T(t-s)v}{\sigma T^{1/3}} .
$$

**Hipótesis e insumos.** Se supone (CU) en un intervalo abierto o se usa la prueba del [tomo III](manuscrito_forma.md#capitulo-103). Las constantes son locales uniformes en la pendiente. Se usan el [paisaje](manuscrito_paisaje.md#capitulo-31), el [equilibrio local](manuscrito_paisaje.md#capitulo-39) y las [direcciones](manuscrito_paisaje.md#capitulo-48) del tomo II, la [comparación](manuscrito_tasas.md#capitulo-106) y la [regularidad](manuscrito_tasas.md#capitulo-108) del IV, la [localización](manuscrito_aire.md#capitulo-118) del V y la evolución en [cajas](manuscrito_transiciones.md#capitulo-139) y [ventanas largas](manuscrito_transiciones.md#capitulo-141) del VI. Las construcciones casi seguras se realizan para cada pendiente. Se especifica cuándo se puede usar un mismo acoplamiento en una familia de observaciones.

**Consulta.** Los superíndices remiten a otro tomo y capítulo. La versión en Markdown conserva los enlaces al [mapa de referencias](../../MAPA.md), los [ensayos iniciales](campo/programa.md) y las [revisiones](campo/revision.md).

## Ruta de la prueba

**1. Contacto en la sección de Airy.** Los capítulos 147–149 acotan la probabilidad de que se produzca un cambio de perfil en una celda pequeña donde la altura está cerca del máximo entre dos franjas. La estimación usa los puentes brownianos que producen ambas secciones.

**2. Una hoja completa.** En los capítulos 150–154 se sustituye una por una cada franja de un ambiente. Los términos de la expansión que pueden distinguir entre varios perfiles se localizan por el contacto. Si no hay cambio, se ensambla un solo perfil y se aplica la comparación del tomo VI.

**3. Los tiempos y las posiciones.** Los capítulos 155–156 prueban un módulo simultáneo para el campo de las cuatro variables y componen las franjas en una misma escala.

**4. El perfil de equilibrio.** Los capítulos 157–159 comparan cada par de intervalos espaciales opuestos con sus contrapartes gaussianas, conservando las observaciones más lejanas. Así se acoplan todas las escalas por una construcción desde el exterior. El capítulo 160 obtiene la versión fuerte de las leyes de Euler y sus límites funcionales.

**5. El paisaje en un solo ambiente.** Los capítulos 161–162 aprovechan la independencia de franjas temporales disjuntas. Se estima el precio de atravesar la franja central y se suman las excepciones sobre las escalas. Se recupera el equilibrio mediante una semilla remota por dirección.

**6. Extremos y ruido inicial.** Los capítulos 163–164 tratan las colas de altura en el paisaje y la transición al anularse la amplitud del ruido. Los capítulos 165–167 prueban una ley de visitas en tiempo logarítmico, identifican las constantes de los extremos y caracterizan la profundidad en la escala crítica mediante la energía de una barrera. El capítulo 168 transfiere estas leyes a OSBD.

## Índice de la demostración

### I. Detección de un cambio bajo una barrera

- [147 · El lado anterior de una celda en la referencia](#capitulo-147)
- [148 · Dos puentes y un techo después del contacto](#capitulo-148)
- [149 · La diferencia de perfiles cerca de un máximo](#capitulo-149)

### II. Pruebas conjuntas de la hoja de Airy

- [150 · Estimaciones para la sustitución de una franja a densidad fija](#capitulo-150)
- [151 · Dos franjas auxiliares para una celda](#capitulo-151)
- [152 · Celdas activas en la comparación de campos](#capitulo-152)
- [153 · Un perfil común en la franja central](#capitulo-153)
- [154 · Acoplar una hoja completa a densidad fija](#capitulo-154)

### III. El núcleo en las cuatro variables

- [155 · Módulo del núcleo en las cuatro variables](#capitulo-155)
- [156 · Una tasa uniforme para el paisaje dirigido](#capitulo-156)

### IV. Un browniano para el perfil y las corrientes

- [157 · Desplazar posiciones con observaciones a todas las distancias](#capitulo-157)
- [158 · Sustitución de una corona espacial ante el exterior observado](#capitulo-158)
- [159 · Una aproximación fuerte de potencia para el perfil ordinario](#capitulo-159)
- [160 · La corriente de Euler en una sola realización](#capitulo-160)

### V. Una misma realización para todas las escalas

- [161 · Un paisaje para todos los tamaños de una misma muestra de OSBD](#capitulo-161)
- [162 · El campo estacionario a escala característica](#capitulo-162)

### VI. Colas y leyes del logaritmo iterado

- [163 · Las dos colas de la altura con entrada browniana](#capitulo-163)
- [164 · El umbral de ruido inicial en la cola izquierda](#capitulo-164)
- [165 · Alturas observadas en tiempo logarítmico](#capitulo-165)
- [166 · Máximos y mínimos a lo largo de la característica](#capitulo-166)
- [167 · Energía de la barrera y profundidad crítica](#capitulo-167)
- [168 · Las leyes del logaritmo iterado en OSBD](#capitulo-168)

---

<a id="capitulo-147"></a>

## 147 · El lado anterior de una celda en la referencia

[Nota original](campo/horizonte.md) · [Índice](#índice-de-la-demostración)

### 1. Ensayos con dos entradas

Aquí y en los dos capítulos siguientes $n\ge2$ es un parámetro, $\Lambda=\log(2+n)$ y $K$ representa cantidades acotadas por $C\Lambda^C$ que pueden cambiar entre fórmulas. Se fijan las potencias de las ventanas, de los umbrales y un $B>0$ con $n^{-B}\le r\le1$. Los costos llamados arbitrarios son $\le C_p n^{-p}$ para cualquier $p$ fijado antes de las constantes auxiliares. Cuando un argumento usa un número finito de estos costos o una unión de tamaño polinómico se escoge el exponente con margen. Los factores $K$ pueden depender de $p$. Esta convención coincide con [30 y 31 de la investigación del eje](../../eje/avances/30_caras_brownianas.md). Aquí empezamos en el paisaje de duración uno.

Sea $P=R_1$ una hoja parabólica, $x_0$ una entrada puntual y
$$
          A(v)=P(x_0;v),\qquad
          F(v)=\sup_x\{f(x)+P(x;v)\}
$$
con $f$ determinista de máximo real sobre un compacto a la derecha de $x_0$, incluyendo eventualmente $x_0$. Se permiten valores $-\infty$. Podemos usar envolventes semicontinuas superiores en el compacto por continuidad de los precios. Las entradas y las ventanas de salidas a usar quedan en un intervalo $[-K_0,K_0]$. Los resultados se aplican asimismo al condicionar en datos que preservan la ley de la hoja y de los auxiliares independientes.

Escribimos $f_1\preceq f_2$ si $f_2-f_1$ es no decreciente en la ventana de comparación. Hay un acoplamiento, con fallo arbitrario, que satisface
$$
                       L\preceq A\preceq F\preceq U ,
 \tag{Emparedar}
$$
donde, como ley de incrementos,
$$
 \begin{aligned}
       L &= W_-,\qquad U=W_-+J,\qquad
       J(z)=\sup_{u\le z}(W_+(u)-W_-(u)).
 \end{aligned}
 \tag{ParHorizonte}
$$
Aquí $W_-,W_+$ son brownianos bilaterales independientes de varianza dos y derivas $-D,D$ con $D=K$ suficientemente grande. La relación $A\preceq F$ se tiene siempre. Usaremos en particular la independencia de los incrementos pasados de $U$ hasta $z$ respecto del par formado por
$$
       J(z)-W_+(z)+W_-(z),\qquad
       (W_\pm(z+v)-W_\pm(z):v\ge0).
 \tag{HuecoHorizonte}
$$
La primera variable es exponencial de parámetro $D$ e independiente de la segunda. El proceso $U$ tiene incrementos brownianos de deriva $D$ y varianza dos.

### 2. Verificación de las leyes

Se usa el horizonte estacionario de [Busani, Seppäläinen y Sorensen, teorema 2.1](https://arxiv.org/pdf/2203.13242) en su representación por último paso para dos derivas, como en [Dauvergne y Zhang, (16) y teorema 2.9](https://arxiv.org/pdf/2412.13032v3#page=15). Al evolucionar (ParHorizonte) por la misma hoja independiente y reanclar, se recupera la ley conjunta de incrementos. El movimiento inferior tiene deriva $-D$, con la convención de [horizonte del tomo II](manuscrito_paisaje.md#capitulo-33). No se requiere una tasa de convergencia de los equilibrios simultáneos de OSBD.

Para la independencia de (HuecoHorizonte) damos el argumento de reversibilidad de [30, §2](../../eje/avances/30_caras_brownianas.md). Sea $Z=W_+-W_-$, de deriva $2D$ y varianza cuatro. La brecha $Q=J-Z$ es la reflexión estacionaria de $-Z$ en cero. Su ley en cada punto es exponencial de parámetro $D$ por el máximo del movimiento de deriva $-2D$ en tiempo positivo, usando la martingala exponencial de parámetro $D$ en la primera llegada. La evolución de $Q$ hacia adelante usa sólo los incrementos futuros de $Z$ y su estado inicial. Es reversible pues el generador $2\partial_{xx}-2D\partial_x$ con borde de Neumann es simétrico para esa densidad. Para justificar el argumento de generador, el resolvente contra funciones suaves de soporte compacto a parámetro $\lambda>0$ se obtiene resolviendo
$$
    \lambda u-2u''+2D u'=f,\qquad u'(0)=0,\qquad u(+\infty)=0 .
$$
Basta resolver en la recta para una extensión de soporte compacto por convolución con las dos exponenciales decrecientes hacia sus respectivos infinitos, ajustadas para continuidad y salto de derivada $-1/2$ en cero. Se añade en la semirrecta la solución homogénea decreciente con coeficiente fijado por Neumann. Itô con descuento identifica el resolvente y la integración por partes entre dos soluciones da simetría. La unicidad de la transformada de Laplace la da para el semigrupo.

Por Tanaka y ocupación el incremento del regulador es, en probabilidad,
$$
          J(t)-J(s)=\lim_{\epsilon\downarrow0}
             \frac2\epsilon\int_s^t\mathbf1_{\{0\le Q(v)<\epsilon\}}\,dv .
$$
Es la mitad del tiempo local derecho y el tiempo en cero tiene medida nula. El funcional es simétrico en el sentido de lectura. Así el ruido reconstruido desde $z$ hacia atrás,
$$
                   Q(z)-Q(z-u)+J(z)-J(z-u),\qquad u\ge0,
$$
tiene la ley de $Z$ en tiempo positivo desde cero y es independiente de $Q(z)$, por reversibilidad. Es el incremento en $[z-u,z]$ de $2U-(W_++W_-)$. La suma $W_++W_-$ tiene incrementos independientes de $Z$ como proceso. Se recuperan la ley de incrementos de $U$ y la independencia del hueco. Los incrementos futuros originales son independientes de todo ese pasado. Es una afirmación conjunta de la representación, sin condicionar en el éxito de (Emparedar).


### 3. Localizar la pareja

Tomamos una pareja inicial de las dos entradas estacionarias, independiente de $P$, y llamamos $L,U$ a los perfiles resultantes tras aplicar $P$ a ambas y reanclar. Su ley es la anterior. Para los incrementos del perfil superior basta que en el destino extremo izquierdo su origen esté a la derecha de todas las entradas originales. Para el perfil inferior se usa el destino extremo derecho y un origen a la izquierda. Por la desigualdad cuadrangular, los orígenes extremos son monótonos. La misma desigualdad compara los incrementos a dos salidas usando un origen ganador de la salida izquierda para el perfil más alto en el orden de incrementos, y de la salida derecha para el más bajo. Esto prueba (Emparedar) una vez localizados esos dos orígenes. La desigualdad se obtiene también pasando desde los núcleos de OSBD a listas finitas y agotando por continuidad. La ley conjunta se puede ampliar con $W_\pm$ de la representación por desintegración.

Para localizar, sea $y$ el destino correspondiente. La entrada de signo positivo en ley marginal se escribe $W(x)+D x$ con $W$ browniano de varianza dos sin deriva. Restemos $W(y)+D y$. Tomemos $D_0\ge1+K_0$ polilogarítmico grande para tener fallo arbitrario en (TechoRecta) de [techos](manuscrito_aire.md#capitulo-118), trasladando el centro a $y$. Por el máximo browniano, con ese costo
$$
         |W(x)-W(y)|\le C D_0^2+(k/2)D_0|x-y|\quad\text{para todo }x.
$$
Para $x\le K_0$ la suma con el precio y la deriva queda entonces $\le C' D_0^2+2D K_0$. En $x=y+D/2$ la suma es al menos $D^2/5$ salvo costo arbitrario por el incremento gaussiano y la ley del precio más la distancia al cuadrado, que tiene la cola de (CajaAiry) por cizalla. Tomamos $D$ múltiplo suficientemente grande de $D_0$. El caso negativo usa $x=y-D/2$. La existencia de ganadores sigue de la misma cota global, con parámetro aún mayor si hace falta y luego creciente.

### 4. Dos consecuencias

Sea $C(v)=\sup_w\{P'(v;w)+g(w)\}$ con otra hoja independiente $P'$ y datos compactos como antes, sin ordenar respecto de $x_0$. Para un $z$ fijo y a ambos lados en la ventana, salvo fallo arbitrario,
$$
       C(z-u)-C(z)\ge B^-(u),\qquad
       C(z+u)-C(z)\ge B^+(u),\qquad u\ge0,
 \tag{DosLados}
$$
con movimientos independientes de varianza dos y deriva $-D'$ para $D'=K$. En efecto por inversión y reflexión se aplica la misma comparación a la otra hoja, tomando los incrementos de $U$ hacia atrás y los de $L$ hacia adelante e intercambiando los dos lados al reflejar. La independencia resulta de (HuecoHorizonte). Son independientes de toda la primera hoja.

Para $B^-$ de ese tipo independiente de la primera cara, $0<l\le K_1 r^2$ y $\alpha>0$ constante con los intervalos indicados dentro de la ventana se cumple
$$
 \begin{split}
  \mathbb P\big\{&\sup_{0\le u\le\alpha}
       [F(z-u)-F(z)+B^-(u)]\le K_2 r,\\
       &(F-A)(z+l)>(F-A)(z)\big\}\le K r^2 .
 \end{split}
 \tag{CostoAnterior}
$$
Usamos (Emparedar) sin condicionar en su acierto. En la primera prueba se puede sustituir $F$ por $U$ para una condición necesaria. Esto cuesta en probabilidad $\le K r$ porque la suma resultante es browniana de varianza cuatro con deriva negativa de módulo $\le K$. En efecto se condiciona en la punta, usando la reflexión del puente desde cero al valor $b<h$ para un techo $h=K_2 r$. La probabilidad $1-\exp[-h(h-b)/(2\alpha)]$ se acota por $h(h-b)/(2\alpha)$ antes de integrar. Si $h>1$ basta uno. El aumento de $F-A$ exige que aumente $U-L$. Para ello el máximo de los incrementos futuros de $Z$ en $[z,z+l]$ debe superar $Q(z)$. La probabilidad es a lo sumo $D(C\sqrt l+2Dl)\le K r$ por la densidad de $Q(z)$, su independencia del futuro y el máximo browniano. Ambas condiciones necesarias son independientes por (HuecoHorizonte). Sumando el fallo arbitrario con exponente mayor que $2B$ se obtiene (CostoAnterior).

<a id="capitulo-148"></a>

## 148 · Dos puentes y un techo después del contacto

[Nota original](campo/puentes.md) · [Índice](#índice-de-la-demostración)

### 1. Tres puentes

Trabajamos con varianza dos y la convención de costos y potencias de [horizonte](#capitulo-147). Adaptamos los cálculos de [31, §§2 y 4 de la línea del eje](../../eje/avances/31_pisos_en_el_maximo.md) para aplicarlos en un tiempo de contacto. No se usan aproximaciones de leyes de OSBD cerca del eje.

Consideremos dos puentes ordenados de duración $d>0$, y un tercero libre independiente que comienza sobre ellos. Fijamos sus puntas con diámetros $D_0,D_1$ para la terna inicial y la final. La probabilidad de que el puente superior del par no supere al tercero es a lo sumo
$$
                          C (D_0D_1/d)^2 .
 \tag{TresPuentes}
$$
En efecto, si las puntas finales no están en orden la probabilidad es cero. En orden estricto se divide el determinante triple de reflexión por el del par y la densidad libre del tercero. Se usa que las permutaciones con colisión se cancelan por reflexión desde la primera colisión y que los puentes libres no tocan sin cruzar a otro puente. Trasladando las puntas iniciales a $0<a<b$ y llamando $y_1<y_2<y_3$ a las finales, sea $F(y)=e^{ay/(2d)}$, $G(y)=e^{by/(2d)}$, $\Delta_{ij}F=F(y_j)-F(y_i)$. Al cancelar los factores gaussianos queda
$$
        \frac{\Delta_{23}F}{G(y_3)}
          \left(\frac{\Delta_{23}G}{\Delta_{23}F}
                     -\frac{\Delta_{12}G}{\Delta_{12}F}\right).
$$
La diferencia entre los dos promedios de $G'/F'$ se acota por $D_1(b/a)((b-a)/(2d))e^{(b-a)y_3/(2d)}$. Además $\Delta_{23}F\le D_1(a/(2d))F(y_3)$, lo que da (TresPuentes). Si el tercero coincide en una punta con el puente superior se puede levantar el tercero y tomar el límite de las cotas.

La misma estimación sirve si el par está condicionado además a superar un piso continuo por debajo de las puntas. Por la [monotonía de Corwin y Hammond, lema 2.6](https://arxiv.org/pdf/1108.2291#page=7), poner ese piso aumenta las curvas en un acoplamiento, con las puntas fijas y el orden del par mantenido. El suceso a estimar es decreciente en ellas. El cambio de varianza sólo requiere reescalar todas las alturas.

### 2. Dos líneas en serie

Sean $\xi_1,\xi_2,\xi_3$ puentes libres independientes desde cero de duración $d$, con puntas finales de módulos $\le K_1\sqrt d$. Para $h>0$,
$$
 \mathbb P\left\{\sup_{0\le v\le u\le d}
    \big(\xi_2(v)+\xi_1(u)-\xi_1(v)+\xi_3(u)\big)\le h\right\}
                      \le K h^2/d+C_p n^{-p}.
 \tag{DosFilas}
$$
Para $d'=d/\Lambda^m$ y $m$ suficientemente grande las tres leyes juntas hasta $d'$ se acotan por una constante veces las de movimientos independientes salvo un error arbitrario. En detalle, se usan valores en $d'$ de módulos $\le K_2\sqrt{d'}$. Bajo la ley de puentes, la parte omitida cuesta $C_p n^{-p}$ con $K_2=C_p\Lambda$ y $m$ grande frente al grado de $K_1$. Para una punta final $b$ y valor intermedio $x$ la densidad respecto del movimiento es
$$
           \sqrt{d/(d-d')}\,
                \exp\{b^2/(4d)-(b-x)^2/(4(d-d'))\}.
$$
En el rango indicado se acota uniformemente al tomar $m$ aún mayor, ya que el término mixto cuesta $O(K_1K_2\sqrt{d'/d})$.

Para movimientos independientes, el máximo en $v$ de los incrementos de las dos primeras filas hasta $u$ tiene, en proceso, la ley de la línea superior de dos movimientos de Dyson desde origen común por [DOV, §2.3](https://arxiv.org/pdf/1812.00309#page=14). El evento exige que esa línea quede bajo el movimiento independiente $h-\xi_3$ hasta $d'$. Si $h\ge\sqrt{d'}$ basta uno. Para $h<\sqrt{d'}$, las tres alturas en $d'$ tienen diámetro $\le K_3\sqrt{d'}$ salvo fallo arbitrario, por gaussianas y los dos autovalores de una matriz hermitiana gaussiana. Condicionando en las puntas se aplica (TresPuentes) con diámetro inicial $h$ y se obtiene (DosFilas). Para justificar la entrada común se pueden iniciar los dos autovalores desde $0,-\varepsilon$, usando para el tercero un techo aumentado en $\varepsilon$ con el mismo movimiento. Por el acoplamiento matricial la línea superior cambia a lo sumo en $\varepsilon$ uniformemente. Se aplica (TresPuentes) al par de puntas inicialmente distintas, con diámetro inicial $h+2\varepsilon$, y se hace decrecer $\varepsilon$ a cero.

### 3. Separación al inicio de un tramo corto

Sean $A_1>A_2$ dos puentes condicionados al orden y a un piso continuo inferior como en §1. Tienen duración $d$ y brecha inicial $g$. Supongamos
$$
           g\ge (2+\Lambda^2)K_1\sqrt d,\qquad
              |A_i(d)-A_i(0)|\le K_1\sqrt d,\quad i=1,2 ,
$$
con $K_1\ge1$. Para cualquier prueba $0\le V\le1$ de los puentes decreciente en $A_2$ a primera curva fija, se tiene
$$
 \mathbb E\big[V\,\mathbf1_{\{\operatorname{osc} A_2\le K_1\sqrt d\}}\big]
                         \le (1+C_p n^{-p})\,\mathbb E_{\rm libres} V .
 \tag{LibresArriba}
$$
La integral libre usa puentes independientes con las mismas puntas. Dada una segunda curva con esa oscilación, la cuerda de la primera está sobre ella con margen al menos $g-2K_1\sqrt d$. La probabilidad de que el primer puente libre la supere toda la duración es al menos $1-C_p n^{-p}$ por reflexión. Se retira el condicionamiento en esa primera curva para mayorar y se integra $V$ en la primera libre. El resultado es decreciente en la segunda. Se retira entonces el indicador de oscilación por positividad y se usa la monotonía del §1 para retirar el piso en la **marginal** de la segunda. Queda la marginal de dos puentes ordenados sin piso. Bajo los dos puentes libres el orden tiene probabilidad al menos $1-C_p n^{-p}$ por el margen en ambas puntas. Quitándolo para mayorar se obtiene (LibresArriba). El argumento admite una tercera curva independiente fijada mientras se hace la comparación.


### 4. El ensayo posterior con cualquier brecha

Se usa la ley de $A_i(v)$ de [traslaciones §3](manuscrito_transiciones.md#capitulo-137) en una ventana en la que todas las coordenadas de salida centradas en la entrada de referencia tienen módulo $\le K$. El número $m$ de filas brownianas tiende a infinito para cada $n$ fijo. Sea $W$ un movimiento independiente de varianza dos y deriva de módulo $\le K$, definido desde antes o desde el primero de los posibles orígenes, y traslademos el origen local al comienzo de un intervalo de longitud fija $a>0$. Escribimos $\xi_i(u)$ para los incrementos de $A_i$ desde ese origen, $i=1,2$, y $\xi_3(u)$ para los de $W$. Sean $h=K_2 r$, $K_2\ge1$, y
$$
        E_+=\Big\{\sup_{0\le v\le u\le a}
            [\xi_2(v)+\xi_1(u)-\xi_1(v)+\xi_3(u)]\le h\Big\}.
$$
Para un origen que sea un tiempo de parada de valores en una lista finita, respecto del pasado de las líneas y del movimiento, sea $D$ un evento de ese pasado hasta la parada incluida. Se permiten variables independientes conocidas desde el comienzo y que el tiempo tome el valor infinito fuera de $D$. Suponemos que en $D$ se dispone de la ventana hacia el futuro y que los posibles orígenes están en un intervalo fijo de longitud $\le K$. Entonces
$$
                       \mathbb P(D\cap E_+)
                         \le K r^2\mathbb P(D)+C_p n^{-p}
 \tag{CostoPosterior}
$$
para $m$ suficientemente grande según $n$. Las constantes y el umbral de $m$ son independientes de la cantidad de tiempos posibles. Si $h$ es mayor que una constante fija basta uno en el segundo factor del primer término, aumentando $K$.

**Regularidad antes de condicionar.** Para $n^{-2B-2}\le d\le a$, con $B$ el exponente de $r\ge n^{-B}$, las oscilaciones de las tres líneas en cada intervalo de longitud $d$ son $\le K_1\sqrt d$ simultáneamente salvo costo arbitrario. Para $A_1,A_2$ usamos (DosSentidos) en [traslaciones](manuscrito_transiciones.md#capitulo-137). En intervalos de longitud $d$ de la coordenada $v$ las longitudes logarítmicas de los tiempos originales son $\le C m^{-1/3}d$. Por reflexión y unión en ventanas solapadas diádicas hasta $n^{-2B-2}/2$ las oscilaciones de $Z_i(\theta(v))$ están acotadas por $C_p\Lambda\sqrt d$. Al escribir
$$
 A_i(v)=2m^{2/3}(\sqrt{\theta(v)}-1-vm^{-1/3})
                            +\sqrt{\theta(v)} Z_i(\theta(v)),
$$
la derivada del término determinista es $\le K$ en módulo. Para el factor variable $\sqrt{\theta(v)}$ basta que $\sup|Z_i(\theta(v))|\le m^{1/3}$ en la ventana. Para cada $n$ fijo el fallo tiende a cero con $m$ por (DosSentidos) y el ajuste de $Z_1(1),Z_2(1)$ de [DOV, teorema 2.1](https://arxiv.org/pdf/1812.00309#page=15). Escogemos $m$ grande para que su costo sea arbitrario. El movimiento con deriva se trata directamente por reflexión. Así se obtiene un único evento de regularidad, independiente de la lista de posibles orígenes.

**Brecha pequeña.** Se parte según el valor del tiempo y se fija el pasado hasta él. Sea $g=A_1(0)-A_2(0)$ en las coordenadas trasladadas. En $g\le h$, basta la opción $v=0$ del supremo. Se exige que el par ordenado quede bajo la tercera línea $A_1(0)+h-\xi_3$. Dadas las puntas iniciales y finales y el exterior de las dos primeras líneas, incluidas las inferiores, se tienen puentes de varianza dos condicionados al orden y al piso siguiente, con un tercer puente independiente. Es la misma desintegración de [traslaciones §3](manuscrito_transiciones.md#capitulo-137) en cada intervalo determinista. La elección de su inicio y $D$ se leen en los datos fijados. En el evento de regularidad, el diámetro inicial es $\le2h$ y el final es $\le K$. Estas dos restricciones de puntas se pueden mantener al integrar en los puentes y se descarta el resto de la regularidad. Por (TresPuentes) se paga $\le K r^2$.

**Brecha mayor.** Para $g>h$, sea $d_0=1$ si $g\ge1$, y en otro caso el valor diádico con $d_0\le g<2d_0$. Se parte en dos intervalos de longitudes $l=d_0^2/\Lambda^M$ y $a-l$, con $M$ fijo suficientemente grande para que $l<a/2$ y $(2+\Lambda^2)K_1\sqrt l\le d_0$ para $n$ grande. Se tiene $l\ge n^{-2B-2}$ porque $d_0\ge r/2$ y $M$ es fijo. Se condiciona además en las alturas intermedias de las tres líneas. La clase de $g$ está fijada por el pasado y las dos ventanas de puentes son condicionalmente independientes.

En la primera se usa $E_+$ hasta $l$ con la condición de oscilación de $A_2$ y las restricciones de puntas de la regularidad. Esta prueba de supremo, antes de imponer la oscilación, es decreciente en la segunda curva con la primera fija, pues la altura inicial está fijada. Por (LibresArriba) y (DosFilas) su costo es $\le K h^2/l+C_p n^{-p}$. En la segunda ventana basta $v=0$ y se usa de nuevo el techo $A_1(0)+h-\xi_3$. Si $g<1$, los diámetros inicial y final de esa ventana son $\le K d_0$ y $\le K$ por regularidad de las puntas en $0,l,a$. Así cuesta $\le K d_0^2$ por (TresPuentes). Si $g\ge1$ basta uno. El producto está acotado por $K r^2+C_p n^{-p}$ uniformemente en la brecha. En las dos ventanas sólo se han impuesto restricciones de regularidad que se leen en las puntas, salvo la oscilación de la segunda línea en la primera ventana, tratada por (LibresArriba).

Se integra en los datos fijados y se suman los eventos disjuntos del pasado. Las cotas condicionales se multiplican por las probabilidades de esas partes de $D$. Finalmente se agrega una sola vez la probabilidad del fallo global de regularidad. Esto demuestra (CostoPosterior).

<a id="capitulo-149"></a>

## 149 · La diferencia de perfiles cerca de un máximo

[Nota original](campo/contacto.md) · [Índice](#índice-de-la-demostración)

### 1. Enunciado en la hoja límite

Usamos los supremos $A,F,C$ y las convenciones de [horizonte](#capitulo-147) en las dos hojas independientes. Sea $I=[z,z+l]\subset[-1/2,1/2]$ un intervalo determinista con $l\le K_1 r^2$. Entonces
$$
 \begin{split}
   \mathbb P\{& F-A\text{ no es constante en }I,\\
              &\sup_I(F+C)\ge\sup_{[-2,2]}(F+C)-K_2 r\}
                                               \le K r^4 .
 \end{split}
 \tag{ContactoCelda}
$$
Se permiten ventanas y soportes polilogarítmicos para los datos de entrada, con uniformidad en los perfiles. Como en [31, (6) de la línea del eje](../../eje/avances/31_pisos_en_el_maximo.md), la ganancia respecto de un máximo solo procede de observar una segunda línea. Usaremos una parada al llegar a un incremento prefijado para evitar estimar por separado la densidad de la brecha a tiempo fijo.

### 2. Eventos de dos lados

Por (Emparedar) tanto para $F$ como para $C$ las oscilaciones en $I$ son $\le K_3 r$ salvo costo arbitrario. En efecto en el éxito se acotan por las de las entradas estacionarias de comparación y se usa la estimación browniana en el intervalo de longitud $\le K_1 r^2$. Con el mismo tipo de costo se aplica (DosLados) de la segunda hoja y se controla también en $[0,l]$ la oscilación de $B^+$. Los movimientos $B^-,B^+$ se conservan ahora independientes entre sí y de la primera hoja, sin condicionar en el éxito.

El evento del enunciado requiere por tanto, salvo ese costo, que $D=F-A$ aumente en $I$ y que
$$
 \begin{aligned}
     \sup_{0\le u\le1}[F(z-u)-F(z)+B^-(u)]&<K_4 r,\\
     \sup_{0\le u\le1}[F(z+u)-F(z)+B^+(u)]&<K_4 r,\\
            \operatorname{osc}_I F+\operatorname{osc}_{[0,l]}B^+&<K_4 r .
 \end{aligned}
 \tag{TresEnsayos}
$$
Se eligió $K_4$ con margen para las desigualdades estrictas. Si $l>1/4$ la cota del teorema se obtiene con un $K$ mayor por $l\le K_1 r^2$. En lo que sigue $0<l\le1/4$.

### 3. Detectar un contacto en una parada

Fijemos $\varepsilon>0$ y pidamos $D(z+l)-D(z)>\varepsilon$. La probabilidad de esta condición junto con (TresEnsayos) se acota por el límite inferior de las probabilidades correspondientes con la primera hoja reemplazada por $P_m$ de [traslaciones §1](manuscrito_transiciones.md#capitulo-137). Se traslada el origen del ordenamiento a $x_0$. Usamos [DOV, teorema 1.3](https://arxiv.org/pdf/1812.00309#page=3), continuidad de los supremos como funciones del núcleo en norma uniforme y apertura de los ensayos. Los parámetros $n,r,l,\varepsilon,f$ están fijos durante ese límite. Conservamos los brownianos independientes.

En la primera hoja finita sean $F_m,A_{1,m}$ los análogos de $F,A$, y $A_{i,m}$ las líneas ordenadas en la normalización de ese capítulo, con la coordenada de salida trasladada. Sea $X_{2,m}$ el supremo de los caminos en las líneas ordenadas con el mismo dato que $F_m$ y la misma corrección afín, pero terminando en la segunda línea. Todas las entradas son anteriores a las salidas de interés para $m$ suficientemente grande. Por [DOV, proposición 4.1](https://arxiv.org/pdf/1812.00309#page=23), $F_m$ es el máximo en las líneas ordenadas con destino en la primera, y la entrada en $x_0$ de altura cero da $A_{1,m}$. Sea $D_m=F_m-A_{1,m}$. Para $z\le v\le z+1$,
$$
    D_m(v)=\max\left\{D_m(z),
               \sup_{z\le u\le v}(X_{2,m}(u)-A_{1,m}(u))\right\}.
 \tag{UltimaLinea}
$$
Es la partición por el último salto a la primera línea, admitiendo tiempos coincidentes. Los perfiles son continuos por compacidad de los simplex de tiempos de salto y continuidad de las líneas, que da continuidad uniforme del núcleo en ambas puntas. Para $X_{2,m}$ no se pide que otro núcleo se preserve bajo la transformación.

Sea $\tau$ el primer $v\in I$ en que $D_m(v)-D_m(z)=\varepsilon$, infinito si no se alcanza. Es una parada para el pasado de las líneas ordenadas. Cuando es finita se tiene
$$
                           F_m(\tau)=X_{2,m}(\tau)
$$
por (UltimaLinea), pues ningún tiempo anterior alcanzaba ese incremento. Si se cumplen los ensayos de §2 para $F_m$, para $0\le u\le 1/2$ se tiene
$$
    F_m(\tau+u)-F_m(\tau)+B^+(\tau-z+u)-B^+(\tau-z)
                                                     < 2K_4 r .
$$
La opción de continuar desde la segunda línea hasta $\tau+v$, saltar a la primera y seguir hasta $\tau+u$, $0\le v\le u$, implica $E_+$ de [puentes §4](#capitulo-148) con $a=1/2$ y $h=2K_4 r$. El centrado afín de las líneas se conserva al sumar incrementos.

Sea $D_*$ el evento de parada finita y éxito de la primera prueba de (TresEnsayos) con $F_m$. Es medible en el pasado de la parada con $B^-$ conocido desde el inicio. Aplicamos (CostoPosterior) con $h=3K_4 r$, $W(v)=B^+(v-z)$ para $v\ge z$. Para usar sólo paradas en listas finitas se redondea $\tau$ hacia arriba en particiones diádicas de $I$, conservando el valor infinito. El evento $D_*$ sigue en el pasado de esas paradas. Por continuidad de las tres líneas involucradas, el éxito necesario con el umbral anterior implica éxito para todas las particiones suficientemente finas con el umbral nuevo. La ventana hasta un medio después está disponible. Por Fatou y uniformidad de (CostoPosterior) en el tamaño de las listas, la probabilidad de los ensayos con aumento $>\varepsilon$ en la hoja finita se acota por
$$
                       K r^2\,\mathbb P_m(D_*)+C_p n^{-p}.
$$

### 4. Volver a la hoja

Para la probabilidad de $D_*$ se usa el cerrado dado por la primera prueba con $\le K_4 r$ y $D_m(z+l)-D_m(z)\ge\varepsilon$. El límite superior de $\mathbb P_m(D_*)$ está acotado por la probabilidad del cerrado límite, a su vez $\le K r^2$ por (CostoAnterior). Es importante mantener $\varepsilon>0$ para este paso. Tomando $p>4B$ quedan $K r^4$ con constantes uniformes en $\varepsilon$. La diferencia $D$ es no decreciente y por ello la no constancia en $I$ equivale al aumento positivo entre sus puntas. Se hace $\varepsilon\downarrow0$ para obtener (ContactoCelda). No se ha pasado directamente al límite el evento de igualdad de dos incrementos en una ventana.

<a id="capitulo-150"></a>

## 150 · Estimaciones para la sustitución de una franja a densidad fija

[Nota original](campo/geometria.md) · [Índice](#índice-de-la-demostración)

### 1. Escalas y leyes

Usamos las coordenadas de [cortes](manuscrito_transiciones.md#capitulo-142). Hacemos explícitas las escalas que reemplazan las de [83 de la investigación del eje](../../eje/avances/83_geometria_de_la_sustitucion.md). Las franjas son intervalos de **tiempo físico** en dos ambientes independientes, los relojes de OSBD y el paisaje. Las composiciones de OSBD son en su red común $\mathcal G=\Delta_T\mathbb Z$. Se usa el precio $P^T$ con $-\infty$ sin acceso en las composiciones. $P^\infty$ es el paisaje dirigido.

Sea $n$ entero grande, $\Lambda=\log(2+n)$,
$$
 \begin{gathered}
        q=\Lambda^{1/3},\qquad R=n^{1/1000},\qquad
        \delta=1/n,\qquad s=n^{-1/8},\qquad
        e=\lceil n^{31/32}\rceil/n,\\
                     \Lambda\le\epsilon(\log T)^{1/40}.
 \end{gathered}
 \tag{EscalasCampo}
$$
Se toma $\epsilon\le1$ y luego se reducirá para las comparaciones de leyes. En particular $n^C=T^{o(1)}$ para todo $C$ fijo al crecer $T$. Las pendientes $r_0$ corren en un compacto interior y todas las constantes son uniformes allí. En los pasos geométricos usamos costos de orden $\le C_p n^{-p}$ para $p$ fijo que se elige antes de las constantes, con margen para uniones de tamaño polinómico. A diferencia del convenio de [horizonte](#capitulo-147), $C,C_i$ aquí representan constantes independientes de $n$.

Para una pareja de posiciones $x,y$ de la red en $[-R,R]$ y $e\le t<t+\delta\le1-e$ escribimos
$$
      F(v)=P^\infty_{0,t}(x;v),\qquad
      G(v)=P^T_{t+\delta,1}(v;y).
 \tag{Caras}
$$
Se dispone de $F$ en el continuo y de $G$ en la red. Todas las parejas en una lista usan los mismos ambientes.

### 2. Recorte global

Fijemos un costo como arriba. Existe $J\ge4$ fijo tal que en cada una de las cadenas siguientes, salvo ese costo, todos los candidatos con alguna posición interior fuera de $[-JR/2,JR/2]$ pierden por al menos $R^2$ contra el supremo. Se aplican las restricciones de la red en cada corte adyacente a una franja discreta y se puede restringir también cualquier otro corte a la red.

* Son cadenas de a lo sumo tres tramos, con duraciones de al menos $\delta$ y suma entre $1/2$ y uno, para posiciones extremas $x,y$ en la red de módulo $\le R$. En cada tramo se usa un núcleo de una de las dos leyes. Los tiempos se fijan de antemano. Se permite quitar un tramo y conservar en los demás sus intervalos originales si siguen cumpliéndose las condiciones de las duraciones.
* La conclusión es simultánea para todos esos extremos a intervalos fijos. En particular se aplica a las dos caras solas, para la base $\sup_{v\in\mathcal G}(F(v)+G(v))$, y también al insertar cualquiera de los dos núcleos de duración $\delta$.

Para cada duración $w$ usamos la prueba de (TechoRecta) de [techos](manuscrito_aire.md#capitulo-118) con el umbral siguiente en (Multiescala) de [premio superior](manuscrito_forma.md#capitulo-87), como en (TechoCorte). En las unidades de duración $Tw$ tomamos $D=C_0 R$, $u=D^3+\alpha R D w^{1/3}|j|$ en la celda $j\le w^{-2/3}v<j+1$ de entrada. Resulta
$$
               P(v;v')\le C R^2+R|v|-6R|v-v'|
$$
al elegir $\alpha$ pequeño y $C_0$ grande. El costo sumado es $\le C(1+w^{-1/3})e^{-dR^3}$. El mismo resultado en la referencia se obtiene a $n,w$ fijos como en [cortes §2](manuscrito_transiciones.md#capitulo-142).

En un tramo de duración $\ge1/6$ se puede pasar de $x$ a $y$ con precio al menos $-CR^2$ por (PisoCaja). En todos los demás se puede conservar la coordenada transversal de entrada o de salida, según el orden de los tramos, por el piso en la diagonal. Para éste se cubre por $O(1+R w^{-2/3})$ cajas trasladadas de radio dos en unidades propias, con parámetro $C_0 R$ en el piso. Basta entonces sumar los techos usando $|v|\le R+V$, con $V$ la suma de las distancias. Queda la cota superior $C' R^2-3 R V$. Esto da el recorte anunciado al fijar $J$ grande. Usamos en adelante $I=[-JR,JR]$ e $I_T=I\cap\mathcal G$.


### 3. Variaciones y precio de una franja corta

Para un tramo largo de duración $w\ge e/2$ y hasta uno, en cualquiera de las dos leyes, se tienen en $I$ finitud simultánea y
$$
  |P(x;y)-P(x';y')|\le C q^2 d^{1/3}
       \quad\text{si}\quad
        |x-x'|,|y-y'|\le q d^{2/3},\qquad \delta\le d\le 2e .
 \tag{VariacionCara}
$$
Se afirma con costo $\le C_p n^{-p}$ para cada $d,w$ fijo en el rango con una de las dos condiciones adicionales
$$
                   d\le s\qquad\text{o bien}\qquad w\ge1/4 .
$$
En efecto en (ModuloCaja) de [módulo](manuscrito_aire.md#capitulo-122) se toman en unidades propias
$$
          h=q(d/w)^{2/3},\quad D=C_1(Rw^{-2/3}+q),\quad
          u=C_1\sqrt{\Lambda}.
$$
La distancia $h$ es menor que uno en ambos casos para $n$ grande. El radio a cubrir es $JRw^{-2/3}$. El costo de las ventanas es polinómico y se absorbe con $C_1$ grande. Multiplicando por $w^{1/3}$, el término gaussiano cuesta $C q^2 d^{1/3}$ y para el lineal basta acotar $R d^{1/3}/w$. En el primer caso es $O(n^{1/1000-1/96})$ y en el segundo se obtiene la misma cota. El término de red cuesta $C T^{-1/3}\Lambda$, absorbible. El acceso en la red se incluye en el módulo.

En particular para cualquier sección $F_0$ de un tramo así, en la variable de entrada o de salida, se tiene
$$
           |F_0(v)-F_0(u)|\le C_2 d^{1/3}
                     (q^2+q d^{-2/3}|v-u|)
                      \qquad (v,u\in I)
 \tag{IncrementosCara}
$$
en su dominio, por encadenamiento con paso $q d^{2/3}\gg\Delta_T$. La constante admite una concatenación continua de secciones en celdas de longitud al menos $q d^{2/3}$ salvo tal vez la última, usando el mismo evento. En efecto cada paso de esa longitud corta en longitud positiva a lo sumo dos de las celdas. Se permite ajustar la altura de cada sección por una constante al concatenarlas.

Para el núcleo intermedio $Q$ de duración $d\in[\delta,2e]$, en cualquier ley, con costo $\le C_p n^{-p}$ dado y para $\lambda$ fija arbitraria,
$$
 \begin{aligned}
        Q(u;v)&\le d^{1/3}
                      (C_3 q^2-\lambda q d^{-2/3}|u-v|),\\
        Q(v;v)&\ge-C_3 q^2 d^{1/3}
 \end{aligned}
 \tag{CruceCorto}
$$
en $I$ en el dominio correspondiente. Para la primera cota basta que una sola punta esté en $I$, la otra puede ser arbitraria. Usamos (TechoRecta) y (PisoCaja) trasladados a intervalos de radio dos de la punta localizada en unidades de $d$, con parámetro $D=C_4 q$. Se cubre con $O(1+R d^{-2/3})$ intervalos y se usa $C_4$ grande para el costo deseado y para $\lambda$. Estas comparaciones admiten tramos deterministas en cualquier posición temporal.

Finalmente, para la referencia en $I$ y cualquier duración $w\in[\delta,1]$, todo movimiento de ambas puntas de a lo sumo $2\Delta_T$ cuesta a lo sumo $n^{-p}$ simultáneamente con fallo $\le C_p n^{-p}$. Basta la misma prueba de (RedondearCorte) de [cortes §2](manuscrito_transiciones.md#capitulo-142) con radio $JRw^{-2/3}$ y $D$ aumentado según ese radio. Los factores polinómicos en $n$ son $T^{o(1)}$. Si un punto en $I$ queda cerca del borde se usa redondeo hacia adentro.


### 4. Los dos extremos de la sustitución temporal

Sea $x_i,y_i$ una lista de a lo sumo $n^{1/100}$ parejas en $[-R,R]\cap\mathcal G$. Para $u\in[e,1-e]$ escribimos
$$
        M_i(u)=\sup_{z\in\mathcal G}
             \{P^\infty_{0,u}(x_i;z)+P^T_{u,1}(z;y_i)\}.
$$
Es real casi seguramente porque en OSBD hay un conjunto finito no vacío de orígenes accesibles hacia cada fila en tiempo acotado. En $u=0$ tomamos el precio entero de OSBD normalizado con $H^+$, y en $u=1$ el precio del paisaje entre las puntas. Entonces en este acoplamiento por dos campos independientes, salvo fallo $\le C_p n^{-p}$,
$$
       \max_i\big(|M_i(0)-M_i(e)|+|M_i(1-e)-M_i(1)|\big)
                                     \le C q^2 n^{-1/96}.
 \tag{BordesCampo}
$$
Para comparar en cero se deja fijo el segundo tramo de OSBD de duración $1-e$ y se prueba la primera franja de duración $e$ con ambos núcleos. Se restringe $z$ a $I_T$ por §2. Por (IncrementosCara) en el tramo largo y (CruceCorto) con $\lambda>C_2$ la suma de precios difiere al maximizar de $P^T_{e,1}(x_i;y_i)$ en a lo sumo $C q^2 e^{1/3}$. La cota inferior usa $z=x_i$. Se tiene acceso, por lo que es válida la versión con $H^+$ para el precio completo. Para comparar en uno se deja el primer tramo del paisaje de duración $1-e$ y se prueba la última franja de ambas maneras. Aquí en la opción de paisaje puro se maximiza en el continuo por composición, y en ambas opciones las mismas cotas usan $z=y_i$ para el piso. Se obtiene (BordesCampo).

<a id="capitulo-151"></a>

## 151 · Dos franjas auxiliares para una celda

[Nota original](campo/localizar.md) · [Índice](#índice-de-la-demostración)

### 1. Comparar las escalas de los cortes

Mantenemos (EscalasCampo), (Caras) e $I$ de [geometría](#capitulo-150). Sea $z$ un centro determinista de la red con $|z|\le JR+1$. Para $|v-z|\le 2s^{2/3}$ queremos representar las dos caras usando los últimos $s$ del paisaje que preceden a $t$, y los primeros $s$ de OSBD desde $t+\delta$. En la segunda cara se consideran $v$ de la red. En ambos lados quedan tramos largos de duración $w\ge e/2$. La estimación es simultánea en ese intervalo de posiciones para $x,y$ fijos y falla con probabilidad $\le C_p n^{-p}$ para $p$ fijo prefijado.

La restricción necesaria es que el punto del corte entre el tramo largo y el de longitud $s$ esté en
$$
                           [z-C_0 q s^{2/3},z+C_0 q s^{2/3}].
 \tag{CorteLocal}
$$
Se usa la versión de cada campo en su dominio. Esto reemplaza la interpolación de las trayectorias en filas del [paso de localización de 84, §2](../../eje/avances/84_bifurcaciones_en_celdas_activas.md).

**Prueba.** Denotemos por $B(u)$ la sección del tramo largo, desde $x$ a $u$ o bien de $u$ a $y$, y por $Q(u,v)$ el precio del corto, invirtiendo el orden de las puntas en la segunda cara. El supremo en $u$ de $B(u)+Q(u,v)$ vale el precio de la cara correspondiente en $v$. En $|u|\le 2JR$ aplicamos (IncrementosCara) en la caja doble con $d=s$ y (CruceCorto) en la punta $v$. La opción de corte $u=v$ pierde desde el precio $B(v)$ a lo sumo $C q^2 s^{1/3}$. Para $\lambda$ mayor que el coeficiente de (IncrementosCara) más uno, la ventaja de una opción cualquiera sobre $B(v)$ es a lo sumo
$$
                  C q^2 s^{1/3}- q s^{-1/3}|u-v|.
$$
Así quedan descartados en esa caja los $u$ exteriores a (CorteLocal) para $C_0$ fijo grande.

Para $|u|>2JR$, alcanzan
$$
                       B(v)\ge-C R^2/w,\qquad
                       B(u)\le C R^2/w .
$$
Son (PisoCaja) y (TechoRecta) de [techos](manuscrito_aire.md#capitulo-118) con $D=C_1 R w^{-2/3}$ en unidades de la duración $w$, usando que una de las puntas es $x$ o $y$. Las cotas admiten ambas orientaciones. El término negativo de (CruceCorto) por sí solo domina la diferencia, pues $|u-v|\ge JR/2$ y
$$
             \frac{R^2/w}{R s^{-1/3}}
                         \le C n^{1/1000-1/96}\longrightarrow0 .
 \tag{MargenDireccion}
$$
Esta razón es también la cota, salvo constante, para el cambio de pendiente medido en unidades del tramo corto si se lleva la dirección larga a su característica. En efecto la velocidad del par de puntas en el tramo largo hasta $v$ difiere de $c$ en $O(R T^{-1/3}/w)$, incluyendo redondeos. Por (CU) la pendiente nueva difiere de $r_0$ en ese mismo orden. Al multiplicar por $(Ts)^{1/3}$ queda $O(Rs^{1/3}/w)$. La prueba anterior absorbe ese costo usando directamente el módulo en la caja doble y la penalización exterior, sin tener que cambiar la pendiente. Todas las cotas con (PisoCaja) y (TechoRecta) son admisibles porque $R,w^{-1}=T^{o(1)}$.

### 2. Datos después de condicionar

Sea $U=[-C_0 q,C_0 q]$ y $V=[-2,2]$ en las unidades del tramo $s$. Para los dos campos ponemos la posición cero en $z$, las distancias en unidades $s^{2/3}$ y los precios en unidades $s^{1/3}$. Sea $\mathcal D=\Delta_{Ts}\mathbb Z$. Al restringir el corte como en (CorteLocal) se obtienen
$$
 \begin{aligned}
     \mathcal F(v)&=\sup_{u\in U}\{f(u)+P(u;v)\}, &&v\in V,\\
     \mathcal G_1(v)&=\max_{w\in U\cap\mathcal D}
                                    \{P_1(v;w)+g(w)\}, &&v\in V\cap\mathcal D .
 \end{aligned}
 \tag{CarasLocales}
$$
Aquí $f$ es la cara del paisaje hasta $t-s$ y $g$ la de OSBD desde $t+\delta+s$ hasta uno, en esas unidades. Los núcleos $P,P_1$ son independientes entre sí y de los dos datos juntos, con leyes $R_1,D_{Ts}$ respectivamente. Se tomó el centro en un nodo y el desplazamiento entero de $P_1$ es la diferencia de los redondeos temporales. No se ha condicionado en el éxito de (CorteLocal). En el caso de que $g$ carezca de valores finitos lo redefinimos como cero para las pruebas posteriores. Ésta es una excepción con el costo de §1 pues se tiene acceso en $w=0$ por el piso de la cara larga.

Con ese mismo presupuesto de excepción, en sus dominios,
$$
     \mathcal F(v)=s^{-1/3}F(z+s^{2/3}v),\qquad
     \mathcal G_1(v)=s^{-1/3}G(z+s^{2/3}v).
$$
Para una lista de parejas se conserva **la misma** primera hoja $P$ en la celda para todas las entradas. Podemos usar como referencia común $P(-2C_0 q;\cdot)$ aunque las entradas de $f$ dependan de la pareja.

<a id="capitulo-152"></a>

## 152 · Celdas activas en la comparación de campos

[Nota original](campo/activas.md) · [Índice](#índice-de-la-demostración)

### 1. Dónde se necesitan los incrementos

Situémonos en un cambio interior determinista entre $t$ y $t+\delta$ de [geometría](#capitulo-150). Para una lista determinista de $m\le n^{1/100}$ parejas $x_i,y_i$ de la red en $[-R,R]$, definamos $F_i,G_i$ por (Caras) y usemos $I=[-JR,JR]$, $I_T=I\cap\mathcal G$. Definimos $b_i=\max_{v\in I_T}(F_i(v)+G_i(v))$. Salvo costo $\le C_p n^{-p}$ todas estas sumas son reales por (VariacionCara). Fijemos dos constantes $B_1,B_2\ge1$, determinadas antes de la prueba de este capítulo, y pongamos
$$
       d_0=B_1 q\delta^{2/3},\qquad h_0=B_2 q^2\delta^{1/3},\qquad
       E_i=\{v\in I_T:F_i(v)+G_i(v)\ge b_i-h_0\}.
 \tag{Activos}
$$
Si $b_i$ no es real ponemos $E_i=\varnothing$. Partimos $I$ en celdas cerradas consecutivas de longitud $d_0$, salvo una última posiblemente más corta. Marcamos $i$ en una celda $J'$ si algún punto de $E_i$ dista de $J'$ a lo sumo $2d_0$.

Sea $\mathcal C$ el evento, medible en las dos caras, de que para toda celda y cualesquiera dos índices allí marcados, $F_i-F_j$ sea constante en toda esa celda. Se tiene para $n$ grande
$$
                   \mathbb P(\mathcal C^c)\le C m n^{-0.49}.
 \tag{SinBifurcacion}
$$
Este es el análogo en densidad fija de [84, (1) de la línea del eje](../../eje/avances/84_bifurcaciones_en_celdas_activas.md). Se exige constancia en el paisaje. La afirmación es simultánea sobre las celdas y los índices de la lista, con una probabilidad por cambio temporal y lista deterministas. El uso de una aproximación de los incrementos de OSBD no bastaría para concluir esta igualdad exacta.

### 2. Restricción a una ventana determinista

Usamos (CorteLocal) de [localización](#capitulo-151) para una celda dada con centro trasladado $z$ en un nodo a distancia $\le\Delta_T$ de su punto medio. Fijamos $p$ grande, por ejemplo $100$, para los fallos. Por el recorte de [geometría §2](#capitulo-150), salvo ese costo las celdas marcadas quedan en $[-3JR/4,3JR/4]$, pues $h_0<R^2$ y toda base $b_i$ coincide con el valor libre. Las celdas que cortan $[-JR/2-2d_0,JR/2+2d_0]$ admiten entonces $[z-2s^{2/3},z+2s^{2/3}]\subset I$. Basta estudiar éstas.

En los ejes de (CarasLocales) la celda y sus vecinos a distancia $2d_0$ quedan dentro de un mismo intervalo cerrado determinista $J_1\subset[-1/2,1/2]$ de longitud $\le C q r^2$ con
$$
                   r=(\delta/s)^{1/3}=n^{-7/24}.
$$
Podemos tomar $J_1$ centrado en cero y de longitud $8 B_1 q r^2$. Usamos $\mathcal D=\Delta_{Ts}\mathbb Z$ y $V=[-2,2]$. Para cada índice abreviamos sus dos caras restringidas a $\mathcal F,\mathcal G_1$. Sea $\mathcal A(v)=P(-2C_0 q;v)$ la referencia común en la primera hoja. El incumplimiento de $\mathcal C$ en la celda requiere, por lo menos para un índice marcado, los dos sucesos siguientes, salvo fallos de localización,
$$
 \begin{aligned}
    \mathcal B&=\{\mathcal F-\mathcal A
                              \text{ no es constante en }J_1\},\\
    \mathcal M_1(h)&=\Big\{\max_{J_1\cap\mathcal D}
              (\mathcal F+\mathcal G_1)
           \ge \max_{V\cap\mathcal D}(\mathcal F+\mathcal G_1)-h\Big\},
          \qquad h=B_2 q^2 r.
 \end{aligned}
$$
En efecto, si todos los marcados tuvieran incrementos de $\mathcal A$ en la celda serían iguales entre sí en incrementos. La marca da un testigo a distancia $\le2d_0$ y al pasar a la ventana $V$ sólo disminuye el máximo contra el cual se prueba. La condición $\mathcal B$ se puede ensayar con toda la primera hoja y los datos largos, sin observar la franja corta de la derecha.


### 3. Sustituir sólo para la prueba del casi máximo

Fijemos $f,g$ de (CarasLocales) y la primera hoja sin condicionar en el éxito de ningún recorte. El segundo núcleo $P_1$ tiene su ley original. Denotemos por $P_2$ una hoja de referencia independiente de todo y por $\mathcal G_2,\mathcal M_2$ las funciones y pruebas correspondientes, usando aún la red en ambos dominios de maximización de la segunda cara. Para $l=1,2$, pongamos
$$
 \begin{aligned}
   M_l&=\max_{v\in V\cap\mathcal D,\ w\in U\cap\mathcal D}
                             (\mathcal F(v)+P_l(v;w)+g(w)),\\
   M_l^+&=\max_{v\in V\cap\mathcal D,\ w\in U\cap\mathcal D}
             (\mathcal F(v)+2h\mathbf1_{J_1}(v)+P_l(v;w)+g(w)).
 \end{aligned}
$$
Las funciones de distribución entre las dos opciones se comparan con error $\le C n^{-100}$ en cada una de estas pruebas por (TransicionGeneral) de [selección](manuscrito_transiciones.md#capitulo-139). Se usa el parámetro $\lceil C'\Lambda\rceil$ con $C'$ suficientemente grande para el costo, con un radio fijo multiplicado por $q$ y duración $Ts$. Se omiten los $g(w)$ inactivos. La condición del parámetro se cumple por (EscalasCampo), pues $\log(Ts)\ge\tfrac12\log T$ y $\Lambda=o((\log T)^{1/10})$.

En ambas opciones se pueden recortar los máximos al mismo intervalo de radio $C''q^2$ alrededor de $\max_{V\cap\mathcal D}\mathcal F+\max_{U\cap\mathcal D}g$ con fallo $\le C n^{-100}$, por (PisoCaja) y (TechoRecta) con parámetro múltiplo grande de $q$. Escribamos $\phi$ para la proyección a ese intervalo cerrado, enviando también $-\infty$ al borde inferior. Integrando las funciones de distribución se ve que las dos esperanzas de $\phi(M_l^+)-\phi(M_l)$ difieren en a lo sumo $C q^2 n^{-100}$. El incremento es siempre no negativo y a lo sumo $2h$. En $\mathcal M_1(h)$ vale al menos $h$ si el recorte y el acceso no fallan. En la opción dos vale cero fuera de $\mathcal M_2(2h)$. Multiplicando por el indicador de $\mathcal B$ e integrando en la primera hoja y los datos se obtiene
$$
       \mathbb P(\mathcal B\cap\mathcal M_1(h))
           \le 2\mathbb P(\mathcal B\cap\mathcal M_2(2h))+C n^{-98}.
$$
El argumento sólo compara un máximo escalar por vez. No se ha supuesto la aproximación de la ley conjunta de dos máximos que se está investigando.

### 4. Prueba con dos hojas

En la opción dos se extiende $\mathcal G_2$ a $V$ tomando el máximo sobre la misma red de $w$. Al reemplazar el máximo de $V\cap\mathcal D$ por el de $V$ en la prueba se paga a lo sumo $h$ de margen adicional salvo costo $\le Cn^{-100}$. Basta (ModuloCaja) de [módulo](manuscrito_aire.md#capitulo-122) en ambas hojas en radio $Cq$ y a distancia $2\Delta_{Ts}$, pues se trata de supremos en familias fijas y el movimiento de la coordenada común cuesta a lo sumo el módulo de cada hoja. Se puede usar $D=C'\Lambda^{1/3},u=C'\sqrt{\log(Ts)}$ tomando $C'$ grande. En $J_1$ se puede aumentar el conjunto al continuo libremente para la cota superior de probabilidad.

Condicionadas sólo en los datos de tramos largos, ambas hojas son independientes. Aplicamos (ContactoCelda) de [contacto](#capitulo-149) con el mismo intervalo $J_1$ para la variación y para el casi máximo con margen $3h$. Las posiciones de entrada caen en una ventana polilogarítmica y basta $B=1$ en el rango de $r$. Así la probabilidad por pareja y celda, incluidos los fallos, es a lo sumo
$$
                 C\Lambda^C r^4+C n^{-98}.
$$
Unimos sobre $m$ índices y a lo sumo $C R n^{2/3}$ celdas. Como $r^4=n^{-7/6}$, resulta $C m\Lambda^C n^{-1/2+1/1000}+C m n^{-96}$, lo que implica (SinBifurcacion).

<a id="capitulo-153"></a>

## 153 · Un perfil común en la franja central

[Nota original](campo/pegar.md) · [Índice](#índice-de-la-demostración)

### 1. Recorte de los incrementos de precio

Usamos los tiempos, puntas y caras de [geometría](#capitulo-150). Fijemos la probabilidad de fallo en $O(n^{-100})$ en estimaciones que admiten ese margen. Se trata de cada sustitución interior por separado. Hay un evento $\mathcal O$ de las dos caras, con ese costo de fallo, donde todos los $F_i$ en $I$ y $G_i$ en $I_T$ son reales y cada $F_i$ satisface (VariacionCara) con $d=\delta$. Guardamos las bases $b_i$ de [celdas activas](#capitulo-152).

Sea $Q$ la opción de OSBD o la del paisaje para la franja de duración $\delta$ en $[t,t+\delta]$, en ambos casos evaluada en $I_T^2$. Fijadas las dos caras, en $\mathcal O$ definimos
$$
 \begin{aligned}
   X_i(Q)&=\max_{u,v\in I_T}
                       \{F_i(u)+Q(u;v)+G_i(v)\},\\
   Z_i(Q)&=(X_i(Q)-b_i)/\delta^{1/3}.
 \end{aligned}
$$
En la opción de OSBD se admiten $-\infty$ en esta definición. La opción del paisaje es independiente de las caras pues sólo se usó su franja anterior, y lo mismo vale para OSBD respecto de su franja posterior.

Sea $\Phi$ uno de los $F_i$ o una función continua formada en $I$ pegando incrementos de esos perfiles en las celdas de (Activos). Tomamos $B_1\ge1$ en la longitud de las celdas. En $\mathcal O$ en todos esos casos por (IncrementosCara)
$$
      |\Phi(u)-\Phi(v)|\le C_2\delta^{1/3}
                        (q^2+q\delta^{-2/3}|u-v|)
 \tag{RegularPegado}
$$
con una misma constante independiente de $B_1$. Para cada $i$ pondremos
$$
      Y_i(\Phi,Q)=\max_{u,v\in I_T}
          \{F_i(v)+G_i(v)+\Phi(u)-\Phi(v)+Q(u;v)\}.
$$
Con $\lambda>C_2+1$ en (CruceCorto), en el éxito de esa estimación para $Q$, la opción diagonal en un maximizador de $b_i$ da
$Y_i(\Phi,Q)\ge b_i-C_3 q^2\delta^{1/3}$. La suma de los últimos tres términos de la expresión dentro del máximo está acotada por
$$
       \delta^{1/3} \big((C_2+C_3)q^2-q\delta^{-2/3}|u-v|\big).
$$
Por tanto fijando $B_1,B_2>C_2+2C_3+2$, todo maximizador tiene
$$
       |u-v|\le d_0=B_1 q\delta^{2/3},
                  \qquad v\in E_i ,
 \tag{ParesActivos}
$$
y $|Y_i(\Phi,Q)-b_i|\le B_2 q^2\delta^{1/3}$. Las constantes de (SinBifurcacion) se toman después de éstas. En particular $Y_i(F_i,Q)=X_i(Q)$ verifica esas cotas, con fallo condicional $\le C n^{-100}$ en cada opción. No se condiciona en el éxito de (CruceCorto) al comparar las dos leyes.

### 2. Probabilidades conjuntas en el evento de constancia

Usamos la concatenación por celdas de [85, §3 de la línea del eje](../../eje/avances/85_reduccion_condicional_de_los_maximos.md). En $\mathcal O\cap\mathcal C$, con $\mathcal C$ de (SinBifurcacion), ponemos $\Phi=0$ en el extremo izquierdo de $I$ y en cada celda copiamos los incrementos del primer $F_i$ marcado en ella, o del $F_1$ si no hay marcas. La continuidad fija los valores en los extremos comunes y la elección es medible en las dos caras. Para cualquier pareja en (ParesActivos), $i$ está marcado en cada celda que corta el segmento de $u$ a $v$, porque la distancia de esa celda a $v$ es a lo sumo $d_0$. Por constancia de las diferencias,
$$
                \Phi(u)-\Phi(v)=F_i(u)-F_i(v).
$$
Por (ParesActivos) para $\Phi$ y para $F_i$ eso basta para tener $Y_i(\Phi,Q)=X_i(Q)$ en el éxito de (CruceCorto), para cada $i$.

Para umbrales $a_i$ fijados sea
$$
        G^a(v)=\max_i
             \{F_i(v)+G_i(v)-\Phi(v)-b_i-\delta^{1/3}a_i\}.
$$
En el mismo éxito se tiene
$$
        \max_i(Z_i(Q)-a_i)
            =\delta^{-1/3}\max_{u,v\in I_T}
                          \{\Phi(u)+Q(u;v)+G^a(v)\}.
 \tag{PerfilComun}
$$
Esta igualdad es puntual para los dos núcleos cuando cada uno satisface la estimación indicada. El lado derecho se compara primero en las leyes completas con las caras fijas.

En las unidades de la franja central, el dato $\delta^{-1/3}\Phi(\delta^{2/3}\cdot)$ en la red de $T\delta$ cumple (EntradaLarga) de [ventanas largas del tomo VI](manuscrito_transiciones.md#capitulo-141) con $H=\lceil\Lambda\rceil$ por (RegularPegado). Hay una entrada en cada destino, la ventana tiene longitud a lo sumo $2JR n^{2/3}\le e^{2H}$ y los umbrales $-\delta^{-1/3}G^a(\delta^{2/3}\cdot)$ son reales arbitrarios. Se aplica (VentanaLarga) con $b=101$ de esa nota eligiendo $\epsilon$ en (EscalasCampo) suficientemente pequeño, pues $\log(T\delta)\ge\tfrac12\log T$. Así en $\mathcal O\cap\mathcal C$,
$$
    \sup_{a\in\mathbb R^m}
    |\mathbb P_T\{Z_i\le a_i\ \forall i\}
            -\mathbb P_\infty\{Z_i\le a_i\ \forall i\}|
                                      \le C n^{-100}.
 \tag{RectangulosCambio}
$$
Se sumaron los fallos de (CruceCorto) y las probabilidades indican sólo la opción central condicionada en las dos caras. Sobre **todo** $\mathcal O$ vale la misma comparación para cada marginal por separado usando $\Phi=F_i$ para ese índice. No hace falta la constancia en ninguna celda para esta última afirmación.


### 3. Momentos de los precios recortados

Sea $D=B_2 q^2$ y $\widetilde Z_i=\max(-D,\min(Z_i,D))$. El recorte se usa para los momentos, y se puede retirar en el valor de cualquier prueba acotada sumando el fallo de (CruceCorto) en cada ley. En $\mathcal O$,
$$
       |\mathbb E_T\widetilde Z_i-
          \mathbb E_\infty\widetilde Z_i|\le C D n^{-100}.
 \tag{LinealSiempre}
$$
En $\mathcal O\cap\mathcal C$ se tiene además para $l=2,3$ y toda lista de índices con repeticiones
$$
   \left|\mathbb E_T\prod_{j=1}^l\widetilde Z_{i_j}
       -\mathbb E_\infty\prod_{j=1}^l\widetilde Z_{i_j}\right|
                                  \le C D^l n^{-100}.
 \tag{MixtosCambio}
$$
En efecto se escribe $\widetilde Z_i=D-\int_{-D}^D\mathbf1_{\{Z_i\le a\}}\,da$ y se desarrolla el producto. Cada intersección es de las estimadas, agrupando los umbrales repetidos por mínimo y haciendo crecer a infinito los de los índices ausentes. El cálculo incluye la posibilidad de $-\infty$ en el precio sin recorte.

<a id="capitulo-154"></a>

## 154 · Acoplar una hoja completa a densidad fija

[Nota original](campo/acoplar.md) · [Índice](#índice-de-la-demostración)

### 1. Enunciado

Con las hipótesis y unidades de [geometría](#capitulo-150), en particular (EscalasCampo), para algún $\epsilon>0$ y todo $n$ suficientemente grande se pueden acoplar los relojes de OSBD de $[0,T]$ y un paisaje dirigido de modo que, salvo probabilidad $\le C n^{-1/2000}$, hay acceso para todas las parejas de la red en $[-R,R]^2$ y
$$
     \sup_{x,y\in[-R,R]\cap\mathcal G}
            |P^T_{0,1}(x;y)-P^\infty_{0,1}(x;y)|
                                           \le C n^{-1/2000}.
 \tag{HojaAcoplada}
$$
Se admiten también desplazamientos centrales $cT+O(1)$, con uniformidad para error acotado. Basta tomar $m(1)$ con ese valor en [cortes §1](manuscrito_transiciones.md#capitulo-142) manteniendo los redondeos interiores. Los desplazamientos centrales $m(t)-m(s)$ de los tramos difieren de $cT(t-s)$ en $O(1)$ filas. Las constantes son locales uniformes en la pendiente.

### 2. Lista de parejas y suavizado

Usamos las comparaciones de [perfil común](#capitulo-153) y el argumento de Taylor de [86, §§2–3 de la línea del eje](../../eje/avances/86_acoplamiento_uniforme_de_una_franja.md). Para $m\le n^{1/100}$ parejas deterministas como en esa comparación escribimos $\mathbf M(u)=(M_i(u))_{1\le i\le m}$ de [geometría §4](#capitulo-150). Para $f$ de módulo a lo sumo uno y de constante de Lipschitz uno en la norma del máximo probaremos
$$
       \big|\mathbb E f(\mathbf M(0))-\mathbb E f(\mathbf M(1))\big|
                                              \le C n^{-1/1000}.
 \tag{ListaCampo}
$$
Convolucionamos $f$ en cada coordenada con la misma densidad suave de soporte en $[-\zeta,\zeta]$, obtenida de una densidad fija por reescala, para $\zeta=n^{-1/1000}$. El resultado $f_0$ tiene las mismas cotas de módulo y de Lipschitz, $\|f-f_0\|_\infty\le\zeta$, y
$$
     \|\partial_{i_1}\cdots\partial_{i_l} f_0\|_\infty
                              \le C_l\zeta^{1-l}\quad(1\le l\le4).
$$
Se pasan $l-1$ derivadas a las densidades y se usa Lipschitz para el último cociente incremental. Esto cubre índices repetidos y no depende de $m$. El error de suavizado se paga sólo en las dos puntas de la interpolación de leyes.


### 3. Taylor para las dos franjas

Comparamos los pasos de $e$ a $1-e$ con separación $\delta$. En cada paso de $t$ a $t+\delta$ la composición en el segundo campo de $\mathbf M(t)$ da las sumas que definen los $X_i$ con la franja de OSBD, antes del recorte en $I$. En $\mathbf M(t+\delta)$ la composición en el primer campo proporciona la opción del paisaje, con $u$ en el continuo y $v$ en la red. El recorte de [geometría §2](#capitulo-150) permite restringir a $I$ en todas las posiciones libres. Para usar la red también en $u$ basta el redondeo hacia dentro de un máximo de la opción del paisaje, con el error de [geometría §3](#capitulo-150) en los dos términos que lo usan. Con costo total $O(n^{-90})$ por paso en las medias de $f_0$ se tienen así las dos opciones del capítulo anterior. En este costo se incluye el complemento de $\mathcal O$ y, en $\mathcal O$, el fallo de (CruceCorto) en cada ley, reemplazando los precios por los recortados. Se usa el acotamiento de $f_0$ en los fallos, de modo que no se requiere el momento de un precio inaccesible.

Fijadas las caras en $\mathcal O$ desarrollamos $f_0$ en
$$
             \mathbf b+\alpha\widetilde{\mathbf Z},
                  \qquad \alpha=\delta^{1/3}=n^{-1/3},
$$
hasta orden tres alrededor de $\mathbf b=(b_i)_{1\le i\le m}$. La diferencia en las medias del término lineal tiene módulo $\le C m\alpha D n^{-100}$ por (LinealSiempre). Incluso en el fallo de (SinBifurcacion) esta estimación sólo utiliza las marginales. En cambio para $l=2,3$ se usa (MixtosCambio) en $\mathcal C$ y la cota $2D^l$ para el cambio de cada momento recortado fuera. Tras promediar en las caras el costo de grado $l$ es
$$
         C_l \zeta^{1-l}m^l\alpha^l D^l(n^{-100}+m n^{-0.49}).
$$
Los coeficientes en el desarrollo dependen sólo de las caras y se ha usado la probabilidad incondicional de fallo de $\mathcal C$. El resto en ambas leyes se acota en módulo por $C\zeta^{-3}m^4\alpha^4D^4$, por Taylor en la recta y la suma de las derivadas mixtas.

Sumamos a lo sumo $n$ cambios. Para el término cuadrático el exponente de $n$ en el sumando dominante después de sumar, salvo la potencia de $\Lambda$, es
$$
                    1+1/1000+3/100-2/3-0.49<-1/10 .
$$
Para el cúbico se agrega $1/1000+1/100-1/3<0$, y para el resto el exponente es $1+3/1000+4/100-4/3<-1/4$. Esto da una ganancia mayor que la pedida. Los dos cambios de los extremos cuestan $O(q^2 n^{-1/96})$ por (BordesCampo), usando Lipschitz en el éxito y acotamiento fuera. Agregando el suavizado se obtiene (ListaCampo).


### 4. Del vector a todas las posiciones

Tomemos en cada eje una sublista de nodos de $[-R,R]$ que cubra los demás con radio $n^{-3/1000}$ y cantidad a lo sumo $C R n^{3/1000}$. Se puede usar una progresión de paso entre la mitad y el total de ese radio salvo un último intervalo. El producto tiene a lo sumo $C n^{8/1000}\le n^{1/100}$ elementos. Se usa (ListaCampo) y la dualidad de Kantoróvich y Rubinstein para la distancia $\min(1,\|u-v\|_\infty)$. Las funciones de Lipschitz uno en esa distancia se pueden anclar en cero con módulo a lo sumo uno. Se obtiene un acoplamiento de los dos vectores con costo medio $\le C n^{-1/1000}$ para esa distancia.

Se prolonga por las leyes condicionales de los relojes y el paisaje dados sus respectivos vectores, en los espacios de Borel estándar de medidas puntuales y de funciones continuas con topología de convergencia en compactos. Los vectores de OSBD en (ListaCampo) usan $H^+$ en tiempo completo, por lo que son reales. Ahora se usa (ModuloCaja) de [módulo](manuscrito_aire.md#capitulo-122) en cada marginal por separado con radio $R$, distancia $n^{-3/1000}$, $D=C R$ y $u=C\sqrt{\Lambda}$. La cota de módulo es
$$
        C\big(n^{-2/1000}+n^{-3/2000}\sqrt\Lambda+T^{-1/3}\Lambda\big)
                                               \le C n^{-1/1000}
$$
con fallo de orden $O(n^{-10})$ e incluyendo acceso en OSBD. Por Markov en los vectores y desigualdad triangular se obtiene (HojaAcoplada). En particular se controlan también las evaluaciones en posiciones reales que se redondean dentro de la ventana con error $O(\Delta_T)$, aplicando el mismo módulo al paisaje.

<a id="capitulo-155"></a>

## 155 · Módulo del núcleo en las cuatro variables

[Nota original](campo/cuatro.md) · [Índice](#índice-de-la-demostración)

### 1. Ventanas y redondeos

En (EscalasCampo) de [geometría](#capitulo-150) pongamos
$$
      L=n^{1/200000},\qquad
      \Delta=1/\lceil L^{20}\rceil,\qquad \Lambda=\log(2+n).
$$
En esta parte $\Delta_T=1/(\tau T^{2/3})$ sigue denotando la **malla espacial**, y $\Delta$ es el paso temporal. Usamos $P^T_{s,t}$ de [cortes](manuscrito_transiciones.md#capitulo-142) en el marco móvil, con $m(s)=\lfloor cTs\rfloor$. Escribimos $P(x,s;y,t)=P_{s,t}(x;y)$ en ambas leyes. Sea
$$
          \mathcal K_L=\{(x,s;y,t): |x|,|s|,|y|,|t|\le L,\
                                            t-s\ge 1/L\}.
$$
En OSBD las dos posiciones están en la red. Para todo $p$ fijo, salvo probabilidad $\le C_p n^{-p}$ hay acceso en $\mathcal K_L$ y, para dos argumentos allí,
$$
 \begin{gathered}
   \max(|s-s'|,|t-t'|)\le 3\Delta,\qquad
   \max(|x-x'|,|y-y'|)\le 3\Delta^{2/3}\\
    \Longrightarrow\quad
   |P(x,s;y,t)-P(x',s';y',t')|
             \le C_p \Lambda^{2/3}\Delta^{1/3}\le L^{-6}.
 \end{gathered}
 \tag{ModuloCuatro}
$$
Vale también para la referencia con posiciones reales. Se admiten múltiplos constantes en el radio $L$, en la cota inferior $1/L$ y en las tolerancias de los argumentos, con constantes ajustadas. La prueba explicita los márgenes para que se puedan mover los puntos de la ventana al redondearlos.

### 2. Tiempos de dos mallas vecinas

Consideremos primero OSBD. Refinamos $\Delta$ con $d_j=\Delta 2^{-j}$ hasta el último $j_*$ con $d_{j_*}\ge T^{-5/6}$. Sea $Q_j=(\Lambda+j)^{1/3}$. En cada nivel trabajamos en la red temporal $d_j\mathbb Z$ en radio $2L$ y para pares con duración $w\in[(2L)^{-1},4L]$. Hay a lo sumo $C(1+L/d_j)^2$ parejas. Verificamos los siguientes hechos por pareja con costo de fallo $\le C_B e^{-B(\Lambda+j)}$ para $B$ suficientemente grande y arbitrario. Se pueden ampliar las constantes de $L$ y $1/L$ usadas aquí si se amplían en el enunciado.

* **Precios del par largo.** En radio $3L$ en ambas posiciones hay piso $-C(L^3+L^{1/3}Q_j^2)$, y si sólo una de ellas queda allí hay techo $C(L^3+L^{1/3}Q_j^2)$. Se aplican (PisoCaja) y (TechoRecta) de [techos](manuscrito_aire.md#capitulo-118) en las unidades de $Tw$ con $D=C_0(Lw^{-2/3}+Q_j)$, tomando $C_0$ grande. El término de la posición menor se absorbe en $D^2$ en esas unidades, y $w^{1/3}D^2\le C(L^2/w+w^{1/3}Q_j^2)$.
* **Variaciones del par largo.** Para ambas posiciones en radio $3L$, a distancia de hasta $4 Q_j d_j^{2/3}$ en cada posición los incrementos cuestan $\le C Q_j^2 d_j^{1/3}$. En (ModuloCaja) de [módulo](manuscrito_aire.md#capitulo-122) usamos el mismo $D$, $h=4 Q_j(d_j/w)^{2/3}$ y $u=C_0\sqrt{\Lambda+j}$. La distancia es menor que uno y admisible en la red, pues $Td_j\ge T^{1/6}$. El número de ventanas se absorbe aumentando $C_0$. Para el término de deriva basta que $L d_j^{1/3}/w$ y $(d_j/w)^{1/3}$ sean acotados, lo que se cumple ya en $j=0$. El término de red cuesta $O(T^{-1/3}(\Lambda+j))$, absorbido también en el último nivel. Por encadenamiento en una posición, un movimiento de longitud $h'$ en la caja cuesta por tanto
$$
               C_1(Q_j^2 d_j^{1/3}+Q_j d_j^{-1/3}h').
$$
* **Precio de un tramo de duración $d_j$ adyacente.** Si una punta $v$ está en radio $2L$, se dispone de ambas cotas de (CruceCorto) con $Q_j$ en vez de $q$ y $d=d_j$, para el orden correspondiente de las puntas. Se toma $\lambda>C_1+1$. Basta cubrir con $O(1+L d_j^{-2/3})$ cajas de radio dos en las unidades de $Td_j$ y usar $D'=C_2 Q_j$ con $C_2$ grande. En todas estas aplicaciones se tiene $D\ll(Tw)^{1/3}$ y $D'\ll(Td_j)^{1/3}$ porque $L=T^{o(1)}$ y $Q_j=O((\log T)^{1/3})$.

Para agregar el tramo corto en cualquiera de los dos extremos temporales manteniendo fijas las dos coordenadas móviles en radio $2L$, el cambio de precio cuesta en módulo a lo sumo
$$
                          C Q_j^2 d_j^{1/3}.
 \tag{AgregarTiempo}
$$
En efecto, el corte con la posición móvil de la punta que se modifica usa el piso diagonal. Para la cota superior, si la posición del corte dista a lo sumo uno de esa punta, se usa la variación del par largo y la penalidad de la pieza corta. Si dista más, el techo y el piso del par largo bastan, porque
$$
              \sup_{0\le j\le j_*}
            \frac{L^3+L^{1/3}Q_j^2}{Q_j d_j^{-1/3}}\longrightarrow0
$$
por $d_j\le L^{-20}2^{-j}$. Esto incluye el movimiento de la punta inicial al componer en el otro orden. Las mismas cotas controlan retirar el tramo usando como par largo el que queda.


### 3. Conectores finales

Unimos en niveles y parejas, tomando $B$ con margen sobre $p$. Así (AgregarTiempo) se aplica simultáneamente a todos los pasos de las mallas. Para ir de los tiempos redondeados a paso $\Delta$ hasta los redondeados a paso $d_{j_*}$ se requieren a lo sumo dos pasos por nivel, uno por extremo, usando siempre los mismos sentidos de redondeo. Tanto para ir hacia dentro como hacia fuera del intervalo temporal, los pares intermedios se mantienen en el rango de §2. La suma cuesta
$$
                  C\sum_{j\ge0} Q_j^2 d_j^{1/3}
                         \le C'\Lambda^{2/3}\Delta^{1/3}.
$$

Para $[s,t]$ del enunciado lo encerramos por sus redondeos exterior e interior a paso $d_{j_*}$, conservando las filas físicas fijas. En cada extremo, este último requisito cambia la posición transversal en a lo sumo $C(Td_{j_*}+1)\Delta_T\le C' T^{-1/2}$ en los dos pares redondeados. En todas las parejas de la malla fina esta alteración simultánea cuesta $\le T^{-1/5}$ en el precio normalizado, salvo fallo $\le C T^{-2}$. En efecto en (ModuloCaja) se toma distancia $C'T^{-1/2}w^{-2/3}$, $D=C_3(Lw^{-2/3}+(\log T)^{1/3})$, $u=C_3\sqrt{\log T}$. Tras volver a las unidades de la fórmula, los términos son $\le T^{-1/4+o(1)}$, pues $L=T^{o(1)}$. La elección de $C_3$ cubre un número polinómico en $T$ de ventanas y pares.

Por monotonía del premio crudo al ampliar el tiempo a filas fijas se tiene acceso desde el redondeo interior y se acotan los premios originales por ambos redondeos. Esperar en la fila en cada extremo preserva el acceso y no resta marcas. El centrado por la diferencia de filas no cambia y el cambio en el término de tiempo es $O(T^{2/3}d_{j_*})=O(T^{-1/6})$. Así cada precio queda entre los valores con tiempos redondeados a paso $\Delta$ en ambos sentidos, más o menos $C\Lambda^{2/3}\Delta^{1/3}$ según el lado. Para cualesquiera dos precios del enunciado sus redondeos se comparan con un número acotado de pasos de (AgregarTiempo) y el módulo espacial del nivel cero. Esto prueba (ModuloCuatro). Toda la estimación es sobre un mismo evento medible de las listas de malla. Se mantienen esos eventos con los márgenes indicados, sin exigir continuidad del premio de OSBD al mover simultáneamente los dos tiempos.

### 4. Referencia

Fijamos $n$ y aplicamos a listas finitas la prueba de OSBD con duraciones físicas tendiendo a infinito y redondeos de posiciones. Se amplían ligeramente las constantes del dominio y de las distancias para los redondeos. Por (Paisaje) y acceso con probabilidad tendiente a uno en cada lista, la cota para el fallo por exceso estricto pasa por apertura al límite. Se usan sucesivamente las listas de un denso numerable de las parejas de argumentos que están en los rangos de la prueba. Por continuidad se obtiene (ModuloCuatro) en la referencia sin una estimación de velocidad en ese límite previo.

<a id="capitulo-156"></a>

## 156 · Una tasa uniforme para el paisaje dirigido

[Nota original](campo/campo.md) · [Índice](#índice-de-la-demostración)

### 1. El acoplamiento

Fijemos un compacto de pendientes interiores bajo (CU), o usemos el [tomo III](manuscrito_forma.md#capitulo-103). Mantenemos $c=v'(r_0)$, $\sigma^3=\chi(r_0)^2 v''(r_0)/2$, $\tau=2\sigma^2/\chi(r_0)$. Sea
$$
 \begin{aligned}
       i(x,s)&=\lfloor cTs+\tau T^{2/3}x\rfloor ,\\
       A_T(x,s;y,t)
        &=\frac{H^+_{Ts,Tt}(i(x,s),i(y,t))
                  +r_0(i(y,t)-i(x,s))-T(t-s)v(r_0)}
                 {\sigma T^{1/3}} .
 \end{aligned}
$$
Hay $\kappa>0$ tal que para todo $T$ suficientemente grande se pueden realizar conjuntamente los relojes de OSBD y un paisaje dirigido $\mathcal L$ de forma que para
$$
              L_T=\exp\left(\kappa(\log T)^{1/40}\right),
$$
salvo probabilidad $\le C L_T^{-70}$, hay acceso simultáneo y
$$
   \sup_{\substack{|x|,|s|,|y|,|t|\le L_T\\ t-s\ge 1/L_T}}
                 |A_T(x,s;y,t)-\mathcal L(x,s;y,t)|\le L_T^{-5}.
 \tag{PaisajeConTasa}
$$
Las constantes son uniformes en dicho compacto. El acoplamiento puede depender de $T$ y de la pendiente. La estimación es para el campo conjunto y comprende las cuatro variables con sus dos tiempos en el mismo ambiente. En particular se conserva si se usa cualquier redondeo de posiciones a distancia acotada en filas, manteniendo la corrección de altura de las filas elegidas. El uso de $H^+$ en el enunciado sólo elige una extensión al fallo de acceso.

Adaptamos la composición en franjas de [87 de la línea del eje](../../eje/avances/87_tasa_del_campo_en_un_dominio_creciente.md). Aquí los campos se comparan con tiempo físico común y el control de los tiempos entre los de la partición es (ModuloCuatro). No se usa una tasa de aproximación por palabras.

### 2. Construcción en una partición

Tomamos $n$ y $L,\Delta$ de [cuatro variables](#capitulo-155). Usamos para $\Lambda=\log(2+n)$ la restricción de (EscalasCampo), reduciendo $\epsilon$ para poder aplicar (HojaAcoplada) de [acoplamiento](#capitulo-154) a duración física $T\Delta$ con el mismo $n$. Basta $\log(T\Delta)\ge\tfrac12\log T$.

En cada intervalo $[j\Delta,(j+1)\Delta]$ de la partición que corta a $[-2L,2L]$ se usan copias independientes del acoplamiento. En la red espacial $\mathcal G$ de duración $T$, al multiplicar las posiciones por $\Delta^{-2/3}$ se obtiene la red propia de esa franja. El centro de cada losa es $m((j+1)\Delta)-m(j\Delta)=cT\Delta+O(1)$ para $m(u)=\lfloor cTu\rfloor$. Se trasladan las filas por $m(j\Delta)$ en su construcción. La multiplicación de los precios por $\Delta^{1/3}$ recupera la normalización común. Con esto, en todas las losas y entre todos los nodos de $[-L^5-1,L^5+1]$, el costo por precio es
$$
                         C\Delta^{1/3}n^{-1/2000}
                                 =C\Delta^{1/3}L^{-100},
 \tag{ErrorLosa}
$$
con acceso, salvo probabilidad conjunta $\le C L^{21}L^{-100}$. En efecto la ventana en las unidades de una franja tiene radio $(L^5+1)\Delta^{-2/3}\le L^{200}=n^{1/1000}$ para $L$ grande. El número de franjas es $O(L^{21})$.

Los incrementos del paisaje en los tiempos vecinos de la partición tienen ley producto de las hojas con sus escalas. Se completa a un paisaje de ley correcta con su distribución condicional dadas esas hojas, y se completan los relojes con los de los intervalos temporales restantes. Las leyes están en espacios de Borel estándar. En particular se mantiene la composición simultánea del paisaje también en tiempos distintos de los de la malla. A partir de aquí las estimaciones sobre un solo campo se usan con sus probabilidades marginales sin condicionar en el acierto de las comparaciones.

### 3. Recortar los puntos intermedios de cada composición

Consideremos parejas de tiempos de la malla en $[-2L,2L]$ de duración $w\ge(2L)^{-1}$ y posiciones extremas en radio $2L$ de la red. Para ambas leyes todos los óptimos tienen sus posiciones en los cortes interiores en radio $L^5$, salvo probabilidad $\le C_p n^{-p}$ para cualquier $p$ fijo. En la referencia se maximiza en el continuo. En OSBD hay acceso en las parejas consideradas.

En efecto en la duración completa se obtiene un piso $-C L^3$ por (PisoCaja) de [techos](manuscrito_aire.md#capitulo-118) con $D=C_0(Lw^{-2/3}+\Lambda^{1/3})$ en unidades de la duración. En cada corte intermedio y en ambos intervalos de duraciones $v$ hasta las puntas se usa (TechoRecta) con $D'=C_1\Lambda^{1/3}$ en unidades de $v$. Si la posición del corte es $z$ con $|z|>L^5$, cada uno de los dos precios queda acotado por
$$
    C v^{1/3}(D')^2+D'v^{-1/3}\big(2L-k(|z|-2L)\big).
$$
Como $\Delta\le v\le4L$ esta cota es menor que $-C L^3$ con cualquier $C$ fijo para $L$ suficientemente grande. Los parámetros se admiten por $L=T^{o(1)}$, y las constantes cubren la unión sobre todos los tiempos y cortes, de tamaño polinómico en $n$. El piso da acceso en OSBD y en ambas leyes basta componer por los tiempos de corte. El supremo continuo en la referencia se alcanza por las mismas cotas y continuidad, o por existencia de geodésicas.

Para los precios de la referencia en cada franja, cambiar las dos posiciones en radio $L^5+1$ en hasta $\Delta_T$ cuesta a lo sumo $n^{-1}$ simultáneamente salvo fallo $\le C n^{-2}$ en todas las franjas juntas. Se aplica (ModuloCaja) en las unidades propias a distancia $\Delta_{T\Delta}$ con radio $\le L^{200}$, $D=C(L^{200}+(\log T)^{1/3})$ y $u=C\sqrt{\log T}$. El factor $L^{200}=T^{o(1)}$ permite tanto el módulo como la unión. Se redondean así los puntos intermedios de una composición óptima del paisaje a nodos de la red en radio $L^5+1$. Los puntos de un óptimo de OSBD ya están en esa red y se pueden usar directamente como candidatos en el paisaje.

Por (ErrorLosa) en los dos sentidos, el error para los precios de las parejas de tiempos de la malla es a lo sumo
$$
                 C L^{21}(\Delta^{1/3}L^{-100}+n^{-1})\le L^{-70}.
$$
La suma se hace en un mismo evento para todas las consultas, ya que se tienen las cotas simultáneas para las dos puntas de cada losa.


### 4. Tiempos y posiciones generales

Tomemos ahora $|x|,|y|,|s|,|t|\le L$ y $t-s\ge 1/L$. En la notación de [cortes](manuscrito_transiciones.md#capitulo-142) las posiciones que corresponden a los índices $i(x,s),i(y,t)$ son
$$
    \widehat x=\Delta_T(i(x,s)-m(s)),\qquad
    \widehat y=\Delta_T(i(y,t)-m(t)).
$$
Distan de las posiciones reales en a lo sumo $\Delta_T$. Usamos (ModuloCuatro) ampliando las constantes del dominio y los márgenes. Se toma $p=2$ en cada marginal. Se tiene acceso y se puede pasar a tiempos de la malla a distancia a lo sumo $\Delta$, conservando en OSBD las posiciones móviles $\widehat x,\widehat y$ y usando ésas también en el paisaje en los tiempos de malla. Ambas variaciones cuestan en conjunto a lo sumo $2L^{-6}$. Estos nuevos argumentos entran en el §3. Así se obtiene una cota $2L^{-6}+L^{-70}\le L^{-5}$ con costo total de fallo $\le C L^{-79}$. Los eventos de control se pueden tomar medibles y simultáneos como en [cuatro variables §3](#capitulo-155). La variación en una cantidad acotada de filas sólo aumenta la tolerancia espacial de redondeo por una constante.

Se elige finalmente $n=\lceil\exp(200000\kappa(\log T)^{1/40})\rceil$ con $200000\kappa<\epsilon/2$. Entonces $L_T\le L$ y se cumple la restricción de §2. Se deduce (PaisajeConTasa).

<a id="capitulo-157"></a>

## 157 · Desplazar posiciones con observaciones a todas las distancias

[Nota original](campo/pesos.md) · [Índice](#índice-de-la-demostración)

El acoplamiento de (IB) con un único browniano en escalas sucesivas requiere información adicional a (PerfilPotencia) de [perfil](manuscrito_tasas.md#capitulo-107). Incluso para un número grande de escalas la lista de observaciones más cercana al origen no se puede reescalar a la distancia más grande sin perder la precisión buscada allí. Daremos una comparación local que mantiene todas las pruebas exteriores. Usamos el equilibrio ordinario de pendiente $\rho$, $c=v'(\rho)$ y $\chi=2M_\infty/c$ en un compacto interior. Basta (CU) y los resultados citados de los tomos I, III y IV. El argumento es independiente de las aproximaciones al paisaje.

### 1. Un test con filas arbitrariamente lejanas

Para $a<b$ enteros, $d=b-a$, $F$ función acotada de una lista **finita sin restricción espacial** de alturas finales, invariante por constantes con costos Lipschitz individuales $L_k$, tenemos para cierto $\kappa\in(0,1/20)$
$$
 \left|\int I_{ab} F\,d\lambda-M_\infty\mathbb E F\right|
       \le C d^{-\kappa}
               \left(\|F\|_\infty+\sqrt d\sum_k L_k\right).
 \tag{SinRadio}
$$
En [potencia §4](manuscrito_tasas.md#capitulo-106) se pedía que las filas estuvieran a distancia $\le d^2$ de $a$. Para retirar esa condición se mantienen la zona polinómica de las celdas iniciales de índice $j_0$, los cortes que encierran cada celda y la prueba $\Psi$ que omite los relojes entre los dos cortes en toda la recta. El costo de salir de la zona es $O(d^{-\kappa}\|F\|_\infty)$ en las dos leyes de selección de la celda, por el mismo argumento. Se traslada $a$ a cero.

Para cada una de las celdas consideradas y cada **fila fija** $k$, sea $D_k$ el cambio de su altura por esta omisión, en módulo con anclaje común al entrar. El corte superior está a antigüedad $\le C d^{D_0}$ y la duración de la omisión es $\le C d^{2/5}$ con la notación de aquella prueba. Para todo $p<\infty$,
$$
               \mathbb E\big[D_k\mathbf1_{\{D_k>d^{9/20}\}}\big]
                                   \le C_p d^{-p}
 \tag{CambioFila}
$$
bajo la ley sin marca para una celda fija. En efecto el cono hacia $k$ tras el corte superior está contenido en $[k-m,k+m]$ si en ese tramo no se atraviesan más de $m$ filas. El alcance tiene cola $\le C e^{-d_1 m}$ para $m\ge d^{D_0+2}$, por los primeros avances, incluso mirando hacia atrás. Sobre el cono basta el máximo de los aumentos en la losa omitida por contracción de máximos. Cada aumento tiene norma $q$ a lo sumo $C_q d^{2/5}$ para todo $q$ fijo, por estacionariedad y (CorrienteLibre) o sumando aumentos en unidades de tiempo. Para $m=\lceil d^{D_0+2}\rceil$ se usa la suma sobre las filas de los momentos de orden $q$ divididos por $(d^{9/20})^{q-1}$ y se aumenta $q$. Para alcances mayores se subdivide en intervalos diádicos usando Cauchy–Schwarz con la cola exponencial y la segunda norma del máximo en el intervalo ampliado. Lo mismo vale para cualquier potencia fija de $D_k$ en (CambioFila).

Esto permite sumar el costo excesivo en todas las celdas de la zona para **cada** $k$ con una constante uniforme en $k$. Bajo la ley marcada se usa la versión de (Volumen) para una variable no negativa, con su norma dos por la misma desigualdad de Cauchy–Schwarz. El perfil ordinario del test es el de los relojes originales. Por ende el cambio de $F$ cuesta en ambas medidas a lo sumo $C d^{9/20}\sum_k L_k$ dentro de la zona, usando la suma con pesos **después** de integrar. No se hizo unión en la lista de filas. Se aplica (ExteriorPotencia) a $\Psi$ y se reemplaza $M_d$ por $M_\infty$ usando (PerfilPotencia). Esto prueba (SinRadio), disminuyendo $\kappa$ si hace falta. A $d$ acotado basta (Peso).

### 2. Derivadas con pesos

Pongamos $\theta=\kappa/2$. Sean $n$ grande, $a_1\le\cdots\le a_m$ enteros cualesquiera con repeticiones permitidas y $w_i\ge0$. Supongamos para $G$ invariante por suma de constantes
$$
 \begin{gathered}
 \|G\|_\infty\le1,\qquad
 \|\partial_{i_1}\cdots\partial_{i_e}G\|_\infty
                       \le C_e\prod_{\nu=1}^e w_{i_\nu}\quad (1\le e\le3),\\
 W=1+\sum_i w_i,\qquad
                  \sum_{|a_i|>n^{1+\theta}}w_i\le n^{-\theta/4}.
 \end{gathered}
 \tag{PesosDerivadas}
$$
Se considera $G\in C_b^3$ y las cotas incluyen los índices repetidos. Tomamos
$$
 \begin{gathered}
 \max\{4/5,1/(2(1-\Theta))\}<\delta<1,\qquad
 l=\lfloor n^\delta\rfloor,\quad
 A_i=(a_i,a_i+l]\cap\mathbb Z,\\
 Q_i(a)=\frac1{l\sqrt n}\sum_{k\in A_i}(h_k+\rho k),\qquad
 T_JG(z)=\mathbb E G(z+\sqrt{\chi/n}\,N\mathbf1_J)
 \end{gathered}
$$
con $\Theta<1/2$ de (ReemplazoLibre) de [contactos](manuscrito_forma.md#capitulo-90), $N$ normal estándar y $J=\{i_0+1,\ldots,m\}$ con $1\le i_0<m$. Hay $\gamma>0$ independiente de $m,n,G$ tal que para $b=a_{i_0+1}-a_{i_0}$ vale
$$
 \left|\mathbb E G(Q(a+\mathbf1_J))-\mathbb E T_JG(Q(a))\right|
    \le \frac{C W^3}{n}\big(n^{-\gamma}+\mathbf1_{\{b<l\}}\big).
 \tag{AbrirConPesos}
$$
Las constantes pueden depender de los $C_e$.

### 3. Comprobación del error

Seguimos [tasa §§2–3](manuscrito_equilibrio.md#capitulo-20) y [perfil §1](manuscrito_tasas.md#capitulo-107). En el incremento multiplicado por $c n$ se obtiene como parte principal, con $I_{ku}^\circ$ ordenado de menor a mayor,
$$
 \frac1{l^2}\sum_{i\in J,\,j\le m}
       \sum_{u\in A_i,\,k\in A_j,\ k\ne u}\operatorname{sgn}(k-u)
             \int I_{ku}^\circ\,\partial_{ij}G(Q(a))\,d\lambda .
 \tag{PrincipalPesos}
$$
Precisamos los costos al permitir $m$ arbitrario. En el traslado, sustituir el bloque corrido por $A_i$ en el término lineal cuesta $C W\sqrt n/l$. El término cuadrático se paga con $C W^2/l$ por los segundos momentos de los bloques. Para $\phi_i=\partial_iG$ los costos de orden cero, uno y dos en (ReemplazoLibre), sumando índices internos de derivación, están acotados por $C w_i$, $C w_i W$, $C w_i W^2$. El reemplazo de $cY(A_i)$ por $X(A_i)$ en el término con signo menos cuesta en total
$$
 C_\epsilon W^3\big(\sqrt n\,l^{\Theta-1}
              +l^{\Theta-1/2+\epsilon}
              +n^{-1/2}l^{\Theta-1}\big)
$$
con $0<\epsilon<1/2-\Theta$. Al insertar en $u\in A_i$ el costo de la derivada en la fila $u$ de $\phi_i(Q)$ está acotado por $C w_i W/(l\sqrt n)$. Para sus segundas derivadas respecto de las alturas, fijando la primera fila $k$ y sumando en la segunda se obtiene
$$
               \frac{C w_i W}{ln}\sum_{j:k\in A_j} w_j .
$$
Se suma en $k$ con (Peso) para cada par, como en (FlujoVarios). Al sumar en $i,u$ y multiplicar por $\sqrt n/l$ los dos restos cuestan $C W^3(1/l+1/\sqrt n)$. Estos pasos no requieren ninguna restricción de radio porque se hacen a lista finita y cada costo usa sumas de derivadas.

Definamos $s_{ij}=l^{-2}\sum_{u\in A_i,k\in A_j}\operatorname{sgn}(k-u)$. En (PrincipalPesos) queremos sustituir cada integral por $M_\infty\mathbb E\partial_{ij}G(Q(a))$.

* Si alguna de las dos posiciones tiene módulo mayor que $n^{1+\theta}$, la suma del costo es $\le C W n^{-\theta/4}$ por la última hipótesis de (PesosDerivadas) y la acotación de las masas.
* Para $0<|k-u|< n^{4/5}$, la fracción en cada pareja de ventanas es $O(n^{4/5}/l)$ y el costo total por esta razón es $O(W^2 n^{4/5}/l)$.
* En el resto $n^{4/5}\le d=|k-u|\le 4n^{1+\theta}$ y el costo total por (SinRadio) es $\le C W^3 n^{-4\kappa/5+\theta/2}$. En efecto la suma de costos Lipschitz de la derivada de orden dos en las alturas es $\le C w_i w_j W/\sqrt n$. Es aquí donde la prueba depende de todas las demás filas.

Se llega a $M_\infty\sum_{i\in J,j\le m}s_{ij}\mathbb E\partial_{ij}G(Q(a))$ con un error $O(W^3 n^{-\gamma})$ para algún $\gamma>0$. Los pares internos se anulan y si $b\ge l$ se obtiene $M_\infty\mathbb E\partial_J^2 G(Q(a))$ por invariancia, con $\partial_J=\sum_{i\in J}\partial_i$. Si $b<l$ basta la cota $C W^2$ para ambos términos. Dividiendo por $c n$ y usando $M_\infty/c=\chi/2$ se paga además $C W^3 n^{-3/2}$ en el desarrollo del incremento normal. Esto da (AbrirConPesos) con $\gamma\le1/2$. La convolución por cualquier colección independiente de incrementos aditivos deterministas en sus direcciones conserva (PesosDerivadas) en lo que atañe a $G$.

<a id="capitulo-158"></a>

## 158 · Sustitución de una corona espacial ante el exterior observado

[Nota original](campo/anillos.md) · [Índice](#índice-de-la-demostración)

### 1. Una sucesión de vectores finitos

Tomemos los exponentes de [pesos](#capitulo-157) y elijamos
$$
              0<\beta<\min(1-\delta,\gamma,\theta)/200.
$$
En cada tamaño diádico $r=2^j$, $j\ge0$, dividimos los intervalos $[-2r,-r]$ y $[r,2r]$ cada uno en $\lceil r^\beta\rceil$ intervalos con extremos enteros, de longitudes que difieren a lo sumo en uno. Sea $\mathcal I_r$ la lista de estos intervalos, ordenados de izquierda a derecha. A $I=[u,v]\in\mathcal I_r$ le corresponden
$$
 \begin{gathered}
        X_I=h_v-h_u+\rho(v-u),\qquad
        Z_I=\sqrt\chi\,(\mathcal B(v)-\mathcal B(u)),\\
        U_I=X_I+r^{1/2-2\beta}N_I,\qquad
        V_I=Z_I+r^{1/2-2\beta}N'_I .
 \end{gathered}
$$
La primera ley es la de equilibrio ordinario con ruidos $N_I$ normales estándar independientes entre sí y del perfil. En la segunda $\mathcal B$ es browniano bilateral estándar con $N'_I$ también normales estándar independientes entre sí y de $\mathcal B$. Usamos $U_r,V_r$ para los vectores y $U_{>n}$ para la sucesión de tamaño estrictamente mayor que $n$. La ley de todos los $V_I$ es producto.

Para $n$ diádico se tiene
$$
 d_{\rm TV}\big(\mathcal L(U_n,U_{>n}),
                   \mathcal L(V_n)\otimes\mathcal L(U_{>n})\big)
                       \le C n^{-4\beta}.
 \tag{CoronaExterior}
$$
Se conserva el exterior **con su ruido de observación**, y la comparación controla simultáneamente las dos mitades del anillo. No se afirma independencia aproximada respecto de todos los gradientes enteros exteriores.

### 2. Un test del exterior a resolución variable

Trunquemos el exterior a tamaños $\le M$ con $M\ge n$ diádico finito. Sean $a_i$ las posiciones distintas ordenadas de todos los extremos de las celdas con $n\le r\le M$. Las celdas son exactamente las brechas consecutivas excepto la central $[-n,n]$. Sea $F$ una función medible de los vectores observados con valores en $[0,1]$. Se define para $z\in\mathbb R^m$
$$
       G(z)=\mathbb E F\big(
        (\sqrt n(z_{i+1}-z_i)+r^{1/2-2\beta}N_I)_{I=[a_i,a_{i+1}]}
                         \big),
$$
usando sólo las celdas y su tamaño $r=r(I)$. Al mover las posiciones se mantienen las etiquetas de los vértices y de cada celda. El test $G$ sigue siendo el mismo aunque se igualen algunas posiciones. Al colocar $z_i=(h_{a_i}+\rho a_i)/\sqrt n$ se obtiene el test deseado tras integrar el ruido.

Usamos (PesosDerivadas) con
$$
       w_i=\sum_{I:\ a_i\ {\rm extremo\ de}\ I}
                    \sqrt n\, r(I)^{-1/2+2\beta}.
$$
Cada derivada es una suma de derivadas en las variables de las celdas incidentes con factor $\sqrt n$. Las normas integrales de las derivadas gaussianas, incluso para derivadas repetidas, prueban las cotas con $C_e$ universales. La invariancia es inmediata. Por sumación geométrica
$$
 \begin{aligned}
       W&\le1+C\sqrt n\sum_{r\ge n}r^{-1/2+3\beta}\le C n^{3\beta},\\
 \sum_{|a_i'|>n^{1+\theta}}w_i
       &\le C\sqrt n\sum_{r\ge n^{1+\theta}/4}r^{-1/2+3\beta}
             \le C n^{-\theta/2+3\beta(1+\theta)}
             \le n^{-\theta/4}
 \end{aligned}
$$
para $n$ grande y $|a_i'-a_i|\le 4n$. Los tamaños en estas sumas son diádicos. Se obtiene la misma verificación si se dejan de observar las celdas de tamaño $n$ manteniendo todos los vértices.

### 3. Abrir sólo las celdas del anillo

Consideremos la configuración de vértices en la que **todas** las brechas correspondientes a celdas de tamaño $n$ valen cero. La brecha central conserva su longitud $2n$, las de tamaños mayores conservan las suyas y mantenemos fijo el primer vértice. Para llegar a las posiciones originales se abren las brechas de tamaño $n$ una unidad por vez con los traslados de [pesos](#capitulo-157). Son $2n$ unidades en total, con a lo sumo $2\lceil n^\beta\rceil l$ pasos que parten de brecha menor que $l$. En todo momento $|a'_i-a_i|\le2n$.

Con los promedios $Q_i(a')$ en los vértices, telescopamos (AbrirConPesos) desde la lista original hacia la contraída. En cada paso se usa el test convolucionado por las normales ya introducidas. El costo acumulado es
$$
                    C n^{9\beta}(n^{-\gamma}+n^\beta l/n).
$$
En cada extremo del telescopio se pueden reemplazar los promedios por los valores puntuales a costo $C W\sqrt{l/n}$ por los momentos difusivos y las primeras derivadas. En la lista contraída las diferencias en el anillo son cero. Cada traslación gaussiana de un grupo derecho sólo suma al incremento de la celda correspondiente en la lista de **diferencias consecutivas**. Por ende las brechas abiertas quedan con incrementos $Z_I$ independientes, independientes también de los incrementos exteriores que se evalúan en sus posiciones contraídas. Los ruidos de prueba se mantienen. Se obtiene el primer producto con ese exterior trasladado.

Para reponer la distribución exacta del exterior, repetimos el telescopio omitiendo del test las observaciones del anillo, con el mismo $F$ integrado ahora en $V_n$ independiente. Todas las aperturas gaussianas actúan como la identidad en este nuevo test. Esto compara las dos leyes exteriores al mismo costo. Las tres cantidades $n^{9\beta-\gamma},n^{10\beta+\delta-1},n^{3\beta+(\delta-1)/2}$ son $O(n^{-4\beta})$. Se demostró (CoronaExterior) para cada $M$ con cota independiente de $M$. Finalmente se aproxima un evento de la sucesión por cilindros en primera norma para la suma de las dos leyes, o se usa convergencia de martingalas. Esto prueba la comparación para todo el exterior.

<a id="capitulo-159"></a>

## 159 · Una aproximación fuerte de potencia para el perfil ordinario

[Nota original](campo/fuerte.md) · [Índice](#índice-de-la-demostración)

### 1. Un solo acoplamiento

Sea $X(x)$ la interpolación lineal de $X(i)=h_i(0)-h_0(0)+\rho i$ en los enteros, bajo la ley estacionaria ordinaria en un sitio y un tiempo fijos. Para $\rho$ en cualquier compacto interior existen $a>0$ y $C<\infty$ uniformes con la siguiente propiedad. Para cada $\rho$ se pueden realizar juntos el equilibrio y un browniano bilateral estándar $\mathcal B$ anclado en cero de forma que
$$
 \boxed{\quad
 \mathbb P\left\{\exists n\in\mathbb N,\ n\ge N:
       \sup_{|x|\le n}|X(x)-\sqrt{\chi(\rho)}\,\mathcal B(x)|
                                     > n^{1/2-a}\right\}
              \le C N^{-a}\qquad(N\ge1).
       \quad}
 \tag{IBFuerte}
$$
Así casi seguramente la cota interior vale en todos los tamaños suficientemente grandes, con el mismo perfil y el mismo browniano. Se tiene además, en esa misma construcción y para todo $p\ge1$ fijo, algún $a_p>0$ tal que
$$
 \left\|\sup_{|x|\le n}|X(x)-\sqrt\chi\,\mathcal B(x)|\right\|_p
                   \le C_p n^{1/2-a_p}.
 \tag{MomentoFuerte}
$$
Se puede conservar la evolución de equilibrio completando condicionalmente en el perfil. La construcción no exige la independencia del browniano respecto del perfil ni un acoplamiento conjunto de distintas pendientes.

### 2. Construcción desde el exterior

Tomamos el perfil y los $U_r$ de [anillos](#capitulo-158) en su ley conjunta. Para cada $r$ sea $\mu_r^u$ la ley condicional de $U_r$ dado $U_{>r}=u$ y $\nu_r$ la ley de $V_r$ en esa nota. Estas letras sólo designan leyes de los vectores de observaciones. Por (CoronaExterior),
$$
 \mathbb E d_{\rm TV}(\mu_r^{U_{>r}},\nu_r)\le C r^{-4\beta}.
$$
En efecto, las dos leyes tienen la misma marginal exterior, y al desintegrar se puede tomar la parte positiva del exceso de la primera densidad sobre la segunda en cada fibra. Hay densidades conjuntamente medibles respecto de Lebesgue por los ruidos de observación independientes. La primera se obtiene integrando la densidad normal trasladada en los incrementos condicionados al exterior.

A partir de $(U_r,U_{>r})$ y de un auxiliar uniforme independiente propio de $r$ generamos $V_r$ por el acoplamiento maximal en esa fibra. Si $p_u,q$ son las densidades, se acepta el mismo vector con probabilidad $\min(1,q(U_r)/p_u(U_r))$ siempre que el denominador sea positivo. En rechazo se toma la densidad proporcional a $(q-p_u)^+$. Este muestreo se puede realizar mediblemente por las distribuciones condicionales sucesivas de las coordenadas. Los casos nulos se completan arbitrariamente.

Usamos auxiliares independientes entre sí y de todos los datos de la primera ley. La construcción es simultánea en el conjunto numerable de tamaños. El vector $V_r$ tiene ley fija $\nu_r$ dado el exterior $U_{>r}$ y todos los auxiliares de tamaños mayores. Como $V_{>r}$ depende sólo de esas variables, por inducción en sublistas finitas los $V_r$ tienen la ley producto buscada. Se logró
$$
                          \mathbb P(V_r\ne U_r)\le C r^{-4\beta}.
 \tag{Coincidencia}
$$
Esta forma de proceder evita una elección de primer tamaño en el infinito. Finalmente completamos $(\mathcal B,(N'_I)_I)$ con su ley condicional dado $(V_r)_r$ en el modelo gaussiano. Esto preserva todas las marginales, incluyendo la independencia de los ruidos respecto del camino en ese modelo. No se afirma independencia de los dos sistemas de ruidos entre sí.

### 3. Retirar el ruido y completar los intervalos

Sea $D=X-\sqrt\chi\,\mathcal B$ y sea $E_r$ el máximo de $|D(x)-D(\pm r)|$ en los dos intervalos de radio entre $r$ y $2r$, usando en cada uno su punta interior. Por los momentos difusivos de equilibrio y los gaussianos, para todo $p\ge1$ fijo,
$$
       \|E_r\|_p\le C_p\sqrt r,\qquad
     \left\|\max_{I\in\mathcal I_r}\operatorname{osc}_I D\right\|_p
               \le C_p r^{(1-\beta)/2+\beta/p}.
$$
Se usa la cota de oscilación en cada intervalo de longitud $m\ge1$ con norma $p$ a lo sumo $C_p\sqrt m$, obtenida por encadenamiento diádico con un momento mayor que $\max(p,2)$, interpolando en cada paso unitario para $X$. En la segunda cota se suma en las celdas tras elevar a $p$.

Cuando $U_r=V_r$, se puede pasar de la punta interior a cualquier vértice de su lado con costo para la diferencia de a lo sumo
$$
               r^{1/2-2\beta}\sum_{I\in\mathcal I_r}(|N_I|+|N'_I|),
$$
de norma $p$ a lo sumo $C_p r^{1/2-\beta}$. Para las posiciones intermedias se agrega la oscilación máxima anterior con momento al menos ocho. Para el costo en la excepción se usa Hölder con (Coincidencia) y la norma $2p$ de $E_r$. En total
$$
 \|E_r\|_p \le C_p\big(r^{1/2-\beta}+r^{1/2-3\beta/8}
                                      +r^{1/2-2\beta/p}\big).
$$
Se suman las cotas en los tamaños diádicos hasta $n$ y se agrega la norma en $[-1,1]$, acotada por una constante. Esto prueba (MomentoFuerte) con $a_p=\min(3\beta/8,2\beta/p)$. En particular el primer momento del supremo hasta $2r$ da por Markov un costo $\le C r^{-3\beta/8+a}$ si falla la cota de (IBFuerte) para algún entero de $[r,2r]$. Sumando en las escalas a partir de $N/2$ basta tomar $a=\beta/8$.

En la normalización del objetivo original, el mismo camino aproximante se ve a escala $n$ como $n^{-1/2}\mathcal B(ny)$. Cada una de estas funciones tiene ley de browniano bilateral estándar. La identificación de $\chi$ con el límite de varianzas vuelve a seguir de (MomentoFuerte) con $p=2$. El valor de $\chi$ y su positividad usados en la prueba provienen de [perfil a tasa de potencia](manuscrito_tasas.md#capitulo-107).

<a id="capitulo-160"></a>

## 160 · La corriente de Euler en una sola realización

[Nota original](campo/euler.md) · [Índice](#índice-de-la-demostración)

### 1. Los dos sentidos del tiempo

Usamos la construcción de [aproximación fuerte](#capitulo-159). Dado el perfil en cero, completamos el pasado estacionario y tomamos en el futuro relojes independientes del pasado y del browniano. Con la misma ancla para todos los tiempos y posiciones definimos
$$
                A_i(t)=h_i(t)-h_0(0)+\rho i-v(\rho)t,
                          \qquad c=v'(\rho).
$$
Para algún $b>0$ uniforme en compactos interiores
$$
 \mathbb P\left\{\exists n\ge N:
      \sup_{|i|,|t|\le n}|A_i(t)-\sqrt\chi\,\mathcal B(i-ct)|
                                     > n^{1/2-b}\right\}
                         \le C N^{-b}.
 \tag{EulerFuerte}
$$
Aquí $n,N$ son enteros, $i$ entero y $t$ real. También se admite interpolación lineal de las alturas en espacio o bilineal a partir de las mallas enteras de espacio y tiempo.

En efecto, para tiempos enteros $t\ge0$ se compara $A_i(t)$ con $A_{i-\lfloor ct\rfloor}(0)$ por (Transporte) de [varianza](manuscrito_equilibrio.md#capitulo-1). Si $t<0$ se usa el mismo resultado hacia adelante, de $(i,t)$ a $(i+\lfloor -ct\rfloor,0)$. En ambos casos el costo tiene norma $q$ a lo sumo $C_q(1+|t|)^{1/3}$. Al tomar el máximo de los pares en la caja de radio $2n+2$, el costo es $\le C_q n^{1/3+2/q}$ en esa norma. Para los tiempos intermedios se encierra la altura sin centrar por monotonía, con costo fijo en el centrado. Las variaciones brownianas a distancia $\le4$ en radio $5n+10$ tienen supremo de norma $q$ a lo sumo $C_q n^{1/q}$ por subdivisión en intervalos de longitud acotada. Estas cotas cubren también los redondeos e interpolaciones.

Se usa (IBFuerte) en la caja de radio $5n+10$ y se toma $b<\min(a/2,1/24)$. Markov con $q$ suficientemente grande y la suma en tamaños diádicos dan (EulerFuerte), usando la cota en $2n$ para los tamaños entre $n$ y $2n$. Se conserva el argumento del browniano para **todas las lecturas juntas**. Por ejemplo, para $t>0$ las corrientes de la fila cero antes y después del ancla se aproximan usando respectivamente las dos ramas independientes, con varianza por tiempo $c\chi>v(\rho)$.

### 2. El conjunto de límites del logaritmo iterado

Definamos
$$
 \mathcal H=\left\{ f(x)=\int_0^x u(z)\,dz:\ 
                   u\in L^2(\mathbb R),\
                      \int_{\mathbb R} u(z)^2\,dz\le1\right\}.
$$
En una realización estacionaria, casi seguramente, para $n\to\infty$ entero los campos interpolados
$$
                 (x,s)\longmapsto
                  \frac{A_{nx}(ns)}{\sqrt{2\chi n\log\log n}}
$$
son relativamente compactos localmente en norma uniforme, y el conjunto exacto de límites es
$$
                 \big\{(x,s)\mapsto f(x-cs):f\in\mathcal H\big\}.
 \tag{StrassenEuler}
$$
Se usa $C_{\rm loc}$ para la interpolación bilineal y la convergencia uniforme en compactos de funciones localmente acotadas para las lecturas con saltos temporales. Todos los límites son continuos. Hay una sola restricción de energía para las dos ramas. En particular para cualquier dirección real $d$ la altura $A_{\lfloor dt\rfloor}(t)$ dividida por $\sqrt{2\chi t\log\log t}$ tiene límite superior $\sqrt{|d-c|}$ e inferior $-\sqrt{|d-c|}$, simultáneamente al tiempo $t\to\infty$. El paso de la malla al tiempo real admite $s=t/\lfloor t\rfloor\to1$ por compacidad y el error de (EulerFuerte). En la dirección $c$ esta escala pierde la fluctuación característica.

Damos la verificación browniana del principio de Strassen, con la convención bilateral de [Dümbgen, Wellner y Wolff, (2.1)](https://arxiv.org/pdf/1502.00320#page=3). Por (EulerFuerte) basta tratar $f_n(x)=\mathcal B(nx)/\sqrt{2n\log\log n}$. En un intervalo $[-D,D]$ con $D$ entero y una subdivisión uniforme finita que incluya cero, la energía del interpolante de $f_n$ es una variable $\chi^2$ con tantos grados de libertad como intervalos dividida por $2\log\log n$. Para $n=2^k$ su probabilidad de exceder $1+\epsilon$ es sumable en $k$ por la cola gamma. En una subdivisión de paso $h$, la probabilidad de que la oscilación en algún tramo exceda $\epsilon$ es $\le C(D/h)\exp(-d\epsilon^2\log\log n/h)$ por reflexión. Para cada $\epsilon$ racional positivo se toma $h$ suficientemente pequeño diádico. Se obtienen compacidad y la cota de energía uno en todo límite por las energías en todas las subdivisiones diádicas. En efecto las derivadas de los interpolantes tienen subsucesiones débilmente convergentes en $L^2$ y las integrales en intervalos convergen al incremento de la función. Se agota en $D$. Para tamaños $2^k\le n<2^{k+1}$ se usa $f_{2^k}$ en el argumento multiplicado por $n/2^k$, extrayendo ese cociente. La transformación del límite es $f(x)\mapsto f(ax)/\sqrt a$ para $a\in[1,2]$, que conserva la energía.

Para el recíproco basta aproximar, en cada caja $[-D,D]$, una lista numerable densa de funciones poligonales ancladas con energía $E<1$. Esta densidad en $\mathcal H$ para la convergencia en compactos se obtiene por truncación y aproximación de las derivadas con funciones escalonadas, reduciendo antes su norma si hace falta. Elijamos $p>1$ con $pE<1$ y $n_k=\lfloor \exp(k^p)\rfloor$. En $[-D n_k,D n_k]$ se conserva sólo el movimiento a partir de $\pm D n_{k-1}$ en cada uno de los dos intervalos exteriores, restando su valor inicial y poniendo cero en el centro. Estos procesos son independientes entre $k$. Tras normalizar como $f_{n_k}$, lo retirado tiende a cero casi seguramente en norma uniforme por la compacidad ya probada y $n_{k-1}/n_k\to0$.

También ponemos a cero la derivada de la función elegida en $[-D n_{k-1}/n_k,D n_{k-1}/n_k]$ y se integra desde cero. El cambio uniforme tiende a cero y la energía no aumenta. La probabilidad de una bola de radio fijo alrededor de esta nueva función para el proceso exterior normalizado es al menos
$$
                    \tfrac12 \exp(-E\log\log n_k)
$$
para $k$ grande. En efecto por traslación gaussiana de los incrementos en los tramos lineales se paga la exponencial de la mitad de la energía del corrimiento con signo negativo en unidades brownianas. Los puentes entre extremos quedan iguales tras restar las interpolaciones lineales. El factor lineal en el exponente da al menos uno en media condicionada a la bola centrada, por simetría y Jensen. La probabilidad de esa bola centrada tiende a uno por la normalización. La suma diverge. Por independencia, Borel–Cantelli, numerabilidad y selección diagonal se obtiene la inclusión inversa en todos los compactos. La evaluación en $d-c$ tiene extremos $\pm\sqrt{|d-c|}$ por Cauchy–Schwarz y por las derivadas constantes en el intervalo que une cero con ese punto.

### 3. Las ventanas con oscilación pequeña

También se transfiere la otra ley del logaritmo iterado, en la convención de [Chung para una rama](https://faculty.washington.edu/jonw/COURSES/520s/521/bk521reJaw2012.pdf#page=191). Para todo compacto convexo $K\subset\mathbb R^2$ que contiene al origen, sean $-D_-$ y $D_+$ los extremos de $\{x-cs:(x,s)\in K\}$. Con las mismas interpolaciones, casi seguramente
$$
         \liminf_n\sqrt{\frac{\log\log n}{\chi n}}\,
              \sup_{(x,s)\in K}|A_{nx}(ns)|
                    = \frac{\pi}{\sqrt8}\sqrt{D_-+D_+}.
 \tag{ChungEuler}
$$
Por ejemplo el máximo sobre el perfil en $[-n,n]$ tiene aquí constante $\pi/2$. Para las corrientes de la fila cero en $[0,n]$ es $\pi\sqrt{c/8}$.

En efecto el error de (EulerFuerte) es despreciable. La imagen del compacto es todo el intervalo y basta mirar $M(t)=\sup_{-D_- t\le x\le D_+ t}|\mathcal B(x)|$. Si el largo es cero se termina. En otro caso, con $\alpha=\pi^2(D_-+D_+)/8$,
$$
             \mathbb P(M(1)\le h)\asymp \exp(-\alpha/h^2)
                   \qquad(h\downarrow0).
$$
Para una rama de duración $D>0$ la probabilidad es la supervivencia desde cero en $(-1,1)$ hasta $D/h^2$. La serie de cosenos del dato uno con frontera nula, evolucionada por $\tfrac12\partial_{xx}$ y evaluada en cero, da
$$
    \frac4\pi\sum_{j\ge0}\frac{(-1)^j}{2j+1}
                \exp\big(-\pi^2(2j+1)^2D/(8h^2)\big).
$$
El primer término domina, y las dos ramas aportan por producto. Una rama de duración cero da uno.

Para $b<\sqrt\alpha$ positivo, por cambio de escala la probabilidad de $M(t)\le b\sqrt{t/\log\log t}$ es sumable en $t=q^k$ con $q>1$. Por monotonía entre estos tiempos y luego $q\downarrow1$ se prueba la cota inferior del límite inferior. Para $b>\sqrt\alpha$ se elige $p>1$ con $p\alpha/b^2<1$ y los enteros $n_k$ de §2. Se conservan en cada rama sólo los incrementos en el tramo exterior nuevo. Por independencia de los tramos y la cota anterior las probabilidades de quedar con máximo $\le b\sqrt{n_k/\log\log n_k}$ tienen suma infinita, pues las duraciones se han acortado. La parte retirada es a lo sumo $M(n_{k-1})=O(\sqrt{n_{k-1}\log\log n_{k-1}})$ por §2, despreciable en la escala pedida porque $p>1$. Borel–Cantelli da la otra cota. Por monotonía en cada extremo y aproximación por racionales, incluyendo cero, el resultado se puede usar simultáneamente para todos esos $K$.

<a id="capitulo-161"></a>

## 161 · Un paisaje para todos los tamaños de una misma muestra de OSBD

[Nota original](campo/escalas.md) · [Índice](#índice-de-la-demostración)

### 1. El enunciado casi seguro

Fijada $\rho$ y en las convenciones de [campo](#capitulo-156) con $r_0=\rho$, usaremos el campo de precios $A_T$ de allí y escribiremos
$$
       \mathcal L^{(T)}(x,s;y,t)
          =T^{-1/3}\mathcal L(T^{2/3}x,Ts;T^{2/3}y,Tt).
$$
Hay un acoplamiento de todos los relojes de OSBD en la recta temporal con un paisaje dirigido $\mathcal L$, tal que para $\xi>0$ suficientemente pequeño y
$$
                    S_T=\exp\big(\xi(\log T)^{1/40}\big)
$$
vale, fuera de un evento de probabilidad $\le C S_U^{-20}$, **para todo $T\ge U$ a la vez**,
$$
         \sup_{\mathcal K_{S_T}}|A_T-\mathcal L^{(T)}|
                         \le S_T^{-4},
           \qquad\text{con acceso en todo el dominio}.
 \tag{PaisajeFuerte}
$$
Recordamos $\mathcal K_M=\{|x|,|s|,|y|,|t|\le M,\ t-s\ge1/M\}$. La cota se pide para $U$ grande. Vale casi seguramente a partir de cierto tamaño finito aleatorio. El acoplamiento depende de la pendiente. El umbral determinista, $\xi$ y $C$ se eligen uniformemente en compactos interiores. Se puede realizar de forma que la pareja de ambientes en el semieje positivo sea independiente de la pareja en el negativo.

Al intentar pegar acoplamientos a tamaños diádicos se tropieza con la dependencia de los campos en dominios anidados. Usaremos la independencia en los intervalos temporales exteriores de cada tamaño. Falta entonces comparar los precios a través de un intervalo alrededor del origen en el que no se controla directamente el acoplamiento.

### 2. La ley conjunta

Tomemos los intervalos
$$
              [2^j,2^{j+1}],\quad[-2^{j+1},-2^j]\quad(j\ge0),
                       \qquad [-1,0],\quad[0,1].
$$
En cada intervalo $[a,a+B]$ de largo suficientemente grande $B$, aplicamos (PaisajeConTasa) a tamaño $B$ y conservamos los relojes y toda la restricción del paisaje a la franja temporal. Usamos traslación de tiempo por $a$, traslación de filas por $\lfloor ca\rfloor$ y en el paisaje también el cambio de escala a unidades físicas de tiempo, con factor espacial $B^{2/3}$ y vertical $B^{1/3}$. En particular el paisaje se toma en el sistema móvil con la posición espacial cero en toda la recta característica. Para las franjas de largo acotado basta el producto independiente.

Se toman todas las parejas de franjas independientes. Las restricciones del paisaje en cada franja se consideran en la topología de convergencia uniforme en compactos de los argumentos con tiempos distintos. Son independientes en la ley del paisaje, por incrementos independientes y composición, verificándolo primero en particiones finitas y luego por continuidad. Por lo tanto se puede completar a un paisaje de ley correcta por desintegración dada esta familia numerable. Incluso se pueden completar primero por separado los semiejes y después todo el paisaje. Los relojes se unen ignorando las fronteras deterministas que casi seguramente no tienen marcas. La construcción ya no dependerá de $T$.

Para el resto de la prueba fijamos $T$ diádico y usamos la red $\mathcal G=\Delta_T\mathbb Z$ y precios $P^T$ de [cortes](manuscrito_transiciones.md#capitulo-142). Para la referencia en las mismas unidades escribimos $P^\infty=\mathcal L^{(T)}$. Esta marginal tiene la ley del paisaje. Ponemos
$$
 \begin{gathered}
 M=2^{\lfloor \zeta(\log T)^{1/40}\rfloor},\qquad
 n=M^{200000},\qquad d=M^{-20},\qquad q=(\log(2+n))^{1/3}.
 \end{gathered}
 \tag{PasoComun}
$$
Fijamos $\zeta>0$ suficientemente pequeño para (ModuloCuatro) con $L=M$ y para que el tamaño de control $L_B$ de (PaisajeConTasa) sea al menos $M^{400}$ cuando $Td\le B\le4TM$. Esto es posible pues $\log(Td)/\log T\to1$. En particular $M=T^{o(1)}$ y $Td$ es diádico y grande.

### 3. Tramos exteriores

Trabajamos en los tiempos de $d\mathbb Z$ en $[-2M,2M]$. Llamamos exteriores a los tramos que permanecen en $[d,2M]$ o en $[-2M,-d]$. Para cualquier tramo exterior de un paso, su intervalo físico está contenido en una franja de §2 de largo $B\in[Td,4MT]$ porque las fronteras en esa zona son múltiplos de $Td$. Usando (PaisajeConTasa), para todos los pasos exteriores y $|x|,|y|\le M^{40}+1$ en $\mathcal G$ a la vez, salvo probabilidad $C M^{-200}$ se tiene acceso y
$$
                      |P^T-P^\infty|\le M^{-500}.
$$
En efecto, para la consulta en $s$ con $x=i\Delta_T$ la posición en coordenadas de la franja es $(T/B)^{2/3}x$ y el tiempo es $(Ts-a)/B$. La fila de la franja trasladada al sistema original es
$$
       \lfloor ca\rfloor+\lfloor c(Ts-a)+i\rfloor,
$$
que difiere en a lo sumo uno de $\lfloor cTs\rfloor+i$. Usamos la posibilidad de ese redondeo en (PaisajeConTasa) con la corrección de precio correspondiente. El radio de las posiciones es $O(M^{40+40/3})$, el recíproco de la duración a lo sumo $4M^{21}$ y el error en precio $\le C(B/T)^{1/3}L_B^{-5}$. Se puede tomar unión incluso sobre los $O(M^{21})$ pasos.

En los dos campos, para parejas de tiempos de malla de duración $w\in[d,4M]$ y posiciones de módulo $\le M^5+1$, todos los cortes de malla interiores de un óptimo tienen posición de módulo $\le M^{40}$, con acceso. En efecto el piso en la pareja completa cuesta en valor absoluto a lo sumo
$$
      C w^{1/3}\big((M^5+1)w^{-2/3}+q\big)^2\le C' M^{30}
$$
por (PisoCaja). Para una posición $z$ fuera de la caja de radio $M^{40}$ en un corte se usa (TechoRecta) en cada tramo de duración $v$ del corte a los extremos, como en [campo §3](#capitulo-156). La cota superior en cada uno es
$$
      C v^{1/3}q^2+C_0 q v^{-1/3}
                    \big(M^5+1-k(|z|-M^5-1)\big).
$$
Puesto que $v\le4M$, la pérdida supera el costo del piso. La unión de los fallos en estas pruebas tiene probabilidad $\le C M^{-200}$ tomando los parámetros suficientemente grandes en las cotas, pues el número de tiempos es polinómico en $M$. Todos los parámetros para las duraciones físicas $\ge Td$ son admisibles.

En la referencia, cambiar en hasta $2\Delta_T$ las posiciones extremas en radio $M^{40}+2$ en cualquier tramo de malla cuesta $\le M^{-500}$ simultáneamente salvo probabilidad $\le C M^{-200}$. En efecto como en (RedondearCorte) de [cortes](manuscrito_transiciones.md#capitulo-142) se toma $h=3\Delta_T w^{-2/3}$, $D=C((M^{40}+2)w^{-2/3}+(\log T)^{1/3})$ y $u=C\sqrt{\log T}$ en (ModuloCaja). El costo es $\le T^{-1/3+o(1)}$ y la unión se paga aumentando $C$.

Componemos ahora en todos los pasos de cualquier tramo exterior. Se redondean los cortes óptimos de la referencia a la red y se usan sin cambio los óptimos de OSBD en la otra dirección. Por las cotas de cada paso y su número $O(M^{21})$ se obtiene con acceso
$$
       |P^T_{s,t}(x;y)-P^\infty_{s,t}(x;y)|\le M^{-400}
       \quad\big(|x|,|y|\le M^5+1,\quad x,y\in\mathcal G\big)
 \tag{FueraCentro}
$$
simultáneamente en los tramos exteriores de malla. Este resultado es para los precios sin restricciones de los tramos completos.


### 4. El paso por tiempo cero

Sean $s,t$ tiempos de malla con $t-s\ge(2M)^{-1}$ y $|x|,|y|\le 2M$ posiciones de $\mathcal G$. Si el tramo no es exterior, lo dividimos en su parte central $[s,t]\cap[-d,d]$ de duración $h=d$ o $2d$ y hasta dos tramos exteriores, omitiendo los de duración cero. Por [campo §3](#capitulo-156) los cortes interiores de estas divisiones en ambas leyes se pueden restringir al radio $M^5$, con acceso y costo de fallo $\le C M^{-200}$. Esa parte de la prueba es marginal y utiliza sólo (PisoCaja) y (TechoRecta). Conservamos el continuo para los cortes de la referencia.

Por lo menos uno de los dos tramos exteriores tiene duración $w\ge1/(5M)$. En tal tramo, para las posiciones en radio $M^5$, en cualquiera de las dos leyes, a distancia $\le q d^{2/3}$ la oscilación es $\le C q^2 d^{1/3}$. La prueba de [cuatro variables §2](#capitulo-155) usa ahora $D=C_0(M^5w^{-2/3}+q)$ y $u=C_0\sqrt{\log(2+n)}$ a distancia $q(d/w)^{2/3}$ en unidades de la duración. Para la deriva basta
$$
                       M^5 d^{1/3}/w \le 5 M^{-2/3}.
$$
Por encadenamiento, la variación de la sección adyacente al centro por cambiar una punta de $z$ a $z'$ en la caja cuesta a lo sumo
$$
                     C_1 q^2 d^{1/3}+C_1 q d^{-1/3}|z-z'|.
$$
En el tramo central se aplica el argumento de (CruceCorto) de [geometría](#capitulo-150) en radio $M^5$ con parámetro suficientemente grande. Su precio $Q$ cumple
$$
      Q(z;z')\le C_2 q^2d^{1/3}-2C_1 q d^{-1/3}|z-z'|,
                    \qquad Q(z;z)\ge-C_2 q^2 d^{1/3}.
$$
En efecto se cubren las puntas de una de las variables por $O(1+M^5d^{-2/3})$ intervalos de radio dos en las unidades de $h$ y se aplican los techos y pisos con parámetro $C_3 q$. Se usó $h\le2d$. Las dos pruebas tienen costo de fallo acumulado $\le C M^{-200}$, con las constantes elegidas para todas las parejas de tiempos y las ventanas.

En la composición recortada se reemplaza ahora el tramo central por la condición $z=z'$ con precio cero. La pérdida en módulo es a lo sumo $C q^2d^{1/3}$. Para un sentido se usa el piso diagonal. Para el otro se mantiene la punta adyacente al tramo exterior más corto, que puede ser un extremo fijo si falta ese tramo. Se mueve allí la punta del tramo largo. El costo en esa sección es absorbido por la penalidad de la pieza central salvo el error anunciado. Al mover la punta se usa el precio completo del tramo exterior, pues el único recorte necesario en esta cuenta fue el de las puntas del tramo central.

Quedan los mismos problemas de maximización para ambas leyes salvo la red de las posiciones y los precios de los tramos exteriores. Se redondea hacia adentro cualquier posición libre de la referencia por §3. En virtud de (FueraCentro), el error total entre los precios originales en los dos campos es
$$
                 C q^2d^{1/3}+2M^{-400}+2M^{-500}\le M^{-6}
$$
para $M$ grande. Esto incluye los tramos enteramente exteriores por §3.

### 5. Todas las escalas reales

Se pasa de la malla a los argumentos de $\mathcal K_M$ usando (ModuloCuatro) como en [campo §4](#capitulo-156). El costo total en precio es $\le3M^{-6}\le M^{-5}$ y el de fallo $\le C M^{-200}$ usando $p=2$ en (ModuloCuatro). Hay acceso simultáneo y se admiten también redondeos en un número acotado de filas con las correcciones de altura correspondientes. Para esta prueba se usaron las leyes de cada campo, sin condición de acierto en las franjas.

Para $T'\in[T,2T]$ con $T$ diádico se leen ambos precios en la escala $T$ con posiciones multiplicadas por $(T'/T)^{2/3}$ y tiempos por $T'/T$, multiplicando el precio por $(T/T')^{1/3}$. El índice de fila física se conserva exactamente para el redondeo del enunciado de (PaisajeConTasa). Se escoge $0<\xi<\zeta\log(2)/4$, de modo que $S_{T'}^2\le M$ para $T$ grande. El control diádico cubre entonces todo el intervalo de tamaños con los márgenes pedidos. Sumando los costos a partir de $T\ge U/2$ se obtiene $\le C S_U^{-20}$, pues para cualquier $b>0$ la suma de $\exp(-b k^{1/40})$ a partir del entero $l$ es $\le C_b\exp(-b l^{1/40}/2)$ por comparación con la integral. Esto demuestra (PaisajeFuerte) sobre los eventos medibles de la construcción.

<a id="capitulo-162"></a>

## 162 · El campo estacionario a escala característica

[Nota original](campo/lejos.md) · [Índice](#índice-de-la-demostración)

### 1. Una lista de pendientes en el acoplamiento de todos los tamaños

Tomamos la construcción de [escalas](#capitulo-161). Bajo (CU) y en un compacto interior de pendientes tenemos $\sigma,\tau,c$ de [campo](#capitulo-156). A los relojes se asocian los equilibrios ordinarios bilaterales y al paisaje se le asocia $V$ de [direcciones §1](manuscrito_paisaje.md#capitulo-48) por la construcción desde el pasado. En particular $V_0(y,0)$ es browniano bilateral con varianza dos y $V_0$ es la evolución estacionaria del punto fijo KPZ anclada en $(0,0)$. Usamos
$$
 \begin{gathered}
        i(y,t)=\lfloor cTt+\tau T^{2/3}y\rfloor,\qquad
        \rho_\xi=\rho-2\sigma \xi/(\tau T^{1/3}),\\
        V^T_\xi(y,t)=
        \frac{h^{\rho_\xi}_{i(y,t)}(Tt)-h^{\rho_\xi}_0(0)
                        +\rho i(y,t)-Tt\,v(\rho)}
             {\sigma T^{1/3}},\\
        V^{(T)}_\xi(y,t)=
                  T^{-1/3} V_{\xi/T^{1/3}}(T^{2/3}y,Tt).
 \end{gathered}
$$
Ambas familias usan versiones continuas por la derecha en $\xi$. Para la primera se usan las lecturas crudas, sin interpolar. Para cada $T$ fijo el par $(\mathcal L^{(T)},V^{(T)})$ tiene la ley de $(\mathcal L,V)$ por (Lejos), el escalamiento del paisaje y la continuidad por derecha a partir de una lista densa. En efecto en la semilla a tiempo $-Ts$ el origen $T^{2/3}\xi s$ corresponde a la dirección $\xi/T^{1/3}$ en el campo sin reescalar.

Sea $S=S_T$ de (PaisajeFuerte), denotando en esta nota por $\xi_*$ la constante positiva del exponente de $S_T$ y $M=S^{1/1000}$. Para cualquier lista determinista $\mathcal D$ de a lo sumo $S^{1/10}$ índices en $[-M,M]$, salvo probabilidad $\le C S^{-1/20}$,
$$
           \sup_{\xi\in\mathcal D}\ \sup_{|y|,|t|\le M}
                            |V^T_\xi(y,t)-V^{(T)}_\xi(y,t)|
                              \le 2 S^{-4}.
 \tag{ListaFuerte}
$$
Se puede imponer (PaisajeFuerte) al mismo tiempo cambiando la constante de probabilidad. La lista puede depender de $T$.

### 2. Una semilla remota por dirección

Escribamos $L=S^{1/2}$. Definimos $c_\xi=v'(\rho_\xi)$. Por (CurvaturaPotencia) de [curvatura](manuscrito_tasas.md#capitulo-108) se tiene para algún $\alpha>0$
$$
  T^{1/3}(c-c_\xi)=\tau\xi+O_K(T^{-\alpha/3}|\xi|^{1+\alpha}),
$$
pues $\tau^2=2\sigma v''(\rho)$. Para cada $\xi$ de la lista usamos la semilla en $(\xi L,-L)$ con la fila prescrita por $i$. En el problema de OSBD se aplica (Local) de [equilibrio local](manuscrito_paisaje.md#capitulo-39) para $\rho_\xi$ con duración de referencia $LT$, tiempo final $MT$, centro entero $\lfloor cTM\rfloor$ y radio entero $m=\lceil C_0 M^2 T^{2/3}\rceil$. El recinto cubre $|y|,|t|\le M$ con $C_0$ fijo suficientemente grande. En efecto, el error en la posición respecto de la recta por ese centro con velocidad $c_\xi$ es $\le C(M+M|\xi|)T^{2/3}+2$ y $m^{3/2}\ge 2MT$. Además $m/(LT)^{2/3}\to0$.

En la semilla, la diferencia respecto del centro prolongado hasta $-LT$ tiene módulo a lo sumo
$$
        C\big(M^2+L T^{-\alpha/3}M^{1+\alpha}\big)T^{2/3}+2
                    \le C'(LT)^{2/3}.
$$
La constante $A$ de (Local) se fija independiente de $T,M,L$ y la duración desde la semilla al tiempo final está entre $LT$ y $2LT$. Por tanto con fallo $\le C M L^{-1/3}$ la diferencia reanclada de los dos precios desde la semilla a $(y,t)$ y a $(0,0)$ coincide con $V^T_\xi(y,t)$ en toda la caja. Ambas correcciones afines se hacen a la pendiente central $\rho$.

La contrapartida para el paisaje, con el mismo costo, es
$$
       V^{(T)}_\xi(y,t)
       =\mathcal L^{(T)}(\xi L,-L;y,t)
                    -\mathcal L^{(T)}(\xi L,-L;0,0)
                         \qquad (|y|,|t|\le M).
 \tag{SemillaLejana}
$$
Para no depender de cómo crece la constante en (LejosExacto), fijamos $M,L,\xi$ y repetimos el párrafo anterior en un tamaño auxiliar $T'\to\infty$ en OSBD. Se mantienen $M,L$ y $\xi$ durante ese límite. El cociente del radio entero por $(LT')^{2/3}$ tiende entonces a $C_0 M^2 L^{-2/3}$, ya menor que el umbral de (Local) con margen para $S$ grande. El mismo costo $C M L^{-1/3}$ vale para todo $T'$ suficientemente grande, con $C$ independiente de $M,L,\xi$ en los rangos anteriores. (Bilateral) y la continuidad en todo índice determinista permiten pasar la igualdad al límite primero en listas finitas por su carácter cerrado, pues en ellas hay acceso en el éxito y las lecturas crudas tienen la misma convergencia. Se agota por continuidad. La ley obtenida es la marginal requerida para el paisaje de la construcción.

Las evaluaciones de los núcleos en ambas diferencias están en $\mathcal K_S$ porque $M L<S$ y $L-M>1/S$. Así en (PaisajeFuerte) a tamaño $T$ el error total no supera $2 S^{-4}$. La unión de las excepciones en las dos leyes cuesta $\le C S^{1/10} M L^{-1/3}+C S^{-20}\le C' S^{-1/20}$. No se usó independencia de los dos éxitos para las semillas.

### 3. Una trayectoria estacionaria para todos los tiempos y posiciones

En particular, con $D_T=S_T^{1/2000}$, salvo probabilidad $\le C S_U^{-1/40}$, para todo $T\ge U$ suficientemente grande
$$
                   \sup_{|y|,|t|\le D_T}
                         |V^T_0(y,t)-V^{(T)}_0(y,t)|\le S_T^{-3}.
 \tag{EquilibrioFuerte}
$$
Basta aplicar (ListaFuerte) a $\{0\}$ y tamaños diádicos mayores o iguales a $U/2$. El índice cero no cambia al pasar de $T$ a un tamaño entre $T$ y $2T$. En los dos campos se multiplican los tiempos y posiciones por los factores de [escalas §5](#capitulo-161) y el precio por el inverso del factor de altura. Para tamaños grandes $2D_{2T}\le S_T^{1/1000}$ y $2 S_T^{-4}\le S_{2T}^{-3}$. La suma de las excepciones da la cota.

Se deduce la validez casi segura simultánea desde un tamaño aleatorio para todo el campo, incluidos los tiempos negativos y las fluctuaciones en el rayo $j=\lfloor cT\rfloor$. En la sección inicial se recupera una aproximación fuerte de (IB) con $\mathcal B(i)=\sqrt{\tau/2}\,V_0(i/\tau,0)$ pues $\sqrt\chi\sqrt{\tau/2}=\sigma$. En este acoplamiento particular el ahorro frente a $\sqrt n$ es una exponencial de una potencia del logaritmo de $n$, tomando $T=n^{3/2}$ y usando la continuidad browniana para interpolar. Para esto último basta una cota $O(\log(2+n))$ casi segura de las oscilaciones sobre intervalos unitarios hasta $n$ por reflexión y suma diádica. El ahorro de potencia mayor de (IBFuerte) se obtuvo en otra construcción. La ventaja aquí es conservar el paisaje completo del pasado que determina este browniano.

<a id="capitulo-163"></a>

## 163 · Las dos colas de la altura con entrada browniana

[Nota original](campo/colas.md) · [Índice](#índice-de-la-demostración)

### 1. Constantes y normalización

Sea $U(x)=\mathcal L(x,0;0,1)$, de ley Airy de tipo dos con la parábola restada, y $B$ un browniano bilateral estándar independiente. Consideramos
$$
      Z_* = U(0),\qquad
      Z_b =\sup_{x\in\mathbb R}\{U(x)+\sqrt2\,b B(x)\},
                            \qquad b\ge0 .
$$
En esta nota $b$ es el factor de amplitud inicial. Escribimos $G(s)=\mathbb P(Z_*\le-s)$, $F_b(s)=\mathbb P(Z_b\le-s)$ para $s>0$. La notación $F_0$ aquí es la de la entrada plana. La función de Baik–Rains corresponde a $b=1$. Todas las variables son finitas y los supremos se alcanzan por la parábola y la continuidad, por ejemplo por (CajaAiry) de [techos](manuscrito_aire.md#capitulo-118) o la cota por celdas del §3.

Para cada uno de estos casos, indicándolo por $j=*$ o $j=b$, se tiene
$$
 \begin{aligned}
   s^{-3/2}\log\mathbb P(Z_j>s)&\longrightarrow -a_j,\\
   s^{-3}\log\mathbb P(Z_j\le-s)&\longrightarrow -d_j,\\
   a_*=\frac43,\qquad
   a_b&=\frac4{3\sqrt{1+3b^4}},\\
   d_*=\frac1{12},\qquad
   d_b&=\begin{cases}1/6,&b=0,\\1/12,&b>0.\end{cases}
 \end{aligned}
 \tag{ColasAmplitud}
$$
En particular la constante de la cola izquierda cambia al anularse exactamente la amplitud. Para $b>0$ ponemos $c_*=2\sqrt2/3$. Se obtiene además
$$
 \begin{aligned}
  c_*\min(1,b^{-2})
     &\le \liminf_{s\to\infty}s^{-3/2}\log\frac{G(s)}{F_b(s)}\\
     &\le \limsup_{s\to\infty}s^{-3/2}\log\frac{G(s)}{F_b(s)}
                       \le c_*\max(1,b^{-2}).
 \end{aligned}
 \tag{CostoBrowniano}
$$
No se identifica aquí el segundo coeficiente exacto para $b\ne1$.

### 2. Entradas de la literatura

Por [Chhita, Ferrari y Spohn, (1.5)–(1.6) y corolario 2.3](https://arxiv.org/pdf/1611.06690#page=3), $F_0(s)$ es la distribución GOE en $-2^{2/3}s$ y $F_1(s)$ la de Baik–Rains en $-s$. La ley de $Z_*$ es GUE. La cola **derecha** para $b>0$ es el [teorema 1.1 de Ferrari y Vető](https://arxiv.org/pdf/2007.13496#page=3), con precisamente su parámetro $\sigma=b$.

Verificamos las constantes restantes con [Baik y Rains, fórmulas (2.3)–(2.10) y (2.16)–(2.19)](https://arxiv.org/pdf/math/0003130#page=4). En su convención $u$ es la solución con $u(x)\sim-\operatorname{Ai}(x)$ en $+\infty$, $u(-s)=-\sqrt{s/2}(1+O(s^{-2}))$. Sea
$$
      E(x)=\exp\left(\tfrac12\int_x^\infty u(v)\,dv\right),\quad
      D(x)=\exp\left(-\int_x^\infty(v-x)u(v)^2\,dv\right).
$$
Entonces $G(s)=D(-s)$ y $F_0(s)=D(-2^{2/3}s)^{1/2} E(-2^{2/3}s)$. Por integración
$$
           \log G(s)=-s^3/12+O(s\log s),\qquad
           4\log E(-s)=-c_*s^{3/2}+O(1)
$$
para $s\ge2$. La misma representación en $+\infty$ da las dos constantes de la cola derecha que faltaban. En efecto $\int_s^\infty(v-s)u(v)^2\,dv$ e $\int_s^\infty |u(v)|\,dv$ tienen logaritmo equivalente a $-4s^{3/2}/3$ y $-2s^{3/2}/3$, respectivamente, por (2.3) y el equivalente de Airy. Basta acotar por la exponencial tangente en $s$ con los factores polinómicos y usar el intervalo $[s+1,s+2]$ para el otro sentido. Para GOE domina el segundo a argumento $2^{2/3}s$.

Finalmente, $F_1(s)=G(s)E(-s)^4[1+y(-s)\int_{-s}^\infty u(v)^2\,dv]$ donde $y(-s)\sim (2s)^{-1/2}$ por (2.19). En particular
$$
                   \log\frac{G(s)}{F_1(s)}
                             =c_*s^{3/2}+O(\log s).
 \tag{ColaReferencia}
$$
El corchete es positivo y de crecimiento polinómico, lo que evita una cuestión de cancelación al calcular el orden $s^{3/2}$.

### 3. Comparación por la media gaussiana condicionada

Para $0<a,b\le A$ y $\epsilon>0$ fijo, sea
$$
                 q=\max(1,(1+\epsilon)a^2/b^2).
$$
Para $s$ grande, $h=s^{-2}$ y todo $K\ge K_0(A)$ fijo tenemos
$$
 F_b(s)\ \ge\
       c\,s^{-C}\,G(s+h)
                 \left(\frac{F_a(s+h)}{G(s+h)}\right)^q
                 -C_A e^{-d_A K^3 s^3}.
 \tag{BarreraGaussiana}
$$
El primer factor polinómico puede depender de $K,A,\epsilon$ y se mantiene uniforme incluso cuando baja $b$ a cero.

En efecto el costo de que algún $|x|>Ks$ tenga $U(x)+\sqrt2 b B(x)>-s$ se acota por el último término de la fórmula. La parte de $U$ corregida por $x^2$ en cada celda $[i,i+1]$ tiene supremo en módulo con cola $C e^{-d u^{3/2}}$ por traslación y cizalla y el [lema 10.2 y corolario 10.7 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=59). Se piden allí umbrales de orden $i^2/4$ para esa parte y el browniano y se suma en $i$, usando reflexión para el último.

Fijado el paisaje, sea $p$ la probabilidad condicional de $Z_a\le-s-h$. Se tiene $p=0$ fuera de $\{U(0)\le-s-h\}$. Para $p>0$, en una malla finita en $[-Ks,Ks]$ que incluya cero, representamos $B$ por el vector $g$ de incrementos normalizados en ambos lados, de ley gaussiana estándar. Sea $m$ la media condicional de ese vector dado el evento **en toda la recta** con probabilidad $p$. Entonces
$$
                         |m|^2/2\le \log(1/p).
$$
En efecto para cada vector determinista $v$, Jensen da $p\,e^{v\cdot m}\le e^{|v|^2/2}$. Se toma $v=m$. Como las desigualdades de la malla son lineales en el vector, la lectura de $m$ satisface todas las restricciones con amplitud $a$. Por consiguiente el vector trasladado $g+(a/b)m$ cumple las de amplitud $b$ y nivel $-s$ siempre que $\sqrt2 b B\le h$ en la malla para el vector $g$. Esto último tiene probabilidad $\ge c_{A,K}s^{-5}$ por reflexión en las dos ramas hasta $Ks$.

Si $P$ es la gaussiana original y $Q$ la trasladada por $v=(a/b)m$, Hölder con exponente $1+\epsilon$ para la densidad $dQ/dP$ da, para el evento $E$ de las desigualdades a amplitud $b$ en la malla,
$$
            P(E)\ge Q(E)^{1+1/\epsilon}
                            \exp(-(1+\epsilon)|v|^2/2)
                      \ge c\,s^{-C} p^q.
$$
Pasamos a una sucesión creciente de mallas densas por continuidad. Al integrar sobre el paisaje aplicamos Jensen a $p^q$ en $\{U(0)\le-s-h\}$ y usamos $\mathbb E p=F_a(s+h)$. Restar la excepción exterior da (BarreraGaussiana).

### 4. Consecuencias de la comparación

Usando primero $a=1$ y $b>0$ fijo, la cantidad que se resta es despreciable para $K$ suficientemente grande por §2. Como $\log G(s+h)-\log G(s)=o(s^{3/2})$, se obtiene
$$
      \limsup_{s\to\infty}s^{-3/2}\log\frac{G(s)}{F_b(s)}
                         \le c_*\max(1,(1+\epsilon)b^{-2}).
$$
Usando ahora la desigualdad con $a=b$ la amplitud que se quiere estudiar y amplitud de llegada uno, se acota la potencia del cociente con amplitud $b$ por la cola conocida de amplitud uno más la excepción exterior, y el mismo factor polinómico. Se deduce
$$
      \liminf_{s\to\infty}s^{-3/2}\log\frac{G(s)}{F_b(s)}
                         \ge c_*/\max(1,(1+\epsilon)b^2).
$$
El cambio $s\mapsto s+s^{-2}$ recorre un intervalo final. Al bajar $\epsilon$ a cero queda (CostoBrowniano), que implica (ColasAmplitud) para la cola izquierda y $b>0$. La prueba da la convergencia de esa tasa uniformemente en todo compacto de amplitudes estrictamente positivas.

<a id="capitulo-164"></a>

## 164 · El umbral de ruido inicial en la cola izquierda

[Nota original](campo/ruido.md) · [Índice](#índice-de-la-demostración)

### 1. Dos regímenes y una ventana intermedia

Con $F_b(s)$ de [colas](#capitulo-163) sea $0\le b=b(s)\le A$ una amplitud determinista que puede tender a cero, y
$$
           \kappa_s=b(s)s^{3/4},\qquad I_s=-s^{-3}\log F_{b(s)}(s).
$$
Entonces
$$
        \kappa_s\to0\ \Longrightarrow\ I_s\to1/6,\qquad
        \kappa_s\to\infty\ \Longrightarrow\ I_s\to1/12.
 \tag{UmbralRuido}
$$
En la ventana $\kappa_s\to\kappa\in(0,\infty)$ se tiene
$$
 \begin{aligned}
     \inf_{0\le z\le z_0}\left[
         \frac{(1-z)^3}{6}+\frac{z^2}{2\kappa^2\sqrt{1-z}}\right]
       &\le\liminf I_s\le\limsup I_s\\
       &\le \inf_{0\le\theta\le1}\left[
           \frac{1-\theta}6+\frac\theta{12}
                                 +\frac{c_*\theta^2}{\kappa^2}\right],
             \qquad c_*=\frac{2\sqrt2}{3}.
 \end{aligned}
 \tag{VentanaRuido}
$$
Aquí $z_0=1-2^{-1/3}$, de modo que $(1-z_0)^3/6=1/12$. El lado izquierdo es estrictamente mayor que $1/12$ y el derecho estrictamente menor que $1/6$. En efecto en el primero el costo cuadrático sólo se anula en $z=0$ y el mínimo se alcanza. En el segundo la derivada en cero es negativa. Así la ventana no puede atribuirse a una de las dos constantes extremas. Estas desigualdades por sí solas no prueban existencia del límite intermedio.

### 2. Dos propiedades de la sección de Airy

Para conjuntos compactos y barreras continuas, los sucesos $U\le g$ sobre cada compacto están positivamente correlacionados entre sí. Además
$$
              g\longmapsto \mathbb P\{U\le g\text{ en }K\}
$$
es logcóncava a compacto $K$ fijo. Verificamos las dos propiedades por la [aproximación de Dauvergne, Ortmann y Virág, teorema 1.5](https://arxiv.org/pdf/1812.00309#page=7). Primero tomamos listas finitas de argumentos. En LPP browniano antes del límite cada premio centrado y escalado es un supremo de formas afines de los incrementos brownianos, con factores de escala positivos. Restringimos las posiciones de salto a un denso finito creciente de una malla que incluye los extremos deterministas de todas las consultas, ajustando los puntos de salto por orden. Por continuidad de las líneas esto aproxima simultáneamente los supremos sin restricción. En esa malla cada forma es no decreciente en los incrementos de cada línea entre puntos consecutivos, que son gaussianos independientes. Entonces la correlación no negativa resulta de la desigualdad de Harris para productos, aplicada a eventos decrecientes. La logconcavidad resulta de la de la densidad gaussiana multiplicada por el indicador del convexo en incrementos y barrera definido por todas las desigualdades afines, e integración por el teorema de Prékopa.

Al liberar la malla los premios suben y los eventos decrecen, con las puntas de la lista incluidas. Al pasar al paisaje basta la convergencia conjunta de los precios, pues las marginales GUE trasladadas carecen de átomos. Para los compactos se agota por densos numerables y continuidad. La desigualdad de correlación se extiende de esta forma también a exigir una barrera continua en un exterior cerrado no acotado.

Para cada $D>1$ fijo, $L=D\sqrt s$, se tiene
$$
     \mathbb P\{U(x)\le-s\text{ para todo } |x|\ge L\}\to1.
$$
En efecto fuera de esa ventana $x^2-s\ge(1-D^{-2})x^2$, y basta sumar las colas por celdas de [colas §3](#capitulo-163). Por correlación, para $0\le a\le1$ se deduce
$$
         \mathbb P\{\sup_{[-L,L]}U\le-a s\}
                                  \le(1+o(1)) F_0(a s).
 \tag{PlanoDentro}
$$
Aquí extendemos la notación de $F_0$ a cero. En efecto intersectar con la condición exterior a nivel $-s$ implica la condición global a nivel $-as$.

### 3. El costo necesario

Siempre tenemos $F_b(s)\le G(s)$. Si $\kappa_s\to\infty$, usamos (BarreraGaussiana) con amplitud inicial uno y final $b(s)$, con $\epsilon$ fijo. La penalización adicional en el logaritmo es $O((1+b^{-2})s^{3/2})=o(s^3)$ por (ColaReferencia), además del logaritmo de un polinomio. Se elige $K$ grande fijo para absorber la excepción. Así $I_s\to1/12$.

Para el otro extremo y la ventana, fijemos $D>1$. Para $0\le z\le z_0$ pongamos
$$
     L_z=D\sqrt{(1-z)s},\qquad
     Q_z=\frac1s\sup_{0\le x\le L_z}
                \left(-\frac{\sqrt2 b}2 [B(x)+B(-x)]\right).
$$
Como $Q_z$ es no creciente y el valor interior es un browniano de varianza por unidad $b^2$, para $u>0$ tenemos
$$
      \mathbb P\{Q_z\ge u\}
            \le 2\exp\left(-\frac{u^2 s^3}{2 D\sqrt{1-z}\,\kappa_s^2}\right),
$$
con lectura cero si $b=0$.

Dado $B$, la probabilidad de la condición global está dominada por la de la barrera para $U$ en $[-L_z,L_z]$. Esta última sólo aumenta si en la barrera se promedia $B(x)$ con $B(-x)$. En efecto la barrera reflejada tiene igual probabilidad por [Dauvergne y Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210#page=108). Se aplica la logconcavidad del §2 en esa ventana simétrica. Por tanto si $Q_z\le z$, la probabilidad condicional está acotada por
$$
       \mathbb P\{\sup_{[-L_z,L_z]}U\le-(1-z)s\}
                            \le(1+o(1))F_0((1-z)s)
$$
por (PlanoDentro) con profundidad $(1-z)s$ y $a=1$.

Partimos $[0,z_0]$ en una malla finita fija. Si el primer punto con $Q_z\le z$ es $z>0$ de predecesor $z'$, usamos la última cota y pagamos además la probabilidad de $Q_{z'}>z'$. Si es cero pagamos sólo la cota plana en cero de la malla. Si no hay tal punto usamos $G(s)$ por la condición en el origen y el costo de $Q_{z_0}>z_0$. Para $\kappa_s\to\kappa>0$ finito, pasamos primero a los exponentes por (ColasAmplitud) con malla fija, luego a paso nulo y por último a $D\downarrow1$. Se obtiene el primer miembro de (VentanaRuido). Si $\kappa_s\to0$ basta separar según $Q_z\le z$ para $z>0$ fijo y luego tomar $z\downarrow0$. Resulta $\liminf I_s\ge1/6$.

### 4. Una barrera determinista de energía controlada

Fijemos $\eta>0$ y $D>1$. Para $s$ suficientemente grande existe $f=f_s$ en $[-D,D]$ absolutamente continua, $f(0)=0$, tal que
$$
 \begin{aligned}
          \tfrac14\int_{-D}^D |f'|^2
                     &\le C_\eta:=c_*(1+3\eta)^{3/2}+\eta,\\
      \log\mathbb P\{U(x)+s f(x/\sqrt s)\le -(1+2\eta)s,\
                                                   |x|\le L\}
                     &\ge -\left(\frac{(1+3\eta)^3}{12}+o(1)\right)s^3 .
 \end{aligned}
 \tag{BarreraEnergia}
$$
Tomemos $s'=(1+3\eta)s$ y la probabilidad condicional $p$ de $Z_1\le-s'$ dado $U$. Como en [colas §3](#capitulo-163), $p$ se anula fuera de $\{U(0)\le-s'\}$. Por (ColaReferencia)
$$
        \mathbb P\{p\ge e^{-C_\eta s^{3/2}}\}
                \ge F_1(s')-G(s')e^{-C_\eta s^{3/2}}
                \ge F_1(s')/2 .
$$
Fijado $U$ en ese suceso, sea $m(x)$ la media de $\sqrt2 B(x)$ dado el evento de $Z_1$ a nivel $-s'$. Es continua por Cauchy–Schwarz y $p>0$, y $U+m\le-s'$. En toda partición de $[-L,L]$ que incluya cero la prueba gaussiana de [colas §3](#capitulo-163) da
$$
             \sum_i\frac{|m(x_i)-m(x_{i-1})|^2}{4(x_i-x_{i-1})}
                          \le\log(1/p)\le C_\eta s^{3/2}.
$$
Por tanto $v\mapsto m(\sqrt s\,v)/s$ pertenece a la bola de energía de (BarreraEnergia). En efecto los interpolantes lineales tienen derivadas acotadas en $L^2$ con esa cota tras escalar y convergen uniformemente. Se usa convergencia débil a lo largo de una subsucesión para identificar la derivada.

Esa bola anclada es compacta en norma uniforme por Cauchy–Schwarz, Arzelà–Ascoli y el mismo argumento de clausura. Una red de radio $\eta$ con $N_{\eta,D}$ elementos de la bola, independiente de $s$, da una de las barreras anunciadas para cada muestra favorable. Así la unión finita de los eventos de la segunda línea de (BarreraEnergia) tiene probabilidad al menos $F_1(s')/2$. Alguno tiene probabilidad al menos $F_1(s')/(2N_{\eta,D})$, lo que prueba la afirmación con una barrera determinista.

### 5. Interpolar con el dato plano

Para $0\le\theta\le1$, por logconcavidad del §2 y (BarreraEnergia),
$$
 \begin{aligned}
   \log\mathbb P\{U(x)+\theta s f_s(x/\sqrt s)
                                \le -(1+2\eta)s,\ |x|\le L\}
   \ \ge\
   -s^3\left(
      \frac{(1-\theta)(1+2\eta)^3}6+
      \frac{\theta(1+3\eta)^3}{12}+o(1)\right).
 \end{aligned}
$$
Se interpoló con la probabilidad del dato plano restringido, que es al menos $F_0((1+2\eta)s)$. Independientemente exigimos en esa ventana
$$
       \sup_{|x|\le L}
                  |\sqrt2\, b B(x)-\theta s f_s(x/\sqrt s)|\le\eta s .
$$
Cuando $b>0$, su probabilidad es al menos
$$
        \tfrac12\exp(-\theta^2 C_\eta s^{3/2}/b^2).
$$
En efecto el desplazamiento cuesta la mitad de su energía en el browniano estándar, que se acota por el exponente escrito. Por Cameron–Martin el factor lineal exponencial tiene media al menos uno en la bola centrada por simetría y Jensen. La bola centrada tiene probabilidad tendiente a uno por escala y $b\le A$. Para $\theta=0$ basta la cota $1/2$ aun si $b=0$.

La intersección implica la condición a nivel $-s$ en toda la ventana. Para pasar a toda la recta usamos ahora correlación positiva de los eventos decrecientes de barrera para **la suma** $U+\sqrt2 b B$. En la prueba del §2 sólo hay que añadir incrementos gaussianos independientes de $B$ en las dos ramas, medidos desde cero hacia afuera, que aparecen con coeficientes no negativos. Intersectamos la condición interior de la suma con la correspondiente condición exterior. Esta última tiene probabilidad tendiente a uno por la estimación de §2 con la mitad de la tolerancia $x^2-s$ para cada sumando y reflexión para el browniano. Por tanto el límite superior de $I_s$ se acota para $\kappa>0$ por
$$
        \frac{(1-\theta)(1+2\eta)^3}6+
        \frac{\theta(1+3\eta)^3}{12}+\frac{\theta^2 C_\eta}{\kappa^2}.
$$
Bajando $\eta$ a cero y tomando ínfimo obtenemos (VentanaRuido). Para $\kappa_s\to0$ tomamos sólo $\theta=0$, que da $\limsup I_s\le1/6$. Esto termina (UmbralRuido).

<a id="capitulo-165"></a>

## 165 · Alturas observadas en tiempo logarítmico

[Nota original](campo/logaritmo.md) · [Índice](#índice-de-la-demostración)

### 1. Proceso y localización

Sea $B$ bilateral estándar independiente de todo el futuro del paisaje $\mathcal L$. Para $t>0$ usamos
$$
 \begin{split}
    X_*(t)&=t^{-1/3}\mathcal L(0,0;0,t),\\
    X_b(t)&=t^{-1/3}\sup_x\{\sqrt2\,b B(x)+\mathcal L(x,0;0,t)\}
                                           \qquad(0\le b\le A).
 \end{split}
$$
Los procesos $s\mapsto X_j(e^s)$ son conjuntamente estacionarios por escala. Las marginales son los $Z_j$ de [colas](#capitulo-163). Se usan todas las amplitudes en un mismo par de ambiente y perfil.

En las coordenadas de tiempo $1\le t\le e$, para $D$ grande, salvo costo $C_A e^{-d_A D^3}$ todos los orígenes de máximos quedan en $|x|\le D$, simultáneamente para $b\le A$. Además
$$
      \sup_{t\in[1,e],\,j}|X_j(t)|\le C_A D^2,\qquad
                    \sup_{|x|\le D}|B(x)|\le C D^2.
 \tag{RecorteLog}
$$
Vale también para las lecturas con tiempo inicial $a\in[0,1/2]$ en lugar de cero, simultáneamente. En efecto el [corolario 10.7 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=59) da para la parte corregida del paisaje en estos tiempos y $x$ arbitrario un techo en módulo $C_0\log^2(3+|x|)$ con $\mathbb P\{C_0>u\}\le C e^{-d u^{3/2}}$. Usar directamente ese techo en radio $D$ introduciría un logaritmo. Para mantener el costo cúbico hacemos la siguiente separación temporal en cada celda espacial.

Para $H=2^kD$, $k\ge0$, miramos $|x|\le 2H$ y exigimos que el precio corregido en módulo sea $\le\epsilon H^2$ con $\epsilon$ fijo chico. En una red de paso $H^{-5}$ en las tres variables $x,a,t$ basta la cota a umbral mitad en cada nodo. Por escala, traslación y cizalla la ley a punto fijo es GUE por $(t-a)^{1/3}$. La unión cuesta $\le C_\epsilon e^{-d_\epsilon H^3}$ pues hay un número polinómico de nodos. Para pasar al continuo usamos la [proposición 10.5 del mismo trabajo](https://arxiv.org/pdf/1812.00309#page=57), en radio $3H$ y separación mínima $1/2$. Allí para diferencias de tiempos $\tau\le (1/2)^3/(3H)^3$ y de posiciones $\xi$ el módulo del precio corregido es
$$
      C_H\left(
           \tau^{1/3}\log^{2/3}(1/\tau)+
            \xi^{1/2}\log^{1/2}(12H/\xi)\right),
       \qquad
       \mathbb P(C_H>v)\le C H^{10} e^{-d v^{3/2}}
$$
con valor cero para los términos de argumento nulo. Se pide $C_H\le H^2$. Al paso de la malla el módulo es $o(H^2)$ y se conserva el costo. Por reflexión imponemos también $\sup_{|x|\le2H}(1+\sqrt2 A)|B(x)|\le\epsilon H^2$ al mismo tipo de costo. En $H\le|x|\le2H$ la parábola resta al menos $H^2/e$ y el candidato cero da un piso $-\epsilon D^2$ antes de la normalización. Tomando $\epsilon<1/(4e)$ y sumando en los diádicos resulta (RecorteLog).

En el mismo evento, usando la proposición anterior en radio $3D$, para $1\le t,t'\le e$, $|t-t'|\le D^{-12}$, se tiene
$$
            \sup_j |X_j(t)-X_j(t')|\le C D^{-1}.
 \tag{ModuloLog}
$$
Basta el módulo en $x$ fijo dentro del recorte, que es $O(D^{-2}\log^{2/3}D)$ a esa distancia temporal. Se tiene en cuenta también el cambio en la parábola y en la normalización, acotado por $C D^2 |t-t'|$. Además los cambios por variar $b$ en $\Delta b$ cuestan $\le C D^2|\Delta b|$. Por escala estas mismas cotas valen en cada intervalo de la forma $[T,eT]$ usando las coordenadas de tiempo divididas por $T$.

### 2. Dos lecturas a escalas separadas

Para $x\in\mathbb R$ escribimos $J_j(s,x)=\mathbf1_{\{X_j(e^s)\le x\}}$. Hay $C,d>0$ tales que para cualesquiera $j,k$ en la familia anterior, $x,y,s,r$ reales,
$$
     |\operatorname{Cov}(J_j(s,x),J_k(r,y))|\le C e^{-d|r-s|}.
 \tag{DosTiemposLog}
$$
La cota es uniforme en los dos umbrales. Puede tomarse el complemento de uno o de ambos sucesos.

Primero se tiene
$$
       \sup_{j,x}\mathbb P\{Z_j\in[x,x+h]\}\le C h^{1/2},
                                    \qquad 0<h\le1.
 \tag{BandaLog}
$$
En efecto recortamos a $D=C_1\log^{1/3}(2/h)$ por (RecorteLog) y aplicamos (NivelAiry) de [aire §4](manuscrito_aire.md#capitulo-119) dado el browniano. Se paga $C(1+D)h$ sobre la ventana, más el costo del recorte. Para la semilla basta la misma desigualdad en un conjunto de un elemento.

Por estacionariedad y simetría del orden de las dos lecturas podemos suponer $r=0,s=-m$ con $m$ grande. Tomemos
$$
                  D=m,\qquad \eta=e^{-m},\qquad a=e^{-m/3}.
$$
En la primera lectura recortamos la entrada a $|x|\le a$ y usamos el mismo tiempo de comienzo cero. Con probabilidad de error $\le C e^{-dm^3}$ eso no la cambia por (RecorteLog), pues $m\eta^{2/3}<a$. En la segunda lectura tomamos el paisaje desde el tiempo $\eta$ en lugar de cero, y el browniano
$$
         B'(x)=
          \begin{cases}
              0,& |x|\le a,\\
              B(x)-B(\operatorname{sgn}(x)a),& |x|>a .
          \end{cases}
$$
Para la semilla se cambia sólo el tiempo inicial. Las dos lecturas modificadas son independientes por incrementos disjuntos de ambos objetos.

Para comparar la segunda se cambia primero el tiempo inicial usando todavía $B$. Por (RecorteLog) para ambos tiempos y el módulo del §1 en radio $3D$ con $C_D\le D^2$, el error es $\le C D^2(\eta^{1/3}m^{2/3}+\eta)$ salvo costo $\le C e^{-d D^3}$. Luego cambiar a $B'$ cuesta $\le\sqrt2 A\sup_{|x|\le a}|B(x)|$ sin necesidad de recortar de nuevo. Por reflexión, el cambio total cuesta $\le C_A e^{-m/8}$ salvo fallo $\le C_A e^{-d_A m}$ para $m$ grande. Usando (BandaLog), la probabilidad de que cambie un indicador es $\le C e^{-d m}$. La independencia en la construcción modificada da (DosTiemposLog).

### 3. Una ley de los grandes números para las visitas

Tomemos como medida $\nu$ en $[1,\infty)$ bien Lebesgue o bien conteo en los enteros. Fijemos un índice determinista $j(s)$ y un umbral $x(s)$, ambos borelianos. Sea $J(s)$ el indicador anterior con esos parámetros o su complemento, según una elección boreliana también determinista. Pongamos
$$
       N(L)=\int_{[1,L]} J(s)\,d\nu(s),\qquad m(L)=\mathbb E N(L).
$$
Si para algún $\alpha>0$ y todo $L$ suficientemente grande se tiene $m(L)\ge L^\alpha$, entonces
$$
                       N(L)/m(L)\to1\quad\text{casi seguramente}.
 \tag{Visitas}
$$
Por (DosTiemposLog), para $|r-s|\ge C_0\log(2+L)$, el costo conjunto de integrar la covarianza en módulo es acotado tomando $C_0$ suficientemente grande. Más cerca se usa $|\operatorname{Cov}(J(s),J(r))|\le\mathbb E J(s)$. Así
$$
              \operatorname{Var} N(L)\le C(1+\log(2+L)m(L)).
$$
Se toman los primeros $L_n$ con $m(L_n)\ge n^2$, de modo que $L_n\le C n^{2/\alpha}$ y $m(L_n)\le n^2+1$. Chebyshev y Borel–Cantelli dan el cociente uno en esa lista. La monotonía da la conclusión para todo $L$.

La cota de dos tiempos es sólo una estimación de covarianzas de indicadores individuales. No se está usando independencia condicional de intervalos de alturas completas en tiempo logarítmico.

<a id="capitulo-166"></a>

## 166 · Máximos y mínimos a lo largo de la característica

[Nota original](campo/iterado.md) · [Índice](#índice-de-la-demostración)

### 1. Leyes simultáneas en el paisaje dirigido

Sea $X_j$ de [tiempo logarítmico](#capitulo-165). Casi seguramente, con $a_j,d_j$ de (ColasAmplitud),
$$
   \boxed{\displaystyle
   \begin{aligned}
      \limsup_{t\to\infty}\frac{X_j(t)}{(\log\log t)^{2/3}}
                                    &= a_j^{-2/3},\\
      \liminf_{t\to\infty}\frac{X_j(t)}{(\log\log t)^{1/3}}
                                    &=-d_j^{-1/3}.
   \end{aligned}}
 \tag{IteradoPaisaje}
$$
Las dos leyes valen a la vez para $j=*$ y para todos los $b\ge0$, en un mismo paisaje y un mismo browniano. También valen para $t\downarrow0$ con $\log\log(1/t)$ en el denominador.

Los [teoremas 1.3–1.4 de Das, Ghosal y Lin](https://arxiv.org/pdf/2207.04162#page=2) dan los máximos en tiempo grande para la semilla, el plano y el browniano estacionario. El artículo formula en (1.6) la correspondiente predicción para los mínimos en esos casos. Usamos aquí la escala exacta, las colas de la familia completa, incluida la amplitud no estacionaria, y una prueba común para los dos signos.

### 2. Un solo índice

Fijemos el índice y uno de los dos signos. Sea $p=3/2$ para los máximos y $p=3$ para los mínimos, y sea $a$ respectivamente $a_j$ o $d_j$. Llamamos $Z(t)$ a $X_j(t)$ o $-X_j(t)$ en el caso correspondiente. Entonces
$$
       \mathbb P\{Z(t)>u(\log n)^{1/p}\}=n^{-a u^p+o(1)}
$$
para $n\to\infty$ y $u>0$ fijo, independientemente de $t$, por las colas y (BandaLog).

Para $a u^p>1$ cubrimos $[e^n,e^{n+1}]$ en las coordenadas divididas por $e^n$ con malla de paso $\le D^{-12}$ y $O(D^{12})$ nodos, $D=C_1(\log n)^{1/3}$. La excepción de (ModuloLog) se suma por elección de $C_1$. Se aplica la cola en los nodos con un $u'<u$ todavía con $a(u')^p>1$. La suma de esas probabilidades es finita incluso con el factor polilogarítmico del número de nodos. Por el módulo y Borel–Cantelli, eventualmente no hay cruce del nivel $u(\log n)^{1/p}$ en esos intervalos.

Si $a u^p<1$, en los tiempos $t=e^n$ la esperanza del número de excedencias hasta $n\le L$ tiene orden $L^{1-a u^p+o(1)}$. Por (Visitas) se tiene el mismo orden casi seguro y de hecho equivalencia con la esperanza. Esto prueba los límites para cada índice al tomar un conjunto numerable de umbrales. Para tiempos pequeños usamos $e^{-n}$ y los intervalos entre $e^{-(n+1)}$ y $e^{-n}$, pues (DosTiemposLog) sólo usa la diferencia absoluta y el argumento de (Visitas) vale con $s$ sustituido por $-s$. Las equivalencias de conteo a índice y umbral fijos valen también con longitud en tiempo logarítmico por la versión continua de (Visitas).

### 3. Simultaneidad

Para los máximos basta un conjunto numerable denso de amplitudes. En efecto el módulo en $b$ al dividir por $(\log n)^{2/3}$ tiene constante Lipschitz eventualmente acotada en cada $[0,A]$ por (RecorteLog), con $D$ como arriba, simultáneamente en todos los tiempos del intervalo. El límite superior propuesto es continuo.

Para los mínimos separamos $b=0$ y tomamos $b\in[\eta,A]$ con $\eta>0$. El módulo en $b$ al dividir por $(\log n)^{1/3}$ ahora cuesta $C(\log n)^{1/3}|\Delta b|$. En las cotas para $u>12^{1/3}$ se puede unir sobre una malla de amplitudes de paso $\le1/\log n$ y $O_A(\log n)$ elementos, ya que la cola izquierda está dominada por $G$ de [colas](#capitulo-163). Así se descartan simultáneamente los descensos de profundidad mayor que esa constante.

Para $u<12^{1/3}$ positivo tomemos $u'$ entre ambos. En $L\le n\le2L$ enteros, para toda amplitud en el compacto indicado, el número esperado de descensos a nivel $u'(\log n)^{1/3}$ es $\ge L^\alpha$ para algún $\alpha>0$ uniforme desde un $L$ determinista, por la uniformidad de [colas §4](#capitulo-163). Por la misma cota de varianza de [tiempo logarítmico §3](#capitulo-165), la probabilidad de que no haya ninguno es $\le C L^{-\alpha}\log L$. Tomamos amplitudes de una malla de paso $\le1/\log L$ y $O_A(\log L)$ elementos en $[\eta,A]$. La suma de los fallos es finita en $L$ diádico. Una vez más, el módulo en amplitud permite bajar a $u$ para todas ellas a la vez. Se agota en compactos y se aplica lo mismo en el extremo de tiempos pequeños. Esto establece la simultaneidad y no requiere una cota uniforme sobre $b$ positivos arbitrariamente próximos a cero para ese último paso.

### 4. Amplitud que depende del tamaño

En el mismo acoplamiento podemos evaluar, para $t$ grande,
$$
              b(t)=q(\log\log t)^{-\lambda}
                           \qquad(q>0,\ \lambda>0).
$$
Se hace una lectura de la evolución completa desde amplitud $b(t)$ para cada $t$, sin cambiar el dato en el transcurso de la evolución. Para cada $q,\lambda$ fijos el límite superior normalizado en (IteradoPaisaje) es $(3/4)^{2/3}$ por el módulo en amplitud del §3 y $b(t)\to0$. Para la profundidad máxima escribamos
$$
                   D=\limsup_{t\to\infty}
                         \frac{-X_{b(t)}(t)}{(\log\log t)^{1/3}}.
$$
Entonces casi seguramente
$$
             D=\begin{cases}
                   12^{1/3},&0<\lambda<1/4,\\
                    6^{1/3},&\lambda>1/4,
                \end{cases}
 \qquad
             6^{1/3}<D<12^{1/3}\quad(\lambda=1/4).
 \tag{IteradoVariable}
$$
En efecto a nivel $s=u(\log\log t)^{1/3}$ se tiene
$$
         b(t)s^{3/4}=q u^{3/4}(\log\log t)^{1/4-\lambda}.
$$
Para los dos regímenes abiertos usamos (UmbralRuido) de [ruido](#capitulo-164). Las colas de §2 entonces tienen el exponente $a u^3$ correspondiente, uniformemente para $t\in[e^n,e^{n+1}]$ pues se cumple la afirmación a lo largo de cualquier sucesión de esos tiempos. En la malla usamos la amplitud que corresponda a cada nodo y (Visitas) permite amplitudes deterministas variables. La variación de $b(t)$ en ese intervalo es $O_{q,\lambda}(1/n)$, absorbible por el módulo en amplitud.

Si $\lambda=1/4$, llamemos $d_-(k),d_+(k)$ a los dos extremos de (VentanaRuido) en $k>0$. Son continuos, pues ambos dominios de infimización son compactos. Tomando $u$ algo menor que $12^{1/3}$ aún se tiene $u^3 d_-(q u^{3/4})>1$. Por el argumento de la malla para los descensos se deduce $D\le u$ usando un umbral ligeramente menor que $u$ donde aún vale esa desigualdad. Del mismo modo con $v$ algo mayor que $6^{1/3}$ se tiene $v^3 d_+(q v^{3/4})<1$ y (Visitas) da $D\ge v$. En particular la afirmación de ventana crítica no presupone la existencia del límite de la tasa intermedia.

El valor de $D$ en la ventana crítica es determinista, aun sin determinarlo numéricamente. Para verlo fijemos $t_0>0$ entero, usemos el paisaje sólo desde $t_0$, manteniendo el punto de llegada en $t$, y quitemos al browniano los incrementos hasta radio $t_0$ como en [tiempo logarítmico §2](#capitulo-165). En la banda de tamaños $t\in[e^n,e^{n+1}]$ el tiempo cambiado en las unidades de la banda es $\eta=t_0e^{-n}$. Por escala aplicamos (RecorteLog) y el módulo de §1 de esa nota en radio $3n$ con $C_n\le n^2$, con fallos sumables. El cambio en el precio normalizado por el tiempo inicial es uniformemente $O(n^2(\eta^{1/3}\log^{2/3}(1/\eta)+\eta))$. El costo de quitar los incrementos iniciales del browniano es $O(e^{-n/3}\sup_{|x|\le t_0}|B(x)|)$ casi seguramente. Así se preserva el límite superior. Para cada $t_0$, la nueva variable depende sólo de los incrementos de ambos objetos más allá de $t_0$. El límite superior es medible por continuidad en todo intervalo de tiempos grandes y los supremos en compactos. La cola de los incrementos en las franjas unitarias temporales y los anillos espaciales unitarios es trivial por independencia. Se usa que el paisaje en un intervalo finito se recompone por los cortes enteros, primero en un denso y luego por continuidad. Esto prueba la afirmación.

<a id="capitulo-167"></a>

## 167 · Energía de la barrera y profundidad crítica

[Nota original](campo/energia.md) · [Índice](#índice-de-la-demostración)

### 1. Una transformada de Laplace

Con $U,F_b,G$ de [colas](#capitulo-163), para $s\ge2$ definimos la energía aleatoria
$$
  E_s=\inf_f\ \frac14\int_{-s^2}^{s^2}|f'(x)|^2\,dx,\qquad
      f(0)=0,\quad U+f\le -s\quad\text{en }[-s^2,s^2].
$$
Se usan funciones absolutamente continuas y el ínfimo vacío es infinito. Para $\lambda>0$ sean
$$
 \begin{aligned}
  b_s(\lambda)&=\lambda^{-1/2}s^{-3/4},\\
  J_s(\lambda)&=-s^{-3}\log F_{b_s(\lambda)}(s),\\
  L_s(\lambda)&=-s^{-3}\log\mathbb E\exp(-\lambda s^{3/2}E_s).
 \end{aligned}
$$
Entonces, uniformemente sobre compactos de $\lambda>0$,
$$
        0\le J_s(\lambda)-L_s(\lambda)
                                \le C s^{-3/2}\sqrt{\log s}.
 \tag{CostoEnergia}
$$
Cada $L_s$ es cóncava no decreciente con $L_s(0+)=-s^{-3}\log G(s)$.

En efecto los mínimos de energía en mallas anidadas que incluyen las puntas y el cero aumentan a $E_s$ cuando la unión es densa. Los mínimos discretos son medibles pues se pueden tomar valores racionales estrictamente bajo la barrera en todos los nodos distintos de cero, comprobando en cero la condición por separado. Si los costos se mantienen acotados, los interpolantes lineales admiten límite uniforme por una subsucesión, con convergencia débil de derivadas como en [ruido §4](#capitulo-164). La continuidad da la admisibilidad y la semicontinuidad inferior da la igualdad y la existencia de minimizador. Si $U(0)<-s$, una función $-M|x|$ con $M$ suficientemente grande es admisible. Así $\mathbb P(E_s<\infty)=G(s)$ por continuidad de la ley GUE, lo que da el valor lateral. La concavidad se sigue de Hölder y la monotonía es inmediata.

Sea $b=b_s(\lambda)$ y $p$ la probabilidad de la condición a nivel $-s$ en toda la recta dado $U$, para la amplitud $b$. Por [colas §3](#capitulo-163), en cada malla la media de $\sqrt 2 b B$ bajo esa condición, si $p>0$, es una función admisible a costo $\le b^2\log(1/p)$ en la malla. Al pasar al límite $p\le \exp(-E_s/b^2)$, también si $p=0$. Esto prueba la desigualdad del primer lado.

### 2. La desigualdad inversa

Para $0\le b\le A$, la función $H_b(x)=-\log F_b(x)$ es convexa en $x>0$ y
$$
                 0\le H_b(x)\le C_A(1+x^3).
$$
La convexidad sigue de [ruido §2](#capitulo-164) incorporando los incrementos gaussianos del browniano a las restricciones afines y agotando la recta. La cota uniforme para $x$ grande se obtiene en [ruido §5](#capitulo-164) usando $\theta=0$, pues el dato plano en la ventana basta, junto con una cota de amplitud para $B$ y correlación positiva con el exterior. Luego se usa monotonía. Así para $h=s^{-2}$, por comparación con la secante entre $s$ y $2s$,
$$
                 0\le H_b(s)-H_b(s-h)\le C_A.
$$
Dado $U$ con energía finita, trasladamos el browniano de varianza $2b^2$ por la función minimizante en $[-s^2,s^2]$. Bajo esa traslación la probabilidad interior a nivel $-s+h$ es al menos la de que el supremo del browniano sin trasladar sea a lo sumo $h$, que es $\ge c_A s^{-6}$ por reflexión en las dos ramas. Por Cameron–Martin y Hölder, como en [colas §3](#capitulo-163), la probabilidad condicional interior sin trasladar es al menos
$$
           \exp\left(-C_A(1+1/\epsilon)\log s
                              -(1+\epsilon)E_s/b^2\right)
$$
para todo $\epsilon>0$. La desigualdad es puntual en $U$ y sólo se integra la cota medible. Usando Jensen y el recorte exterior del mismo §3, ahora a distancia $s^2$, obtenemos
$$
     F_b(s-h)\ge \exp\big(-C_A(1+1/\epsilon)\log s
                       -(1+\epsilon)s^3 L_s(\lambda)\big)-C_A e^{-d_A s^6}.
$$
Tomamos $\epsilon=s^{-3/2}\sqrt{\log s}$. Como $0\le L_s\le J_s\le C_A$, el término sustraído no afecta el orden del error. La cota de la secante termina (CostoEnergia). De hecho la prueba vale con la misma constante para $0<b_s(\lambda)\le A$.

### 3. La función inferior de tasa

Definamos
$$
    L(\lambda)=\liminf_{s\to\infty}L_s(\lambda)
            =\liminf_{s\to\infty}J_s(\lambda),\qquad L(0)=1/12.
$$
La función $L$ es cóncava no decreciente, por la desigualdad para el límite inferior de una suma y las propiedades de $L_s$ extendidas a cero. Por (VentanaRuido) de [ruido](#capitulo-164) para todo $0<\lambda<\infty$ vale
$$
       1/12<L(\lambda)<1/6,\qquad L(\lambda)\le1/12+c_*\lambda .
$$
En el extremo infinito se tiene
$$
        \frac{1}{576 c_*\lambda}
           \le \frac16-L(\lambda)\le\frac1{8\lambda}
                     \qquad(\lambda\ge1).
 \tag{LimitesEnergia}
$$
En efecto en la cota superior para la tasa tomamos $\theta=1/(24c_*\lambda)$. En la inferior usamos $(1-z)^3/6\ge1/6-z/2$ y el sumando cuadrático $\ge\lambda z^2/2$. Se sigue que $L$ es continua desde cero y estrictamente creciente, ya que si tuviera un intervalo constante sería constante hasta infinito. En particular $L'(0+)$ existe y está en $(0,c_*]$. No usamos que el límite inferior sea límite.

Para $u,q>0$ pongamos
$$
 R_q(u)=\liminf_{r\to\infty} -\frac1r
                 \log F_{q r^{-1/4}}(u r^{1/3})
               = u^3 L\left(\frac1{q^2 u^{3/2}}\right).
$$
Aquí $s=u r^{1/3}$ recorre todos los tamaños suficientemente grandes. La función es continua, estrictamente decreciente en $q$ y estrictamente creciente en $u$. Para esto último, si $v>u$, por concavidad y $L(0)>0$ se tiene $R_q(v)>(v/u)^{3/2}R_q(u)$. Luego
$$
                  R_q(D(q))=1
 \tag{RaizCritica}
$$
define un único $D(q)$, continuo y estrictamente creciente desde $6^{1/3}$ hasta $12^{1/3}$. Además por (LimitesEnergia) y el desarrollo a derecha en cero,
$$
 \begin{aligned}
           D(q)-6^{1/3}&\asymp q^2 &&(q\downarrow0),\\
    12^{1/3}-D(q)&\sim\frac{4 L'(0+)}{12^{1/6}}\,q^{-2}
                                                  &&(q\to\infty).
 \end{aligned}
$$
En efecto $1=D^3/12+L'(0+)D^{3/2}q^{-2}+o(q^{-2})$ en el segundo extremo.

### 4. Identificación simultánea de los mínimos

En el acoplamiento de [iterado](#capitulo-166), casi seguramente para **todo** $q>0$ a la vez,
$$
       \limsup_{t\to\infty}
       \frac{-X_{q(\log\log t)^{-1/4}}(t)}{(\log\log t)^{1/3}}
                         =D(q).
 \tag{Profundidad}
$$
Con esto se identifica el valor determinista de (IteradoVariable) en el caso crítico mediante (RaizCritica).

Para demostrarlo fijemos $0<a<b$ y usemos $q\in[a,b]$. Dado $u>D(b)$, elijamos $D(b)<u'<u$. En la banda $[e^n,e^{n+1}]$, congelamos $r=\log n$. Por (CostoEnergia) y la monotonía de $L_s$, para $s=u'r^{1/3}$ se tiene uniformemente
$$
    -r^{-1}\log F_{q r^{-1/4}}(s)
       \ge -r^{-1}\log F_{b r^{-1/4}}(s)-o(1)
       \ge 1+\epsilon
$$
para $n$ suficientemente grande, con algún $\epsilon>0$ pues $R_b(u')>1$. Usamos las mallas de tiempo de [iterado §2](#capitulo-166) y una malla de $O_{a,b}(1+r)$ puntos en $[a,b]$ con paso $\le r^{-1}$. El costo en los nodos es sumable. Casi seguramente para todo $n$ grande, por (ModuloLog) y (RecorteLog) con radio $C_{a,b}r^{1/3}$, el error en $X$ entre tiempos de la malla y tiempos intermedios, y al restituir el parámetro, es a lo sumo
$$
        C_{a,b}\left(r^{-1/3}+r^{2/3} r^{-5/4}\right).
$$
Aquí usamos $0\le\log\log t-r\le1/n$ y la constante Lipschitz en amplitud de [tiempo logarítmico](#capitulo-165). Se obtiene la cota simultánea por arriba con $u$.

Para $0<u<D(a)$ tomemos $u<u'<D(a)$. Como $R_a(u')<1$ existen $\epsilon>0$ y $r_k\ge k$ crecientes tales que
$$
     F_{q r_k^{-1/4}}(u'r_k^{1/3})
                         \ge e^{-(1-\epsilon)r_k}
                     \qquad(q\in[a,b]).
$$
En efecto se escoge la lista con $2\epsilon$ en vez de $\epsilon$ para $q=a$ y se usa la misma comparación uniforme de costos para todos los $q$ mayores. Para cada valor de la malla de parámetros ahora de paso $r_k^{-1}$ o menor, con $O_{a,b}(1+r_k)$ puntos, usamos el índice congelado en todos los tiempos $e^n$ con $n$ entero entre $e^{r_k}$ y $2e^{r_k}$. El número esperado de descensos al umbral indicado es $\ge c e^{\epsilon r_k}$. Por el cálculo de varianza de (Visitas), la probabilidad de que no haya ninguno es $\le C r_k e^{-\epsilon r_k}$ para cada valor de la malla. La unión es sumable en $k$. Al usar la amplitud exacta a cada tiempo y quitar la malla, el cambio de amplitud es $O_{a,b}(r_k^{-5/4})$, pues $\log n=r_k+O(1)$. Por (RecorteLog), que vale eventualmente sobre todas las bandas enteras con el radio del párrafo anterior, el cambio en la lectura es $o(r_k^{1/3})$. Por tanto se alcanza la profundidad $u$ para todos los $q$ y cada bloque suficientemente tardío, pudiendo variar el tiempo del descenso con $q$.

Con extremos y umbrales racionales obtenemos simultáneamente para cada $q\in[a,b]$ una profundidad en $[D(a),D(b)]$. Se concluye por continuidad. La misma prueba vale al tender $t$ a cero con $\log\log(1/t)$, usando las bandas de tiempos pequeños.

<a id="capitulo-168"></a>

## 168 · Las leyes del logaritmo iterado en OSBD

[Nota original](campo/rayo.md) · [Índice](#índice-de-la-demostración)

### 1. Datos y normalizaciones

Fijemos una pendiente interior $\rho$ bajo (CU), $c=v'(\rho)$ y las constantes $\sigma,\tau$ de [campo](#capitulo-156). A tiempo cero y desde el sitio fijo cero tomamos el **equilibrio ordinario** en la recta, con su altura anclada en cero. Sea
$$
         X(i)=h_i^\rho(0)-h_0^\rho(0)+\rho i,\qquad
                   j_t=\lfloor ct\rfloor.
$$
En los mismos relojes futuros ordinarios independientes, para $b\ge0$ y la semilla $*$ definimos
$$
 \begin{aligned}
       Y_b(t)&=\frac{\sup_{i\in\mathbb Z}
               \{b X(i)-\rho i+H_{0,t}(i,j_t)\}
                              +\rho j_t-t v(\rho)}{\sigma t^{1/3}},\\
       Y_*(t)&=\frac{H^+_{0,t}(0,j_t)+\rho j_t-t v(\rho)}{\sigma t^{1/3}}.
 \end{aligned}
 \tag{Rayo}
$$
Dentro del supremo una conexión ausente vale $-\infty$. El cono de dependencias de la observación es casi seguramente finito. A $b=1$ es la evolución de equilibrio con altura inicial restada en cero. A $b=0$ es el plano de pendiente $\rho$. Para las demás amplitudes se define la evolución a partir del perfil indicado, sin hipótesis de invariancia. Admitimos redondear a enteros las alturas iniciales con error acotado por una constante determinista uniformemente en las filas y las amplitudes de un compacto. En ese caso las afirmaciones sobre lecturas individuales requieren sólo ese control, y para las integrales de visitas se usan reglas de redondeo conjuntamente medibles.

En el acoplamiento de [equilibrio fuerte](#capitulo-162), para $S_t$ de [escalas](#capitulo-161) y $A$ fijo, salvo probabilidad $\le C_A S_U^{-d}$,
$$
          \sup_{j\in\{*\}\cup[0,A]}
                     |Y_j(t)-X_j(t)|\le S_t^{-1}
                      \qquad(t\ge U)
 \tag{RayoFuerte}
$$
donde las $X_j(t)$ son las del [tiempo logarítmico](#capitulo-165) con $B(x)=V_0(x,0)/\sqrt2$, independiente del paisaje de tiempos positivos por construcción desde el pasado. La construcción es para cada pendiente, con constantes locales uniformes. Los índices de amplitud se pueden usar a la vez.

### 2. Recorte discreto en tiempos reales

Sea $T$ diádico, $N_T=\tau T^{2/3}$ y $D=S_T^{1/5000}$. Afirmamos que salvo costo $\le C_A (1+T)e^{-d_A D^3}$, para todo $T\le t\le2T$ y toda amplitud $b\le A$ todos los orígenes de máximos de (Rayo) satisfacen
$$
                           |i|\le C_A D N_T .
$$
Para $m=\lfloor t\rfloor$ el destino $j_t$ está a distancia acotada de $cm$ y de $c(m+1)$. A tiempo final $m+1$ hacia cada uno de esos posibles destinos usamos (TechoRecta) de [techos](manuscrito_aire.md#capitulo-118) con parámetro $D$. A tiempo final $m$ pedimos el piso desde cero por (PisoCaja), incluido acceso. Al ampliar o reducir el tiempo desde cero a filas fijas, el precio crudo es no decreciente. Por tanto, pagando $O(1)$ por el cambio del centrado temporal y cambiando constantes, para todo $t$ en la banda y con el costo declarado,
$$
 \begin{aligned}
    H_{0,t}(i,j_t)+\rho(j_t-i)-tv(\rho)&\le
                    T^{1/3}(C D^2-kD |i|/N_T),\\
    H_{0,t}(0,j_t)+\rho j_t-tv(\rho)&\ge -C D^2T^{1/3}.
 \end{aligned}
$$
Esto incluye la semilla que da acceso simultáneo desde cero. Los techos a filas inaccesibles se interpretan con $-\infty$.

Por (Ventanas) de [coeficiente §2](manuscrito_equilibrio.md#capitulo-23) podemos pedir
$$
       A |X(i)|\le T^{1/3}(D^2+(k/2)D |i|/N_T)
                              \qquad(i\in\mathbb Z)
$$
con costo $\le C_A e^{-d_A D^3}$. Se usan radios $\lceil 2^l D N_T\rceil$ con umbrales proporcionales a $2^l D^2 T^{1/3}$, $l\ge0$. En cada uno el exponente de Bernstein es al menos $d_A 2^l D^3$ pues $D\le T^{1/3}$. Comparando con el piso, incluso con error acotado de redondeo, se deduce el recorte.

### 3. Comparar todos los valores

Para la referencia en la misma banda imponemos (RecorteLog) con radio $D$ y unidades de tiempo de $T$. Con el recorte anterior podemos usar en ambos problemas un intervalo común $|x|\le C'_A D$ en posiciones normalizadas por $\tau t^{2/3}$ para OSBD y $t^{2/3}$ para la referencia, eligiendo $C'_A$ con margen para cubrir filas completas. A cada $t$ la versión cruda lee $i=\lfloor \tau t^{2/3}x\rfloor$. El precio normalizado en (Rayo) a ese origen es exactamente la suma de $b$ veces la lectura inicial de (EquilibrioFuerte) y la lectura del núcleo de (PaisajeFuerte) desde $(x,0)$ a $(0,1)$, usando acceso. La referencia usa las mismas coordenadas. Como $C'_A D<S_t^{1/2000}$, en los éxitos de ambos acoplamientos el error en toda la suma, también tomando el supremo en $x$, es
$$
                    \le A S_t^{-3}+S_t^{-4}+O_A(t^{-1/3})
                    \le S_t^{-1}.
$$
Para la semilla basta el término del núcleo en $x=0$.

Se toma la unión sobre $T\ge U/2$ diádicos. Puesto que $S_T^{3/5000}/\log T\to\infty$, los costos de los recortes son sumables incluso multiplicados por potencias fijas de $T$. En las otras excepciones se aplican directamente (EquilibrioFuerte) y (PaisajeFuerte) desde $U/2$. Resulta (RayoFuerte).

### 4. Límites y visitas

En particular **casi seguramente** y simultáneamente para $j=*$ y $j=b\ge0$,
$$
 \begin{aligned}
    \limsup_{t\to\infty} \frac{Y_j(t)}{(\log\log t)^{2/3}}
                &=
            \begin{cases}
             (3/4)^{2/3},&j=*,\\
             (3\sqrt{1+3b^4}/4)^{2/3},&j=b,
            \end{cases}\\
    \liminf_{t\to\infty} \frac{Y_j(t)}{(\log\log t)^{1/3}}
                &=\begin{cases}
                    -12^{1/3},&j=*\text{ o }j=b>0,\\
                    -6^{1/3},&j=b=0 .
                   \end{cases}
 \end{aligned}
 \tag{IteradoOSBD}
$$
En especial a equilibrio el límite superior es $(3/2)^{2/3}$ y en la semilla usar $tg(c)$ en vez de $tv(\rho)-\rho j_t$ no cambia la conclusión. La elección de amplitud variable de (IteradoVariable) se transfiere íntegramente, incluida (Profundidad) de [energía](#capitulo-167) simultáneamente en el prefactor crítico. Basta el evento de aproximación eventual y las conclusiones de [iterado](#capitulo-166). En particular la continuidad del límite superior en la amplitud y la discontinuidad del inferior en cero se refieren a esos observables en el mismo modelo.

Para (Visitas) en tiempo logarítmico y para cada elección determinista medible fijada de antemano de índices en $\{*\}\cup[0,A]$, umbrales y signos de [tiempo logarítmico §3](#capitulo-165), las cuentas con $Y$ y con $X$ difieren casi seguramente en una cantidad acotada en todo el rango de conteo. En efecto a cada $s$ determinista suficientemente grande la probabilidad de desacuerdo de los dos indicadores es $\le C S_{e^s}^{-d'}$ con $d'>0$ por (RayoFuerte) y (BandaLog). Su integral y su suma son finitas, de modo que la medida total de desacuerdos es integrable por Tonelli. Así en (Visitas) para OSBD se puede usar la esperanza de la cuenta en el paisaje o la propia esperanza. Esto cubre por ejemplo las frecuencias de las excedencias de §2 de [iterado](#capitulo-166) por debajo de cada valor crítico. El evento de probabilidad uno para el control de las cuentas puede depender de la elección de los umbrales, signos e índices.

El mismo resultado vale con una entrada browniana genuina $X(i)=\sqrt\chi\, B_1(i)$ independiente del futuro. En este caso se toma $B(x)=B_1(\tau x)/\sqrt\tau$ independiente del acoplamiento del campo futuro. La igualdad de constantes $\sqrt{\chi\tau}/\sigma=\sqrt2$ da el perfil correcto en los nodos. En todo el recorte de la banda diádica el costo entre posiciones reales y nodos antes de normalizar es $\le C_A\sqrt{\log T}$ salvo fallo $T^{-3}$ por reflexión sobre los intervalos unitarios hasta radio $C_A D N_T$. Esa cota reemplaza (EquilibrioFuerte) en la demostración y se usa reflexión también para el control de entrada de §2.
