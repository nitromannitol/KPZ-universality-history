# OSBD a densidad fija · II. El paisaje dirigido

De la evolución del equilibrio browniano a las leyes conjuntas de las alturas de semilla, las discrepancias y los caminos óptimos.

## Resultados del segundo tomo

**Teorema del campo.** Supongamos (CU) y escribamos $c=v'(\rho)$, con $\rho=\rho_T$ en un compacto interior de $I$. Se usan los coeficientes del tomo I en las unidades
$$
  \sigma^3=\frac12 v''(\rho)\chi(\rho)^2,\qquad
  \tau=\frac{2\sigma^2}{\chi(\rho)} .
$$
Para $x,y\in\mathbb R$ y $s<t$, ponemos $i=\lfloor cTs+\tau T^{2/3}x\rfloor$ y $j=\lfloor cTt+\tau T^{2/3}y\rfloor$. Entonces
$$
  \boxed{\displaystyle
  \frac{H_{Ts,Tt}(i,j)+\rho(j-i)-T(t-s)v(\rho)}{\sigma T^{1/3}}
         \ \Longrightarrow\ \mathcal L(x,s;y,t).}
$$
El límite es el paisaje dirigido en la convención de [Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309). La convergencia es conjunta en compactos de las cuatro variables con la interpolación del capítulo 31. En particular con $c=(k-1)/T$ en el intervalo de direcciones considerado,
$$
     \frac{H^+(T,k-1)-Tg(c)}{\sigma T^{1/3}}
                      \Longrightarrow {\rm TW}_{\rm GUE}.
$$

**Equilibrios.** Cuando las pendientes de varios equilibrios en los mismos relojes se separan en la escala $T^{-1/3}$ aparece el horizonte estacionario. La igualdad exacta de los incrementos en un intervalo requiere estudiar también el átomo en cero. Desde un sitio fijo o desde un instante fijo, las esperas espacial y temporal al primer desacuerdo de dos pendientes a distancia $\delta$ satisfacen por separado
$$
      \frac{\delta^2 J_\delta}{2\chi(\rho)}\ \Longrightarrow\ UZ^2,
       \qquad \frac{c\delta^2\mathcal T_\delta}{2\chi(\rho)}
                 \ \Longrightarrow\ UZ^2 ,
$$
donde $U$ es uniforme en $[0,1]$ y $Z$ normal estándar independiente.

**Geometría.** Se estudian los saltos del equilibrio, las versiones laterales de Busemann, la confluencia en presencia de empates y la exclusión de geodésicas biinfinitas en direcciones interiores. El capítulo final distingue las tres leyes del plano en la semirrecta según la distancia a la característica de pendiente cero.

## Hipótesis, modelo y normalización

**Relojes y trayectorias.** Las filas de la recta entera llevan procesos de Poisson independientes de tasa uno. En una marca de la fila $i$ la altura cambia según
$$
       h_i\gets 1+\max\{h_{i-1},h_i\},\qquad
       \eta_i=h_{i-1}-h_i,\qquad f_i=1+\eta_i^+ .
$$
Desde el destino se lee la lista de marcas hacia atrás. En cada marca de la fila activa se cobra una unidad y se puede seguir en ella o retroceder una fila. El premio máximo entre $(i,s)$ y $(j,t)$ se escribe $H_{s,t}(i,j)$. En la composición por máximos y sumas se mantiene el valor $-\infty$ si falta acceso. Para los momentos ordinarios de la semilla $H(t,n)=H_{0,t}(0,n)$ se usa $H^+=\max(0,H)$.

**Forma y presiones.** Para la entrada afín $h_i(0)=-ri$ definimos
$$
 \begin{aligned}
 W_t(r)&=\max_i\big\{H_{0,t}(i,0)-ri\big\},&
 v(r)&=\lim_{t\to\infty}t^{-1}\mathbb E W_t(r),\\
 P(b,r)&=\lim_{t\to\infty}t^{-1}\log\mathbb E e^{bW_t(r)},&
 g(c)&=\min_r\{v(r)-cr\}.
 \end{aligned}
$$
La presión puntual $L_c(b)$ es el límite de $t^{-1}\log\mathbb E e^{bH(t,n)}$ cuando $t\to\infty$ y $n/t\to c$. Se toma $b>0$. La pendiente de los gradientes es $\rho$ y su característica avanza con velocidad $c=v'(\rho)$.

**Hipótesis de curvatura.** En un intervalo abierto $I$ se supone $v$ diferenciable, $0<v'<1$ y para cada intervalo compacto $K\Subset I$
$$
  0<\kappa_K\le\frac{v'(r')-v'(r)}{r'-r}\le\Gamma_K<\infty
      \quad (r,r'\in K,\ r\ne r').
  \tag{CU}
$$
Esta hipótesis es común a los resultados sobre OSBD. Las cotas se entienden localmente uniformes en la pendiente salvo indicación expresa. El equilibrio de gradientes $\mu_\rho$ de [A, §3](../../notas/A/OSBD_integrabilidad_bulk.md) se muestrea a tiempo y sitio fijos. Las leyes vistas desde una marca, un salto o una discrepancia se indican por separado.

**Fuentes.** Se conservan las siglas de [A] a [I] del [mapa](../../MAPA.md) y los rótulos del [Objetivo 1](../prueba_objetivo.md). Las secciones sin referencia externa se numeran dentro de cada capítulo. Las letras auxiliares se definen localmente. El índice de rótulos al final permite distinguir nombres repetidos.

## Recorrido de la prueba

**1. Identificar el campo a partir de la transición estacionaria.** En los capítulos 27 a 31 se consideran tanto un límite subsecuencial de OSBD como el paisaje de referencia. Un perfil browniano bilateral de varianza 2 con deriva $2u$ conserva sus incrementos y su altura media adicional en tiempo uno es $u^2$. La independencia de los relojes entre regiones separadas permite comparar las corrientes en varios cambios de deriva. Se determinan todos los momentos necesarios y se obtiene un control en variación total al dejar dos huecos gaussianos.

Para recuperar la transición desde datos deterministas se observan alternativamente tramos de entrada y de salida. La lectura puede fallar cuando dos barreras casi se tocan con el perfil en posiciones próximas. Tras promediar sobre traslaciones se obtiene un error $O(\delta^{6/5})$ en una losa de tiempo $\delta$. Esto hace posible la interpolación entre las dos leyes en una partición del tiempo. El paso final usa la [caracterización de Dauvergne y Zhang](https://arxiv.org/pdf/2412.13032v3). El capítulo 32 aplica el resultado a los perfiles iniciales y los caminos óptimos.

**2. Del horizonte a los desacuerdos discretos.** Los capítulos 33 y 34 recuperan la probabilidad de coincidencia exacta en el límite y transportan los desacuerdos a lo largo de la característica. En los capítulos 35 a 40 se prueban las estimaciones para bloques incluso mucho más cortos que $\delta^{-2}$, se distingue la ley de Palm y se obtiene equilibrio local exacto. El último paso localiza intersecciones de caminos casi óptimos en una sucesión de escalas.

**3. Control simultáneo de las pendientes.** En los capítulos 41 a 45 se acota la probabilidad de ver dos cambios de gradiente en un intervalo pequeño de pendientes. Se obtiene el límite del proceso indexado por la pendiente y se clasifican las familias de geodésicas que llegan desde el pasado. Los capítulos 46 a 48 tratan la factorización de los premios, los sitios visitados en un corte intermedio y la separación de distintas direcciones.

**4. Cambiar las condiciones iniciales.** Los capítulos 49 a 52 cuantifican la ventaja de dar altura inicial cero a todas las filas de la semirrecta. Se trabaja con la inversión de la última marca y los récords del equilibrio reflejado.

Los [dictámenes de la identificación](paisaje/revision.md) y los [de las estimaciones a escala finita](revision.md) detallan las objeciones y sus resoluciones.

## Índice de la demostración

### I. Un criterio de identificación

- [27 · Corrientes en un cambio de pendiente y observaciones separadas](#capitulo-27)
- [28 · Lectura adaptativa de dos barreras en una losa](#capitulo-28)
- [29 · Un criterio de identificación por la transición estacionaria](#capitulo-29)
- [30 · Comprobación de las hipótesis en el paisaje dirigido](#capitulo-30)
- [31 · Identificación del campo de OSBD en densidad fija bajo (CU)](#capitulo-31)
- [32 · De la identificación a las leyes de altura y de caminos](#capitulo-32)

### II. Equilibrios acoplados y discrepancias

- [33 · Varios equilibrios y la ley de la primera discrepancia](#capitulo-33)
- [34 · Transporte de discrepancias y espera de la corriente](#capitulo-34)
- [35 · Probabilidad de ver una discrepancia en un bloque corto](#capitulo-35)
- [36 · Retornos a un sitio espacial ocupado y momentos de Palm](#capitulo-36)
- [37 · Número de bloques con discrepancia y todas sus normas de momento](#capitulo-37)
- [38 · Aproximación de bloques enteros y mezcla con el exterior en variación total](#capitulo-38)
- [39 · Equilibrio local exacto de la semilla en un recinto de espacio y tiempo](#capitulo-39)
- [40 · Intersecciones de caminos casi óptimos cerca de una punta](#capitulo-40)

### III. Saltos y caminos infinitos

- [41 · Separación de los cambios de pendiente visibles en una ventana](#capitulo-41)
- [42 · El horizonte como proceso de la pendiente](#capitulo-42)
- [43 · Límites de Busemann y árboles simultáneos en OSBD](#capitulo-43)
- [44 · Coalescencia en presencia de empates y pendientes simultáneas](#capitulo-44)
- [45 · Exclusión de tres ramas en un salto y clasificación lateral](#capitulo-45)

### IV. Composición y direcciones

- [46 · Rango de factorización en el álgebra de máximo y suma](#capitulo-46)
- [47 · Cuántos sitios de un corte usan los óptimos entre dos ventanas](#capitulo-47)
- [48 · Campo estacionario bilateral y separación de características](#capitulo-48)

### V. Récords y condiciones iniciales

- [49 · Récords en el semieje de un equilibrio con deriva](#capitulo-49)
- [50 · Cuenta espacial de los bloques próximos a un récord](#capitulo-50)
- [51 · Del plano a la semilla en la semirrecta](#capitulo-51)
- [52 · Tres regímenes de la semirrecta y campos reiniciados](#capitulo-52)

---

<a id="capitulo-27"></a>

## 27 · Corrientes en un cambio de pendiente y observaciones separadas

[Nota original](paisaje/interfaces.md) · [Índice](#índice-de-la-demostración)

El resultado es abstracto y condicional a tres propiedades de un núcleo de tiempo unitario. Las pruebas usan series formales. En particular no necesitan pasar una identidad de momentos exponenciales a un dominio complejo.

### 1. Hipótesis en unidades naturales de una losa

Sea $\beta$ browniano bilateral de varianza 2 por unidad, anclado en cero. Un núcleo aleatorio continuo $P(x;y)$, independiente de $\beta$, estacionario por traslaciones espaciales conjuntas, actúa por
$$
  (Ph)(y)=\sup_x(h(x)+P(x;y)),\qquad X_h(y)=(Ph)(y)-h(y).
$$
Pedimos medibilidad y finitud para las entradas usadas, e independencia del núcleo respecto de la entrada. Escribimos $X=X_\beta$ y $h'=P\beta$. Se admite una familia de leyes con constantes uniformes.

* **(Est)** Los incrementos de $h'$ tienen la ley conjunta de los de $\beta$. Para $h=\beta+2u\,\mathrm{id}$, $|u|\le1$, se tiene $\mathbb E X_h(0)=u^2$.
* **(Recorte)** Para $h=\beta+d$ con $d$ determinista de constante de Lipschitz $\le 2$, $X_h(y)$ tiene normas de todos los órdenes uniformes. Al restringir a $|x-y|\le D$, $D\ge1$, y truncar el resultado de la corriente entre $-D$ y $D$, la probabilidad de modificarla es $\le C_jD^{-j}$ para cada $j>0$. El recorte usa sólo los incrementos locales de la entrada y el núcleo entero.
* **(Tubos)** Para cada conjunto finito determinista $\mathcal Y$ de puntos y $D\ge1$ se pueden realizar conjuntamente con $P$, independientemente del browniano, variables auxiliares $\xi_y$, $y\in\mathcal Y$. Las subfamilias sobre conjuntos a distancias mutuas mayores que $2D$ son conjuntamente independientes. Hay variables $\widehat X(y)$ acotadas en módulo por $D$ que se calculan con $\xi_y$ y los incrementos de $\beta$ en $[y-D,y+D]$. Para cada $j>0$,
$$
                 \mathbb P\{\widehat X(y)\ne X(y)\}\le C_jD^{-j}
                 \qquad (y\in\mathcal Y).
$$
   Aquí basta la entrada con deriva cero. No se pide que $\xi_y$ sea independiente de $P$. El acoplamiento se toma para la lista completa y el error es por punto, uniforme en la lista.

A diferencia del recorte espacial de la entrada, la tercera propiedad impone una independencia que concierne a la aleatoriedad del núcleo.

### 2. Series del cambio de pendiente

Sea $\Delta_{a,b}h=h(b)-h(a)$. Los corchetes $[\cdot]_{\le m}$ conservan los coeficientes de grado total a lo sumo $m$. Para $L\ge1$ introducimos
$$
 T_L(p,q)=\exp\{p\Delta_{-L,0}\beta+q\Delta_{0,L}\beta-L(p^2+q^2)\},
 \qquad
 H_L(p,q;z)=\mathbb E[T_L(p,q)e^{zX(0)}].
$$
En esta fórmula y las siguientes, promediar una exponencial formal significa promediar cada coeficiente. Entonces existe
$$
 H(p,q;z)=\lim_{L\to\infty}H_L(p,q;z),\qquad
 H(p,q;p-q)=\exp\{(p^3-q^3)/3\}.
 \tag{Salto}
$$
Los errores de la primera convergencia, para cualquier número fijo de coeficientes, son $O_j(L^{-j})$ para todo $j$. La uniformidad incluye la familia de núcleos.

**Existencia.** Para $L\le L'\le 2L$ se cambia $X(0)$ por el recorte a radio $L$ en ambas expresiones. El error es menor que toda potencia inversa de $L$ por Hölder, (Recorte) y las normas de orden fijo de los coeficientes de $T_{L'}$, de crecimiento a lo sumo polinómico en $L$. Una vez hecho el cambio, los incrementos exteriores independientes se integran exactamente y queda la misma serie. Se suman comparaciones diádicas y una final a longitudes comparables. En particular $H(p,q;0)=1$.

**Respuesta en la diagonal.** Se tiene como series formales
$$
                      \partial_z H(u,u;0)=u^2.
 \tag{Media}
$$
Para justificar la identificación de los coeficientes, considérese la función real $m_L(u)=\mathbb E[T_L(u,u)X(0)]$ para $|u|\le1$. Para cada $L$ fijo es suave con derivadas dadas por derivación bajo la integral, por los momentos de $X$ y la exponencial gaussiana. La medida de densidad $T_L(u,u)$ agrega al browniano deriva $2u$ en $[-L,L]$ y cero afuera. Esto sigue por inclinación gaussiana de los incrementos finitos. Para $L\le L'\le2L$ se compara $m_L$ con $m_{L'}$ y todas sus derivadas hasta un orden fijo, usando en ambos el recorte a radio $L$. Las funciones recortadas son idénticas. En cada error la derivada de la densidad dividida por la propia densidad es un polinomio en el incremento centrado bajo la nueva ley y en la longitud, con normas de crecimiento polinómico, uniforme en $u$. Por (Recorte) **bajo las dos derivas truncadas** y Hölder los errores son menores que toda potencia inversa de $L$. Esto da convergencia con derivadas sobre el intervalo. El límite en valores es la media con deriva entera, pues el mismo recorte con la misma entrada local sirve para ésta. Por (Est) es $u^2$. En cero las derivadas son los coeficientes anteriores con sus factoriales. Queda probado (Media).

**Cerrar un ciclo.** Escribamos $F(p,q)=H(p,q;p-q)$. Se toman posiciones $x_0<\cdots<x_k$ separadas por $L$, pendientes formales $p_i$ en $[x_{i-1},x_i]$ para $1\le i\le k$ y $p_0=p_{k+1}=0$. Por (Est),
$$
 1=\mathbb E\exp\sum_{i=1}^k
        (p_i\Delta_{x_{i-1},x_i}h'-Lp_i^2)
 =\mathbb E\left[T\prod_{i=0}^k e^{(p_i-p_{i+1})X(x_i)}\right],
$$
donde $T$ es la misma inclinación normalizada para $\beta$. Por (Tubos), cambiamos simultáneamente las corrientes por las locales de radio $D=L/8$ para $L\ge8$. Para cada grado el error es menor que toda potencia inversa de $L$, usando Hölder y las cotas polinómicas como antes. $T$ se factoriza exactamente al partir los intervalos. Los trozos disjuntos de los entornos de radio $D$ se integran a uno y los datos de los distintos entornos son independientes. Cada factor local, al volver a la corriente original en ese único factor, es $H_D(p_i,p_{i+1};p_i-p_{i+1})$ con error del mismo orden, por estacionariedad espacial. Al pasar al límite queda $\prod_{i=0}^k F(p_i,p_{i+1})=1$.

Con $k=1,2$ se deduce $F(p,q)=J(p)/J(q)$, $J(p)=F(p,0)$, $J(0)=1$. Derivar en la primera variable y poner $p=q=u$ da $J'(u)/J(u)=u^2$ por (Media) y $H(p,q;0)=1$. La solución formal es $J(u)=\exp(u^3/3)$. Esto demuestra (Salto). El cálculo fija el signo por la orientación de los incrementos. No requiere una ley de escala para el proceso temporal.

### 3. Momentos con una observación arbitraria en el medio

Sean $a\le b$ y $\mathcal Y\subset[a,b]$ finito determinista, con ambos extremos incluidos. Escribimos
$$
 W=(h'(y)-h'(a):y\in\mathcal Y),\quad
 U=h'(a)-\beta(a-L),\quad V=\beta(b+L)-h'(b).
$$
Para $b=a$ se usa la lista de un punto. En este apartado $L\ge8$, como en todos los usos de (DosHuecos). Para cada función boreliana $\phi$ de $W$ con $|\phi|\le1$, cada grado $m$ y $j>0$,
$$
 \begin{aligned}
 &\left[\mathbb E e^{uU+wV}\phi(W)\right]_{\le m}\\
 &\quad =
 \left[\exp\{L(u^2+w^2)+(u^3-w^3)/3\}\right]_{\le m}
       \mathbb E\phi((\beta(y)-\beta(a))_{y\in\mathcal Y})\\
 &\qquad +O_{m,j}((1+|\mathcal Y|)L^{-j}).
 \end{aligned}
 \tag{DosHuecos}
$$
El error se estima coeficiente a coeficiente, uniformemente en la longitud del segmento y en el test.

En efecto, por (Est), el último promedio es
$$
 \mathbb E\left[e^{u\Delta_{a-L,a}h'+w\Delta_{b,b+L}h'-L(u^2+w^2)}\phi(W)\right].
$$
Con $T$ la inclinación análoga de la entrada en los dos huecos, el integrando es
$$
 T\ e^{-uX(a-L)+wX(b+L)} e^{uX(a)-wX(b)}\phi(W).
$$
Se localizan las corrientes en la lista aumentada por los dos extremos exteriores, con $D=L/8$. En el test se usa $W$ construido con $\beta+\widehat X$. Es importante disponer de igualdad fuera de una excepción para un test meramente medible. Para justificar el error, la probabilidad de la unión está acotada por $C_h(2+|\mathcal Y|)D^{-h}$ para todo $h$. El integrando en cada coeficiente tiene segunda norma polinómica en $L$, tanto para las variables originales como para las localizadas, independientemente de la longitud del segmento. Cauchy–Schwarz da el error indicado tomando $h$ suficientemente grande.

Se separan los dos entornos de los extremos exteriores como en §2. El test central usa sólo los datos de $[a-D,b+D]$ y las variables auxiliares centrales. Los incrementos de entrada necesarios son incrementos internos a ese intervalo, aun cuando cruce el ancla. En el factor central se puede reintegrar la inclinación de entrada de ambos huecos completos, pues el resto de la inclinación normalizada es independiente y tiene esperanza uno. Al volver a las corrientes originales en cada factor, los extremos exteriores aportan $F(0,u)F(w,0)=\exp((-u^3+w^3)/3)$ y el centro
$$
 e^{-L(u^2+w^2)} \mathbb E[e^{uU+wV}\phi(W)].
$$
Despejar a grado fijo sólo multiplica los errores por factores polinómicos en $L$. Se obtiene (DosHuecos). En particular no se ha exigido que $X$ y el perfil de salida sean independientes.

### 4. Variación total después de dejar huecos más largos

Ahora $\mathcal Y$ puede estar incluida en una lista determinista mayor, y se usa el acoplamiento de (Tubos) elegido de una vez para esa lista. Tomar $Q\ge64$, $L=\sqrt Q$, $D=L/8$. Escribimos $\widehat h=\beta+\widehat X$ en la lista. Consideremos la ley conjunta de
$$
 \left(
 \widehat h(a)-\beta(a-Q),\
 (\widehat h(y)-\widehat h(a):y\in\mathcal Y),\
 \beta(b+Q)-\widehat h(b)
 \right).
 \tag{Trozo}
$$
Para dos núcleos cualesquiera de la familia la distancia en variación total entre estas leyes es
$$
                 \le C_j(1+|\mathcal Y|)\,Q^{-j}
                      \quad\text{para todo }j>0.
 \tag{TV}
$$
La misma conclusión vale para los valores sin localizar, pagando las probabilidades de desacuerdo. Se permite que las dos leyes locales dependan de listas mayores distintas.

Para demostrarlo, en (DosHuecos) se puede volver a localizar únicamente la lista central como en §3. Las leyes de $(\widehat U,\widehat W,\widehat V)$ definidas allí con $\widehat h$ tienen, por tanto, iguales momentos mixtos hasta cualquier orden fijo contra cualquier función acotada del vector intermedio, con error $O_{m,k}((1+|\mathcal Y|)L^{-k})$ para todo $k$. Ahora los incrementos a izquierda y derecha en las extensiones de longitud $Q-L$ son independientes entre sí y de estos tres datos, por la construcción de (Tubos). Se convolucionan las dos variables escalares con una gaussiana bidimensional de covarianza $2(Q-L)\operatorname{Id}$. Si $g$ es su densidad, el desarrollo de $g(z-v)$ en $v$ hasta orden $m-1$ tiene resto en $L^1(dz)$ a lo sumo $C_m|v|^m Q^{-m/2}$, por Taylor con resto integral y escala de las derivadas. Aquí
$$
       \mathbb E|(\widehat U,\widehat V)|^m\le C_m L^{m/2}
$$
por la ley de los incrementos gaussianos y por los momentos uniformes de las corrientes localizadas, consecuencia de (Recorte), (Tubos) y su cota $D$ en la excepción. Para los términos de grado $d<m$, se integra el test boreliano acotado de las tres variables contra la derivada correspondiente de $g$ en los dos escalares. Esto produce una función de $\widehat W$ de norma suprema $\le C_m Q^{-d/2}$ a la que se aplica la comparación de momentos. El error total queda acotado por
$$
 C_m Q^{-m/4}+C_{m,k}(1+|\mathcal Y|)Q^{-k/2}.
$$
Elegir $m,k$ según $j$ prueba (TV). El argumento vale aun si se observan los dos extremos y todo un número polinómico de incrementos intermedios.

**Por qué se usan dos longitudes.** Si se desarrollase directamente en los incrementos de tamaño típico $\sqrt Q$ frente a una convolución de desviación del mismo orden, el resto no decrecería. La localización a radio $D\ll L$ y la identidad de momentos a longitud $L\ll Q$ dejan libres los gaussianos de las extensiones.

<a id="capitulo-28"></a>

## 28 · Lectura adaptativa de dos barreras en una losa

[Nota original](paisaje/barreras.md) · [Índice](#índice-de-la-demostración)

Este lema compara dos evoluciones vistas en equilibrio. Es condicional a las hipótesis de [interfaces](#capitulo-27). El promedio horizontal independiente de las dos barreras es parte del enunciado.

### 1. Escalas y ley de integración

Sean $P_\delta$ y $\bar P_\delta$ dos núcleos independientes de la entrada. Para cada uno se supone que
$$
    r=\delta^{2/3},\qquad
    (x,y)\longmapsto r^{-1/2}P_\delta(rx;ry)
$$
satisface (Est), (Recorte), (Tubos), con constantes uniformes para $0<\delta<1$ y lo mismo para la barra. No se requiere que sus leyes reescaladas sean constantes en $\delta$. Usaremos
$$
  \epsilon=1/100,\quad q=r^{1-\epsilon},\quad
  \alpha=q^{1/2-\epsilon},\quad L=r^{-\epsilon},
  \qquad M=L^2 .
$$
En particular $Q=q/r=r^{-\epsilon}$. Trabajamos para $r$ suficientemente pequeño, de modo que $Q\ge64$. Sea $\mu$ la medida sobre funciones continuas obtenida con $h=z+\beta$, $\beta$ browniano bilateral de varianza 2 por unidad y $dz$ Lebesgue. Para cualquier $x_0$ se puede escribir
$$
                   h(x)=z+\beta(x)-\beta(x_0),\qquad dz,
$$
por el cambio de variable vertical a incrementos fijos. En adelante $x_0=-q\lceil L/q\rceil$. La medida $\mu_M$ conserva sólo $|h(x_0)|\le M$. Bajo $\mu_M/(2M)$, el valor inicial observado es uniforme e independiente de los incrementos.

Sean $f$ semicontinua superior con valores en $[-\infty,\infty)$ y $g$ semicontinua inferior con valores en $(-\infty,\infty]$. Son finitas cada una en al menos un punto y se las extiende por $-\infty,+\infty$ fuera de $[-L/2,L/2]$. Pueden depender de $\delta$. Escribimos
$$
            F(x)=f(x-a)+u,\qquad G(x)=g(x-b)+v
$$
donde $a,b,u,v$ son cuatro uniformes independientes en intervalos fijos acotados de longitud positiva. Se denota por $\mathbb E_*$ ese promedio. Sean
$$
       K(P_\delta;F,G)=
       \int\mathbf1_{\{h\ge F\}}\,\mathbb P\{P_\delta h\le G\}\,\mu_M(dh).
$$
Las salidas se toman en versión continua con (Est). Entonces
$$
 \boxed{\displaystyle
      \mathbb E_*|K(P_\delta;F,G)-K(\bar P_\delta;F,G)|
                   \le C r^{9/5}.}
 \tag{Barreras}
$$
La constante puede depender de los cuatro intervalos y de las cotas uniformes, y es independiente de las dos funciones. La conclusión se mantiene al condicionar en barreras aleatorias (hipógrafos de $f,-g$ cerrados aleatorios medibles) conjuntamente independientes de la losa y de la entrada, antes de sortear las cuatro traslaciones.

### 2. Una cota para los casi máximos de un browniano con un perfil arbitrario

Para $x$ fijo escribamos $J_x=[x,x+2q]$, $f_a(y)=f(y-a)$. Consideremos el evento en los incrementos brownianos
$$
 E_x(f,a)=
 \left\{\beta(y)-\beta(x)\ge f_a(y)-\sup_{J_x} f_a-C_0\alpha
              \quad\text{para todo }y\right\},
$$
declarado vacío si $\sup_{J_x} f_a=-\infty$. Para todo $p>1$ fijo,
$$
      \mathbb E_a\mathbb P(E_x(f,a))
           \le C_{p,C_0}\alpha^2(1+L/\alpha^2)^{1/p}.
 \tag{Lugar}
$$
La misma cota vale para la desigualdad opuesta con $g_b$, ínfimo y $+C_0\alpha$.

En efecto, al trasladar $a$ se puede evaluar todo sobre un solo browniano en las coordenadas de $f$, pues sus incrementos son estacionarios. El punto de referencia pasa a ser $z=x-a$ y el intervalo pasa a $J_z$. Salvo un error menor que cualquier potencia de $r$ para cada $z$, la oscilación del browniano desde $z$ en $J_z$ es a lo sumo $\alpha$, por la cola gaussiana y $\alpha/\sqrt q=q^{-\epsilon}$. En el evento, en un punto de máximo de $f$ en $J_z$ el valor de $f-\beta$ difiere de su máximo global en a lo sumo $(C_0+1)\alpha$. Esto resulta restando la desigualdad del evento y usando la oscilación en ese punto.

Partimos $[-L/2,L/2]$ en celdas de una malla de lado $d=\alpha^2$, usando celdas enteras también en los extremos. Para una celda $I$ que contiene un punto a tal distancia vertical del máximo, levantamos $f-\beta$ en $I$ en $(C_0+2)\alpha$, con transición lineal a cero en las dos celdas contiguas y cero fuera de la terna $I^+$. Para realizarlo por un cambio del browniano se quita a la función de cambio su valor en el ancla, una constante sin efecto en los máximos. La integral del cuadrado de la derivada es $\le 2(C_0+2)^2$. Bajo el cambio, todo punto de máximo pertenece a $I^+$. Por la fórmula gaussiana en los intervalos de derivada constante, la densidad de la ley cambiada tiene norma $p$ acotada por una constante que sólo depende de $C_0,p$. Por Hölder,
$$
 \mathbb P\{I\text{ contiene un casi máximo}\}
 \le C_{p,C_0}\mathbb P\{Z\in I^+\}^{1-1/p},
$$
donde $Z$ es el primer punto de máximo global de la función original. Los máximos existen por semicontinuidad y soporte compacto. Se pueden elegir mediblemente, por ejemplo comparando máximos en subintervalos cerrados. Por solapamiento acotado, la esperanza del número de celdas así seleccionadas es $\le C_{p,C_0}(1+L/d)^{1/p}$. Para cada una, la longitud de los $z$ tales que $J_z$ la toca es $\le d+2q\le3d$. Integrando y agregando la excepción gaussiana queda (Lugar).

Para dos barreras fijas e $x$ fijo, el evento de $f$ es creciente y el análogo de $g$ es decreciente en el campo centrado $\beta(y)-\beta(x)$. Ambas ramas se escriben como sumas de incrementos independientes orientados hacia fuera de $x$. La desigualdad de Harris da la cota del producto para la intersección. Para pasar de listas finitas a las condiciones para todo $y$, en cada intervalo cerrado de una malla que refina se puede tomar un maximizador determinista del perfil correspondiente ($f_a$ o $-g_b$), siempre que su máximo sea finito. La unión de esas listas basta por continuidad del browniano. Tras integrar las dos traslaciones horizontales independientes el producto se acota por
$$
                  C_p\alpha^4(1+L/\alpha^2)^{2/p}.
 \tag{Opuestos}
$$
No se requiere independencia entre las dos formas de las barreras antes del promedio.

### 3. Lecturas secuenciales que dejan un hueco al cambiar

Partimos $[x_0,-x_0]$ en $N=2\lceil L/q\rceil$ celdas cerradas $[x_j,x_{j+1}]$ de longitud $q$. Los soportes de las dos barreras trasladadas quedan en el interior, con más de dos celdas vacías en cada extremo. Usamos una malla determinista con los extremos de cada celda y $\lceil q/r^{10}\rceil$ subintervalos iguales en ella. Sea $H$ el número total de puntos. Tanto $N$ como $H$ están acotados por potencias de $r^{-1}$.

Al comenzar en $x_0$ se conoce $h(x_0)$ bajo $\mu_M/(2M)$ y el tipo de lectura es la entrada. Al llegar a $x_j$ se conoce la altura en el tipo actual, entrada $h$ o salida $h'=P_\delta h$. Usando sólo el historial y las barreras ya fijadas se puede terminar, leer el tipo actual en toda la malla de la celda y conservar el tipo, u omitir la celda y leer sólo el tipo opuesto en $x_{j+1}$, cambiando a él. El historial de cualquier algoritmo de este tipo, para las dos leyes, tiene distancia en variación total menor que toda potencia positiva de $r$, uniformemente en las barreras y las reglas comunes.

**Prueba.** Podemos trabajar con la salida localizada en toda la malla a radio $D=\sqrt Q/8$ en unidades naturales. Se añade el valor vertical correcto sumando la corriente localizada al valor de entrada en cada punto. El costo de sustituir todas las salidas simultáneamente es $\le C_jH D^{-j}$ por (Tubos). Como $D$ es una potencia positiva de $1/r$ salvo constante, basta tomar $j$ arbitrariamente grande.

En la versión localizada se empieza en modo entrada. Mientras se lea la entrada se pueden suministrar los incrementos brownianos independientes celda a celda. Supongamos que en $a_0-q$ se decide un cambio a salida. Para volver a entrada después de la lectura hasta $b_0$, hará falta el valor $h(b_0+q)$. Si se termina la lectura en salida, se puede agregar ese dato ficticio al final, usando de ser necesario una celda suplementaria. Para $b_0$ prefijado, los datos desde $h(a_0-q)$ hasta esa vuelta se describen por (Trozo) de [interfaces §4](#capitulo-27), con coordenadas divididas por $r$, alturas divididas por $\sqrt r$ y la lista de puntos de malla de $[a_0,b_0]$. En particular se incluye $a_0=b_0$ si se vuelve de inmediato. La regla de terminación en $b_0$ sólo exige restringir esa ley a un conjunto medible determinado por la historia anterior, el primer escalar y las observaciones hasta $b_0$. No requiere la ley del último escalar condicionada en una trayectoria puntual. Al sumar las restricciones sobre a lo sumo $N+1$ valores de $b_0$, (TV) da una diferencia en variación total a lo sumo
$$
                 C_j (N+1)(1+H)Q^{-j}
$$
en el paso completo de salida, para cada historial anterior común.

Justificamos aquí la utilización de las leyes sin condicionamiento del trozo. Para un inicio y un final deterministas, las variables de (Trozo) se calculan con los incrementos brownianos internos a $[a_0-q,b_0+q]$ y los datos auxiliares de los puntos de $[a_0,b_0]$. El historial con el que se inicia el trozo sólo usa incrementos hasta $a_0-q$ y datos auxiliares de puntos a la izquierda o en $a_0-2q$. Los datos posteriores usan incrementos a partir de $b_0+q$ y auxiliares en $[b_0+2q,\infty)$ si se vuelve a salida. Las separaciones entre los centros de las familias auxiliares son mayores que $2rD$. Los intervalos de incrementos brownianos pueden compartir extremos y tienen interiores disjuntos. Para cualquier lista prefijada de tramos se tiene la independencia conjunta de los grupos de incrementos y auxiliares, y los valores absolutos se reconstruyen a partir de las alturas ya observadas. Los eventos de inicio y fin se leen en los prefijos correspondientes. De manera equivalente, para cada itinerario prefijado la ley restringida es el producto de las leyes de esos tramos con los indicadores de las decisiones sucesivas. Por tanto las transiciones recién descritas generan la ley del algoritmo incluso para elecciones adaptativas. Las transiciones de finalización de un trozo suman masa uno porque son restricciones compatibles de la misma lista localizada completa, con regreso forzado al final si hace falta.

Hay a lo sumo $N+1$ pasos si se cuentan las lecturas de entrada por celda y se agrupan las excursiones a la salida. Se permite añadir pasos inertes tras terminar. El telescopio de núcleos de probabilidad en variación total cuesta a lo sumo $(N+1)$ veces el error máximo por paso. Se elige $j$ después de fijar la potencia requerida. Así se evita un factor exponencial en el número de decisiones.

### 4. Prueba del evento de las dos barreras

Consideramos primero las alturas reales de entrada y salida. Se cumplen simultáneamente, salvo probabilidad menor que toda potencia de $r$ en la ley normalizada, las siguientes condiciones.

1. En cada par de celdas consecutivas la oscilación conjunta de ambas alturas es a lo sumo $\alpha$. En particular $|h(y)-h'(y)|\le\alpha$ en el dominio.
2. Dentro de cada subintervalo de malla la oscilación de cada una por separado es a lo sumo $r^3$.

En efecto, las oscilaciones por separado son brownianas. Se pueden exigir $\alpha/4$ en la primera condición, pues $\alpha/\sqrt q$ crece como una potencia de $1/r$. En cada extremo de celda la diferencia tiene normas de cada orden $m$ acotadas por $C_m\sqrt r$ por (Recorte), y $\alpha/\sqrt r$ también crece como una potencia de $1/r$. Se usa la unión sobre los puntos y la desigualdad triangular.

En cada subintervalo cerrado se reemplaza la prueba de $h\ge F$ por la del valor de $h$ en el extremo izquierdo contra el supremo de $F$ en ese subintervalo. Se hace lo mismo con $h'\le G$ y el ínfimo de $G$. Para el suceso completo de todas las pruebas, la probabilidad de desacuerdo con el evento continuo, promediada también en $u,v$, es $\le C r^3$ más la excepción anterior. En efecto los dos umbrales globales para $u$ y $v$ varían en a lo sumo $r^3$ cada uno. No se paga aquí el número de subintervalos.

Decimos que la prueba de entrada en una celda es segura desde la altura conocida $z_j$ si $z_j>\sup F+2\alpha$ en esa celda. La prueba de salida es segura desde ella si $z_j<\inf G-2\alpha$. Las pruebas en celdas vacías se consideran seguras. El algoritmo es el siguiente.

* La celda siguiente a la última se considera vacía. Si la prueba del **otro** tipo en la celda siguiente es segura desde $z_j$, leer el tipo actual en la malla de la celda presente y verificar su prueba allí. Rechazar si falla. En otro caso conservar el tipo y avanzar.
* Si aquélla no es segura, exigir que la prueba del tipo **actual** sea segura desde $z_j$ en las dos celdas, presente y siguiente. Si lo es, omitir la celda presente, cambiar al otro tipo en el borde derecho y avanzar. Si alguna de las dos condiciones de seguridad falla, rechazar sin hacer la lectura.
* Aceptar al completar el recorrido sin rechazo.

Al llegar a cada celda la prueba del otro tipo en ella ya ha sido certificada por seguridad, inicialmente por vacío. En la primera opción se certifica la del otro tipo para la siguiente, en la segunda la del tipo que se abandona para ambas. Por la primera condición de oscilación cada certificación es válida para las pruebas de malla. Por inducción no hay aceptaciones falsas bajo esa condición frente al evento de malla.

Resta un rechazo por falta de seguridad cuando son verdaderos tanto el evento de malla como el continuo. Para $x=x_j$, $J=J_x$, se tienen necesariamente
$$
        z_j\le\sup_J F+2\alpha,\qquad
        z_j\ge\inf_J G-2\alpha .
$$
En efecto una prueba de cada tipo no era segura en al menos una de esas celdas. En las buenas oscilaciones, $|h(x)-z_j|\le\alpha$. Por la verdad de las restricciones continuas se cumplen $h(y)\ge F(y)$ y $h(y)\le G(y)+\alpha$ en los soportes respectivos. Por tanto concurren las dos condiciones de §2 para los incrementos centrados en $x$, con $C_0=4$. Además, fijados $h,a,b$, las dos traslaciones verticales están restringidas por
$$
 \begin{aligned}
 h(x)-\sup_J f_a-3\alpha&\le u\le h(x)-\sup_J f_a+\alpha,\\
 h(x)-\inf_J g_b-\alpha&\le v\le h(x)-\inf_J g_b+3\alpha .
 \end{aligned}
$$
Para los extremos derechos o izquierdos provenientes de la verdad del suceso se usa la oscilación conjunta en $J$ en un punto de máximo o mínimo de la barrera. Ambos extremos de barrera son finitos si hubo tal rechazo. Las condiciones de §2 ya no usan $u,v$ ni la salida. En consecuencia el costo promedio de este rechazo en una celda, independientemente del tipo leído allí, es a lo sumo
$$
                  C_p\alpha^6(1+L/\alpha^2)^{2/p}
$$
por (Opuestos) y las longitudes de los dos intervalos verticales. La unión es sólo sobre las $N$ celdas.

Por §3 los dos algoritmos de lectura tienen probabilidades de aceptación que difieren menos que toda potencia de $r$. Se suman sus errores medios frente a los eventos buscados y se recupera la masa $2M$. El costo, con $p=100$, es
$$
  C M\big[r^3+N\alpha^6(1+L/\alpha^2)^{2/p}\big]
              +O(r^3)\le C r^{9/5}.
$$
En efecto $N=O(r^{-1})$, $\alpha=r^{0.4851}$ y el segundo exponente es $2.9106-1-0.02-0.019604>1.8$. Se concluye (Barreras). En unidades temporales la cota es $O(\delta^{6/5})$.

<a id="capitulo-29"></a>

## 29 · Un criterio de identificación por la transición estacionaria

[Nota original](paisaje/identificacion.md) · [Índice](#índice-de-la-demostración)

Separamos la entrada para la referencia, la entrada para el modelo y el argumento abstracto. Usamos los lemas [interfaces](#capitulo-27) y [barreras](#capitulo-28).

### 1. Campos admisibles

Consideremos dos leyes de campos reales continuos $P(x,s;y,t)$, $x,y\in\mathbb R$, $s<t$, que llamaremos $A$ y $R$. En fórmulas conjuntas se toman independientes. Suponemos para cada una lo siguiente.

1. Invariancia por traslaciones de espacio y tiempo, independencia conjunta en intervalos de tiempo de interiores disjuntos y composición por el máximo de la suma sobre el punto intermedio, simultánea para todos los puntos y tiempos.
2. Para toda duración $t>0$ escribir $P_t(x;y)=P(x,0;y,t)$ y
$$
      D_t(x;y)=t^{-1/3}P_t(t^{2/3}x;t^{2/3}y).
$$
   Para todos $t>0$, $a,b\in\mathbb R$ y $p\ge1$,
$$
 \left\|\sup_{x\in[a,a+1],\,y\in[b,b+1]}
            |D_t(x;y)+(x-y)^2|\right\|_p\le C_p .
 \tag{Par}
$$
3. Los $D_t$ cumplen (Est) y (Tubos) de [interfaces §1](#capitulo-27) uniformemente para $0<t\le1$. En las acciones sobre funciones se toman versiones dadas por el supremo espacial.

Sea $P_t h(y)=\sup_x(h(x)+P_t(x;y))$, y $P_t^\top f(y)=\sup_x(f(x)+P_t(y;x))$ la acción del núcleo traspuesto. A tiempo cero ambas significan identidad. Para $\mu$, browniano bilateral de varianza 2 más Lebesgue vertical, pedimos a la **referencia** $R$ una propiedad adicional. Como medidas sobre pares de perfiles,
$$
 \int\mu(dh)\,\mathbb E\Psi(h,R_t h)
   =\int\mu(dk)\,\mathbb E\Psi(-R_t(-k),k)
       \quad(t>0,\ \Psi\ge0\text{ boreliana}).
 \tag{Adj}
$$
Se usa un núcleo independiente del perfil integrado en cada miembro. Esta identidad concierne a una pareja con primera marginal invariante. Se verificará por inversión del proceso estacionario. La sola simetría de trasponer un núcleo no la establece.

**Conclusión.** Para cada tiempo fijo $T>0$ y toda entrada determinista $f$ finita en un conjunto finito no vacío y $-\infty$ fuera de él,
$$
                    A_T f\ \overset{\rm ley}= R_T f
                            \qquad\text{en }C_{\rm loc}(\mathbb R).
 \tag{Transicion}
$$
Si $R$ es el paisaje dirigido, $A$ es también un paisaje dirigido en ley. En esta última inferencia se usa el [teorema 1.3 de Dauvergne y Zhang](https://arxiv.org/pdf/2412.13032).

### 2. Control en el infinito y recorte

Usaremos $Z$ para variables no negativas con momentos de todo orden uniformes, cuyo valor puede aumentar en cada aparición. Para cualquier duración individual $0<t\le T$, (Par) implica
$$
 \left|P_t(x;y)+\frac{(x-y)^2}t\right|
      \le Z t^{1/3}\left(1+\frac{|x|+|y|}{t^{2/3}}\right)^{1/4}
      \le C_T Z(1+|x|+|y|)^{1/4}
 \tag{Global}
$$
simultáneamente en $x,y$. Se toman los supremos en cuadrados unitarios de la escala de $D_t$, divididos por $(1+|i|+|j|)^{1/4}$ para índices $i,j$ enteros. El momento $p>8$ del máximo se acota por la suma de los momentos usando (Par). Esto basta para todo orden. No se toma un supremo sobre $t$. Análogamente, $|\beta(x)|\le Z(1+|x|)^{3/4}$ por el máximo browniano en intervalos diádicos. Estos controles dan la continuidad de las salidas por maximización en compactos locales para los perfiles continuos de crecimiento a lo sumo lineal y las entradas finitas de la conclusión.

(Par) da automáticamente (Recorte) para $D_t$. Por traslación se trabaja en el destino cero. En el supremo de la corriente con deriva Lipschitz de constante 2 la función está acotada superiormente por
$$
         -x^2+2|x|+Z(1+|x|)^{3/4},
$$
y en cero es al menos $-Z$. Tanto su máximo absoluto en valor de corriente como la distancia de todo maximizador a cero se dominan por un polinomio fijo en $1+Z$. Esto da los momentos y la probabilidad de excepción para la igualdad requerida. Además para $0<\delta\le1$,
$$
               |(P_\delta\beta)(y)|\le Z(1+|y|)^{3/4}
 \tag{Salida}
$$
simultáneamente en $y$, por (Est) para los incrementos y por (Recorte) a escala $\delta^{1/3}$ en cero. Para duraciones superiores a uno basta (Global) y la cota browniana para dar momentos de todos los órdenes en cada compacto.

### 3. Interpolación

Tomemos $f$ como en la conclusión y $g$ finita en otro conjunto finito no vacío y $+\infty$ fuera. Escribamos
$$
  K_t(P;f,g)=
       \int\mu(dh)\,\mathbf1_{\{h\ge f\}}\,\mathbb P(P_t h\le g).
$$
Es finita. Después de escribir $h=z+\beta$ e integrar en $z$, es
$$
              \mathbb E\left[
              \inf_y(g(y)-(P_t\beta)(y))
                  -\sup_x(f(x)-\beta(x))\right]_+ .
 \tag{Longitud}
$$
Los dos extremos tienen momentos finitos. El símbolo $[\cdot]_+$ significa la parte positiva **antes** de promediar. Para cualesquiera barreras semicontinuas apropiadas $F,G$, (Adj) y el orden puntual dan, también si la integral vale infinito,
$$
 K_t(R;F,G)=\mathbb E\mu\{k\ge R_t^\top F,\ k\le G\}.
 \tag{Invertir}
$$
En efecto, $-R_t(-k)\ge F$ equivale a $k(y)\ge F(x)+R_t(y;x)$ para todo $x,y$. Para toda ley $P$ se tiene también $P_t h\le G$ si y sólo si $h\le-P_t^\top(-G)$. Para las barreras de abajo, la medibilidad se sigue de la continuidad o de tratar una lista finita de puntos.

Definimos
$$
  J(s)=\mathbb E\mu\{h\ge R_s^\top f,\ h\le -A_{T-s}^\top(-g)\},
               \qquad 0\le s\le T.
$$
En particular $J(0)=K_T(A;f,g)$ y $J(T)=K_T(R;f,g)$. El uso de la **traspuesta** también para la primera barrera evita cualquier requisito de simetría espacial por reflexión. Dado $0\le s<s+\delta\le T$, sean
$$
              F=R_s^\top f,\qquad G=-A_{T-s-\delta}^\top(-g).
$$
La composición traspuesta en una losa de longitud $a+b$ equivale en ley a aplicar primero $P_b^\top$ y luego $P_a^\top$ independientes. Por composición, independencia y (Invertir),
$$
  J(s)-J(s+\delta)=
             \mathbb E\{K_\delta(A;F,G)-K_\delta(R;F,G)\}.
 \tag{Paso}
$$
En el primer término se ha sacado la losa de longitud $\delta$ contigua a la entrada de $A_{T-s}$, y en el segundo la de longitud $\delta$ contigua a la entrada de $R_{s+\delta}$. Los núcleos del paso son independientes de ambas barreras y del perfil integrado.

### 4. Del costo en una losa a la identidad exacta

Trasladamos horizontal y verticalmente los datos de partida $f,g$ por $a,u$ y $b,v$ como en (Barreras), y promediamos. Por estacionariedad espacial, equivarianza por constantes e independencia de los campos exteriores, para cada elección de parámetros las leyes de las barreras se obtienen trasladando $F,G$ de (Paso) por esos mismos parámetros. Podemos usar las mismas formas aleatorias sin trasladar al hacer el promedio. Esto es una igualdad para las esperanzas, sin exigencia de un acoplamiento de todas las traslaciones del campo original.

Con $L,M,x_0$ de [barreras §1](#capitulo-28), en cada término del paso recortamos las barreras **antes de trasladar** a $[-L/2,L/2]$, extendiendo por los valores inactivos, y restringimos a $|h(x_0)|\le M$. El error medio es menor que toda potencia de $r=\delta^{2/3}$, uniformemente en $s$, incluidos los pasos extremos. Para comprobarlo, (Global) da para cada una de las barreras trasladadas $F_*,G_*$, incluso a duración cero,
$$
 F_*(x),\ -G_*(x)\le Z(1+|x|)^{1/4}-T^{-1}(|x|-C)_+^2.
$$
Asimismo, en al menos un punto de cada soporte original trasladado, que se conserva al recortar, $F_*$ o $-G_*$, respectivamente, es al menos $-Z$. Aquí $C$ depende del tamaño de los dos soportes originales y de los intervalos de traslación. Las constantes de momentos pueden depender también de las alturas originales y de $T$. Usamos $h=z+\beta$ y $P_\delta h=z+P_\delta\beta$. Por esos dos puntos y (Salida), para que se cumplan las restricciones, aun recortadas espacialmente, se necesita $|z|\le Z$ con $Z$ independiente de $z$. En tal intervalo las restricciones omitidas se cumplen y $|h(x_0)|\le M$ si la suma de los controles $Z$ es $\le L^{1/2}$ y $L$ suficientemente grande, por la parábola, la cota browniana y (Salida). El error integrado se acota por la esperanza de $2Z$ en la excepción, del orden afirmado por momentos arbitrarios. El mismo razonamiento sin la losa central asegura la finitud de $J(s)$.

Aplicando (Barreras) condicionalmente en las barreras recortadas se obtiene
$$
  \mathbb E_* |J(s)-J(s+\delta)|\le C_{T,f,g,*}\delta^{6/5},
$$
donde $J$ usa ahora los datos trasladados. Al partir $[0,T]$ en $m$ intervalos iguales y hacer $m\to\infty$ se obtiene igualdad de los términos extremos para casi todas las traslaciones. Por (Longitud) y continuidad espacial de las dos salidas e integrabilidad de sus supremos en compactos, ambos extremos son continuos en los cuatro parámetros. Con intervalos que contengan el cero en su interior se obtiene
$$
                       K_T(A;f,g)=K_T(R;f,g).
 \tag{Pruebas}
$$
La cota en un paso no se ha afirmado a traslaciones fijas. Se las quita sólo después del telescopio.

### 5. Recuperar las transiciones desde datos dados

Fijemos $T$ y una barrera final $g$ en una lista finita de puntos racionales y de niveles racionales. Por (Pruebas) las dos medidas de densidad $\mathbb P(P_T h\le g)$ frente a $\mu$ coinciden en la clase de intersecciones finitas de $\{h(x)\ge u\}$ para $x,u$ racionales. En $\{h(0)\ge-n\}$ tienen masa finita, por (Longitud). La clase es estable por intersección y genera los borelianos de los perfiles continuos. Se puede por tanto identificar las medidas primero con esa restricción y luego en su unión. Haciendo variar $g$ en la familia numerable se deduce para $\mu$-casi todo $h$ la igualdad en ley de $A_T h$ y $R_T h$ en $C_{\rm loc}$, por continuidad de las salidas y la clase determinante de distribuciones finitas.

La medida $\mu$ está concentrada en el espacio
$$
 \mathcal C_*=\{h\in C(\mathbb R):h(x)/(1+|x|)\to0\text{ en los dos infinitos}\},
 \qquad \|h\|_*=\sup_x |h(x)|/(1+|x|).
$$
Tiene soporte pleno allí. En efecto, dado un centro $h_*$ y radio $\eta>0$ se toma $D$ grande con $|h_*(x)|\le(\eta/8)(1+|x|)$ para $|x|\ge D$. Dentro de $[-D,D]$ la aproximación uniforme con error $<\eta/8$ tiene medida positiva por el soporte del browniano en el compacto y la traslación vertical. Hacia afuera desde cada extremo, la probabilidad de mantener los incrementos en módulo por debajo de $(\eta/4)(1+|x|)$ simultáneamente tiende a uno al crecer $D$, por el máximo browniano en intervalos diádicos. Es independiente de la información interior. Estas condiciones bastan para la bola. El espacio es separable por su identificación con las funciones continuas que se anulan en el infinito, y sus borelianos son los generados por las evaluaciones racionales.

Para cada realización con (Global), $h\mapsto P_T h$ es continua de $\mathcal C_*$ a $C_{\rm loc}$, pues en una bola de $\|\cdot\|_*$ la misma cota cuadrática permite maximizar en un compacto común para destinos en cada compacto fijo. La ley de salida depende por ello continuamente de $h$. Se deduce igualdad para todo $h\in\mathcal C_*$. Para $f$ finita sólo en $x_1,\ldots,x_k$ se toma
$$
 h_m(x)=\max\big\{-m,\ \max_i(f(x_i)-m|x-x_i|)\big\}.
$$
Son funciones acotadas y continuas que decrecen a $f$. Para cada destino las maximizaciones se pueden restringir a un compacto fijo por comparación con $h_1$ y con un valor en la lista. El máximo decrece al máximo para $f$, por continuidad del núcleo y compacidad (tomar una subsucesión convergente de maximizadores y comparar primero con $h_j$ fijo). Así se recupera (Transicion) en todas las distribuciones finitas y como ley continua.

### 6. El campo entero

Si $R$ es el paisaje dirigido, $R_T f$ es el punto fijo KPZ en $T$ con entrada $f$ por la representación variacional, por ejemplo [Dauvergne y Zhang, ecuación (6)](https://arxiv.org/pdf/2412.13032). Aplicamos su teorema 1.3, que requiere marginales a **un tiempo** para todas las entradas que tienen soporte racional finito no vacío y valores racionales en él. Para $s<t$ racionales tomamos los operadores $K_{s,t}$ de $A$ sobre esa clase y $K_{s,s}$ es la identidad. Para $s<t$ las salidas de soporte inicial no vacío son continuas, con cota parabólica superior en el infinito por (Global), y están en el espacio de estados del teorema. En $s=t$ la salida es la entrada semicontinua superior de la clase de su ecuación (2). La primera hipótesis es (Transicion) y estacionariedad temporal. La segunda, independencia en intervalos disjuntos, está en §1. Para la tercera, si $g\le K_{s,r} f$ se tiene $K_{r,t}g\le K_{s,t}f$ por comparación y composición. La cuarta es la conmutación con constantes. El teorema da una realización por un paisaje dirigido simultáneamente en esta familia numerable. Las entradas con un solo punto de altura cero recuperan el núcleo sobre las cuádruplas racionales. Por continuidad se sigue la igualdad de leyes de los campos completos.

<a id="capitulo-30"></a>

## 30 · Comprobación de las hipótesis en el paisaje dirigido

[Nota original](paisaje/referencia.md) · [Índice](#índice-de-la-demostración)

La referencia $R$ es el paisaje dirigido en la convención de [Dauvergne, Ortmann y Virág, *The directed landscape*](https://arxiv.org/pdf/1812.00309), abreviado DOV. La salida desde $h$ es $\sup_x(h(x)+R(x,0;y,t))$. Usamos su identificación en ley con el punto fijo KPZ, [Dauvergne y Zhang, ecuación (6)](https://arxiv.org/pdf/2412.13032), y la normalización de [Matetski, Quastel y Remenik, *The KPZ fixed point*](https://arxiv.org/pdf/1701.00018), abreviado MQR. Se comprueban aquí los requisitos de [identificación §1](#capitulo-29).

### 1. Geometría y estacionariedad

Por DOV, definición 10.1, lema 10.2 y teorema 10.9, hay continuidad, composición simultánea, independencia en intervalos de interiores disjuntos, estacionariedad y cambio de escala. Para las duraciones individuales las leyes normalizadas $D_t$ son la ley de $R_1$. Por las dos estacionariedades espaciales (traslación común y cizalla), $R_1(x;y)+(x-y)^2$ es estacionario también en las dos variables por separado. En el cuadrado unidad su supremo en módulo tiene todos los momentos por DOV, proposición 10.6. Esto comprueba (Par) y por [identificación §2](#capitulo-29) también (Recorte).

Por MQR, teorema 4.5(ii), la salida desde $\beta$ anclada de nuevo en cero tiene la ley de $\beta$, browniano bilateral de varianza 2. Sea $m_t=\mathbb E(R_t\beta)(0)$, finita por (Global). La composición y la independencia de la losa siguiente dan $m_{s+t}=m_s+m_t$ al restar en la entrada de la segunda losa el valor en cero, que se suma por separado. No es preciso que ese valor sea independiente de los incrementos del perfil. Por escala $m_t=t^{1/3}m_1$, luego $m_1=0$. Para la deriva $2u$, en el supremo a tiempo uno y destino cero se completa el cuadrado $2ux-x^2=u^2-(x-u)^2$. Tras poner $x=u+z$, se resta y se suma $\beta(u)$ y se usa la estacionariedad del campo corregido en la primera variable. La media es $u^2$. Así vale (Est).

### 2. El adjunto de la transición estacionaria

Demostramos (Adj) partiendo de la cadena de TASEP con saltos hacia abajo de altura dos en los máximos estrictos, a tasa uno por sitio. Tomamos pendientes de altura independientes, uniformes en $\{-1,1\}$, y altura cero en el origen al inicio. En tiempo microscópico $s$ llamamos $H_s$ al perfil, $H_s^\circ=H_s-H_s(0)$ y $C_s=H_s(0)-H_0(0)$. Se cumple
$$
  (H_0^\circ,H_s^\circ,C_s)
         \ \overset{\rm ley}=\ (-H_s^\circ,-H_0^\circ,C_s).
 \tag{Inversion}
$$

En un anillo de longitud par con igual número de cada signo tomamos la medida uniforme de los incrementos. Un máximo intercambia $+,-$ por $-,+$, y en cada configuración la cantidad de máximos es la de mínimos. Por tanto la medida es estacionaria y el generador adjunto hace los intercambios inversos con tasa uno. Cambiar de signo el perfil invertido en tiempo da de nuevo la cadena de partida. El número de intercambios en el sitio cero se conserva bajo esa transformación y $C_s$ es menos dos veces ese número. Esto prueba la identidad finita para perfiles anclados. Al crecer el anillo, para tiempo microscópico fijo y cualquier conjunto finito de sitios se pasa a la recta. Las pendientes locales convergen a las independientes por muestreo sin reemplazo, y para que la información desde distancia $m$ influya en una lista fija de sitios debe haber una cadena de al menos $m-O(1)$ relojes vecinos ordenados en tiempo. La suma de sus esperanzas se acota por una cola de $\sum_j C^j s^j/j!$ por cada sitio consultado. El mismo argumento controla el número de intercambios en cero. Así se obtiene (Inversion) en la recta y la estacionariedad de sus incrementos.

Fijamos $t>0$. En la escala de MQR, ecuación (3.1), ponemos $s=2e^{-3/2}t$, $e\downarrow0$, y usamos
$$
   h^e(t,x)=\sqrt e\,[H_s(2x/e)+e^{-3/2}t]
$$
con interpolación lineal. Por MQR, teorema 3.13, se da la convergencia conjunta del dato inicial y la salida hacia $(\beta,R_t\beta)$, con paisaje independiente del dato inicial. Detallamos las cuestiones topológicas de este uso.

* Los perfiles iniciales convergen por Donsker con los factores $\sqrt e,2/e$. También convergen en el espacio de perfiles continuos sublineales de [identificación §5](#capitulo-29), pues el máximo de los incrementos centrados hasta radio $2^{j+1}$ tiene segunda norma $\le C 2^{j/2}$ para $j\ge0$, uniformemente para $e\le1$. La suma de las probabilidades de exceder $\eta 2^j$ en las coronas con $j\ge J$ es $\le C\eta^{-2}2^{-J}$. Combinando recortes continuos y convergencia en compactos se obtiene la afirmación. Ello implica convergencia en el espacio UC de MQR, §3.1, por la envolvente lineal común para toda sucesión convergente y la convergencia local uniforme.
* Se puede realizar la convergencia inicial casi seguramente en ese espacio sublineal y aplicar la versión determinista del teorema 3.13 condicionalmente en la entrada, ya que los relojes son independientes. Integrar contra tests continuos acotados del par da la convergencia conjunta en UC.
* Se obtiene convergencia conjunta en $C_{\rm loc}$ en este caso. En efecto el perfil final reanclado es ajustado allí por estacionariedad de los incrementos. La altura final en cero es ajustada porque es la diferencia entre el máximo final en $[-1,1]$, ajustado por la convergencia UC a un perfil continuo finito, y el máximo allí de la versión reanclada. La continuidad de aquel máximo en perfiles límite continuos sigue por la cota superior del hipógrafo en el compacto y aproximación de un maximizador por puntos interiores. Para identificar extracciones en $C_{\rm loc}$ se puede usar de nuevo el espacio sublineal para el perfil reanclado y sumar la altura ajustada, obteniendo la misma ley en UC. Las evaluaciones racionales son medibles en UC y determinan la ley continua.

La tercera coordenada de (Inversion) admite cualquier centrado determinista común, en particular el de $h^e(t,0)$. Al pasar al límite, si $\gamma=R_t\beta-(R_t\beta)(0)$ y $X=(R_t\beta)(0)$, se obtiene
$$
                   (\beta,\gamma,X)\overset{\rm ley}=(-\gamma,-\beta,X).
$$
Para $\Psi\ge0$ se integra la primera ley contra $\int dz\,\Psi(z+\beta,z+X+\gamma)$. En la segunda queda $\int dz\,\Psi(z-\gamma,z+X-\beta)$. Cambiando $w=z+X$ en esta integral se obtiene
$$
         \int dw\,\Psi\big(w-R_t\beta,\ w-\beta\big).
$$
Como $w-\beta$ tiene medida $\mu$ al integrar y $R$ es independiente de $\beta$, y $-R_t(\beta-w)=w-R_t\beta$, se tiene (Adj). En particular se conservó el corrimiento global aleatorio durante la inversión.

### 3. Tubos independientes por remuestreo en LPP browniano

Por cambio de escala basta $R_1$. Fijemos $D$ grande y un conjunto finito $\mathcal Y$ de destinos. Construiremos en la misma ley núcleos $R^{[y]}$, $y\in\mathcal Y$, cada uno marginalmente de ley $R_1$, independientes para subfamilias a distancias mutuas $>2D$, y tales que
$$
  \mathbb P\{ R^{[y]}(x;y)=R_1(x;y)
               \text{ para todo } |x-y|\le D/4\}
                  \ge 1-C_jD^{-j}
                  \qquad (j>0).
 \tag{Copias}
$$

En las coordenadas de DOV, teoremas 1.5 y 1.8, los extremos de la conexión browniana a tiempo uno están en
$$
        (2x n^{-1/3},0),\qquad (1+2y n^{-1/3},-n).
$$
En la fila $i$ y la coordenada horizontal $a$ el tubo para $y$ es
$$
                \left|\frac{i+na}{2n^{2/3}}-y\right|\le D.
$$
Se mantienen los incrementos del ambiente browniano dentro de ese conjunto determinista y se toman nuevos incrementos independientes en el complemento, usando una familia nueva por $y$. Esto se realiza fila a fila con los incrementos sobre intervalos disjuntos y anclando el movimiento en cero. Cada copia tiene la ley original, y subfamilias con la separación indicada usan conjuntos disjuntos de incrementos originales además de sus fuentes privadas. La independencia es conjunta.

Para $x=y-D/4,y+D/4$, en cada uno de los dos ambientes, original y copia $y$, la probabilidad de que una trayectoria maximizadora fijada salga del tubo tiene límite superior $\le C_jD^{-j}$ en $n$. En efecto, por DOV, teoremas 1.7, 1.8 y 13.5, para extremos deterministas el gráfico en la coordenada $(i+na)/(2n^{2/3})$ converge tras la parametrización afín a la geodésica de esos extremos. Basta convergencia en ley, que también se obtiene pasando a subextracciones con convergencia casi segura en compactos en el acoplamiento del teorema 1.5. Las partes verticales de un salto quedan entre los valores laterales, incluyendo en los extremos los valores inicial y final dados. La geodésica de duración uno difiere de su recta por un proceso cuya norma suprema tiene momentos de todo orden independientes de los extremos, por la cizalla del lema 10.2 (que suma una corrección telescópica a lo largo de cada partición temporal) y la cota del teorema 1.7 sólo para los extremos espaciales cero y duración uno. La recta está a distancia a lo sumo $D/4$ de $y$.

Si las dos trayectorias extremas están en el tubo, para cada $x$ intermedio hay una óptima en él. A las dos trayectorias se les agrega una óptima cualquiera desde $x$ y se ordenan las tres listas de tiempos de paso de fila coordenada a coordenada, incluyendo el tiempo inicial y el final. Las tres listas ordenadas siguen siendo no decrecientes, con los tres pares de extremos prescritos. La suma de los tres premios se conserva porque en cada fila se conservan las listas de entradas y salidas y el cobro es la diferencia de dos valores brownianos. Por optimalidad previa, las tres nuevas listas son óptimas. En cada coordenada la mediana queda entre los dos valores de las trayectorias extremas originales. Por convexidad del intervalo del tubo en cada fila la trayectoria media se queda en él. Esto vale para todos los $x$ intermedios en el mismo suceso. Si ocurre en ambos ambientes, el máximo en ambos es el máximo restringido, calculado con los mismos incrementos. Los centrados deterministas de DOV se conservan.

Extraemos un límite conjunto del núcleo normalizado original y de todas las copias, por ajuste marginal y finitud de $\mathcal Y$. A tiempos 0 y 1 los núcleos se consideran en compactos de posiciones donde hay acceso para todo $n$ grande y son continuos por maximización en el símplex de tiempos de salto. Equivalentemente se puede extraer sólo en una red numerable densa y extender por continuidad de las leyes marginales. La independencia requerida se conserva en el límite. El evento de coincidencia de las secciones en el compacto es cerrado, de modo que la cota inferior para su probabilidad pasa al límite. Se obtiene (Copias) por cada destino con una cota que no depende del tamaño de la lista.

Finalmente $\xi_y=R^{[y]}$ se toma independientemente del browniano de entrada junto con la referencia original. Se calcula la corriente usando la copia con $|x-y|\le D/4$ y se trunca entre $\pm D$ en el destino $y$. Por (Copias) y (Recorte) a radio $D/4$, excluyendo también $|X(y)|\ge D/4$ para que el truncamiento menor sea inactivo, esto coincide con la corriente original salvo probabilidad $\le C_jD^{-j}$ por los momentos uniformes. El caso de $D$ acotado se cubre aumentando las constantes. Se ha verificado (Tubos) y con ello todas las hipótesis para la referencia.

<a id="capitulo-31"></a>

## 31 · Identificación del campo de OSBD en densidad fija bajo (CU)

[Nota original](paisaje/osbd.md) · [Índice](#índice-de-la-demostración)

Trabajamos en el intervalo abierto $I$ de (CU) con $\rho=\rho_T\in K\Subset I$, $c=v'(\rho)$. Ponemos
$$
       \sigma=\left(\frac{v''(\rho)\chi(\rho)^2}{2}\right)^{1/3},
       \qquad \tau=\frac{2\sigma^2}{\chi(\rho)},\qquad
       \tau^2=2\sigma v''(\rho).
$$
Ambos factores son continuos, positivos y acotados junto con sus inversas en compactos interiores por [browniano](manuscrito_equilibrio.md#capitulo-19) y [curvatura](manuscrito_equilibrio.md#capitulo-22). Son las unidades de altura y posición fijadas por la parábola y por el equilibrio. Por [coeficiente](manuscrito_equilibrio.md#capitulo-23), $\sigma^3/12$ es el coeficiente cúbico de las dos presiones. No se tomará una ley límite de la semilla como dato.

### 1. Enunciado y reducción a una losa

Con los relojes de Poisson del modelo sobre la recta temporal, para $s<t$ sean
$$
 \begin{aligned}
  i&=\lfloor cTs+\tau T^{2/3}x\rfloor,\qquad
  j=\lfloor cTt+\tau T^{2/3}y\rfloor,\\
  A_T(x,s;y,t)&=
   \frac{H^+_{Ts,Tt}(i,j)+\rho(j-i)-T(t-s)v(\rho)}
        {\sigma T^{1/3}} .
 \end{aligned}
$$
Aquí $H$ es el premio de semilla entre las filas indicadas, $-\infty$ sin acceso. $H^+$ usa cero en ese caso, sólo para interpolaciones y momentos. El enunciado es
$$
               A_T\ \Longrightarrow\ \mathcal L
 \quad\text{localmente uniforme en las cuatro coordenadas con }s<t,
 \tag{Paisaje}
$$
donde $\mathcal L$ es el paisaje dirigido en la normalización de [la referencia](#capitulo-30). Se toman interpolaciones continuas como en [G, §§14.1–14.3](../../notas/G/OSBD_RepQ_mejora_polinomica.md), asintóticamente a distancia uniforme nula en probabilidad de los valores originales en cada compacto interno. La convergencia de leyes es uniforme para $\rho\in K$.

**Reducción.** Por [consecuencias §2](manuscrito_equilibrio.md#capitulo-2) y (PresionFinal) se cumplen el ajuste y la aproximación, también tras cambiar las dos unidades por $\sigma,\tau$. En particular hay acceso simultáneo en los compactos con probabilidad tendiente a uno. Cada límite continuo $A$ tiene composición simultánea por máximo, independencia de las losas de interiores disjuntos y estacionariedad espacial y temporal. En esta última, una traslación temporal en el marco móvil requiere trasladar también las filas por el desplazamiento característico redondeado. El error de una fila desaparece por la aproximación uniforme y el módulo de los campos. En la composición se usan los premios con $-\infty$ y se localiza primero el punto intermedio antes de pasar al límite.

Tomamos una subsucesión convergente también en $\rho$. Para cada $t>0$ fijo el núcleo $D_t$ de [identificación §1](#capitulo-29) correspondiente al límite coincide en ley con el límite de una losa del mismo modelo de duración física $S=Tt$, con factores $\sigma,\tau$ y variables $x,y$ en unidades $\tau S^{2/3}$. Se toma $S\to\infty$ a $t$ fijo. Basta probar (Par), (Est) y (Tubos) para cualquier límite $P$ de tales losas unitarias con las mismas constantes. Este orden de límites da uniformidad en la familia de núcleos del límite continuo sin postular autosimilitud de $A$.

### 2. La parábola corregida en cuadrados lejanos

Sea $x=a+x_0$, $y=b+y_0$ con $0\le x_0,y_0\le1$ y $m=b-a$. Para $a,b$ fijos se cambia la pendiente en la losa de duración $S$ a $\rho_*$ dada por
$$
              v'(\rho_*)=c+\tau m S^{-1/3}.
$$
Existe para $S$ suficientemente grande y queda en una ampliación compacta fija de $K$. Escribiendo $d=\rho_*-\rho$, por [curvatura](manuscrito_equilibrio.md#capitulo-22),
$$
 d=\tau m S^{-1/3}/v''(\rho)+o(S^{-1/3}).
$$
Por las definiciones y las identidades de las unidades, el término que se suma al centrado nuevo para obtener el original, en unidades de $\sigma S^{1/3}$, es
$$
 \frac{S(v(\rho_*)-v(\rho))-d(j-i)}{\sigma S^{1/3}}
               =-m^2-2m(y_0-x_0)+o(1).
$$
El resto tiende a cero uniformemente sobre el cuadrado para cada $a,b$ fijos. En las coordenadas de la nueva característica los dos extremos, tras trasladar las filas por $\lfloor \tau S^{2/3}a\rfloor$, están en un compacto fijo **independiente** de $a,b$. El factor $\sigma$ en el denominador sigue siendo el original. Por [G, §§14.1–14.2](../../notas/G/OSBD_RepQ_mejora_polinomica.md) las interpolaciones allí son ajustadas y sus supremos tienen momentos uniformes de todos los órdenes en el compacto. Alternativamente, para pasar a los momentos del límite basta volver a extraer en las nuevas coordenadas y usar la aproximación en probabilidad y los momentos de sus interpolaciones.

Al sumar $(x-y)^2$ queda sólo $(y_0-x_0)^2$ además del campo con el nuevo centrado en ese compacto. Se prueba (Par) con constantes independientes de $a,b$. No se ha usado un resto de Taylor uniforme para $m$ arbitrariamente grande antes del límite.

### 3. El equilibrio de entrada en la losa

Sea $|u|\le1$. Se toma, independientemente de los relojes futuros, el equilibrio ordinario $\mu_{\rho'}$ de [A](../../notas/A/OSBD_integrabilidad_bulk.md), con ancla $h_0(0)=0$, donde
$$
         \rho'=\rho-\frac{2u\sigma}{\tau S^{1/3}} .
$$
En las coordenadas $x_i=i/(\tau S^{2/3})$ su entrada es
$$
 F_S(x_i)=\frac{h_i(0)+\rho i}{\sigma S^{1/3}}
      =\frac{h_i(0)+\rho'i}{\sigma S^{1/3}}+2u x_i .
$$
Por (IB) con pendientes móviles, continuidad de $\chi$ y $\chi\tau/\sigma^2=2$, converge en ley en compactos a $\beta+2u\,\mathrm{id}$, independientemente de $P$. Las partes no enteras de las escalas espaciales se absorben por interpolación y ajuste.

Para $j=\lfloor cS+\tau S^{2/3} y\rfloor$ escribamos
$$
 V_S(y)=\frac{h_j(S)+\rho j-Sv(\rho)}{\sigma S^{1/3}}
       =\max_i\left\{F_S(x_i)+
        \frac{H_{0,S}(i,j)+\rho(j-i)-Sv(\rho)}{\sigma S^{1/3}}\right\}.
$$
La igualdad es la representación de la evolución con un corte, manteniendo $-\infty$ en accesos ausentes. Para un número fijo de destinos en un compacto la lista de $V_S(y)$ converge en ley a la de $P(\beta+2u\,\mathrm{id})(y)$. Justificamos el recorte en esta afirmación.

* Cada $V_S(y)$ tiene momentos de todo orden uniformes allí. A la pendiente $\rho'$ usamos (Transporte) de [varianza §5.2](manuscrito_equilibrio.md#capitulo-1) para la característica y (EspP) para el desplazamiento adicional $j-Sv'(\rho')=O_K((1+|y|)S^{2/3})$. El centrado determinista que resta es acotado por (CU) y la definición de $\rho'$.
* El argumento de [curvatura §2](manuscrito_equilibrio.md#capitulo-22) sirve con constantes modificadas. En el premio se cambia la pendiente a $\rho\pm C S^{-1/3}$, con signo opuesto al de $i$ y $C$ grande fijo. En efecto, para $\lambda$ igual a una de las dos diferencias de pendiente,
$$
 H_{0,S}(i,j)+\rho(j-i)-Sv(\rho)
 \le W_S^j(\rho+\lambda)-Sv(\rho+\lambda)
        +S[v(\rho+\lambda)-v(\rho)]-\lambda(j-i).
$$
   El último par de términos dividido por $\sigma S^{1/3}$ es a lo sumo $C_{K,y,C}-6|x_i|$ para $C$ suficientemente grande. La parte positiva del máximo centrado libre y dividido por $\sigma S^{1/3}$ tiene cola exponencial uniforme por (PresionFinal) y supermultiplicatividad a parámetro $S^{-1/3}$. Por (EspP) y encadenamiento en coronas diádicas, con excepción de probabilidad $\le C_p L^{-p}$ para cada $p>0$, la parte centrada de $F_S$ tiene módulo a lo sumo $|x_i|$ para todo $|x_i|>L$. Así todos los candidatos exteriores están por debajo de $-L$ salvo errores del mismo orden, y $V_S(y)\ge-L$ salvo tales errores.
* En el compacto recortado hay acceso simultáneo con probabilidad tendiente a uno. La convergencia conjunta del perfil y de las interpolaciones de la losa, y la densidad de las mallas dan la convergencia de los máximos restringidos. Se hace crecer $L$, usando también (Global) en el límite. Los momentos anteriores dan integrabilidad uniforme para las medias.

Por estacionariedad espacial y temporal de los gradientes bajo $\mu_{\rho'}$, (IB) da que los incrementos de $V_S$ convergen conjuntamente a los del mismo tipo de entrada, con deriva $2u$. Para la media en $y=0$,
$$
 \begin{aligned}
 \mathbb E V_S(0)
 &=\frac{S(v(\rho')-v(\rho))-(\rho'-\rho)\lfloor cS\rfloor}
             {\sigma S^{1/3}}\\
 &=\frac{2\sigma v''(\rho)}{\tau^2}u^2+o(1)
 =u^2+o(1).
 \end{aligned}
$$
Se usó el desarrollo cuadrático localmente uniforme ya demostrado a partir de (IBcuantitativo). Queda comprobada (Est), incluso con invariancia de los incrementos para las derivas consideradas.

### 4. Copias de la losa del modelo

Verificaremos (Copias) de [referencia §3](#capitulo-30) con $P$ en lugar de $R_1$. Fijemos $D$ grande y una lista finita de destinos $\mathcal Y$. Para cada $y\in\mathcal Y$, en el modelo de duración $S$ conservamos las marcas $(i,w)$ del tubo determinista
$$
           0\le w\le S,\qquad
           |i-cw-\tau S^{2/3} y|\le D\tau S^{2/3}
$$
y remuestreamos todas las otras de la losa de manera independiente, con una fuente privada para cada $y$. Se conserva la ley de la losa y se obtiene independencia conjunta entre las subfamilias separadas por más de $2D$ en las coordenadas reescaladas.

Para el destino $j=\lfloor cS+\tau S^{2/3}y\rfloor$ y cada uno de los dos orígenes $i_\pm=\lfloor\tau S^{2/3}(y\pm D/4)\rfloor$, se aplica (Tubo) de [anticoncentración §1](manuscrito_equilibrio.md#capitulo-6) **cambiando la característica**. Se toma la pendiente $\rho_\pm$ tal que $v'(\rho_\pm)=(j-i_\pm)/S$. Para $D$ fijo y $S$ grande queda en la misma ampliación interior. Tras trasladar al origen correspondiente, el par está exactamente en su característica. Se aplica (Tubo) con radio $(D\tau/3)S^{2/3}$. Las condiciones de ese lema son uniformes aquí, puesto que la separación respecto de la característica nueva es cero, $\tau$ está separada de cero y de infinito y $D$ se fija antes de $S\to\infty$. La recta de cada par dista del eje del tubo determinista a lo sumo $(D\tau/4)S^{2/3}+1$. Por tanto hay acceso y sendas óptimas en el tubo, en ambos ambientes, salvo probabilidad con límite superior $\le C_pD^{-p}$ para todo $p>0$.

Para cada origen intermedio hay acceso, pues se puede esperar en él a que llegue la trayectoria desde el origen inferior y seguirla. Se le toma una óptima, se la agrega a las dos extremas y se ordenan las tres posiciones en cada instante. En cada marca de fila $i$ sólo se puede avanzar desde $i-1$ a $i$, y cada camino cobra si y sólo si está en $i$ inmediatamente después de la marca. Las listas ordenadas son por tanto trayectorias admisibles y la suma de los premios se conserva. Por optimalidad de las tres originales, la mediana es óptima desde el origen intermedio y queda entre las dos extremas originales en cada instante. Así se puede restringir al tubo simultáneamente para todos esos orígenes. En la restricción sólo se usan las marcas mantenidas, incluidas las marcas de llegada. Los premios restringidos de ambos ambientes son idénticos.

Tomamos un límite conjunto de las losas original y remuestreadas, posible por ajuste marginal. La independencia entre subfamilias separadas se conserva. Para cada destino la igualdad de secciones en el límite tiene probabilidad al menos $1-C_pD^{-p}$ por Portmanteau. En detalle, las diferencias de las interpolaciones en el compacto son de supremo menor que cualquier $\eta>0$ salvo el fallo anterior y un error $o(1)$, por la aproximación a los premios originales. Se pasa al abierto donde el supremo es $>\eta$ y después se hace $\eta\downarrow0$. Esto da (Copias) con constantes independientes del número de destinos. La extracción puede depender de la lista y de $D$ como lo permite (Tubos). Se agrega un browniano de entrada independiente de todo. Para $\xi_y$ se usa la copia completa del destino $y$, calculando la corriente con las entradas $|x-y|\le D/4$ y truncando entre $\pm D$. (Recorte) de §2 de identificación a radio $D/4$ y (Copias) dan (Tubos), excluyendo también $|X(y)|\ge D/4$ para asegurar la inactividad del truncamiento menor. Esta última excepción tiene el mismo costo por los momentos de la corriente. Para $D$ acotado basta aumentar las constantes.

### 5. Conclusión

Hemos comprobado las propiedades de la ley del modelo de [identificación](#capitulo-29), con uniformidad para las duraciones reescaladas de cada campo subsecuencial. Por [referencia](#capitulo-30) y el criterio (Transicion) y su §6, cada uno de esos campos tiene la ley del paisaje dirigido. Por ajuste, esto implica (Paisaje). Si la convergencia fallase uniformemente en un compacto interior de pendientes, se elegirían tiempos y pendientes testigos y se volvería a extraer, con la misma conclusión, una contradicción. El resultado es una implicación de (CU).

<a id="capitulo-32"></a>

## 32 · De la identificación a las leyes de altura y de caminos

[Nota original](paisaje/consecuencias.md) · [Índice](#índice-de-la-demostración)

Se usa (Paisaje) de [OSBD](#capitulo-31), por tanto se mantiene (CU). Los factores $\sigma,\tau$ son los de esa nota. Se permite cualquier sucesión $\rho=\rho_T\in K\Subset I$, con $c=v'(\rho)$, incluso al variar el entero observado para elegir la dirección exacta $(k-1)/T$. Escribimos $\mathcal L$ para un único paisaje dirigido y $\mathcal A_2$ para el proceso Airy$_2$ en la convención de [MQR, ecuación (4.14)](https://arxiv.org/pdf/1701.00018). Todas las convergencias de campos mencionadas son locales uniformes en distribución tras interpolación, en compactos internos de los tiempos especificados.

### 1. Semilla, forma y varianza puntual

En el tiempo $T$ y con $n=\lfloor cT+\tau T^{2/3}y\rfloor$, como procesos en $y$,
$$
 \begin{aligned}
 \frac{H^+(T,n)+\rho n-Tv(\rho)}{\sigma T^{1/3}}
       &\Longrightarrow \mathcal A_2(y)-y^2,\\
 \frac{H^+(T,n)-Tg(n/T)}{\sigma T^{1/3}}
       &\Longrightarrow \mathcal A_2(y).
 \end{aligned}
 \tag{Airy}
$$
La primera convergencia es la sección $(0,0;y,1)$ de (Paisaje), usando la ley de esa sección de [MQR](https://arxiv.org/pdf/1701.00018). La segunda sigue de $g'(c)=-\rho$, $g''(c)=-1/v''(\rho)$ y $\tau^2=2\sigma v''(\rho)$, por [curvatura](manuscrito_equilibrio.md#capitulo-22). La continuidad de la segunda derivada da el resto uniforme. La versión a varias duraciones $Tt$, $t>0$, con el centrado por la tangente y el denominador fijo $\sigma T^{1/3}$, tiene límite conjunto $\mathcal L(0,0;y,t)$.

En particular, si $c=(k-1)/T\in v'(K)$ y $\rho=(v')^{-1}(c)$,
$$
       \frac{H^+(T,k-1)-Tg(c)}{\sigma T^{1/3}}
                   \Longrightarrow \mathrm{TW}_{\rm GUE}.
 \tag{GUE}
$$
El mismo resultado vale con $c$ prefijado y $k-1=\lfloor cT\rfloor$, y con $H$ condicionado a acceso. La marginal puntual se identifica por [DOV, §§2 y 10](https://arxiv.org/pdf/1812.00309). Para cada orden finito hay convergencia de momentos conjuntos de listas puntuales en (Airy) y (GUE). En efecto, la cota superior de momentos centrados usa (PresionFinal) y la inferior [F, (Pu)](../../notas/F/OSBD_Bernstein_apertura.md), como en [anticoncentración §1](manuscrito_equilibrio.md#capitulo-6). Los fallos de acceso tienen probabilidad exponencialmente pequeña en los compactos interiores y $H^+$ vale cero allí. En particular,
$$
 \begin{aligned}
  \mathbb E H^+(T,k-1)&=Tg(c)+\sigma T^{1/3}\mathbb E\mathrm{TW}_{\rm GUE}+o_K(T^{1/3}),\\
  \operatorname{Var}H^+(T,k-1)&=\sigma^2 T^{2/3}\operatorname{Var}\mathrm{TW}_{\rm GUE}+o_K(T^{2/3})
 \end{aligned}
$$
en la dirección exacta. A nivel de distribuciones la uniformidad incluye uniformidad en el umbral en (GUE), por continuidad de la función de distribución y compacidad de las pendientes.

### 2. Evoluciones desde perfiles iniciales en la misma realización

En el corte inicial cero, para $x_i=i/(\tau T^{2/3})$ tomamos las entradas
$$
                f_T(x_i)=\frac{h_i(0)+\rho i}{\sigma T^{1/3}}
$$
con interpolación lineal. Se suponen reales. Se admite una lista finita conjuntamente independiente de los relojes futuros y con convergencia conjunta a perfiles continuos $f$ en $C_{\rm loc}$. Pedimos además
$$
             f_T(x_i)\le C |x_i|+Z_T\quad\text{para todo }i
 \tag{Lineal}
$$
para $C$ determinista y $Z_T$ ajustado. Entonces conjuntamente con la restricción de (Paisaje) a $0\le s<t$ se tiene para $t>0$, $j=\lfloor cTt+\tau T^{2/3} y\rfloor$,
$$
 \frac{h_j(Tt)+\rho j-Tt v(\rho)}{\sigma T^{1/3}}
             \Longrightarrow
    \mathfrak h_f(t,y)=\sup_x\{f(x)+\mathcal L(x,0;y,t)\}.
 \tag{Perfiles}
$$
El paisaje futuro es independiente de la lista de entradas y común a todas. Para incluir un pasado independiente se puede completar el ambiente con relojes nuevos a tiempos negativos, independientes de la lista y del futuro. Si el perfil se construye con el pasado original, no se hace esa afirmación sobre él. Se pueden agregar entradas de soporte finito no vacío. Para cada punto prefijado $(x,a)$ del dato reescalado se toma $i=\lfloor\tau T^{2/3}x\rfloor$ y $h_i(0)=-\rho i+\sigma T^{1/3}a+o(T^{1/3})$. Se conserva $-\infty$ fuera del soporte y en las conexiones inaccesibles dentro del máximo.

**Recorte uniforme.** Fijemos $|y|\le A$, $d\le t\le D$ con $d>0$. Hay una variable $W_T$ con momentos de todo orden acotados uniformemente en $T$ grande tal que para todo $i$ y todos esos $t,y$,
$$
  \frac{H_{0,Tt}(i,j)+\rho(j-i)-Tt v(\rho)}{\sigma T^{1/3}}
                   \le W_T-(C+1)|x_i|.
 \tag{Libre}
$$
Aplicamos (Trayecto) de [coronas §1](manuscrito_equilibrio.md#capitulo-11) en la losa de longitud $DT$, con las pendientes $\rho+\lambda$ para $\lambda=\pm a T^{-1/3}$. En esos marcos los destinos están a distancia $O_{A,D,a,K}(T^{2/3})$ de su característica respectiva por (CU). Se usa sólo el término positivo de (Trayecto). Para volver al centrado original se agrega $[Tt(v(\rho+\lambda)-v(\rho))-\lambda(j-i)]/(\sigma T^{1/3})$, a lo sumo $C_{A,D,a,K}-a\tau |x_i|/\sigma$ tomando el signo opuesto al de $i$. Se fija $a$ suficientemente grande. Esto da (Libre), con valor $-\infty$ sin acceso.

En la fila $i=0$ hay un candidato cuyo ínfimo en el compacto es ajustado inferiormente, por (Paisaje), acceso simultáneo y ajuste de $f_T(0)$. Por (Lineal) y (Libre), se puede recortar entonces el máximo a un compacto inicial determinista, con fallo arbitrariamente pequeño uniformemente en la lista. La misma prueba localiza todos los candidatos a una distancia vertical reescalada acotada del máximo. En el límite $f$ tiene una envolvente de la misma forma, como se ve extrayendo conjuntamente $Z_T$. La cota parabólica del paisaje en el infinito, uniforme para los tiempos y destinos de ese compacto, se obtiene de [DOV, proposición 10.6](https://arxiv.org/pdf/1812.00309) aplicándola en cajas de radio entero $l$ creciente con umbral $l^{1/4}$ y sumando las excepciones. Luego se puede recortar también el máximo límite. En compactos, la continuidad del máximo, la convergencia conjunta de las entradas y del ambiente, y la densidad de las mallas prueban (Perfiles). En particular las expresiones discretas originales se aproximan localmente por las mismas operaciones con las interpolaciones continuas de los núcleos.

Dos casos especiales son los siguientes.

* Para $h_i(0)=-\rho i$ o un redondeo de error uniformemente acotado, $f=0$. El límite en $t=1$ es $2^{1/3}\mathcal A_1(2^{-2/3}y)$ por [MQR, (4.15)](https://arxiv.org/pdf/1701.00018). En cero tiene distribución $F_{\rm GOE}(4^{1/3}s)$ en el umbral $s$, pues es el supremo de $\mathcal A_2(x)-x^2$ por la sección de origen variable del paisaje y la [fórmula de Johansson, expuesta en Quastel y Remenik](https://arxiv.org/pdf/1111.2565). La entrada horizontal en las alturas originales corresponde a $\rho=0$ si está en $I$.
* Para $\mu_\rho$ ordinaria en la recta, con ancla $h_0(0)=0$, se tiene $f=\beta$ por (IB). En (Lineal) se puede usar $C=1$ y $Z_T$ con todos los momentos uniformes por (EspP), aplicando el máximo de los incrementos en ventanas diádicas como en [curvatura §2](manuscrito_equilibrio.md#capitulo-22). En $t=1,y=0$ resulta
$$
   \mathfrak h_\beta(1,0)
    \ \overset{\rm ley}=\sup_x(\sqrt2 B(x)+\mathcal A_2(x)-x^2)
    \ \overset{\rm ley}=\mathrm{BR}
 \tag{BR}
$$
   con procesos independientes en el supremo y la ley de Baik–Rains por [Chhita, Ferrari y Spohn, corolario 2.3](https://arxiv.org/pdf/1611.06690). Para la sección de origen variable se puede usar [MQR, ejemplo 4.17](https://arxiv.org/pdf/1701.00018), o la inversión de DOV, lema 10.2, reflejando $x$ en todo el supremo.

En ambos casos convergen los momentos de cualquier orden fijo en listas finitas de puntos. Para el equilibrio se usa (Transporte) y (EspP) como en [OSBD §3](#capitulo-31). Para la entrada afín con posible redondeo, (Libre) controla por arriba, y por abajo se usa el puente desde cero con [F, (Pu)] donde hay acceso. Si falla ese acceso se usa el candidato vertical desde $j$, que pierde a lo sumo $O(T^{2/3})$ en unidades de altura reescalada en ese evento exponencialmente raro.

### 3. Origen estacionario y covarianzas

Sea $\mathcal Z$ el punto de máximo del proceso en (BR). Es casi seguramente único. Para dos intervalos compactos disjuntos separados por una distancia positiva, condicionar en la otra función, $\mathcal A_2(x)-x^2$, y en los incrementos de $\beta$ interiores a ambos intervalos deja la diferencia de sus máximos con una componente gaussiana independiente de varianza positiva del hueco. El ancla desaparece en la diferencia. Se concluye por una lista numerable de intervalos racionales y existencia de máximo. La parábola, los momentos en cuadrados y los máximos brownianos dan momentos de todo orden de $\mathcal Z$. Su ley es simétrica por reflexión del proceso Airy$_2$, o por [MQR, teorema 4.5(v) y (4.14)](https://arxiv.org/pdf/1701.00018).

Sea $I_0$ el origen de cualquier óptimo estacionario para el destino $\lfloor cT\rfloor$. Entonces
$$
                   I_0/(\tau T^{2/3})\Longrightarrow\mathcal Z .
$$
Se usa el recorte de §2 y la unicidad casi segura del máximo límite. La ley de la sección de origen variable es la de $\mathcal A_2(x)-x^2$, por inversión y reflexión. Convergen los momentos por (OriM) de [G](../../notas/G/OSBD_RepQ_mejora_polinomica.md) o por (Libre), (Lineal) y los momentos del candidato óptimo. Para cualquier punto fijo $(t,y)$, $t>0$, el origen reescalado converge en ley a $y+t^{2/3}\mathcal Z$ por traslación, estacionariedad de incrementos y escala.

Por [corrientes §3, (OrigenVar)](manuscrito_equilibrio.md#capitulo-26), poniendo allí $n=\lceil (Tt)^{2/3}\rceil$ y el corrimiento entero igual a $\lfloor cTt+\tau T^{2/3}y\rfloor-\lfloor cTt\rfloor$, y usando $\chi\tau/\sigma^2=2$, se obtiene
$$
       \mathcal V(t,y):=\operatorname{Var}\mathfrak h_\beta(t,y)
                =2\,\mathbb E|y+t^{2/3}\mathcal Z|,
                    \qquad t\ge0.
 \tag{Variograma}
$$
Para $t=0$ se entiende la entrada. En particular $\operatorname{Var}\mathrm{BR}=2\mathbb E|\mathcal Z|$. En sentido de distribuciones en $y$, $\partial_y^2\mathcal V$ es cuatro veces la ley de $-t^{2/3}\mathcal Z$.

Para $0\le s\le t$,
$$
  \operatorname{Cov}(\mathfrak h_\beta(s,x),\mathfrak h_\beta(t,y))
  =\tfrac12\big[\mathcal V(s,x)+\mathcal V(t,y)-
                                     \mathcal V(t-s,y-x)\big].
$$
En efecto, al restar el valor en el primer punto, reanclar y trasladar, la entrada en ese tiempo tiene la ley de $\beta$ y es independiente del ambiente futuro. Para $t=s$ basta la estacionariedad de los incrementos. La fórmula vale también como límite de las covarianzas de OSBD normalizadas por $\sigma^2 T^{2/3}$. En la característica el resultado es $\tfrac12\operatorname{Var}(\mathrm{BR})(s^{2/3}+t^{2/3}-(t-s)^{2/3})$. La gaussianidad espacial de la ley anclada no se ha extendido al proceso temporal.

### 4. Trayectorias óptimas y casi óptimas

Fijemos extremos deterministas $(x,s),(y,t)$, $s<t$, en las coordenadas de (Paisaje). Sean $\pi_T$ trayectorias de OSBD entre las correspondientes filas tales que su pérdida respecto del premio óptimo, dividida por $\sigma T^{1/3}$, tienda a cero en probabilidad. En falta de acceso, de probabilidad tendiente a cero, se interpola linealmente entre los extremos. Cualquier otra elección auxiliar medible da el mismo límite en ley. Para $s\le u\le t$ escribimos
$$
                 z_T(u)=\frac{\pi_T(Tu)-cTu}{\tau T^{2/3}}.
$$
Se tiene, conjuntamente con (Paisaje),
$$
                     z_T\Longrightarrow \Pi_{x,s;y,t}
 \tag{Geodesica}
$$
en norma uniforme tras interpolación, donde $\Pi$ es la geodésica entre esos puntos del mismo paisaje. Se permite cualquier selección medible y una lista finita de pares. En particular para dos selecciones de los mismos extremos su distancia uniforme reescalada tiende a cero en probabilidad.

**Ajuste.** En el evento de acceso se aplican las estimaciones de premios que siguen. A la trayectoria se le suma el mismo centrado afín que al premio en (Paisaje). Su premio en unidades de altura reescalada está acotado inferiormente por $-M_T$ con $M_T\ge1$ ajustado. (Trayecto) de [coronas §1](manuscrito_equilibrio.md#capitulo-11) en toda la losa acota entonces por otra variable ajustada el diámetro de $z_T$. El centro del sistema transversal de esa nota se toma en la fila inicial, con un corrimiento reescalado acotado respecto del marco de aquí. En un subintervalo $[u,v]\subset[s,t]$ se acotan por arriba los dos tramos complementarios mediante el término positivo de (Trayecto), usando sus extremos ya acotados. El premio centrado en el subintervalo queda así acotado inferiormente por el negativo de una variable ajustada común. Aplicando ahora también la penalización de (Trayecto) en él, hay $B_T$ ajustado tal que
$$
              \operatorname{osc}_{[u,v]} z_T
                 \le B_T (v-u+1/T)^{1/3}
$$
simultáneamente para todos esos intervalos, con constantes que pueden depender de los extremos fijos. Por ello la interpolación en una malla determinista de paso a lo sumo $1/T$ da una familia ajustada y a distancia uniforme tendiente a cero en probabilidad de la trayectoria reescalada.

**Identificación.** En cualquier partición fija del intervalo la suma de los premios óptimos entre posiciones sucesivas del camino está entre el premio del camino y el óptimo total. El centrado se suma exactamente. Pasando a cualquier límite conjunto de los campos y los caminos, la continuidad de la evaluación, la aproximación uniforme en compactos y el ajuste de las posiciones dan igualdad de la suma con $\mathcal L(x,s;y,t)$. Esto vale simultáneamente en una colección densa numerable de particiones y por continuidad en todas. La trayectoria límite es entonces una geodésica en el sentido de [DOV, §12](https://arxiv.org/pdf/1812.00309), única casi seguramente para cada par determinista por su teorema 1.7. Así se determina la ley conjunta en (Geodesica). Se puede elegir la geodésica mediblemente por la unicidad en el espacio de caminos continuos, o recuperarla en una malla densa por los maximizadores intermedios. La convergencia para dos selecciones se sigue aplicando la misma prueba conjuntamente y usando la unicidad sólo en esa lista finita.

Las conclusiones de §§1–4 son para las direcciones cubiertas por (CU). Ninguna deduce esa hipótesis de la identificación del límite.

<a id="capitulo-33"></a>

## 33 · Varios equilibrios y la ley de la primera discrepancia

[Nota original](paisaje/horizonte.md) · [Índice](#índice-de-la-demostración)

En este archivo se deducen resultados de (Paisaje) y (IB) bajo (CU), en dirección $c=v'(\rho)$, localmente uniformes para $\rho\in K\Subset I$. El paso a una igualdad *exacta* necesita (SinParCercano) y una propiedad de los solapamientos del paisaje. La convergencia de las alturas por sí sola podría dejar discrepancias de masa microscópica en las zonas de coincidencia.

### 1. El horizonte estacionario

Usamos los equilibrios ordinarios simultáneos de [A, §3.2](../../notas/A/OSBD_integrabilidad_bulk.md), con los mismos relojes, anclando cada perfil en cero en el instante de observación. Para una lista fija $\xi_1<\cdots<\xi_k$ consideramos las pendientes
$$
 \rho_\xi=\rho-\frac{2\sigma\,\xi}{\tau T^{1/3}},
 \qquad
 F^T_\xi\!\left(\frac{i}{\tau T^{2/3}}\right)
    =\frac{h_i^{\rho_\xi}(0)-h_0^{\rho_\xi}(0)+\rho i}
                 {\sigma T^{1/3}},
$$
con las unidades de [OSBD](#capitulo-31). El orden de $\xi$ es el opuesto al de las pendientes. Entonces
$$
      (F^T_{\xi_1},\ldots,F^T_{\xi_k})
             \Longrightarrow (G_{\xi_1},\ldots,G_{\xi_k})
                \quad\text{en } C_{\rm loc}(\mathbb R)^k ,
 \tag{Horizonte}
$$
donde $G$ es el horizonte estacionario de [Busani, Seppäläinen y Sorensen, en adelante BSS, §2.4 y definición D.1](https://arxiv.org/pdf/2203.13242). La convergencia incluye las evoluciones a tiempos positivos por los mismos relojes hacia las del paisaje dirigido común e independiente de la lista inicial, en el sentido de [consecuencias §2](#capitulo-32).

En efecto, por (IB) hay ajuste conjunto y cada marginal límite es un browniano bilateral de varianza 2 con deriva $2\xi$. La envolvente (Lineal) se verifica con mayor constante para esa lista por (EspP). El equilibrio conjunto es estacionario en tiempo y en espacio, y la lista inicial es independiente de los relojes futuros. Así, al evolucionar por cualquier tiempo fijo $t>0$ en la escala del paisaje y volver a anclar en la fila $\lfloor cTt\rfloor$, se recupera en ley la lista inicial, salvo el redondeo de a lo sumo una fila en los argumentos. La diferencia desaparece en compactos por ajuste o por los momentos locales a orden alto. Por (Perfiles) toda ley subsecuencial de la lista es invariante para la evolución común del punto fijo KPZ seguida de reanclaje. Sus perfiles tienen a ambos infinitos pendiente asintótica $2\xi$, luego verifican (2.4) de BSS. Por la parte de atracción de su teorema 2.1, al evolucionar esa lista y una de horizonte estacionario en el mismo paisaje independiente, tras reanclar coinciden en cualquier compacto con probabilidad tendiente a uno al crecer el tiempo. Ambas listas conservan sus leyes, por lo que las leyes son iguales. Esto prueba (Horizonte).

La afirmación admite $\xi_i^T\to\xi_i$ con límites distintos por el mismo argumento. Si algunos límites coinciden, la diferencia en norma uniforme sobre un compacto de dos perfiles de esos índices tiene primera norma que tiende a cero por orden de los gradientes. En efecto, se acota por la diferencia de incrementos sobre todo el compacto ampliado para incluir el ancla, cuya esperanza es el doble de la distancia de índices por la longitud, salvo redondeo. No hace falta aquí una topología de Skorokhod en $\xi$.

### 2. Un óptimo hasta un destino desde un perfil de equilibrio

Fijemos una duración reescalada $S>0$, con tiempo físico $ST$, y destinos de coordenadas transversales fijas $y$ en el corte $S$. Desde el perfil inicial $F^T_\xi$, se elige el camino inferior que da el máximo para cada destino. Las curvas, en coordenadas $(i-cTu)/(\tau T^{2/3})$, $0\le u\le S$, convergen junto con la lista del §1 y el ambiente futuro a las curvas maximizadoras desde $G_\xi$ hasta esos destinos. Esto vale para cualquier lista finita determinista de índices y destinos, incluidos destinos deterministas que convergen a los indicados, por continuidad de la evaluación en compactos.

Para verificarlo, el recorte (Libre) y el test en cero de [consecuencias §2](#capitulo-32) localizan los puntos de partida y dan ajuste inferior de los premios de cada trayectoria **sin** la entrada, ya que ésta es ajustada en compactos. La prueba de ajuste y de las identidades en particiones de (Geodesica) se aplica sin cambiar, ahora con el valor inicial sumado una sola vez. En cualquier límite se obtiene una geodésica que maximiza desde el perfil dado. Es casi seguramente única para cada una de las consultas. En efecto, en el corte inicial y en cada corte racional intermedio, el perfil de esa pendiente reanclado es de ley browniana con deriva e independiente del paisaje posterior. El punto maximizador en ese corte es único por el argumento de dos intervalos con un incremento gaussiano independiente en el hueco de [consecuencias §3](#capitulo-32). Toda curva óptima debe pasar por esos puntos por composición. La continuidad fija la curva completa. Este razonamiento evita exigir unicidad entre todos los posibles pares de puntos aleatorios del paisaje.

El origen de esa curva en el corte cero tiene ley
$$
                y+\xi S+S^{2/3}\mathcal Z ,
 \tag{Origen}
$$
donde $\mathcal Z$ es el maximizador de (BR) de [consecuencias](#capitulo-32). Se completa el cuadrado en $2\xi x-(x-y)^2/S$ y se aplican cizalla, traslación y escala al campo corregido y al browniano reanclado. Sólo se afirma la ley marginal de cada origen.

### 3. Recuperar el átomo de coincidencia

Para $\xi<\eta$ y $a<b$ definimos el evento
$$
 E^T=\{F^T_\eta(b_T)-F^T_\eta(a_T)
               =F^T_\xi(b_T)-F^T_\xi(a_T)\},
$$
donde $a_T,b_T$ son puntos deterministas de la malla convergentes a $a,b$. Por orden de los gradientes es la igualdad de todos los gradientes entre los dos sitios. El resultado es la convergencia conjunta
$$
            (F^T,\mathbf1_{E^T})\Longrightarrow
               (G,\mathbf1_{\{(G_\eta-G_\xi)(b)=(G_\eta-G_\xi)(a)\}})
 \tag{Atomo}
$$
para las listas del §1, incluyendo simultáneamente cualquier cantidad finita de tales indicadores con separaciones límite positivas en ambos parámetros.

**Traslado al corte final.** Llevamos la observación al corte de duración $S$ de §2, reanclando en la fila $\lfloor cTS\rfloor$. Las filas finales para $a_T,b_T$ se obtienen sumando ese mismo entero, de modo que el evento conserva exactamente su ley conjunta con los perfiles. Escribimos $h_\xi,h_\eta$ para las dos salidas continuas sin reanclar a tiempo $S$, y $D=h_\eta-h_\xi$, no decreciente por orden en el modelo y paso al límite. Podemos tomar un límite conjunto incluyendo las curvas de §2 y el indicador, que denotaremos $I$. Se cumple
$$
                       I=1\quad\Longrightarrow\quad D(b)=D(a)
$$
por continuidad de la evaluación, pues la igualdad se conserva al reescalar. El punto es excluir $I=0$ en ese átomo.

**Cruce interior.** Sea $p_{\xi,y}$ la geodésica desde $G_\xi$ hasta $y$ en tiempo $S$. Si
$$
                        p_{\xi,b}(0)<p_{\eta,a}(0),
 \tag{OrdenInicial}
$$
las dos curvas se encuentran en algún tiempo interior por sus valores finales $b>a$. Al intercambiar sus colas en ese punto se obtiene una candidata de índice $\xi$ hasta $a$ y otra de índice $\eta$ hasta $b$. La suma de sus premios con entradas es $h_\xi(b)+h_\eta(a)$. En efecto se usan los valores del núcleo a ambos lados del encuentro, y la aditividad en las dos geodésicas originales. Si $D(a)=D(b)$ esa suma vale $h_\xi(a)+h_\eta(b)$, la suma de los dos máximos nuevos. Ambas concatenaciones son entonces óptimas. La igualdad en el corte garantiza que son geodésicas por composición y por optimalidad de los trozos. Por unicidad en §2, son $p_{\xi,a}$ y $p_{\eta,b}$. En particular **estas dos curvas exteriores se encuentran** en un punto interior.

Por [Dauvergne, *The 27 geodesic networks in the directed landscape*, lemas 3.3(2) y 5.1](https://arxiv.org/pdf/2302.07802), casi seguramente para todas las geodésicas el cierre de los tiempos interiores comunes de coincidencia es un intervalo cuando no es vacío y no puede ser un solo punto. Por continuidad en nuestro caso las curvas exteriores coinciden en un intervalo cerrado $[\alpha S,\beta S]$ con $0<\alpha<\beta<1$ racionales elegibles en una lista numerable. Se usa el resultado simultáneo para todas las geodésicas, ya que sus orígenes son aleatorios.

**El paso a la igualdad discreta.** Si las dos trayectorias exteriores discretas coinciden en un sitio en algún corte, al intercambiar colas se tiene
$$
 h^T_\xi(a_T)+h^T_\eta(b_T)
        \le h^T_\xi(b_T)+h^T_\eta(a_T)
$$
con $h^T$ las salidas en las filas indicadas. La desigualdad inversa vale por orden, luego hay igualdad exacta. En una marca se puede cortar justo antes o justo después, con el cobro en un solo tramo. Por tanto, si el indicador discreto es cero, las trayectorias exteriores son disjuntas en posiciones durante todo el tramo, y permanecen ordenadas porque los saltos son unitarios en una misma fila por marca.

Fijemos una de las parejas $\alpha,\beta$. Para cualquier $\varepsilon>0$, al costo de $\varepsilon$ en probabilidad, se pueden restringir los dos orígenes discretos a una ventana de radio $C(ST)^{2/3}$ y exigir que el premio centrado efectivo del segundo camino en el subintervalo sea al menos $-C(ST)^{1/3}$. Esto sale del recorte y del ajuste de §2, y de (Trayecto) en los dos complementos. La primera trayectoria seleccionada sigue siendo el óptimo inferior cuando se restringe su entrada a esa ventana, en el evento de que su origen pertenezca a ella. La entrada restringida está fijada antes de usar los relojes de la losa. No se condiciona en el éxito del recorte. Así (SinParCercano) de [estabilidad §1](manuscrito_equilibrio.md#capitulo-10), con duración $ST$ y la primera entrada restringida, excluye en el orden $T\to\infty$ y luego $r\downarrow0$ que, siendo el indicador cero, las dos trayectorias estén a distancia uniforme menor que $r$ en coordenadas reescaladas en todo $[\alpha S,\beta S]$, salvo el costo $\varepsilon$. El factor entre las dos unidades de distancia es $\tau/S^{2/3}$, acotado para $S$ fijo. El segundo camino puede ser cualquiera en esa exclusión.

Al pasar al límite conjunto se usa el abierto donde el indicador es cero y la distancia de las curvas es menor que $r$ en el intervalo, absorbiendo la diferencia con las interpolaciones mediante $2r$ en la cota anterior. Al hacer $r\downarrow0$ y $\varepsilon\downarrow0$ se obtiene
$$
 \mathbb P\{I=0,\ p_{\xi,a}=p_{\eta,b}\text{ en }[\alpha S,\beta S]\}=0 .
$$
Se toma la unión numerable. Por tanto $\mathbb P(I=0,D(a)=D(b))$ está acotada por la probabilidad de fallo de (OrdenInicial). Por (Origen), ésta tiende a cero cuando $S\to\infty$, pues la separación de las dos medias de localización es $(\eta-\xi)S-(b-a)$ y la escala de los errores es $S^{2/3}$. No se necesita independencia de los orígenes. La ley límite conjunta de los perfiles finales reanclados y del indicador se puede fijar primero a lo largo de una subsucesión inicial y, para cada $S$ fijo, extenderla a una ley con caminos por otra extracción. Por estacionariedad aquella ley es siempre la misma. Se puede entonces hacer $S\to\infty$ en la cota para esa ley. Así se obtiene (Atomo), también para listas finitas por unión.

### 4. El conjunto de sitios y la distribución de espera

En el acoplamiento ordinario de $\rho,\rho+\delta$ a tiempo fijo, sea
$$
    N=\frac{2\chi(\rho)}{\delta^2},\qquad
    \mathcal D_\delta=\{i/N:\eta_i^{\rho+\delta}>\eta_i^\rho\},
             \qquad J_\delta=\inf\{i\ge1:i/N\in\mathcal D_\delta\}.
$$
Tomamos $T^{1/3}=2\sigma/(\tau\delta)$ en §1. Entonces $\tau T^{2/3}=N$, $\rho_{-1}=\rho+\delta$, $\rho_0=\rho$. La diferencia $F^T_0-F^T_{-1}$ tiene incrementos no negativos y sus incrementos de malla son exactamente las masas de discrepancia divididas por $\sigma T^{1/3}$. Por [BSS, definición D.1 y (D.1)](https://arxiv.org/pdf/2203.13242), el proceso límite de esa diferencia tiene ley
$$
      M(x)-M(0),\qquad M(x)=\sup_{z\le x}\{2W(z)+2z\},
$$
con $W$ un browniano bilateral estándar. En efecto en la definición de la pareja se restan dos brownianos independientes de varianza 2 y derivas 0 y $-2$.

La medida que da masa $(\eta_i^{\rho+\delta}-\eta_i^\rho)/(\sigma T^{1/3})$ en $i/N$ converge vagamente en ley a $dM$, y **conjuntamente**
$$
                    \mathcal D_\delta\Longrightarrow\operatorname{supp}(dM)
 \tag{Soporte}
$$
en la topología de cerrados de Fell, localmente. Para verlo, se usan (Horizonte) y (Atomo) para todos los intervalos racionales redondeados a la malla tomando sus dos pisos. Se pasa a una realización de convergencia casi segura del perfil y de esos indicadores, válida por el producto numerable de espacios polacos y la identificación de cada proyección finita. Los incrementos dan la convergencia de las medidas porque $M$ es continuo. Todo entorno de un punto del soporte contiene un intervalo racional con incremento positivo y por tanto un sitio para todo índice grande. Inversamente, un punto fuera del soporte pertenece al interior de un intervalo racional de incremento nulo que, por (Atomo), queda sin sitios en su interior recortado por un margen fijo arbitrario, eventualmente. Esto excluye todos los límites de sitios en el complemento y demuestra (Soporte).

Como consecuencia, para $x>0$,
$$
     \mathbb P(J_\delta>\lfloor Nx\rfloor)
           \longrightarrow S(x)=\mathbb P(M(x)=M(0))
                =\mathbb E\exp\left(-2\sup_{0\le z\le x}(W(z)+z)\right).
 \tag{Espera}
$$
La primera igualdad límite se obtiene directamente de (Atomo). Para la última, $M(0)/2$ es el supremo de un browniano con deriva $-1$ en el semieje positivo e independiente del futuro, de ley exponencial de tasa 2 por el martingala exponencial parado en un nivel superior y otro inferior, haciendo después tender el inferior a $-\infty$.

Equivalentemente,
$$
 \boxed{\displaystyle
     \frac{\delta^2 J_\delta}{2\chi(\rho)}\Longrightarrow J_*,
         \qquad
     \mathbb E e^{-sJ_*}=\frac{2}{1+\sqrt{1+2s}},\qquad s\ge0 .}
 \tag{Primera}
$$
En efecto $J_*$ es el tiempo en que el browniano estándar con deriva uno alcanza ese nivel exponencial independiente. Para un nivel fijo $a>0$ la transformada es $\exp[-a(\sqrt{1+2s}-1)]$ por parada del martingala exponencial (detener también en tiempo determinista y usar que el tiempo de llegada es finito casi seguramente). Al integrar en $a$ se obtiene (Primera). Si $\Phi,\phi$ son función de distribución y densidad normal estándar,
$$
              S(x)=2(1+x)\Phi(-\sqrt x)-2\sqrt x\,\phi(\sqrt x).
 \tag{Cola}
$$
Por reflexión, la probabilidad de que el máximo de $W(z)+z$ hasta $x$ no supere $a\ge0$ es $\Phi((a-x)/\sqrt x)-e^{2a}\Phi((-a-x)/\sqrt x)$. Se deduce, por ejemplo, inclinando el browniano sin deriva por $\exp(W(x)-x/2)$ y reflejando en el primer cruce de $a$. Integrar contra $2e^{-2a}da$ da respectivamente $2\Phi(-\sqrt x)$ y $2\sqrt x[\phi(\sqrt x)-\sqrt x\Phi(-\sqrt x)]$. Esto prueba (Cola).

Por la cota exponencial uniforme del [Objetivo 1](../prueba_objetivo.md), hay convergencia de todos los momentos positivos y uniformidad en el umbral en (Espera) por continuidad. En especial
$$
     \delta^2\mathbb E J_\delta=\chi(\rho)+o_K(1),\qquad
     \delta^4\operatorname{Var}J_\delta=3\chi(\rho)^2+o_K(1).
$$
Se usó $\mathbb E J_*=1/2$ y $\mathbb E J_*^2=1$, por la transformada. Las probabilidades de (Espera) son ordinarias, desde un sitio fijo.

### 5. Ley de Palm por sitio ocupado

Ponemos $p_\delta=\mathbb P(0\in\mathcal D_\delta)>0$. Es positivo por la media $\delta$ del gradiente de discrepancia. Bajo $\mathbb P^\circ$, la ley condicionada en que el origen sea un sitio ocupado, sea $G_\delta$ la distancia entera al sitio ocupado siguiente. Se trata de Palm por sitio, sin ponderar por la masa. El tamaño de la brecha que contiene al sitio de observación ordinario, asignando el extremo izquierdo a cada brecha, tiene la ley de $G_\delta$ sesgada por longitud. En particular
$$
 p_\delta\mathbb E^\circ G_\delta=1,\qquad
 \mathbb P(J_\delta>m)=p_\delta\mathbb E^\circ (G_\delta-m)_+,\quad m\in\mathbb Z_{\ge0}.
$$
Esto se ve sumando por las posibles distancias del último sitio ocupado a la izquierda, incluyéndose a sí mismo. La cota del Objetivo 1 y estacionariedad descartan el semieje vacío en cualquiera de los sentidos. Condicionada en la longitud ordinaria $l$, la distancia al extremo derecho desde el sitio de observación es uniforme en $\{1,\ldots,l\}$.

Definimos la probabilidad sesgada $Q_\delta$ mediante $dQ_\delta=p_\delta G_\delta\,d\mathbb P^\circ$. Entonces
$$
      G_\delta/N\ \Longrightarrow\ Z^2\quad\text{bajo }Q_\delta,\qquad
                     Z\sim\mathcal N(0,1).
 \tag{Brecha}
$$
Convergen asimismo todos los momentos positivos. En efecto, para $x\ge0$ ponemos $S_\delta(x)=p_\delta\mathbb E^\circ(G_\delta-Nx)_+$. Es la interpolación lineal de las probabilidades anteriores. Converge a $S$, convexa y suave en $x>0$. Por las dos secantes a distancia $h$ y pasando primero al límite y luego $h\downarrow0$,
$$
        N p_\delta\mathbb P^\circ(G_\delta>Nx)=-S'_{\delta,+}(x)
                           \longrightarrow -S'(x).
$$
En particular, para cada $x>0$,
$$
 Q_\delta(G_\delta>Nx)=S_\delta(x)-x S'_{\delta,+}(x)
                   \longrightarrow S(x)-xS'(x)=2\Phi(-\sqrt x).
$$
Para $x$ grande, $Q_\delta(G_\delta>Nx)\le2S_\delta(x/2)$ tiene cola exponencial uniforme. Esto prueba (Brecha). La ley límite conjunta de la longitud ordinaria dividida por $N$ y la posición fraccional en esa brecha es entonces $(Z^2,U)$ con $U$ uniforme independiente en $[0,1]$, pues la longitud sin normalizar diverge en probabilidad. En particular, para $m\ge1$,
$$
       \frac{\mathbb E^\circ G_\delta^m}
            {N^{m-1}\mathbb E^\circ G_\delta}
                   \longrightarrow\mathbb E|Z|^{2m-2}.
$$
Todas estas convergencias son locales uniformes en la pendiente. No presuponen que las distancias sucesivas sean independientes ni se extienden por definición a Palm por evento temporal.

En cambio, sin el sesgo de longitud, $G_\delta/N\to0$ en todas las normas de momento de orden positivo bajo Palm por sitio. En efecto $\liminf Np_\delta\ge-S'(x)$ para todo $x>0$ y $-S'(x)=2\phi(\sqrt x)/\sqrt x-2\Phi(-\sqrt x)$ diverge cuando $x\downarrow0$. Por la última fórmula los momentos de orden $\ge1$ sin sesgo tienden a cero y luego también los menores. Como control de normalización, la ley ordinaria de $J_*$ coincide con $UZ^2$, pues $\int_0^1(1+2su)^{-1/2}\,du=2/(1+\sqrt{1+2s})$.

<a id="capitulo-34"></a>

## 34 · Transporte de discrepancias y espera de la corriente

[Nota original](paisaje/transporte.md) · [Índice](#índice-de-la-demostración)

Conservamos las hipótesis, la ley ordinaria y las notaciones de [horizonte](#capitulo-33). Esta vez observamos también los eventos temporales de discrepancia de salida, como en el [Objetivo 1, §84](../prueba_objetivo.md). Para evitar confundir el tiempo de Euler con la escala del paisaje, ponemos
$$
 N=\frac{2\chi}{\delta^2},\qquad B=\frac{\chi}{\delta}=\sigma\sqrt{N/\tau},
              \qquad t_0=N/c .
$$
Anclamos en el sitio y tiempo cero cada una de las alturas. Para el tiempo físico $s$ definimos
$$
 d_i(s)=h_i^\rho(s)-h_i^{\rho+\delta}(s),\qquad
 F_\delta(x,t)=d_{\lfloor Nx\rfloor}(t_0 t)/B.
$$
La función $d$ es no decreciente en el sitio (sus incrementos son las masas de discrepancia) y no creciente en el tiempo (el tamaño de cada envío es no decreciente en el gradiente). Las dos monotonicidades son simultáneas en el acoplamiento de [A, §3](../../notas/A/OSBD_integrabilidad_bulk.md).

### 1. Comparación sin error vertical

Para $s\ge0$ fijemos un destino $i$ y orígenes óptimos $I_\pm$ en el tiempo cero para las entradas de pendientes $\rho+\delta$ y $\rho$, respectivamente ($+$ significa la mayor pendiente). Comparar los dos máximos usando como candidato en uno el ganador del otro da
$$
                   d_{I_+}(0)\le d_i(s)\le d_{I_-}(0).
 \tag{Entre}
$$
En particular una meseta de $d(0)$ se transmite sin ningún error en su altura a los destinos para los que ambos orígenes caen en ella.

Para $A<\infty$ y $0<\epsilon<1/3$ fijos, salvo probabilidad $O_{A,K,\epsilon,p}(N^{-p})$ para cada $p>0$, se tiene simultáneamente para $|i|\le AN$, $0\le s\le A t_0$,
$$
 d_{\lfloor i-cs-N^{2/3+\epsilon}\rfloor}(0)
       \le d_i(s)
       \le d_{\lceil i-cs+N^{2/3+\epsilon}\rceil}(0).
 \tag{Banda}
$$
En efecto en tiempos físicos enteros $s\ge1$ se aplica [G, (OriM)](../../notas/G/OSBD_RepQ_mejora_polinomica.md) a las dos entradas, con (PresionFinal) a potencia tres. La desviación respecto de $i-s v'(\rho_\pm)$, con $\rho_+=\rho+\delta,\rho_-=\rho$, tiene normas $q$ acotadas por $C_{K,q}s^{2/3}$. La diferencia entre los dos centros es $O_{A,K}(N\delta)=O_{A,K}(\sqrt N)$. Al umbral $N^{2/3+\epsilon}/2$ se une sobre $O_{A,K}(N^2)$ consultas, tomando $q$ suficientemente grande. Se incluye el entero siguiente al último tiempo. Se usa (Entre) y se completan los tiempos intermedios por monotonía en $s$ y luego en $i$. Así no se eligen orígenes condicionados en una época de discrepancia.

### 2. La misma medida transportada

Por [horizonte, §§3–4](#capitulo-33), en $t=0$ el perfil $F_\delta$ y sus sitios de incremento positivo convergen conjuntamente a $M(x)-M(0)$ y $\operatorname{supp}dM$. Con (Banda) esto da
$$
               F_\delta(x,t)\Longrightarrow M(x-t)-M(0)
 \tag{EulerD}
$$
en compactos de espacio y tiempo, primero en $t\ge0$. En efecto el margen de (Banda) en las unidades de $x$ tiende a cero y el límite inicial es continuo. Se entiende convergencia local uniforme tras interpolación, con diferencia uniforme respecto de las funciones originales tendiente a cero en probabilidad. Esto último se deduce también por las dos desigualdades, usando mallas de interpolación que se hacen finas en las coordenadas reescaladas.

En un sitio reescalado $x$ fijo, sea $\mathcal E_\delta(x)$ el conjunto de tiempos en unidades de $t_0$ en que el reloj de $\lfloor Nx\rfloor$ produce un envío mayor para $\rho+\delta$ que para $\rho$. Conjuntamente con (EulerD),
$$
 \mathcal E_\delta(x)
                  \ \Longrightarrow\
            \{t:x-t\in\operatorname{supp}dM\}.
 \tag{EventosD}
$$
El conjunto se considera como cerrado en la recta y se admiten listas finitas de sitios. La medida que coloca en cada evento la diferencia de los envíos dividida por $B$ converge a la imagen de $dM$ por $z\mapsto x-z$. Igualmente en cada corte temporal fijo los sitios reescalados de discrepancia convergen al soporte trasladado por $t$ y sus masas divididas por $B$ a la medida trasladada.

Para comprobarlo en $t>0$, se usan (Banda) y la convergencia conjunta inicial con indicadores racionales de (Atomo). En cualquier subsucesión se puede realizar casi seguramente esa convergencia pasando a una extracción, con el éxito eventual de (Banda) en los compactos. Esto puede hacerse sorteando los datos restantes condicionalmente en los datos iniciales realizados. La convergencia de las medidas se sigue de la de los incrementos y la continuidad del límite. Todo intervalo con incremento límite positivo acaba conteniendo un evento, usando un subintervalo interior con incremento positivo. En un abierto de constancia del perfil límite inicial se toma un intervalo racional de incremento nulo en su interior. En el correspondiente intervalo discreto el perfil inicial resulta exactamente constante para todo índice grande. Por (Banda) el perfil es idéntico a esa misma constante en toda región con $x-t$ separado de los bordes dentro de dicho intervalo. Esto excluye la aparición de eventos aislados o sitios de discrepancia que converjan a puntos del complemento del soporte. Un argumento numerable da la convergencia de cerrados. Con las mismas dos pruebas se obtiene la convergencia conjunta del cierre del conjunto de pares espacio-tiempo de sitios ocupados y del conjunto de pares de eventos, ambos al cerrado $\{(x,t):x-t\in\operatorname{supp}dM\}$, en la topología de Fell. Para la inclusión inferior basta usar intervalos de aumento positivo en cortes horizontales o verticales racionales dentro de cada rectángulo abierto que toca el conjunto límite. En el conjunto de pares tomamos las coordenadas físicas reescaladas de cada sitio y marca.

Para mirar tiempos bilaterales en un compacto se aplica el mismo argumento comenzando en tiempo reescalado $-A$ estrictamente anterior. Se resta de cada altura su propio valor en cero en ese corte inicial, de manera que las entradas sean independientes del ambiente posterior. Al final se resta el valor de la diferencia correspondiente a $(0,0)$. Por estacionariedad la entrada en ese corte tiene la misma ley ordinaria. El límite del perfil es $M(x-t-A)-M(-A)$, que como proceso con los soportes correspondientes tiene la ley anunciada por estacionariedad de los incrementos de $M$. Esto último se sigue directamente trasladando el browniano con deriva en la fórmula de máximo y restando la constante del ancla. Agotando compactos se tienen (EulerD) y (EventosD) en toda la recta temporal.

### 3. Espera ordinaria y cola uniforme

Sea $\mathcal T_\delta=t_0\inf(\mathcal E_\delta(0)\cap(0,\infty))$ el tiempo físico desde el instante ordinario cero hasta el primer evento, y $J_\delta^{\leftarrow}$ la distancia entera al primer sitio discrepante en la lista $0,-1,-2,\ldots$, contando uno para el sitio cero. Entonces
$$
         \mathcal T_\delta/t_0-J_\delta^{\leftarrow}/N
                   \longrightarrow0\quad\text{en probabilidad}.
 \tag{Pareja}
$$
En efecto, $J_\delta^{\leftarrow}$ tiene la ley de $J_\delta$ por traslación de los intervalos vacíos, sin usar simetría por reflexión. Es por tanto ajustado tras dividir por $N$. Es exactamente el primer entero $m\ge1$ para el que $d_{-m}(0)<d_0(0)$. En la banda de §1 aplicada a $i=0$, si $cs\le J_\delta^{\leftarrow}-N^{2/3+\epsilon}-2$ la corriente aún no ha tenido evento, y si $cs\ge J_\delta^{\leftarrow}+N^{2/3+\epsilon}+2$ ya ha tenido uno. Fijando primero $A$ grande se aplica la banda con probabilidad arbitrariamente cercana a uno en el intervalo requerido. Esto da (Pareja). Así
$$
        \frac{c\delta^2\mathcal T_\delta}{2\chi(\rho)}
                         \Longrightarrow J_*,
          \qquad \mathbb E e^{-sJ_*}=\frac{2}{1+\sqrt{1+2s}} .
 \tag{EsperaTemporal}
$$
El sitio espacial hacia la izquierda es importante para (Pareja). Se trata de una afirmación en el mismo acoplamiento.

De hecho se tiene
$$
           \boxed{\mathbb P(\mathcal T_\delta>s)
                         \le C_K\exp(-k_K\,s\delta^2)}
                          \qquad(s\ge0).
 \tag{ExpTemporal}
$$
Detallamos el refuerzo de cola. Para $s$ grande, en el sistema de pendiente $\rho$ hasta el destino cero, la probabilidad de que algún origen óptimo esté a la derecha de $-cs/2$ es $\le C e^{-k s}$. Para la cota superior de los premios de esos candidatos, sólo hay que considerar $-cs/2\le i\le0$. En $H_{0,s}(i,0)-\rho i-sv(\rho)$ se cambia a pendiente $\rho-a$ con $a>0$ fijo pequeño. La cota superior pasa a ser
$$
       W_s^0(\rho-a)-s v(\rho-a)
                  +s[v(\rho-a)-v(\rho)]-a i
           \le W_s^0(\rho-a)-s v(\rho-a)-4e s
$$
para $e>0$ uniforme, pues $c$ está separado de cero. Por (PresionFinal) y supermultiplicatividad aplicadas a un parámetro positivo fijo pequeño según $e$, el primer término centrado es menor que $es$ salvo probabilidad exponencial. Por (EspP) la entrada centrada $h_i^\rho(0)+\rho i$ es a lo sumo $es$ simultáneamente en todos esos sitios con el mismo tipo de error. Esos premios con entrada quedan por debajo de $sv(\rho)-2es$.

Para el minorante del máximo completo se fija una duración $l$ grande con
$$
          \mathbb E W_l^0(\rho)\ge l(v(\rho)-e/4)
$$
uniformemente en $K$, por [F, (Pu)](../../notas/F/OSBD_Bernstein_apertura.md) en la dirección característica, (PresionFinal) y acceso. En detalle, el origen a distancia $\lfloor cl\rfloor$ da un candidato a ese máximo libre con déficit esperado $O_K(l^{1/3})$ en acceso, y si falta acceso se usa el vertical de premio no negativo. Concatenamos hacia el pasado $\lfloor s/l\rfloor$ bloques de esa duración optimizando en cada uno el premio lineal desde origen libre hasta el ganador ya fijado. En la fracción restante al inicio se usa el vertical. Las contribuciones lineales de los bloques completos son independientes de ley $W_l^0(\rho)$ por independencia de los relojes y traslación. Son no negativas y tienen segundos momentos acotados uniformemente para $l$ fijo por la cota de palabras. Por Chernoff con parámetro negativo pequeño, la suma supera $s(v(\rho)-e/2)$ salvo probabilidad $\le C e^{-k s}$. Se usa $\mathbb E e^{-\lambda W_l}\le1-\lambda\mathbb E W_l+\lambda^2\mathbb E W_l^2/2$, absorbiendo el tramo restante al tomar $s$ grande. Para el origen alcanzado, salvo probabilidad exponencial por el cono de Poisson, $|i|\le C s$. En toda esa ventana la entrada centrada es al menos $-es/2$ con la precisión indicada por (EspP). El óptimo completo supera por tanto $s(v(\rho)-e)$, lo que excluye los orígenes en cuestión.

Finalmente, si $I_-\le-cs/2$ y no hubo evento en $(0,s]$, (Entre) obliga a una meseta de $d(0)$ hacia la izquierda de longitud al menos $\lfloor cs/2\rfloor$. Por traslación y (ColaFinal) se obtiene (ExpTemporal), aumentando la constante en $s$ acotado. Se sigue la convergencia de los momentos de todo orden positivo en (EsperaTemporal) y la convergencia a cero en toda norma de momento positiva en (Pareja) por integrabilidad uniforme.

### 4. Palm temporal

Sea $a_\delta$ la intensidad de instantes de desacuerdo de salida en el sitio cero y $\mathbb P^*_{\mathcal D}$ la ley de Palm por **evento**. En ella $G$ es el tiempo físico hasta el evento siguiente. La identidad (Eventos) del [Objetivo 1](../objetivo.md) da $a_\delta\mathbb E^*_{\mathcal D}G=1$ y
$$
            S_\delta^{\rm t}(x)=\mathbb P(\mathcal T_\delta>t_0 x)
                        =a_\delta\mathbb E^*_{\mathcal D}(G-t_0 x)_+ .
$$
Por (EsperaTemporal), $S_\delta^{\rm t}\to S$ de [horizonte §4](#capitulo-33). El mismo argumento de secantes y cola de [horizonte §5](#capitulo-33), esta vez sin interpolación, da bajo la probabilidad $a_\delta G\,d\mathbb P^*_{\mathcal D}$
$$
    G/t_0\Longrightarrow Z^2,\qquad Z\sim\mathcal N(0,1),
$$
con convergencia de todos los momentos positivos. Bajo Palm por evento sin ese sesgo, $G/t_0$ tiende a cero en todos los momentos positivos por $a_\delta t_0\to\infty$. En especial
$$
   \frac{\delta^2\mathbb E^*_{\mathcal D}G^2}{\mathbb E^*_{\mathcal D}G}
         =\frac{2\chi}{c}+o_K(1),\qquad
   \delta^2\mathbb E\mathcal T_\delta=\frac{\chi}{c}+o_K(1).
$$
Se mantienen el sitio de observación ordinario, la distinción de las leyes de Palm y la uniformidad local en la pendiente. Ninguna de estas fórmulas exige renovación.

<a id="capitulo-35"></a>

## 35 · Probabilidad de ver una discrepancia en un bloque corto

[Nota original](bloque.md) · [Índice](#índice-de-la-demostración)

**Hipótesis.** (CU) en un intervalo abierto $I$. Usamos los equilibrios ordinarios simultáneos en la recta, con los mismos relojes bilaterales, de pendientes $\rho$ y $\rho+\delta$ en un compacto interior $K$, $\delta>0$. Ampliamos el compacto con margen dentro de $I$. Se fija un sitio y un tiempo deterministas. No se condiciona en ver una discrepancia. Los argumentos sólo requieren resultados hasta [estabilidad](manuscrito_equilibrio.md#capitulo-10) en la cadena del Objetivo 2 y [celdas §3](manuscrito_equilibrio.md#capitulo-7), además de los insumos previos del Objetivo 1. En particular no se usa la identificación del paisaje.

Escribimos $h^-,h^+$ para las dos alturas, respectivamente, $\eta_i^\pm=h^\pm_{i-1}-h^\pm_i$ para sus gradientes, $D_x=h^-_x-h^+_x$ y
$$
 Z_n(x)=D_{x+n}-D_x=\sum_{i=x+1}^{x+n}(\eta_i^+-\eta_i^-),
 \qquad p_n=\mathbb P(Z_n(0)>0).
$$
Los dos signos de $h$ designan aquí pendientes. Mantenemos la convención de $H^+$ para el premio de semilla con piso cero en falta de acceso, y de $-\infty$ sin acceso en fórmulas variacionales. $D$ es creciente en sentido amplio y $\mathbb E Z_n(x)=n\delta$. Su nivel aditivo puede fijarse al principio de cada losa.

**Teorema.** Existen $0<k_K\le C_K<\infty$ tales que, para todo $n\ge1$ y las pendientes indicadas,
$$
 k_K\min(1,\delta\sqrt n)\ \le\
 \mathbb P\{J_\delta(\rho)\le n\}=p_n\
       \le C_K\min(1,\delta\sqrt n).
 \tag{Corto}
$$
Además para $z=\delta\sqrt n\le1$ y cada $a>0$,
$$
 k_{K,a}z\le \mathbb E\left[(Z_n(0)/\sqrt n)^a\right]\le C_{K,a} z .
 \tag{MasaCorta}
$$
Así, si $z\le1$, la masa agregada de una discrepancia visible en el bloque tiene orden $\sqrt n$ condicionalmente en verla, en todos los momentos positivos. En particular la intensidad de sitios ocupados es comparable a $\delta$.

### 1. Rastrear el suceso positivo en los cortes anteriores

Sea $A=\sup_{m\ge1} p_m/(\delta\sqrt m)$ para **la misma pareja**. Es finito para cada $\delta$, por $p_m\le\min(1,m\delta)$. No se toma aún supremo en las pendientes. A tiempo cero, si $Z_n(x)>0$, cualquier óptimo de $h^+$ hacia $x$ y cualquiera de $h^-$ hacia $x+n$ quedan estrictamente ordenados en **todos** los cortes anteriores. En efecto si en un corte $-s$ pasan por $i,j$ respectivamente, por evaluación cruzada se tiene
$$
             D_i(-s)\le D_x(0)<D_{x+n}(0)\le D_j(-s).
 \tag{Rastro}
$$
La desigualdad, válida incluso a ambos lados de una marca con la convención correspondiente, requiere que se propaguen en la losa las dos mismas anclas. Basta luego el incremento espacial y se pueden olvidar las anclas.

Denotamos por $\mathcal F_{-t}$ el pasado de los relojes hasta $-t$. Escribimos $c_\pm=v'(\rho_\pm)$, $\rho_-=\rho$, $\rho_+=\rho+\delta$, $B_t=t^{1/3}$ y $R_t=t^{2/3}$. Consideremos $t$ suficientemente grande, un parámetro $D_0\gg1$ con $D_0 R_t/t$ suficientemente chico y los orígenes de las dos trayectorias de (Rastro) al tiempo $-t$. La localización pide que estén a distancia $\le D_0 R_t$ de $x-c_+t$ y $x+n-c_-t$, respectivamente. Puede exigirse a todos los óptimos. Para cada $q>0$,
$$
 \mathbb P\{Z_n(x)>0,\ \text{falla la localización}\}
       \le C_{K,q}D_0^{-q} A\delta\sqrt{n+D_0 R_t+\delta t}.
 \tag{Fuera}
$$
Y si $\mathbb P(E\mid\mathcal F_{-t})\le b\le1$, entonces
$$
 \mathbb P\{Z_n(x)>0,\ E\}
       \le C_K\sqrt b\, A\delta\sqrt{n+D_0 R_t+\delta t}.
 \tag{Raro}
$$
En (Raro) se puede fijar $D_0$ grande una sola vez, independiente de $t$. La versión con otros $D_0$ no encarece la constante.

**Prueba.** Tomamos $t_l=2^l t$ y $a_l=2^{3l/4}D_0 R_t$. Por (OriM) de [G] y Borel–Cantelli hay casi seguramente un primer $l\ge0$ con localización de todos los orígenes en los dos radios $a_l$ a tiempo $-t_l$, alrededor de sus características respectivas. Por (Rastro), a ese tiempo un intervalo determinista de longitud $\le C_K(n+a_l+\delta t_l)$ contiene una discrepancia. Se usa $c_+-c_-\le\Gamma_K\delta$, incluyendo redondeos en la constante. Es un suceso de $\mathcal F_{-t_l}$ de probabilidad $\le C_K A\delta\sqrt{n+a_l+\delta t_l}$.

Si $l\ge1$, la localización al índice $l$ y su fallo al índice $l-1$ implican el fallo de una prueba de sólo los relojes en $[-t_l,0]$ con probabilidad
$$
                    \le C_{K,m}(2^{(l-1)/12}D_0)^{-m}
$$
para todo $m$. Es exactamente el paso entre dos radios de (HaciaAtras) de [celdas §3](manuscrito_equilibrio.md#capitulo-7), para los dos destinos. Se prolonga el óptimo infractor hacia el pasado hasta $-t_l$. Los puentes desde las dos posiciones extremas del radio $a_l$ al destino acotan todas las posiciones intermedias por orden. La desviación de sus rectas en el corte medio entra en el radio menor porque $a_l/2=2^{-1/4}a_{l-1}$. A las direcciones exactas se les aplica (Tubo) con el margen restante. Los parámetros son uniformes pues $a_l/t_l$ decrece y $a_l/R_{t_l}=2^{l/12}D_0$. No se condiciona en que $l$ sea el primer éxito.

Para (Fuera) basta sumar desde $l=1$ el producto del costo en el pasado por el costo fresco, tomando $m$ grande según $q$. Para (Raro) se agrega el término $l=0$ con factor $b$ y en los demás el mínimo del costo fresco y $b$ por la torre. Su raíz geométrica como mayorante de ese mínimo permite sumar con $m>12$. El factor de crecimiento del costo del pasado es a lo sumo $2^{l/2}$. Esto prueba ambas afirmaciones.

### 2. Dos consecuencias del árbol de una entrada determinista

Consideramos una losa fresca de duración $t$ y una entrada determinista no vacía $f$ sobre una ventana de radio $D R_t$ alrededor de la característica, con $D$ fijo y precios centrados arbitrarios. Usamos la trayectoria inferior en empates.

1. Para un destino fijo en una ventana compacta, dado $\epsilon>0$, existe $\theta>0$ tal que para $t$ suficientemente grande la probabilidad del suceso siguiente es menor que $\epsilon$, uniformemente en $f$. Hay un camino al mismo destino con pérdida $\le\theta B_t$ para esa entrada, disjunto en posiciones del elegido en todo el intervalo de tiempos transcurridos $[t/4,t/3]$. Se consideran sólo destinos con acceso. En efecto normalizamos el mejor precio de entrada a cero. Por el argumento de [estabilidad §2](manuscrito_equilibrio.md#capitulo-10) los dos caminos tienen premios centrados sin entrada $\ge -C B_t$ en el intervalo indicado con fallo tan chico como se quiera, uniformemente para $\theta\le1$. Para el segundo camino basta aplicar (ModuloCamino) a todos los de premio total sin entrada $\ge -(L+1)B_t$ y (CeldaUna) en los complementos, tras el minorante sobre la pareja con precio máximo. Se escoge $r$ pequeño por (SinParCercano). Si son disjuntos permanecen del mismo lado por los saltos de una fila. Salvo el fallo de esa prueba deben separarse a distancia $>r R_t$ en algún instante. Por [anticoncentración §§6–7](manuscrito_equilibrio.md#capitulo-6), (Varios) con $k=2$ en toda la duración excluye tal separación de dos casi óptimos al escoger $\theta$ bastante chico y después $t$ grande. Son pruebas del Poisson fresco con la entrada ya fijada.
2. En una ventana de destinos de longitud $2R_t+2$, si la ventana de entrada tiene radio $D R_t$ en torno a la misma característica, $D\ge1$, el número $N_f$ de posiciones distintas de los elegidos al tiempo transcurrido $t/2$ satisface
$$
                         \mathbb E N_f\le C_K(1+D)
 \tag{RamasD}
$$
para $t$ grande según $D$. Se cuentan sólo los destinos con acceso. Se parte la entrada en $O(1+D)$ intervalos de longitud $\le R_t$. Un ganador de la lista completa sigue elegido al restringir a la parte que contiene su origen. Para cada parte se centra a la dirección exacta entre su centro y el de la ventana final, lo que cambia los precios por términos afines y añade en cada destino una constante independiente del camino. Esta dirección difiere de la anterior en $O((1+D)R_t/t)$, y corresponde a una pendiente de la ampliación por (CU). Se aplica (Ramas) de [estabilidad §2](manuscrito_equilibrio.md#capitulo-10) a radio fijo y se suma. Por ello la constante indicada no crece con $D$.

Los dos resultados son uniformes en los desplazamientos deterministas. No se condiciona en la localización de los óptimos de una entrada no recortada para aplicarlos.

### 3. Contracción de la constante de (Corto)

Elegimos $D_0$ grande, $L=\lceil D_0^6\rceil$, $R=Ln$ entero, $t=R^{3/2}$ y $B=\sqrt R$. Para $\delta\sqrt R>1$ tenemos $p_n/(\delta\sqrt n)\le\sqrt L$. Para $n$ por debajo de cualquier umbral fijo $n_0$, la integralidad da $p_n/(\delta\sqrt n)\le\sqrt {n_0}$. Supondremos por tanto $\delta\sqrt R\le1$ y podremos aumentar $n_0$ según las constantes elegidas.

Por estacionariedad promediamos el evento $Z_n(x)>0$ sobre $x=0,\ldots,R-1$. A cada $x$ le aplicamos (Fuera) en los dos óptimos elegidos, con el mismo costo
$$
                 C_{K,q}D_0^{-q}\sqrt{D_0 L}\ A\delta\sqrt n .
$$
En el resto ambos orígenes de (Rastro) están en una ventana común determinista $W$ de radio $C_K D_0 R$ alrededor de $-c_- t$, pues $(c_+-c_-)t\le\Gamma_K R$. En $-t$ distinguimos los sucesos
$$
        U=\{\operatorname{osc}_W D>0\},\qquad
        V=\{\operatorname{osc}_W D>\theta B\},
$$
con $\theta>0$ que fijaremos. La oscilación se calcula en los sitios de $W$. Por (Rastro) se necesita $U$, y por la definición de $A$ y la media del incremento,
$$
       \mathbb P(U)\le C_K \sqrt{D_0 L}\, A\delta\sqrt n,\qquad
       \mathbb P(V)\le C_K\theta^{-1}D_0\sqrt L\,\delta\sqrt n .
$$

Fijamos el pasado hasta $-t$ y usamos el árbol de entrada $f$ de $h^-$ **restringida a $W$**, para los destinos $0,\ldots,2R$ al tiempo cero. Se usa el centrado a pendiente $\rho$, que deja intactas las elecciones al sumar las alturas iniciales y los premios de los caminos. Para los $x$ de interés con (Rastro) y ambos orígenes en $W$, el óptimo elegido de $h^-$ hacia $x+n$ sigue elegido al restringir, y la trayectoria de $h^+$ hacia $x$ atestigua acceso para el árbol restringido hacia $x$.

* Si los dos elegidos del árbol restringido hacia $x,x+n$ tienen distintas posiciones al tiempo $-t/2$, se cuenta ese $x$. En una realización hay a lo sumo $n N_f$ tales $x$. En efecto las posiciones distintas ordenan la lista de destinos con acceso en grupos consecutivos por monotonía, y un cambio de grupo se puede cruzar a lo sumo en $n$ de los intervalos. Esta cuenta vale aunque se descarten destinos sin acceso. Por (RamasD), promediando en $x$ e integrando sólo sobre $U$ el costo es $\le C_K D_0 L^{-1}\mathbb P(U)$.
* Si son la misma posición, comparten el prefijo elegido hasta $-t/2$. Por (Rastro), la trayectoria de $h^+$ hacia $x$ está enteramente separada de ese prefijo. Fuera de $V$, esta trayectoria es candidata para $f$ con pérdida $\le\theta B$ al **mismo** destino $x$. En efecto, su origen está en $W$ y la diferencia de los dos precios de entrada varía allí en a lo sumo $\theta B$. El óptimo de $h^+$ sigue siendo óptimo para su entrada restringida. Por §2.1, eligiendo $\theta$ chico según $\epsilon,D_0$ y luego $n_0$ grande, la probabilidad fresca de que exista tal rival para $f$ es $\le\epsilon$ para cada $x$. El costo al integrar el pasado es $\le\epsilon\mathbb P(U)$. La prueba por existencia del rival en el problema restringido evita condicionar el Poisson fresco en que los dos orígenes estén en $W$.

En consecuencia
$$
 \frac{p_n}{\delta\sqrt n}\le C_K\theta^{-1}D_0\sqrt L+
     \big(C_{K,q}D_0^{-q}+C_K D_0/L+C_K\epsilon\big)\sqrt{D_0 L}\ A .
$$
Tomamos $q=10$, después $D_0$ bastante grande para que los dos primeros coeficientes de $A$ sumen menos que $1/4$, luego $\epsilon$ para que el último sea menor que $1/4$. Las elecciones restantes de $\theta,n_0$ son fijas según $K$. Al tomar supremo en $n$, incluyendo los dos casos iniciales, se obtiene $A\le C'_K+A/2$ y por tanto la cota superior uniforme de (Corto).

### 4. Oscilaciones alrededor de la discrepancia y minorante

Supongamos $z=\delta\sqrt n\le1$. Para $u$ suficientemente grande, el suceso $Z_n(0)>u\sqrt n$ implica una oscilación de más de $u\sqrt n/3$ en una de las dos alturas centradas por su pendiente sobre $[0,n]$. Por [celdas §3](manuscrito_equilibrio.md#capitulo-7), apartado de oscilación, esta excepción se cubre por pruebas de los últimos
$$
              t_j=C_K2^j u n^{3/2}\quad (j\ge0)
$$
con probabilidades $\le C_{K,m} u^{-m}2^{-jm}$ para cada $m$. Para $n$ acotado menor que $d_0$ basta ampliar el intervalo a longitud $d_0$ y ajustar las constantes. A cada prueba, de sólo esos relojes, aplicamos (Raro) con $D_0$ fijo. Como
$$
        n+D_0 R_{t_j}+\delta t_j\le C_K n(1+2^j u),
$$
al usar la cota demostrada de $A$ y sumar en $j$ se obtiene para cada $q>0$
$$
   \mathbb P\{Z_n(0)>u\sqrt n\}\le C_{K,q} z(1+u)^{-q},
                              \qquad u\ge0 .
 \tag{ColaMasa}
$$
Para $u$ acotado se usó directamente $p_n\le C_K z$. Integrar da todos los mayorantes de (MasaCorta). Como $\mathbb E[Z_n(0)/\sqrt n]=z$, la parte hasta un nivel fijo $a_0>0$ pequeño aporta a lo sumo $a_0 C_K z$ y la posterior a un nivel $a_1$ grande a lo sumo $C'_K z/a_1$ por el segundo momento. Por tanto la probabilidad del intervalo $[a_0,a_1]$ es $\ge k_K z$ y se tienen los minorantes. Si $z\ge1$, la segunda norma de $Z_n(0)/\sqrt n$ es a lo sumo $z+C_K$ por (EspP). Cauchy–Schwarz da $p_n\ge z^2/(z+C_K)^2$. Para $z\ge1$, (EspP) acota además todas las normas de orden fijo de $Z_n(0)/\sqrt n$ por $C_{K,a}z$, y Paley–Zygmund da probabilidad uniformemente positiva de superar $z/2$. En conjunto $\mathbb E[(Z_n(0)/\sqrt n)^a]\asymp_{K,a} z(1+z)^{a-1}$ para todo $a>0$. Esto termina la prueba.

**Orden de las dependencias.** (Corto) usa los controles críticos posteriores al Objetivo 1 y se refiere a la cola opuesta a (ColaFinal). No se lo puede usar para iniciar la demostración de (PresionFinal). El único paso de uniformización de una constante dependiente de $\delta$ fue la absorción en §3, siempre dentro de cada pareja de pendientes.

<a id="capitulo-36"></a>

## 36 · Retornos a un sitio espacial ocupado y momentos de Palm

[Nota original](palm.md) · [Índice](#índice-de-la-demostración)

Se supone (CU) localmente en la pendiente y $\delta>0$ suficientemente pequeña según el compacto interior. Mantenemos las dos pendientes $\rho,\rho+\delta$ y la observación ordinaria del [bloque corto](#capitulo-35). Denotamos por $p_m=\mathbb P(J_\delta\le m)$ y $p_0=0$. Bajo $\mathbb P^\circ$ se condiciona en que haya discrepancia en la fila cero, sin sesgo de multiplicidad. $G_\delta$ es la distancia al próximo sitio ocupado a la derecha. No se trata de Palm temporal. Por [horizonte §5](#capitulo-33),
$$
 p_{m+1}-p_m=p_1\mathbb P^\circ(G_\delta>m),\qquad
 p_1\mathbb E^\circ G_\delta=1 .
$$
En particular las diferencias son no crecientes. Por (Corto) se tiene $p_1\asymp_K\delta$. Para $1\le m\le d_K/\delta^2$, con $d_K$ fijo suficientemente chico,
$$
                  \mathbb P^\circ(G_\delta>m)\asymp_K m^{-1/2}.
 \tag{RetornoCorto}
$$
En efecto por monotonía el incremento que se busca está acotado por arriba por $p_m/m\le C_K\delta/\sqrt m$. Se fija un entero $A\ge2$ suficientemente grande para que $k_K\sqrt A>2C_K$ en (Corto). Si $Am\delta^2\le1$, el incremento es al menos $(p_{Am}-p_m)/((A-1)m)\ge c_K\delta/\sqrt m$. Se divide por $p_1$. Para todo $m\ge1$ tenemos además
$$
               \mathbb P^\circ(G_\delta>m)
                       \le C_K m^{-1/2}e^{-c_K m\delta^2}.
$$
Para $m\delta^2$ acotado basta el mayorante previo. En el resto se usa el incremento medio desde $\lfloor m/2\rfloor$ hasta $m$, acotado por $C_K m^{-1} e^{-c_Km\delta^2}$ por el Objetivo 1. Se ajusta la constante al dividir por $p_1$.

Por sumación de colas, para $a>0$ fijo
$$
 \mathbb E^\circ G_\delta^a\asymp_{K,a}
 \begin{cases}
    1,&a<1/2,\\
    \log(1/\delta),&a=1/2,\\
    \delta^{1-2a},&a>1/2 .
 \end{cases}
 \tag{MomentoPalm}
$$
En efecto la suma hasta $d_K/\delta^2$ usa diferencias de $m^a$ de orden $m^{a-1}$. El resto cuesta $O_{K,a}(\delta^{1-2a})$ por la cola exponencial con prefactor. Esto implica ajuste de la brecha bajo Palm **sin** reescalar y la divergencia de su media.

Para $a>1/2$ se obtiene la constante con la intensidad como normalización, incluida ahora la franja $1/2<a<1$. Sean $N=2\chi(\rho)/\delta^2$ y $Z$ normal estándar. Se tiene
$$
        p_1 N^{1-a}\mathbb E^\circ G_\delta^a
                 =\mathbb E|Z|^{2a-2}+o_K(1).
 \tag{ConstantePalm}
$$
En efecto, bajo $dQ_\delta=p_1G_\delta\,d\mathbb P^\circ$ se tiene $G_\delta/N\Rightarrow Z^2$ con convergencia de momentos positivos por (Brecha) de [horizonte](#capitulo-33). Para $0<r<1$ se cumple
$$
 Q_\delta(G_\delta/N\le r)\le
      p_1\mathbb E^\circ\min(G_\delta,\lfloor Nr\rfloor)
        =p_{\lfloor Nr\rfloor}\le C_K\sqrt r
$$
por (Corto). Esto da integrabilidad uniforme de las potencias de orden $a-1>-1/2$ en cero. El miembro izquierdo de (ConstantePalm) es exactamente la esperanza de esa potencia bajo $Q_\delta$. No se ha sustituido $p_1/\delta$ por una constante no comprobada.

<a id="capitulo-37"></a>

## 37 · Número de bloques con discrepancia y todas sus normas de momento

[Nota original](cobertura.md) · [Índice](#índice-de-la-demostración)

Se supone (CU) localmente en las dos pendientes $\rho,\rho+\delta$, $\delta>0$, en un compacto interior $K$. Consideramos los dos equilibrios ordinarios en los mismos relojes, en tiempo determinista. Seguimos la notación de [bloque](#capitulo-35). Este argumento parte de (Corto) y (MasaCorta) y no usa la identificación del paisaje.

Para $m=Jn$, $J,n\ge1$ enteros, definimos
$$
 Q_{n,J}(x)=\sum_{k=0}^{J-1}\mathbf1_{\{Z_n(x+kn)>0\}},\qquad
 F_p(z)=z^{1/p}(1+z)^{1-1/p}.
$$
Entonces, para $1\le p<\infty$ fijo,
$$
 \boxed{\qquad
 \|Q_{n,J}(x)\|_p\le C_{K,p}\sqrt{m/n}\, F_p(\delta\sqrt m).
 \qquad}
 \tag{Cubrir}
$$
No se requiere una cota inferior para el tamaño de los bloques. A longitud de observación $m$ de orden $\delta^{-2}$, el número de bloques ocupados tiene norma de orden $\sqrt{m/n}$, también en el sentido inferior por (Corto) y estacionariedad.

### 1. Una constante a absorber

Fijada la pareja de pendientes, sea $A_p$ el supremo del cociente entre el lado izquierdo y el derecho sin $C_{K,p}$ en (Cubrir). Es finito a $\delta$ fijo por $Q_{n,J}\le J$ y $F_p(z)\ge z$. Se usa también que $F_p(Cz)\le C F_p(z)$ para $C\ge1$ y, por [bloque §4](#capitulo-35),
$$
                   \|Z_m(0)\|_p\le C_{K,p}\sqrt m\,F_p(\delta\sqrt m).
 \tag{MasaP}
$$

Sean $D$ entero grande, $L=D^6$, $R=Ln$, $B=\sqrt R$, $t=R^{3/2}$. Si $J<L$ usamos $Q\le J\mathbf1_{\{Z_m(x)>0\}}$ y (Corto), para un cociente $\le C_K\sqrt L$. Si $\delta\sqrt R>1$ usamos $Q\le J$, para un cociente $\le\sqrt L$. En el resto completamos la lista por la derecha hasta un número entero de grupos de $L$ bloques. La longitud ampliada $m'$ está entre $m$ y $2m$, y el denominador $\sqrt{m'/n}\,F_p(\delta\sqrt{m'})$ aumenta a lo sumo por un factor dos. Conservamos $A_p$ para todas las estimaciones recursivas, incluso para longitudes que no se hayan completado.

En adelante usamos $m'$ y $M=m'/R$. En cada grupo $l=0,\ldots,M-1$ los comienzos son $x+lR+kn$, $0\le k<L$. Usamos el rastreo de [bloque §1](#capitulo-35) a tiempos $-t_j$, $t_j=2^jt$, con radios $a_j=2^{3j/4}D R$, para los dos caminos exteriores de cada bloque ocupado. Casi seguramente hay un primer índice $j\ge0$ en que ambos orígenes están en sus radios alrededor de las características respectivas. Definimos el éxito exigiendo la localización de todos los óptimos de las dos consultas. Hay una ventana entera determinista $W_l^j$ que contiene todos los radios del grupo $l$ en el índice $j$, de longitud $\le C_K D\,2^j R$ y trasladada en $lR$ respecto de $W_0^j$. Se usó $\delta t_j\le2^j R$. Para $j=0$ se puede usar la ventana de [bloque §3](#capitulo-35), centrada en la característica de la primera pendiente, trasladada. Sea $U_l^j=\{\operatorname{osc}_{W_l^j}D_{\rm alt}(-t_j)>0\}$, donde $D_{\rm alt}=h^--h^+$ para distinguir la diferencia del parámetro entero $D$.

El número de grupos con ese indicio en el pasado cumple
$$
 \left\|\sum_{l=0}^{M-1}\mathbf1_{U_l^j}\right\|_p
       \le C_K D\,2^j A_p\sqrt{m'/R}\, F_p(\delta\sqrt{m'}).
 \tag{Ventanas}
$$
En efecto, cubrimos los incrementos en $W_0^j$ con $O_K(D2^j)$ intervalos de longitud $R$. Cada intervalo y sus trasladados en $lR$ dan una cuenta $Q_{R,M}$ a tiempo $-t_j$. Para las masas en sí, el mismo cubrimiento y la aditividad dan
$$
 \left\|\sum_{l=0}^{M-1}\operatorname{osc}_{W_l^j}D_{\rm alt}(-t_j)\right\|_p
       \le C_{K,p} D\,2^j \sqrt{m'}\,F_p(\delta\sqrt{m'}).
 \tag{VentanasMasa}
$$
Se aplicó (MasaP) a los incrementos de longitud $m'$.

En cada índice fijo se usará la desigualdad condicional siguiente. Si los costos no negativos $Y_l$ de los grupos tienen norma $p$ condicional al pasado hasta $-t_j$ a lo sumo $b\,\mathbf1_{U_l^j}$, entonces
$$
                    \left\|\sum_l Y_l\right\|_p
                        \le b\left\|\sum_l\mathbf1_{U_l^j}\right\|_p .
$$
Basta la desigualdad triangular condicional y luego integrar la potencia $p$. No se afirma independencia entre esos costos.

### 2. Los costos en cada grupo

**Índices $j\ge1$.** Si el primer éxito de localización de un bloque ocupado corresponde al índice $j$, por (Rastro) hace falta $U_l^j$. El paso desde el radio $a_j$ al $a_{j-1}$ de [bloque §1](#capitulo-35) da una prueba fresca para cada bloque con probabilidad $\le C_{K,q}(D2^{(j-1)/12})^{-q}$ para cada $q$. La suma de las cuentas de ese índice en un grupo tiene entonces norma $p$ condicional al pasado de $-t_j$ a lo sumo $C_{K,p} L D^{-36}2^{-3j}\mathbf1_{U_l^j}$ usando $q=36p$. Por (Ventanas) y sumación en $j$, el aporte total dividido por $\sqrt{m'/n}\,F_p(\delta\sqrt{m'})$ es a lo sumo
$$
                         C_{K,p}D^{-35}\sqrt L\, A_p.
$$

**Índice cero.** En el grupo $l$ de $L$ bloques se usa la primera entrada restringida a $W_l^0$. Por (Rastro) los bloques ocupados y localizados exigen $U_l^0$. Aplicamos los dos casos de [bloque §3](#capitulo-35).

* Si los dos destinos del bloque tienen posiciones distintas en el corte medio del árbol restringido, el número de bloques en ese caso se acota por el número de grupos de posiciones del árbol. En la cuenta de (Corto) había un factor $n$ por cambio de grupo al considerar todos los comienzos. Aquí los intervalos de destinos tienen interiores disjuntos y cruzan a lo sumo una vez cada cambio de grupo. La norma $p$ condicional del número de grupos de posiciones es $\le C_{K,p}D$, por (Ramas) y la misma partición en $O_K(D)$ partes de (RamasD), aplicando la desigualdad triangular en norma $p$. Se conserva $\mathbf1_{U_l^0}$. Con (Ventanas), el costo relativo es $\le C_{K,p}D^2 A_p/\sqrt L$.
* Si la oscilación de $D_{\rm alt}$ en $W_l^0$ es mayor que $\theta B$, cobramos $L$ veces la oscilación dividida por $\theta B$. La suma por (VentanasMasa) tiene costo relativo $\le C_{K,p}D\sqrt L/\theta$, **sin** $A_p$.
* Para el resto, el rival de [bloque §2.1](#capitulo-35) da un suceso de probabilidad condicional a lo sumo $\epsilon$ para cada bloque, escogiendo $\theta$ pequeño y $n$ bastante grande según $D,\epsilon$. La cuenta en el grupo tiene norma condicional $\le L\epsilon^{1/p}\mathbf1_{U_l^0}$. Por (Ventanas) el costo relativo es $\le C_K D\sqrt L\,\epsilon^{1/p} A_p$.

Si $n$ queda por debajo del último umbral fijo, se usa $Q\le Z_m(x)$ y (MasaP), que dan una cota por $C_{K,p}\sqrt n$ para el cociente inicial. Para los demás $n$ al volver al denominador sin completar pagamos un factor a lo sumo dos. Por tanto, al elegir $D$ grande y después $\epsilon$ chico, se obtiene
$$
                   A_p\le C'_{K,p}+\tfrac12 A_p .
$$
El umbral en $n$ y el valor de $\theta$ sólo entraron en el primer término. Esto prueba (Cubrir).

**Versión con ventanas solapadas.** Para $m\ge n$ y todos los comienzos $x,\ldots,x+m-1$, el número de incrementos positivos de largo $n$ tiene norma $p$ a lo sumo
$$
                C_{K,p}\sqrt{mn}\, F_p(\delta\sqrt m).
 \tag{Deslizante}
$$
Basta agrupar los comienzos por clase módulo $n$ y usar $\lceil m/n\rceil$ bloques por clase, completando por la derecha. No se reemplazaron las discrepancias de un bloque por su masa sin pagar el factor de escala en (VentanasMasa).

<a id="capitulo-38"></a>

## 38 · Aproximación de bloques enteros y mezcla con el exterior en variación total

[Nota original](mezcla.md) · [Índice](#índice-de-la-demostración)

**Hipótesis.** (CU) localmente en la pendiente $\rho$ de un compacto interior $K$. Se usa el equilibrio ordinario en tiempo cero visto desde filas fijas. En los dos ambientes se usa el desempate inferior consistente en todos los destinos. Esta prueba usa [cobertura](#capitulo-37) y no necesita la identificación del paisaje. Es una extensión del problema de predicción de [G, §12](../../notas/G/OSBD_RepQ_mejora_polinomica.md). La observación del bloque incluye todos los gradientes enteros.

Sean $n,d\ge1$ enteros y
$$
     X=(\eta_1,\ldots,\eta_n),\qquad
     Y=(\eta_i:\ i\le-d\ \text{o}\ i\ge n+d).
$$
Con distancia de variación igual al supremo de la diferencia de probabilidades de sucesos,
$$
 \boxed{\quad
 d_{\rm TV}\big(\mathcal L(X,Y),\mathcal L(X)\otimes\mathcal L(Y)\big)
              \le C_K\min(1,\sqrt{n/d}).
 \quad}
 \tag{BloqueTV}
$$
La cota es para un bloque finito contra los dos semiejes completos. No implica que la distancia de variación entre las leyes de dos semiejes y su producto tenga esa tasa. La misma estimación vale para el error medio de predicción en variación total de la ley de $X$ dada $Y$, por desintegración sobre el alfabeto numerable de $X$.

### 1. Dos copias con un tubo común

Ponemos $c=v'(\rho)$, $M$ entero grande, $1\le n\le R\le M$, con $R$ entero. Tomamos dos ambientes de Poisson con sus equilibrios de pendiente $\rho$. Cada ambiente por separado tiene su ley ordinaria, y ambos coinciden en los relojes del tubo
$$
    \mathcal U_R=\{(i,s): -R^{3/2}\le s\le0,\ |i-cs|\le 4M\}.
$$
No se pide independencia de los relojes fuera del tubo entre los dos, ni independencia de sus pasados entre sí. Con $X_x$ el vector de gradientes en $(x,x+n]$ de la primera versión y $X'_x$ el de la segunda,
$$
 \boxed{\displaystyle
   \left\|\frac1M\sum_{x=0}^{M-1}\mathbf1_{\{X_x\ne X'_x\}}\right\|_p
          \le C_{K,p}\sqrt{n/R},\qquad 1\le p<\infty .}
 \tag{Copia}
$$

**Ensayo a una duración menor.** Basta probar la cota para grupos de $R$ comienzos consecutivos con primer sitio en $[0,M-1]$, dividiendo por $R$ en cada grupo y completando el último. Para completar sin acercarnos al borde del tubo también se puede usar como último grupo el de comienzos $M-R,\ldots,M-1$, superponiéndolo al anterior. Usaremos grupos contenidos en $[0,M-1]$.

En el primer ambiente construimos los dos equilibrios adicionales de pendientes $\rho\pm h$ en los mismos relojes. Sea $u\ge u_0$ grande y
$$
      u\le U=\min(h_0\sqrt R,R/n),\qquad
      r=R/u,\qquad t=r^{3/2},\qquad h=u/\sqrt R .
$$
Se fija $h_0>0$ suficientemente chico para permanecer en una ampliación interior de $K$. Se tiene $n\le r$, $h\sqrt r=\sqrt u$, $h t=R/\sqrt u$. Partimos el grupo en a lo sumo $C u$ subgrupos de $\le\lceil r\rceil$ comienzos. Para cada uno todos los extremos de altura usados en los incrementos de las ventanas están en un intervalo de filas $[a,b]\subset[0,2M]$ de largo $\le 3r$.

En $[-t,0]$ queremos lo siguiente para las tres entradas, las dos adicionales y la de pendiente $\rho$ en el segundo ambiente.

1. Las trayectorias elegidas hacia las dos filas extremas de cada subgrupo permanecen en $\mathcal U_R$.
2. El origen hacia $b$ de la pendiente $\rho+h$ queda a la izquierda del origen hacia $a$ de la copia de pendiente $\rho$. El origen hacia $b$ de esta última queda a la izquierda del origen hacia $a$ de la pendiente $\rho-h$.

Para obtener las dos condiciones basta que cada una de las trayectorias extremas esté en el tubo respecto de su **propia** característica de radio $\gamma\sqrt u\,r$, con $0<\gamma<\kappa_K/4$ en la ampliación. En efecto por (CU) las diferencias de las posiciones características al comienzo son de al menos $\kappa_K h t$ antes de incluir los desplazamientos de los destinos. Se absorbe $3r$ aumentando $u_0$. Para el confinamiento, la desviación adicional de las rectas respecto de las de pendiente $\rho$ es a lo sumo $\Gamma_K h t$, y $(\gamma+\Gamma_K)R/\sqrt u$ es menor que $M$ para $u_0$ grande. Por (TubM) de [G] a potencia tres y unión en los subgrupos, el fallo de este ensayo para el grupo entero cuesta $C_{K,q}u^{-q}$ para cada $q$. Se invocan sólo las probabilidades marginales. Si se usa la versión con restricción sobre el radio, basta reducir $h_0$, pues $\gamma\sqrt u\,r/t=\gamma h$.

**Intercambio.** En el éxito, por orden hacia los destinos, esas condiciones dan caminos en el tubo y orden de orígenes para todos los pares requeridos. Los elegidos a extremos interiores quedan entre las dos trayectorias extremas de su propia entrada. Para $a\le i<j\le b$ la trayectoria de $\rho+h$ hacia $j$ y la de la copia hacia $i$ se encuentran. Intercambiar las colas da
$$
           h^{\rho+h}_j(0)+h'^\rho_i(0)
                  \le h^{\rho+h}_i(0)+h'^\rho_j(0).
$$
La entrada anterior a $-t$ de cada camino se conserva en su ambiente. Todos los cobros usados en los sufijos se pueden transportar porque los dos trayectos se mantienen en los relojes compartidos. El encuentro se puede tomar justo antes o después de una marca. Con la otra comparación obtenemos para cada gradiente de las ventanas del grupo
$$
                        \eta^{\rho-h}\le\eta'^\rho\le\eta^{\rho+h}.
$$
El mismo encaje para $\eta^\rho$ en el primer ambiente vale por el acoplamiento ordinario incluso sin el ensayo. En consecuencia, en el éxito la cantidad de comienzos donde las dos listas difieren se mayora por la cuenta de discrepancias en ventanas deslizantes entre $\rho-h,\rho+h$. Según (Deslizante) de [cobertura](#capitulo-37), la norma $2p$ de esa cuenta, dividida por $R$, es $\le C_{K,p}\sqrt{n/R}(1+u)$.

**Sumación.** Si $U<u_0$ basta la estimación trivial aumentando la constante, pues $R/n$ está acotado en función de $u_0,h_0$. En los demás casos usamos $u=u_0,2u_0,4u_0,\ldots$ hasta $U$. En el primer éxito posterior al ensayo inicial hubo un fallo en $u/2$. Por Hölder el costo en norma $p$ del término correspondiente es a lo sumo $C_{K,p,q}\sqrt{n/R}(1+u)u^{-q/(2p)}$. El primer ensayo no precisa ese factor de fallo. En ausencia de éxitos basta el costo del último fallo a potencia $1/p$, que es $\le C_{K,p}\sqrt{n/R}$ tomando $q$ grande, pues $U\ge\min(h_0,1)\sqrt{R/n}$. La suma diádica tiene el orden pedido. El argumento seguido de la desigualdad triangular sobre grupos demuestra (Copia). Reducir la duración en cada ensayo permite que los dos comparadores quepan en **el mismo tubo** incluso para $R=M$.

### 2. Un exterior común a todos los desplazamientos

Sea $M$ potencia de dos. Utilizamos como exterior auxiliar
$$
                      Y_*=(\eta_i: i\le-8M\ \text{o}\ i\ge8M).
$$
Para cada $R\le M$, sea $\mathcal A_R$ la información de los relojes en $\mathcal U_R$. Construimos $Y_*^{(R)}$ con el mismo ambiente salvo que se remuestrea $\mathcal U_R$ independientemente, manteniendo todos los relojes fuera. Tiene la ley de $Y_*$ y es independiente de $\mathcal A_R$. Para todo $q>0$,
$$
           \mathbb P(Y_*^{(R)}\ne Y_*)\le C_{K,q}(R/M)^q .
 \tag{Exterior}
$$
En efecto, para $R\ge1$ se pide (TubM) hacia las dos filas $-8M,8M-1$ con radio $2M$ en toda la duración $R^{3/2}$, en los dos ambientes. Se incluyen ambos lados de los saltos en el tubo. Por orden, todos los destinos más exteriores tienen caminos elegidos que no usan ningún reloj de $\mathcal U_R$. El perfil a la entrada de esa losa es el mismo. Evaluando cada trayectoria en ambos ambientes y en los dos sentidos se obtienen alturas idénticas en todas esas filas con ancla común, lo cual incluye los gradientes de $Y_*$. El costo de los cuatro ensayos es el indicado. Para $R=0$ usamos la información trivial y ponemos $Y_*^{(0)}=Y_*$.

Para $x=0,\ldots,M-1$ sea $\pi_{x,R}=\mathcal L(X_x\mid\mathcal A_R)$, con $\pi_{x,0}$ la ley ordinaria, y
$$
       B_R=\frac1M\sum_{x=0}^{M-1}d_{\rm TV}(\delta_{X_x},\pi_{x,R}).
$$
Tenemos para $R\ge n$ entero $\|B_R\|_2\le C_K\sqrt{n/R}$ por (Copia). En efecto podemos conservar $\mathcal U_R$ y tomar todos los demás relojes independientes del ambiente original. Condicionado en éste, la ley de cada lista nueva es $\pi_{x,R}$ y su probabilidad de diferir de la original es la distancia escrita. Se usa Jensen sobre el promedio. Para todo $R$ se tiene además $B_R\le1$.

### 3. Telescopio de las leyes condicionales

Para funciones borelianas arbitrarias $\phi_x$ con valores en $[0,1]$ de la lista interior y el exterior común queremos acotar
$$
 \frac1M\sum_x\mathbb E\int\phi_x(v,Y_*)\,(\delta_{X_x}-\pi_{x,0})(dv).
$$
Se separa primero $\delta_{X_x}-\pi_{x,M}$ al costo $\mathbb E B_M$. Para el resto usamos $R=M,M/2,\ldots,1$ y $R'=R/2$ si $R>1$, $R'=0$ al final. En cada diferencia $\pi_{x,R}-\pi_{x,R'}$ la esperanza es cero al probar con $\phi_x(v,Y_*^{(R)})$, por independencia de las dos leyes aleatorias respecto del exterior remuestreado y porque tienen la misma media. Por tanto la contribución en valor absoluto es a lo sumo
$$
   2\,\mathbb E\left[\mathbf1_{\{Y_*\ne Y_*^{(R)}\}}(B_R+B_{R'})\right]
       \le C_{K,q} (R/M)^q\sqrt{n/R}.
$$
Usamos (Exterior) a orden $2q$, Cauchy–Schwarz y la desigualdad triangular para las distancias. También vale si $R'<n$ aumentando la constante. La suma diádica para $q>1/2$ da $C_K\sqrt{n/M}$. El promedio sobre los comienzos fue necesario para multiplicar por la **misma** excepción del exterior.

Por último, si $d\ge32n$ elegimos $M$ la mayor potencia de dos $\le d/16$. Para cada $x$ del promedio, el exterior trasladado de la afirmación está contenido en $Y_*$. Usamos en $\phi_x$ la misma prueba de (BloqueTV) trasladada junto con el bloque y mirando sólo ese subvector de $Y_*$. Por estacionariedad todos los términos originales del promedio son la misma diferencia de esperanzas. Tomando supremo se obtiene (BloqueTV). Para $d<32n$ basta la cota trivial.

### 4. Dos distinciones

El argumento parte de la comparación por cruces y del telescopio de [G, §§12.1–12.2](../../notas/G/OSBD_RepQ_mejora_polinomica.md). Allí la cota para funciones Lipschitz en la distancia de suma da en particular $C_K n/\sqrt d$ para listas de $n$ gradientes. Para las listas **consecutivas**, (Copia) usa que el costo de una desigualdad entera en la lista se puede controlar por la presencia de una discrepancia en la ventana y por el segundo momento de su número de traslaciones. La cota $C_K\sqrt{n/d}$ de aquí es para funciones acotadas arbitrarias y no cuesta un factor por todas las coordenadas.

La aproximación de un bloque interior por una única losa de relojes independientes del exterior no bastaría para el exponente escrito. En (Exterior) a $R=M$ no hay una excepción pequeña. El telescopio preserva en cada paso el costo de comparación de las listas, incluidas las duraciones más largas. No se ha deducido aquí una ganancia $o(d^{-1/2})$ a longitud fija para todo test medible del exterior.

<a id="capitulo-39"></a>

## 39 · Equilibrio local exacto de la semilla en un recinto de espacio y tiempo

[Nota original](equilibrio_local.md) · [Índice](#índice-de-la-demostración)

Suponemos (CU) en un intervalo abierto, con uniformidad para $\rho$ en un compacto interior $K$. Escribimos $c=v'(\rho)$, $R=T^{2/3}$ y $B=T^{1/3}$. Se usa el equilibrio ordinario bilateral $h^\rho$ con una única ancla en todas las épocas y los premios de semilla $H$ obtenidos de los **mismos** relojes. Una conexión ausente vale $-\infty$, y la afirmación incluye el acceso. No se usa la identificación del paisaje.

El problema de comparar las diferencias de altura en una ventana con las del equilibrio también aparece para otros modelos, por ejemplo en [Balázs, Busani y Seppäläinen, «Local stationarity in exponential last-passage percolation»](https://arxiv.org/abs/2001.03961). Aquí los gradientes de equilibrio pueden ser dependientes. La prueba utiliza [cobertura](#capitulo-37), el orden de los orígenes y la independencia de los relojes a ambos lados de un corte.

### 1. Enunciado

Fijados $0<d<D<\infty$, $A\ge1$, un entero $1\le n\le R$ y una fila de referencia $x$, consideramos los orígenes y los puntos de observación
$$
 \begin{aligned}
 \mathcal P_x&=\{(i,-s):dT\le s\le DT,\ |i+cs-x|\le A R\},\\
 \mathcal V_x&=\{(j,t):-n^{3/2}\le t\le0,\ |j-ct-x|\le n\}.
 \end{aligned}
$$
Existe $b>0$ según $K,A,d,D$ tal que para $1\le n\le bR$ se cumple, salvo probabilidad $\le C_{K,A,d,D}\sqrt{n/R}$, lo siguiente. Para cada $p\in\mathcal P_x$ hay un valor $C_p$ tal que simultáneamente
$$
       \boxed{\quad H(p;q)=C_p+h^\rho(q)\qquad(q\in\mathcal V_x).\quad}
 \tag{Local}
$$
En particular todas las familias de incrementos de la semilla coinciden exactamente con la de equilibrio en ese recinto. La cota es de acoplamiento del campo completo de diferencias, sin reescalarlo. Incluimos cualquier perfil no vacío de precios finitos en un subconjunto de la sección de $\mathcal P_x$ a un tiempo inicial fijo, poniendo $-\infty$ en el resto. Se suma la entrada y se toma el máximo. La diferencia aditiva puede depender del dato. La simultaneidad permite selección de esa entrada mirando incluso los relojes. Los precios se mantienen comunes a todos los destinos, y el centro $x$ se fija de antemano.

En la prueba se puede usar un recinto ligeramente ampliado en espacio. Así también se pueden hacer coincidir las decisiones de predecesor de los ganadores con las del árbol de equilibrio dentro del recinto original. La afirmación se refiere a las decisiones locales en la parte visitada y no requiere que cada geodésica permanezca en él hacia el pasado.

### 2. Un corte anterior al recinto

Ponemos $s_*=2n^{3/2}$, con $s_*<dT/2$ al reducir $b$. Para $u_0\le u\le h_0 B$ tomamos $h=u/B$, con $u_0$ constante grande y $h_0$ fijo suficientemente chico para las pendientes de comparación $\rho\pm h$ en una ampliación interior. Denotamos los dos equilibrios adicionales por $h^\pm$ y sus características por $c_\pm$. Primero fijamos $x$. Con fallo de probabilidad $\le C_q u^{-q}$ para todo $q$, los dos árboles elegidos hacia **todos** los destinos del recinto ampliado a radio $n+4$ tienen sus orígenes en $-s_*$ en
$$
          |i+cs_*-x|\le C_0 u n .
 \tag{Corte}
$$
Se puede tomar $C_0$ independiente de $b\le1$.

En efecto, trabajamos para cada pendiente $\rho'$ en sus propias coordenadas alrededor de $x+c' t$ con $c'=v'(\rho')$. En unidades de $n$ los destinos quedan a distancia $\le C(1+u\sqrt{n/R})$ de esa recta por (CU). Basta considerar para todo $i$ la entrada centrada en $-s_*$ respecto de la fila más cercana al centro de ese corte. Su módulo dividido por $\sqrt n$ es a lo sumo $V(1+|z|)^{3/4}$, donde $z=(i+c's_*-x)/n$ y $V$ tiene momentos uniformes de todo orden por (EspP) y la cota diádica de [celdas §1](manuscrito_equilibrio.md#capitulo-7). Para las duraciones entre los cortes, de $n^{3/2}$ a $2n^{3/2}$, (Trayecto) y (Enlace) de [coronas §1](manuscrito_equilibrio.md#capitulo-11) usan otro $V$ con los mismos momentos, que se puede sumar al anterior. Hacia cada $y$ en coordenadas de $n$ hay un competidor con origen a distancia $\le C V(1+|y|)^{1/20}$ y pérdida acotada por lo mismo en unidades de $\sqrt n$. El máximo con la entrada es por tanto al menos $-C(1+V)^2(1+|y|)^{3/4}$, aumentando la potencia de $1+V$ si hace falta. El premio desde $z$ con la entrada es a lo sumo
$$
          V(1+|z|)^{3/4}+C V(1+|y|)^{1/20}-k|z-y|.
$$
Por absorción de $V |z-y|^{3/4}$, todo origen óptimo satisface $|z-y|\le C(1+V)^4(1+|y|)^{3/4}$. Al imponer $(1+V)^4\le C u^{1/4}$ y cambiar de característica se obtiene (Corte). El costo de ese requisito sobre $V$ es del orden de fallo indicado por los momentos de cada orden. El cálculo cubre todos los tiempos y ambas posiciones en épocas de marca.

En adelante usamos un corte más amplio cuando haga falta redondear extremos. En particular un intervalo $W_x$ de filas de longitud entera $\le C_1 u n$ en $-s_*$ alrededor de $x-cs_*$ cubre (Corte) con margen, y se puede tomar $W_x=x+W_0$.

### 3. Orden común en la parte larga

Usaremos los valores diádicos $u=u_0,2u_0,\ldots\le U=h_0\sqrt{R/n}$. Al disminuir $b$ podemos suponer $U\ge 2u_0$, $R$ grande y $C_1 u n\le R/2$ para todos ellos. Para un mismo $u$ consideramos simultáneamente todos los $x=0,\ldots,\lfloor R\rfloor-1$. Queremos que a partir de cada sitio de la ventana en $-s_*$ dada por $|i+cs_*|\le 3 R$ las trayectorias de $h^+$ hacia atrás estén en $-s$ estrictamente a la izquierda de todos los orígenes de $\mathcal P_x$ a esa época, para todos los $x$ considerados y todo $s\in[dT,DT]$. Se exige lo simétrico a $h^-$. Llamamos $L_u$ a este suceso para los árboles con desempate inferior.

Su fallo tiene probabilidad $\le C_q u^{-q}$ para todo $q$. Por orden basta consultar las dos filas extremas de la ventana, con los redondeos hacia afuera. Para cada una, en duración $DT-s_*$ se aplica (TubM) de [G] a pendiente $\rho\pm h$ con radio $\gamma u R$, para $0<\gamma<\kappa_K d/4$ en la ampliación. En la posición en $-s$ la corrección respecto del centro $-cs$ consta de la posición relativa en el corte $-s_*$ y del término $(c-c_\pm)(s-s_*)$, salvo el radio de error. El último desplazamiento determinista tiene el signo necesario y módulo $\ge(\kappa_K d/2)uR$ por (CU). Basta tomar $u_0$ suficientemente grande. (TubM) trata todo el tiempo de una vez y la regla del prefijo conserva el árbol. Se pueden ampliar los radios de los orígenes de semilla en dos filas para cubrir ambos lados de una época de marca.

Fijado $x$, en $L_u$ y (Corte) las trayectorias de comparación hacia todos los destinos de $\mathcal V_x$ ampliada a radio $n+4$ quedan así en $-s$ a los lados prescritos de cada semilla. Hay acceso desde la semilla hacia cada destino. Se puede esperar verticalmente en la fila inicial hasta que la trayectoria proveniente de más a la izquierda la alcance, y continuar desde allí. La fila de cada destino está a la derecha de la inicial pues la trayectoria proveniente de más a la derecha también llega. Los márgenes estrictos permiten usar la convención del modelo en la época de inicio. El encaje por cruces de [mezcla §1](#capitulo-38) da en cada tiempo los gradientes del perfil de cada semilla entre los dos de comparación, en todo par de filas vecinas interiores de la ventana ampliada. Vale lo mismo para $h^\rho$ por orden.

Si además los gradientes de comparación entre los extremos de $W_x$ coinciden en $-s_*$, las alturas allí difieren en una constante. Por (Corte) las dos evoluciones en la ventana ampliada se pueden calcular usando sólo esas entradas. La diferencia de sus alturas es entonces esa misma constante, y sus gradientes coinciden. Obtenemos a cada tiempo los mismos gradientes de semilla y de equilibrio en el intervalo ampliado. Al sonar el reloj de una fila interior el incremento de altura es función de su gradiente inmediatamente anterior. Por tanto la diferencia de altura entre semilla y equilibrio en esa fila no cambia. Como las filas de dos secciones próximas se solapan, esta diferencia es una constante en toda $\mathcal V_x$. Formalmente se divide el intervalo de tiempos en trozos de longitud $\le1$, se sigue una fila central entera común en cada trozo con margen para su vecina, y se igualan las constantes en las secciones compartidas. El número de marcas en cada región finita es casi seguramente finito. Se obtiene igualmente el desempate del predecesor en el recinto sin ampliar.

### 4. Pagar la excepción del tramo corto

Sea $A_{x,u}$ el suceso de que en $-s_*$ los dos gradientes de comparación difieran entre los extremos de $W_x$ en al menos un sitio. Es (Corto) a longitud $m_u$ entre $n$ y $C_1 u n$, ajustando $C_1$ si hace falta. Para $u\ge2u_0$ se tiene, para todo $q>0$,
$$
  \mathbb P\{ A_{x,u},\ \text{falla (Corte) para }x,u/2\}
               \le C_q\,\delta_u\sqrt{m_u}\ u^{-q},
                \qquad \delta_u=2u/B .
 \tag{FalloLocal}
$$
El primer suceso consulta las pendientes del ensayo actual y el segundo las del anterior.

En efecto según §2 para ese fallo alguna de las variables $V$ allí usadas para $u/2$ debe exceder $c_0 u^{1/16}$, con $c_0>0$ suficientemente pequeño. Para la variable de los relojes posteriores a $-s_*$ se usa independencia de $A_{x,u}$ y (Corto). Para las variables de entrada un exceso implica, para alguna de las dos pendientes anteriores, una oscilación de altura centrada a tiempo $-s_*$ en un intervalo determinista de longitud $l_j\asymp 2^j n$ a nivel
$$
                   z_j\sqrt{l_j},\qquad z_j=c_2 u^{1/16}2^{j/4},
                  \qquad j\ge0 .
$$
Se usan las dos direcciones espaciales alrededor del centro correspondiente, ampliando al tamaño mínimo fijo si hace falta. Esto se sigue de la definición de $V$ por el supremo con la potencia $3/4$. Se aumenta $u_0$ para poder aplicar [celdas §3](manuscrito_equilibrio.md#capitulo-7). La prueba de oscilación se cubre por sucesos de los relojes anteriores al corte hasta antigüedad $t'=C 2^l z_j l_j^{3/2}$ con probabilidad $\le C_p(2^l z_j)^{-p}$ para cada $p$, $l\ge0$. Se aplica (Raro) de [bloque §1](#capitulo-35) al incremento en $W_x$ con $\delta_u$, usando la constante ya acotada en (Corto). El costo por suceso es a lo sumo
$$
              C_p(2^l z_j)^{-p/2}
                    \delta_u\sqrt{m_u+(t')^{2/3}+\delta_u t'} .
$$
Se tiene $\delta_u\sqrt n\le2h_0$, luego el radicando es a lo sumo $C m_u(1+2^l z_j 2^{3j/2})$. Elegir $p$ grande según $q$ y sumar en $l,j$ da (FalloLocal). No se necesita independencia entre los dos pares de pendientes.

### 5. Sumación y paso al sitio fijo

Para cada $x$ tomamos el primer $u$ diádico en que se cumplen a la vez $L_u$ y (Corte) para $x$. Si no existe, el costo del último fallo es $\le C_q U^{-q}\le C\sqrt{n/R}$ para $q\ge1$. Si existe y (Local) falla, se da $A_{x,u}$. Para $u=u_0$ ese costo es $\le C\delta_{u_0}\sqrt{m_{u_0}}\le C'\sqrt{n/R}$ por (Corto). Para $u>u_0$ hubo un fallo antes, de (Corte) para $x,u/2$ o de $L_{u/2}$. El primer caso ya se suma por (FalloLocal) usando $\delta_u\sqrt{m_u}\le C u^{3/2}\sqrt{n/R}$.

En el segundo caso promediamos en los $\lfloor R\rfloor$ valores de $x$. El fallo de $L_{u/2}$ es el mismo en todos. Por (Deslizante) de [cobertura](#capitulo-37), con $m_u\le\lfloor R\rfloor$ y $\delta_u\sqrt R=2u$,
$$
       \left\|\lfloor R\rfloor^{-1}\sum_{0\le x<\lfloor R\rfloor}
                       \mathbf1_{A_{x,u}}\right\|_2
                    \le C u\sqrt{m_u/R}\le C' u^{3/2}\sqrt{n/R}.
$$
Cauchy–Schwarz con el costo del fallo anterior da una serie sumable con la constante pedida. Se probaron las inclusiones de sucesos sin condicionar en la elección del primer éxito. La probabilidad del fallo original de (Local), con $\mathcal P_x,\mathcal V_x$ trasladadas conjuntamente, no depende del entero $x$ por estacionariedad. Por ello el mayorante promedio prueba el resultado en cada sitio fijo, con la misma constante.

En particular en una duración $T$, en una ventana de $n$ gradientes cerca de la característica, el error en variación total de la ley de la lista de semilla respecto de la lista de equilibrio es $\le C_K\sqrt n\,T^{-1/3}$, asignando cualquier lista en ausencia de acceso. Se puede reemplazar la semilla por un máximo de las semillas admitidas con precios. La comparación procede del mismo ambiente y es anterior al recorte de distribuciones o la aproximación por perfiles continuos.

<a id="capitulo-40"></a>

## 40 · Intersecciones de caminos casi óptimos cerca de una punta

[Nota original](punta.md) · [Índice](#índice-de-la-demostración)

**Contexto y alcance.** Se supone (CU) localmente en la pendiente $\rho$ en un compacto interior $K$. Usamos $c=v'(\rho)$, $R=T^{2/3}$, $B=T^{1/3}$, y $H=-\infty$ sin acceso. Se incluye el premio efectivo de los caminos que omiten cobros verticales. Los resultados son para los relojes ordinarios. No requieren la identificación del paisaje.

En [eje, 130, §1](../../eje/avances/130_dos_cadenas_disjuntas_con_una_salida_comun.md) del 13 de diciembre, entonces en revisión, se proponen cotas de potencia dos y cuatro para cadenas disjuntas con un corte común, con distintas hipótesis sobre el corte. Su §2 usa [eje, 08] y la segunda longitud de una palabra que permite omitir filas. La desigualdad cuadrangular de su (4) vale también para nuestros premios, por intercambio en encuentros con el cobro asignado en el lado correspondiente. La eliminación del corte con una segunda longitud de RSK no se traslada directamente a las visitas obligatorias. Además la ventana $\ell^\eta\le m\le M\le\ell^P$ no permite un $m$ divergente con $\ell$ acotado. En densidad fija damos una cota con potencia positiva, sin especificar que se alcancen aquellos exponentes. El sustituto de la inversión es imponer la intersección en una proporción positiva de las escalas cercanas al extremo.

### 1. Resultado

Fijemos $0<d<D<\infty$, $A\ge1$, y $h\ge0$, con
$$
        \theta=(1+h)/B,\qquad
 \begin{aligned}
     \mathcal P&=\{(i,-s):dT\le s\le DT,\ |i+cs|\le A R\},\\
     \mathcal V&=\{(j,t): |t|\le A(1+h)^3,\ |j-ct|\le A(1+h)^2\}.
 \end{aligned}
$$
Para $\theta$ suficientemente pequeño y cada $p\in\mathcal P,q\in\mathcal V$, consideramos todos los caminos de $p$ a $q$ con pérdida $\le h$ respecto de $H(p;q)$. Se admite también un camino con pérdida $\le h$ hacia $q$ desde una entrada ordinaria estacionaria $h^\rho$ en cualquier corte $-s$ del rango anterior, incluyendo esa entrada en el valor. En ambos casos se permite elegir $p,q,s$ después de ver los relojes.

Existen $\alpha>0,C<\infty$ tales que salvo probabilidad $\le C\theta^\alpha$ hay acceso en todas las parejas y se verifica lo siguiente.
$$
 \boxed{\begin{gathered}
   \text{Hay al menos }\alpha\log(1/\theta)\text{ losas de tiempo disjuntas}\\
   \text{en cada una de las cuales toda pareja de esos caminos}\\
   \text{cobra al menos una marca común.}
 \end{gathered}}
 \tag{Punta}
$$
Las losas tienen tiempos negativos de antigüedad comparable a $S$ en escalas diádicas $\theta^2 T\le S\le\theta T$. Cada una puede tener una marca común distinta para cada pareja. La altura $h$ se expresa en unidades originales, sin convertirla en un error de pendiente. Para los caminos exactos daremos también una marca común simultánea a todos los orígenes y destinos.

### 2. Una losa corta y dos datos exteriores

Para $S$ en ese rango usamos $R_S=S^{2/3},B_S=S^{1/3}$, coordenada transversal $(i-ct)/R_S$ y premios centrados en la pendiente $\rho$ divididos por $B_S$. Consideramos la losa
$$
                     [-S,-S+\sigma S],\qquad 0<\sigma<1/8,
$$
con $\sigma$ fijo pequeño que se elegirá al final. Las duraciones en ambos lados de la losa son positivas y el extremo $q$ está a distancia temporal comparable a $S$, con coordenada transversal acotada por $A\theta^{2/3}$. El cociente $h/B_S$ es a lo sumo $\theta^{1/3}$. Además $S\ge\theta^{-1}$ pues $T\ge\theta^{-3}$.

Sea $f_p(x)$ el perfil de premios de $p$ a la sección inferior de la losa y $g_q(y)$ el de la sección superior a $q$, ambos con el centrado de camino, normalizados restando en cada caso su valor en el sitio más cercano a cero transversal. La ausencia de acceso sólo admite el valor $-\infty$ antes de restar. Exigimos acceso en los sitios de normalización. Para una entrada estacionaria se usa como $f$ la altura de equilibrio en $-S$ con el mismo centrado espacial y reanclaje.

Llamamos buenas las condiciones siguientes para el pasado y para el futuro, por separado. Cada condición exige su parte para todas las entradas o todas las salidas. Con $M_0$ grande fijo y $r\in(0,1)$ fijo pequeño se pide
$$
 \begin{aligned}
    f_p(x)&\le M_0(1+|x|)^{3/4}+\lambda |x|,
       &|f_p(x)|&\le 1/20 &&(|x|\le r),\\
    g_q(y)&\le M_0-k |y|,
       &|g_q(y)|&\le 1/20 &&(|y|\le r)
 \end{aligned}
 \tag{Bordes}
$$
con $k>0$ fijo y $0<\lambda<\min(1,k)/2$. Se imponen las cotas superiores en toda la recta, y la condición de módulo pequeño incluye el acceso. La primera condición usa sólo los relojes hasta $-S$ y la segunda sólo desde $-S+\sigma S$. Los cortes de esas dos secciones deterministas no llevan marcas casi seguramente.

**Ensayo.** Cuando valen las dos condiciones, se utiliza el evento (Premios) de [premios locales §1](manuscrito_equilibrio.md#capitulo-15) con un solo centro en cero, radio $r$, error $1/20$, penalización $L=1$ y altura $H_0'$ grande. En efecto para un camino inactivo de extremos $x,y$ en la losa el valor total con los datos de borde es a lo sumo
$$
          M_0(1+|x|)^{3/4}+\lambda |x|+M_0-k|y|
                   +\tfrac1{20}(1+|x|)^{1/20}-|x-y| .
$$
Su supremo es finito. Por un camino activo hay un candidato de valor $\ge H_0'-3/20$ con acceso a ambas continuaciones. Tomamos $H_0'$ mayor que el supremo anterior más dos y que el mínimo de (Premios). Así cada camino de la lista del §1 es activo y su premio en la losa es $\ge H_0'-1$, pues su pérdida normalizada es $\le\theta^{1/3}$ y los dos datos de borde están acotados en módulo por $1/20$ en el radio activo. Esto prueba el cobro común por parejas en cada éxito del ensayo con ambos bordes buenos. El evento de ensayo, que incluye las condiciones locales y de fondo de (Premios), tiene probabilidad uniforme $\ge p_*>0$ al elegir $\sigma$ suficientemente chico y $\theta$ suficientemente pequeño después. Sólo utiliza los relojes dentro del intervalo temporal de la losa.

### 3. Frecuencia en bloques de índices desplazados

Escribimos $S=2^j$, $j_0\le j\le j_1$ según el rango del §1, $m=j_1-j_0+1=\log_2(1/\theta)+O(1)$. Las escalas satisfacen $j_0\to\infty$ cuando $\theta\downarrow0$, pero $j_0$ no tiene por qué ser comparable a $m$.

Usamos [coronas §§2–3](manuscrito_equilibrio.md#capitulo-11) en estos índices para un centro determinista fijo en tiempo y fila cero y para un número fijo de pendientes, permitiendo que varíen con $T$ en un compacto interior. Para cada tolerancia fija $\epsilon>0$, con $O(e^{-c m})$ de fallo se obtienen los controles citados allí con $\le\epsilon m$ índices excepcionales. Verificamos la extensión a un bloque desplazado. Para (Interior) la suma sobre coronas $k\ge j_0$ involucra a lo sumo $m+2$ variables independientes, con momentos exponenciales tan cercanos a uno como se necesite, fijado el parámetro exponencial. Para $k<j_0$ una corona sólo puede afectar al bloque si $W_k>L 2^{(j_0+2-k)/100}$. Se puede usar la misma cota $3+100\log_2^+(W_k/L)$ del número de excepciones, ahora multiplicada por ese indicador. El momento exponencial menos uno de cada término es a lo sumo $C_b L^{-1}2^{-(j_0-k)}$ para cualquier parámetro fijo $b$, usando los momentos de orden alto de $W_k$. El producto en esas coronas queda acotado. Para el control del perfil inicial en (Entorno), los intervalos índice de las pruebas de oscilación sólo comienzan en $j_0,\ldots,j_1$. La cuenta de subfamilias disjuntas da la misma suma elevada a $m$ y prefactor exponencial en $-m$. Las pruebas de corona en §3 de esa nota se suman también con $m$ en lugar de la cantidad total de índices desde cero. Esto prueba la extensión y permite desplazar por cualquier constante entera el rango para incluir fracciones temporales fijas.

#### 3.1. Futuro del ensayo

Usamos (Trayecto) y (Enlace) en torno al centro con velocidad $c$. En las escalas buenas, para todos los destinos de $\mathcal V$ en las unidades indicadas, el premio desde $y$ en el corte superior de la losa es $\le C-k|y|$, pues las duraciones son comparables a $S$ y las posiciones finales están en un compacto. Es la penalización de (Trayecto) con la punta final como referencia. El coeficiente $k$ puede tomarse fijo y positivo uniformemente en $\sigma\le1/8$.

En el tiempo $-S/2$ se puede iniciar un enlace a cada uno de los destinos con origen dentro de un compacto fijo y con pérdida acotada por una constante, por (Enlace). De $-S+\sigma S$ a $-S/2$ exigimos todos los accesos y una cota de módulo absoluto fija de los premios centrados a ese compacto desde $|y|\le1$, por [coronas §3.1](manuscrito_equilibrio.md#capitulo-11) en una corona negativa. Así hay un minorante simultáneo $-C$ para el valor antes de reanclar en $y$ próximo a cero. (Trayecto) para el recorrido entero confina entonces las posiciones intermedias de todos los ganadores a otro compacto fijo. Se pide el módulo espacial de los premios entre $-S+\sigma S$ y $-S/2$ en los dos compactos por la misma prueba de corona. De ese modo el máximo sobre posiciones intermedias tiene oscilación $\le1/20$ en un radio $r$ suficientemente chico, incluyendo la fila de normalización. Todas las pruebas de esos puentes se pueden hacer simultáneamente para las duraciones indicadas, usando [G] §§14.1–14.2. Se ha probado así la frecuencia para el segundo renglón de (Bordes). Las estimaciones auxiliares pueden haber usado más relojes, pero la condición exigida en (Bordes) sólo se lee en el futuro de la losa breve.

#### 3.2. Pasado del ensayo

Ponemos
$$
                a=\theta^{-1/4}/B,\qquad \rho_\pm=\rho\pm a,\qquad
                c_\pm=v'(\rho_\pm).
$$
Son pendientes interiores con margen porque $B\ge1/\theta$. Se tiene $a S^{1/3}\le\theta^{1/12}$ en todas las escalas. En los equilibrios de esas dos pendientes y de $\rho$ aplicamos el control anterior de frecuencia, con sus propias características. En $-S$ los centros de coordenadas difieren en $O(\theta^{1/12})$ en unidades de $R_S$. Para cada uno, tras anclar en el sitio más próximo a $-cS$, el perfil centrado en su propia pendiente queda acotado en módulo por $C(1+|x|)^{3/4}$, por (Entorno). Al cambiar a $\rho$ se añade un término de módulo $\le a S^{1/3}(|x|+1)$, admisible con la $\lambda$ del §2 para $\theta$ suficientemente pequeño. Los perfiles centrados y anclados en la misma fila cumplen además el módulo de $1/20$ al escoger $r$ pequeño, con margen. Para ello se usa el máximo desde $-2S$, con orígenes en un compacto fijo por (Entorno), (Trayecto) y (Enlace), y el módulo sobre esos puentes en una corona negativa. Así (Bordes) vale para las tres entradas estacionarias en las escalas buenas.

Para comprobar la estimación simultánea de $f_p$ desde semilla, se piden adicionalmente los óptimos de los dos equilibrios inclinados hacia los sitios con $|x|\le1$ en $-S$. En toda época $-s$ de $\mathcal P$ sus posiciones están a los dos lados del rango de orígenes de $\mathcal P$, las de $\rho_+$ a la izquierda y las de $\rho_-$ a la derecha. Este requisito puede imponerse a los elegidos simultáneamente en todas las escalas con fallo $O_q(\theta^q)$ para cada $q$. Basta el orden de los elegidos hacia las dos filas extremas y (TubM) de [G] hasta $-DT$, con radio $\gamma\theta^{-1/4}R$ para $\gamma$ suficientemente chico. La diferencia de desplazamiento es al menos $\kappa_K a(s-S)\ge (\kappa_K d/2)\theta^{-1/4}R$, y se absorben los radios fijos. Se suma en los $m$ índices, aumentando antes los momentos.

En particular todas las semillas tienen acceso hasta los sitios de $|x|\le1$, por la espera y el encuentro de [equilibrio local §3](#capitulo-39). Para un sitio cualquiera a la derecha de la fila de anclaje, la diferencia de valores desde $p$ entre ese sitio y el ancla se mayora por la del equilibrio $\rho_-$ en el mismo centrado. Basta intercambiar en el cruce con su camino hacia el ancla, que pasa a la derecha de $p$ en $-s$. Si el sitio carece de acceso sólo se pide el mayorante. Para un sitio a la izquierda se usa el equilibrio $\rho_+$. Para $|x|\le r$ se tiene también el minorante por el cruce opuesto, usando ahora la trayectoria del equilibrio hacia el sitio de prueba. Esto da (Bordes) para todas las entradas de semilla. Se ha usado el cambio de pendiente en toda la recta con el pequeño término lineal de (Bordes), pues una estimación meramente sublineal no absorbería esa inclinación para $|x|$ arbitrariamente grande.

Eligiendo los presupuestos de fallos en las pruebas anteriores, podemos exigir simultáneamente que como máximo $m/10$ índices fallen por el pasado y como máximo $m/10$ por el futuro, salvo probabilidad $O(e^{-c m})$. En el pasado exigimos también (Bordes) para las dos entradas estacionarias inclinadas. Las constantes y $r$ se toman antes de elegir $\sigma$ y $p_*$.

### 4. Ensayos con dos requisitos de exterior

Sea $E_j$ el indicador del ensayo de (Premios) en la losa breve, con media $p_j\ge p_*$, y sean $U_j,V_j$ los indicadores de fallo de (Bordes) en el pasado y en el futuro respectivamente. No usamos independencia de esas dos sucesiones con la sucesión completa de ensayos.

Al leer las losas en orden de tiempo creciente, $U_j$ está fijado antes de observar $E_j$, y $E_j$ es independiente de ese pasado. Por tanto las sumas de $U_j(E_j-p_j)$ son una martingala con diferencias acotadas por uno. Con el orden temporal inverso ocurre lo mismo para $V_j(E_j-p_j)$. También se aplica el cálculo a $E_j-p_j$. La independencia requerida incluye los relojes del pasado o futuro completos en cada paso por los intervalos de tiempo disjuntos. Con fallo $O(e^{-c(p_*)m})$ el valor absoluto de cada una de las tres sumas es $\le m p_*/10$, por la desigualdad exponencial de martingalas de diferencias acotadas. De ahí
$$
 \begin{aligned}
   \sum_j E_j(1-U_j)(1-V_j)
   &\ge \sum_j p_j(1-U_j-V_j)-3m p_*/10 .
 \end{aligned}
$$
Para evitar cobrar con pesos $p_j$ distintos en la intersección de los dos fallos, se puede y se hará **igualar las probabilidades** antes de aplicar este cálculo. En cada éxito usamos un uniforme independiente auxiliar y lo retenemos con probabilidad $p_*/p_j$. Así los indicadores que se usan tienen todos media $p_*$ y siguen siendo independientes de cada pasado y futuro respectivos. Los requisitos exteriores sólo usan los relojes. Por §3 el número de éxitos retenidos con ambos bordes buenos es entonces $\ge m p_*/2$ salvo probabilidad $O(e^{-c' m})$. Al olvidar los uniformes no se pierde ningún éxito necesario. Como $m=\log_2(1/\theta)+O(1)$, el argumento del §2 concluye (Punta). El paso de martingalas importa cuando la probabilidad de (Premios) es muy inferior a la fracción admitida de escalas con malos bordes.

### 5. Una marca común a todos los óptimos exactos

En cada losa exitosa hay una marca cobrada por **todos** los óptimos exactos del §1 simultáneamente, cualquiera que sea su origen, destino o desempate. Damos el refuerzo sugerido en la revisión independiente.

Los tramos de estos óptimos en la losa son óptimos entre sus propias puntas. Todos quedan en el radio $r$ y tienen premio $U\ge H_0'-5/20$, por el candidato del §2 y los dos datos de borde. Se toman un tramo cuya fila de entrada sea la mínima y otro cuya fila de salida sea la mínima. Esas filas existen por el confinamiento. El mínimo y el máximo puntuales son admisibles y conservan la suma de los premios. En efecto todo óptimo cobra una marca de la losa exactamente cuando está en la fila marcada inmediatamente después, sea por avance o verticalmente. Se usa esta regla en ambos caminos ordenados. En cada marca el multiconjunto de filas posteriores se conserva y los términos afines también se conservan. Tanto el mínimo como el máximo quedan en el radio $r$, luego sus premios son $\le H_0'+1/20$ incluso si alguno es inactivo, por (Inactivo). Así el mínimo une las dos filas mínimas y su premio es $\ge H_0'-11/20$. Entre estas puntas tomamos el inferior de todos los óptimos de la losa. Simétricamente entre las dos filas máximas tomamos el superior de los óptimos. En ambos casos se considera la optimización sin restricción. El premio es $\ge H_0'-11/20$ y por (Inactivo) ambos caminos son activos.

Con puntas ordenadas en ambos extremos el mínimo y el máximo de dos óptimos son a su vez óptimos para las puntas respectivas, por la misma conservación. Los óptimos extremos existen por finitud en el cono de cada destino y esta operación. Por tanto los dos elegidos encierran todos los tramos originales. Por (Premios) comparten una marca en la losa, pues ambos superan $H_0'-1$. Inmediatamente después de esa marca todos los tramos están en la fila marcada y por optimalidad todos la cobran.

Para candidatos con déficit positivo se conserva la conclusión por parejas.  Tampoco se deduce aquí la potencia particular de [eje, 130]. Los insumos de inversión y omisiones de [eje, 119–129] estiman errores cuando $\ell\to\infty$. En el presente argumento el costo que se puede hacer pequeño proviene de las escalas entre $\theta^2T$ y $\theta T$, y el requisito de entrada se deriva de las dos pendientes de comparación en la recta.

<a id="capitulo-41"></a>

## 41 · Separación de los cambios de pendiente visibles en una ventana

[Nota original](paisaje/saltos.md) · [Índice](#índice-de-la-demostración)

Suponemos (CU) en $I$ y tomamos los equilibrios ordinarios simultáneos con pendientes en un compacto interior $K$. Usamos [bloque](#capitulo-35), [estabilidad](manuscrito_equilibrio.md#capitulo-10), [anticoncentración](manuscrito_equilibrio.md#capitulo-6) y (Paisaje) de [OSBD](#capitulo-31). Las afirmaciones son locales uniformes en las pendientes. Para intercalar pendientes se toma la envolvente convexa de $K$ ampliada dentro de $I$ con margen fijo. $x$ es un sitio fijo a tiempo cero. Un cambio visible en $(x,x+n]$ es un salto de la lista de $n$ gradientes al variar la pendiente. Se demostrará que la probabilidad de ver dos de esos saltos y aun la esperanza del número de saltos adicionales son de orden estrictamente menor que $\delta\sqrt n$ cuando ese producto es pequeño.

### 1. Convención en los saltos y primer momento

Se acoplan según [A, §3.2](../../notas/A/OSBD_integrabilidad_bulk.md) los equilibrios de un denso numerable de pendientes en $I$ por los relojes bilaterales. A tiempos prefijados y en cada fila sus gradientes son enteros no decrecientes en la pendiente. En una ventana compacta de pendientes se acotan por los valores en dos pendientes exteriores fijas, casi seguramente finitos. Admiten versiones laterales en todos los puntos. En cada pendiente determinista los límites laterales coinciden casi seguramente con el equilibrio de esa pendiente. Basta agregarla a la lista numerable y usar que la diferencia de medias entre dos pendientes es su distancia. La conclusión vale simultáneamente para conjuntos numerables de sitios, tiempos y pendientes prefijados. Al restringir a una cantidad finita de filas hay sólo un número finito de cambios en cada compacto. Contamos una vez cada valor de pendiente con cambio, aunque en ese valor cambien varias filas o haya saltos de varias unidades.

Para $\rho_0<\rho_1$, $\delta=\rho_1-\rho_0$ y $z=\delta\sqrt n$, sea $N_n(x)$ el número de cambios en $(\rho_0,\rho_1)$ del bloque $(x,x+n]$. Se puede calcular por las particiones diádicas sucesivas de $[\rho_0,\rho_1]$, contando los subintervalos con incremento positivo del total del bloque. Como los gradientes son no decrecientes, las cuentas crecen a $N_n(x)$. Todas las observaciones se pueden hacer en pendientes deterministas. Por (Corto) y convergencia monótona,
$$
                      \mathbb E N_n(x)\le C_K z .
 \tag{Numero}
$$
Vamos a probar
$$
 \boxed{\displaystyle
    \lim_{s\downarrow0}\ \sup_{0<z\le s}
      z^{-1}\mathbb E[(N_n(x)-1)^+]=0.}
 \tag{Separados}
$$
El supremo incluye $n\ge1$ entero y todas las pendientes admisibles. No hay límite previo en el tamaño del bloque.

### 2. Una masa positiva no desaparece en la escala del bloque

En la notación de [bloque](#capitulo-35), con $Z_n=Z_n(0)$ para las pendientes extremas, se cumple
$$
 \lim_{\theta\downarrow0}\ \limsup_{s\downarrow0}\ \sup_{0<z\le s}
       z^{-1}\mathbb P(0<Z_n\le\theta\sqrt n)=0 .
 \tag{Pequena}
$$

**Un hecho condicional de losa.** Sea $t\to\infty$, $R=t^{2/3}$, $B=t^{1/3}$. Consideremos dos entradas deterministas $f,g$ con precios centrados arbitrarios en un mismo conjunto no vacío de sitios de una ventana de radio fijo en unidades de $R$. Los dos destinos $a<b$ están en una ventana de radio fijo en la misma característica y $(b-a)/R$ queda separado de cero. Usamos las cuatro trayectorias inferiores elegidas y los valores $F(a),F(b),G(a),G(b)$ con esas entradas en una losa fresca de duración $t$, exigiendo acceso. Llamamos exteriores a los caminos de $g$ hacia $a$ y de $f$ hacia $b$, interiores a los de $g$ hacia $b$ y de $f$ hacia $a$. Entonces tiene probabilidad que tiende uniformemente a cero, primero al crecer $t$ y luego al bajar $\lambda$ a cero, el suceso conjunto siguiente.

* Los exteriores son disjuntos en posiciones en toda la losa, con el de $g$ a la izquierda. Los dos caminos de cada entrada comparten el prefijo hasta el corte medio.
* Se tiene $0<F(b)-G(b)-F(a)+G(a)\le\lambda B$.

Damos una prueba por subsecuencias que permite precios sin hipótesis de regularidad. En las unidades de (Paisaje), restamos en cada entrada su máximo. En una ventana espacial compacta fija, tomamos los hipógrafos verticales en los sitios, compactificando el eje $[-\infty,0]$ y agregando la base de altura $-\infty$ en toda la ventana. Extraemos límites de Hausdorff. Son hipógrafos de funciones semicontinuas superiores con máximo cero. Las posiciones de los destinos también convergen tras extraer. Las constantes $\sigma,\tau$ están acotadas por arriba y separadas de cero. Tomamos una pendiente límite y trasladamos en filas para usar el mismo origen de coordenadas, con redondeos tendientes a cero.

Por (Paisaje) y acceso simultáneo se obtiene convergencia conjunta de los cuatro valores a los máximos del paisaje desde esas entradas. En efecto una función continua y acotada en la base se suma a la altura en el hipógrafo y se maximiza. Los niveles muy negativos no pueden ganar. Se puede tomar un límite conjunto con los caminos por [consecuencias §4](#capitulo-32), usando como minorante al competidor de precio cero y $f,g\le0$ después de normalizar. Todo límite de camino es una geodésica óptima con entrada, por la igualdad en las particiones y la semicontinuidad superior de la entrada límite. Más explícitamente, se extrae también el precio del origen elegido, ajustado por los premios en el compacto y el competidor de precio cero. Su límite es a lo sumo el precio límite en la posición límite. Al sumar con el premio del camino se alcanza el máximo, por lo que no puede quedar ninguna pérdida.

Cada una de estas geodésicas desde la entrada al destino es única casi seguramente. Para el origen se aplica [anticoncentración §7.3](manuscrito_equilibrio.md#capitulo-6) al compacto con la entrada como precio. Para cada corte racional intermedio se usa el mismo argumento en la primera losa, sumando como precio en el extremo intermedio el premio del paisaje hasta el destino, independiente de esa losa. Se toma una sucesión de compactos crecientes para ese extremo. Así todo maximizador pasa por la misma posición en cada corte racional, lo que fija toda la curva. La prueba no exige unicidad simultánea para todos los pares aleatorios de extremos.

Si el suceso tuviese probabilidad no despreciable para $\lambda\to0$, extraemos también su indicador. Cuando el indicador límite vale uno, los interiores se encuentran en $[1/2,1)$ en unidades de tiempo de la losa. En efecto en el corte medio están ordenados al revés de los destinos, admitiendo igualdad en el límite. El intercambio en ese encuentro da dos caminos óptimos para las consultas exteriores por la igualdad de las sumas de premios en el límite. Por unicidad, los exteriores se encuentran. Por [Dauvergne, lemas 3.3(2) y 5.1](https://arxiv.org/pdf/2302.07802) coinciden en un intervalo de longitud positiva. Se aplica ahora exactamente el argumento de [horizonte §3](#capitulo-33) con (SinParCercano) en una lista numerable de intervalos racionales interiores. Los premios de tramo del segundo camino se acotan inferiormente en probabilidad en unidades de $B$ por [estabilidad §2](manuscrito_equilibrio.md#capitulo-10), uniforme para las entradas normalizadas, y el primero es el óptimo elegido desde $g$. En el evento discreto los exteriores son disjuntos. Por tanto la probabilidad de coincidencia en tal intervalo con indicador límite uno es nula. Esto contradice el supuesto y prueba el hecho condicional, sin exigir que las dos entradas estén ordenadas.

**Aplicación.** Repetimos [bloque §3](#capitulo-35) con $D_0,L,R=Ln,t=R^{3/2},B=\sqrt R$ y la misma ventana $W$ de radio $C_K D_0 R$. Basta tratar $z\le 1/\sqrt L$. Promediamos en $x=0,\ldots,R-1$. El costo de (Fuera) es a lo sumo $C_{K,q}D_0^{-q}\sqrt{D_0 L}\,z$ por (Corto). En el resto, por orden, los cuatro orígenes están en $W$. En efecto, hacia un mismo destino la trayectoria elegida de la pendiente mayor está débilmente a la izquierda de la de la menor. En cada marca de $i$ el predecesor es $i-1$ cuando $\eta_i\ge0$ y es $i$ en el resto. La comparación de las reglas en caso de encuentro y el orden de los gradientes prueban la afirmación. Para cada entrada también vale el orden en el destino. Por tanto bastan los dos orígenes exteriores para la localización.

Los cuatro elegidos siguen elegidos tras restringir las entradas a $W$. En $-t$ hace falta que $\operatorname{osc}_W D>0$, por (Rastro), a costo $\le C_K\sqrt{D_0L}\,z$. El número de $x$ en que alguna entrada restringida tiene dos posiciones distintas en el corte medio cuesta al promediar e integrar a lo sumo $C_K(D_0/L)\sqrt{D_0L}\,z$ por (RamasD) y la misma cuenta de cambios de grupo, aplicada a ambas entradas. En lo que resta, los exteriores están estrictamente ordenados en todo el tramo por (Rastro) y ambos prefijos por entrada son comunes. En la escala del hecho condicional, con $f$ para la pendiente menor y $g$ para la mayor, el umbral es $\lambda=\theta/\sqrt L$. Los precios de ambas entradas usan el mismo centrado por $\rho_0$. Por tanto el costo es a lo sumo $\epsilon C_K\sqrt{D_0 L}\,z$ escogiendo $\theta$ chico y $n$ suficientemente grande. Para los tamaños restantes se puede reducir $\theta$ de nuevo, porque $Z_n$ es entero. Elegir primero $D_0$ grande con $L=\lceil D_0^6\rceil$, después $\epsilon$ chico y al final $\theta$, prueba (Pequena).

### 3. Inversiones de colores en el perfil de entrada

Fijemos cualquier partición finita $\rho_0=r_0<r_1<\cdots<r_m=\rho_1$. Escribimos $\alpha_i=r_i-r_{i-1}$ y $u_i=(v(r_i)-v(r_{i-1}))/\alpha_i$. Una unidad de la discrepancia entre $r_{i-1}$ y $r_i$ se llama de color $i$. Sea $a^i_x$ la cantidad en el sitio $x$, $A^i_x$ la cantidad transferida cuando suena $x$, y $D^i_x=h^{r_{i-1}}_x-h^{r_i}_x$. Dentro de cada color seguimos las etiquetas enteras de [A, §4](../../notas/A/OSBD_integrabilidad_bulk.md) en $(D^i_{x-1},D^i_x]$, fijando las anclas enteras y propagándolas. En un mismo sitio los colores mayores están delante. Como $A^i_x>0$ implica $A^k_x=a^k_x$ para $k>i$, cada par de unidades de colores distintos cambia de orden a lo sumo una vez, al llegar la unidad de color mayor al sitio ocupado por la de menor color.

Para $i<k$, la tasa de adelantamientos por sitio es
$$
 \mathbb E[A^k_0 a^i_1]=\alpha_i\alpha_k(u_k-u_i)
                                  \le \Gamma_K\delta\alpha_i\alpha_k .
 \tag{TasaColor}
$$
La primera igualdad es (Ad) de [A] también si $i,k$ no son consecutivos. En efecto, para un intervalo de pendientes estrictamente a la izquierda de $[r_{k-1},r_k]$ se escribe su discrepancia como diferencia de las dos discrepancias de intervalos que terminan en $r_{k-1}$. Se resta (Ad) para las dos ternas, omitiendo la segunda si es de longitud cero. Las longitudes por las velocidades son incrementos de $v$ y se restan exactamente. La triple estacionariedad y las densidades y velocidades deterministas requeridas en (Ad) valen por [A, §3] y los primeros momentos de (Transporte). En particular para la corriente de una altura el error respecto de $t v$ tiene norma dos $O_K(\sqrt t)$ por (Transporte) y (EspP). La desigualdad es (CU).

Sea $W$ un intervalo determinista de sitios. Contamos pares formados por una unidad inicial de color $k$ en $W$ y una de color $i<k$ estrictamente a su derecha en $W$. Los llamamos inversiones. Sea $I_W$ el número total. Si $C_W(t)$ cuenta los adelantamientos durante una duración $t$ de pares cuya unidad de color mayor **partió** en $W$, sin restricción para la otra, entonces
$$
                 \mathbb E C_W(t)\le C_K |W|\,t\delta^3 .
 \tag{Pago}
$$
En efecto se envía la masa uno de cada adelantamiento desde el sitio inicial de la unidad de color mayor hasta el de adelanto. Por invariancia espacial y Tonelli la media enviada por sitio es la recibida, aunque el destino del adelanto pueda estar lejos de $W$. La recibida es $t$ por la suma de (TasaColor), por compensación y estacionariedad temporal. Se puede etiquetar por orden dentro de cada color sin depender de las anclas. Esta cuenta se hace sobre los colores finos fijados, sin reagrupar sus etiquetas al propagarlas.

**Eliminar todos los orígenes en $W$.** Supongamos que, después de la evolución hasta $t$, ningún óptimo hacia ningún destino para ninguna de las entradas $h^{r_l}$ tiene su origen en $W$. Entonces $C_W(t)\ge I_W$. De hecho sea $B_*$ la etiqueta de color $k$ que empieza en $x$ y $A_*$ la de color $i$ en $y>x$, ambas en $W$. Si el par no se adelantó, a tiempo $t$ hay una fila $j$ entre sus posiciones tal que
$$
                   D^k_j(t)\ge B_*,\qquad D^i_j(t)<A_* .
$$
Se puede tomar la posición de $B_*$. Sea $p$ el origen del elegido hacia $j$ para $r_{k-1}$ y $q$ el análogo para $r_i$. La evaluación cruzada da
$$
      B_*\le D^k_j(t)\le D^k_p(0),\qquad
               D^i_q(0)\le D^i_j(t)<A_* .
$$
Luego $p\ge x$, $q<y$, y $p\le q$ porque $r_i\le r_{k-1}$ y los elegidos se ordenan en la pendiente. Esto da un origen en $[x,y)\subset W$. El argumento cubre de manera individual todos los pares finos, también entre colores no consecutivos.

#### 3.1. Probabilidad condicional de eliminación

Sea $R$ un entero grande con $t=R^{3/2}$, $B=\sqrt R$, $\delta B\le1$ y $W$ una ventana de radio $D R$ en torno a una fila $w$, $D\ge1$ fijo. En $W'$ de radio $(D+3)R$ y mismo centro, pedimos que cada uno de los dos perfiles extremos centrados por **su propia pendiente** tenga oscilación $\le H B$, $H$ fijo grande. Denotamos por $G_W$ ese evento inicial. En él todas las entradas centradas por $\rho_0$ tienen oscilación a lo sumo $C_{D,H} B$ en $W'$. En efecto los incrementos están entre los de los extremos y la corrección determinista es a lo sumo $2(D+3)\delta R$.

Condicionalmente en el pasado en $G_W$ se logra eliminar todos los orígenes indicados con probabilidad $\ge p_{K,D,H}>0$ para $R$ suficientemente grande. Para ello tomamos dos orígenes exteriores $w_\pm=w\pm\lfloor(D+2)R\rfloor$ y el destino $j_0=w+\lfloor v'(\rho_0)t\rfloor$. Pedimos que **cada uno** de los dos premios hacia $j_0$ con el centrado de $\rho_0$ supere al máximo desde $W$ en más de $(C_{D,H}+1)B$, con acceso simultáneo. Basta para todos los destinos. Si desde un origen interior se ganara hacia $j<j_0$, se intercambia con el camino desde $w_-$ hacia $j_0$ en un encuentro forzoso por el cruce. Resultaría una ventaja estricta para el origen exterior hacia $j$. Para $j>j_0$ se usa $w_+$. La comparación se hace en cada perfil por separado y no requiere una unión de probabilidades en su número.

El pedido sobre el paisaje fresco tiene probabilidad uniformemente positiva. Si no, extraemos con pendiente convergente y usamos (Paisaje) a duración $t$ y acceso simultáneo en compactos. La sección de origen variable converge, en las unidades correspondientes, a Airy$_2$ menos la parábola por [consecuencias §§1 y 3](#capitulo-32). En el límite los dos orígenes exteriores son puntos a distancia estrictamente positiva del intervalo central. Con probabilidad positiva sus dos valores superan al supremo del intervalo por cualquier constante prescrita. Para verificarlo, usamos [Corwin y Hammond, teorema 3.1](https://arxiv.org/pdf/1108.2291). La primera curva parabólicamente corregida, salvo un factor fijo, tiene condicionalmente en sus extremos, el exterior y las demás curvas, ley de puente browniano condicionado a permanecer encima de la segunda curva. Tomamos extremos estrictamente exteriores a los dos puntos. Casi seguramente la segunda curva es continua y separada en esos extremos de los valores prefijados. Existe una función continua que los une, estrictamente por encima de la segunda, con dos picos que satisfacen la condición con margen. Un entorno uniforme conserva la condición y tiene probabilidad positiva para el puente por soporte pleno, luego también para su ley condicionada. Portmanteau con holgura da la contradicción. El pedido de eliminación usa sólo el campo en la losa posterior al dato inicial.

Integrando sobre $G_W$ y usando (Pago) resulta
$$
                  \mathbb E[\mathbf1_{G_W} I_W]\le C_{K,D,H} |W| t\delta^3.
 \tag{Inversion}
$$
No se pretende un minorante uniforme de la probabilidad de eliminación para entradas arbitrarias sin el control de oscilación.

#### 3.2. Pagar los datos que no tienen la oscilación pedida

Sea $N_W$ el número de subintervalos de la partición con discrepancia positiva entre los extremos espaciales de $W$. Para cada $q>0$,
$$
                 \mathbb E[N_W\mathbf1_{G_W^c}]
                   \le C_{K,D,q} H^{-q}\delta\sqrt R .
 \tag{MalDato}
$$
En efecto fijamos el color $i$. Si falla $G_W$, una de las dos pruebas de oscilación en el intervalo de longitud $O_D(R)$ falla en una de las escalas de [celdas §3](manuscrito_equilibrio.md#capitulo-7). Se amplía a la longitud mínima $d_0$ de esa nota si hace falta. La prueba sólo usa relojes hasta una antigüedad de $C_D 2^j H R^{3/2}$ y tiene probabilidad $\le C_{K,D,m} H^{-m}2^{-jm}$ para todo $m$ grande, cuando $H$ es suficientemente grande según $D$. Aunque la pendiente del perfil cuyo control falló no tenga por qué ser una de las pendientes del color $i$, la prueba es de relojes recientes, por lo que (Raro) de [bloque §1](#capitulo-35) para el color $i$ se aplica sin cambios. Se usa la cota de $A$ ya probada y $\alpha_i\sqrt R\le1$, de donde el costo sumado en $j$ es $\le C_{K,D,q}H^{-q}\alpha_i\sqrt R$ tomando $m$ grande. Se suma en los colores.

**Tamaños finitos en (Inversion).** La constante de (Inversion) puede cubrir también los tamaños inferiores al umbral que depende de $K,D,H$. Para ello se usa otro destino de prueba, por ejemplo $j_0=w_++1$. Durante la primera mitad de la losa se imponen $M$ marcas en cada uno de $w_-,w_+$ y ninguna otra en $[w_-,j_0]$. Durante la segunda mitad se impone exactamente la palabra creciente de $w_-+1$ hasta $j_0$, sin otras marcas en esas filas, y sin anillos adicionales en $w_-$. Ambas trayectorias exteriores pueden cobrar su primera pila y seguir por esa palabra desde el sitio que les corresponde. Ningún origen de $W$ puede cobrar en $w_-$ ni alcanzar $w_+$ durante la primera mitad. Eligiendo $M$ suficientemente grande se fuerza la ventaja con los centrados para las pendientes del compacto. Las probabilidades son positivas, con un mínimo positivo en una lista finita de tamaños. Se puede tomar $D$ entero y los centros $w$ enteros en todos los usos. Esto deja libre la elección de $H$ incluso si después se consideran bloques de una fila.

### 4. Contar cambios consecutivos

Fijamos la partición finita de §3, un bloque final $(x,x+n]$ a tiempo cero y un color activo cuando la masa de ese color en el bloque es positiva. Sea $N$ el número de colores activos. Fijada una tolerancia arbitrariamente pequeña $\epsilon>0$, por (Pequena) podemos eliminar los colores con masa en $(0,\theta\sqrt n]$ con costo en esperanza $\le\epsilon z$ tomando $\theta$ suficientemente chico y luego $z$ suficientemente chico. En efecto a cada color le corresponde $\alpha_i\sqrt n\le z$ y se suman las cotas.

Repetimos el promedio de (Corto) en $x=0,\ldots,R-1$, con $D_0$ entero grande, $L=\lceil D_0^6\rceil$, $R=Ln$, $t=R^{3/2}$, $B=\sqrt R$, $\delta\sqrt R\le1$. En cada $x$ eliminamos además los colores activos en que falló la localización de sus dos orígenes exteriores a tiempo $-t$, cada uno en su propia característica con radio $D_0R$. El costo en esperanza es a lo sumo
$$
                     C_{K,q}D_0^{-q}\sqrt{D_0L}\,z
$$
por (Fuera) con (Corto), sumando en los colores. Para todos los tamaños, $D_0 R/t\le D_0^{-2}$ permite el uso del lema al fijar $D_0$ grande. Así todos los orígenes exteriores requeridos entran en una ventana común $W$ a tiempo $-t$, de centro entero próximo a $-v'(\rho_0)t$ y radio $D R$ con $D$ entero $\asymp_K D_0$. El error de velocidad es $\le\Gamma_K\delta t\le\Gamma_K R$.

Cada color conservado da, por (Rastro), un color activo entre los extremos de $W$ en $-t$. En particular tenemos la cota por $N_W$ del §3.2, con $\mathbb E N_W\le C_K\sqrt{D L}\,z$ por (Corto). El costo en esperanza de descartar todos los conservados si falla $G_W$ en el corte $-t$ es $\le C_{K,D,q}H^{-q}\sqrt L\,z$ por (MalDato).

Supongamos que quedan $b\ge2$ colores $i_1<\cdots<i_b$. Hacemos $b-1$ consultas con los cortes en la lista de pendientes $s_l=r_{i_l}$, $1\le l<b$. Se completan con $s_0=r_{i_1-1}$, $s_b=r_{i_b}$. En cada consulta $l$ tomamos los dos óptimos de la entrada $s_l$ hacia $x,x+n$.

* Ambos orígenes están en $W$ por orden, usando el origen de $r_{i_1-1}$ hacia $x+n$ y el de $r_{i_b}$ hacia $x$. Las entradas restringidas a $W$ de las $b-1$ consultas son distintas módulo constantes, pues entre consultas sucesivas hay un color conservado con incremento positivo sobre $W$. Todas las entradas $r_i$ de la partición dan a lo sumo $1+N_W$ listas distintas de este tipo en el corte inicial.
* Si en una consulta los elegidos tienen distinta posición en el corte medio, se cuenta esa consulta usando las listas restringidas. Para cada entrada restringida, dados los datos de $-t$, el promedio de la cantidad de $x$ que pueden dar este caso es $\le C_K D/L$ por (RamasD) y la cuenta de cambios de grupo de [bloque §3](#capitulo-35). Las constantes son válidas tomando $D_0$ grande independientemente de $n$. En la prueba de (RamasD) sólo se requiere $C D/\sqrt R$ suficientemente chico para el cambio de pendiente y una duración grande a radio fijo. Se suma sobre las listas determinadas por el pasado, usando $1+N_W\le 2N_W$ cuando hay consultas. Tras integrar, el costo de estos cortes al promediar es $\le C_K(D/L)\sqrt{D L}\,z$. No se fija la lista de colores conservados antes de este mayorante.

En las demás consultas los dos orígenes son el mismo $j$ por la consistencia de los prefijos. Sean $a,b'$ las discrepancias agregadas de los intervalos $[s_{l-1},s_l]$ y $[s_l,s_{l+1}]$, respectivamente. Sus masas sobre el bloque final son ambas mayores que $\theta\sqrt n$. Los orígenes hacia $x+n$ de $s_{l-1}$ y hacia $x$ de $s_{l+1}$ también están en $W$ por la misma comparación de los dos extremos, que se eligieron para conservar los colores respectivos. Por (Rastro) para el primer intervalo, entre $j$ y el origen de su pendiente menor hacia $x+n$ en $-t$ hay masa de $a$ mayor que $\theta\sqrt n$, estrictamente a la derecha de $j$. Para el segundo intervalo la masa de $b'$ a la izquierda de $j$, incluyendo $j$, es mayor que $\theta\sqrt n$. Por tanto hay más de $\theta^2 n$ inversiones en $W$ entre esos grupos de colores finos.

Los pares así contados en consultas distintas son distintos. En efecto, el par de grupos vecinos de la partición $s_0,\ldots,s_b$ determina el corte, incluso en los dos extremos de la lista. Esta afirmación se usa por cada $x$ por separado. Así la cuenta de las consultas restantes para ese $x$ se mayora por $\mathbf1_{G_W} I_W/(\theta^2 n)$, donde se usan exclusivamente los datos del corte $-t$. Podemos descartar toda información de la elección de las consultas. Por (Inversion), el costo en esperanza es a lo sumo
$$
            C_{K,D,H}\frac{R t\delta^3}{\theta^2 n}
               \le C_{K,D,H,L,\theta}\, z^3 .
$$
Aunque la losa que se usó en (Inversion) puede ser la misma que la de las consultas, se aplicó el resultado incondicional al costo del corte inicial, sin imponerle el éxito de ninguna consulta futura.

Sumamos las eliminaciones y las consultas, pues $(N-1)^+$ no supera la cantidad de eliminaciones más $(b-1)^+$. Por estacionariedad el promedio de la izquierda es su esperanza en una sola ubicación. Dividiendo por $z$, el costo total se acota por
$$
    \epsilon+C_{K,10}D_0^{-10}\sqrt{D_0L}
       + C_K(D/L)\sqrt{D L}
       + C_{K,D,2}H^{-2}\sqrt L
       + C_{K,D,H,L,\theta} z^2 .
$$
Tomamos $D_0$ grande, $H$ grande según los parámetros anteriores y luego $z$ suficientemente chico. El primer $\epsilon$ era arbitrario. La cota vale uniformemente en la partición. Al refinar las particiones diádicas y pasar por convergencia monótona se obtiene (Separados).

**Alcance.** En particular la esperanza del número de cambios difiere de la probabilidad de ver alguno en $o_K(z)$ cuando $z\downarrow0$. Para esta afirmación hacía falta una estimación relativa. El control de la masa total de cada intervalo de pendientes no excluye por sí solo la fusión de dos saltos cerca de una misma pendiente.

<a id="capitulo-42"></a>

## 42 · El horizonte como proceso de la pendiente

[Nota original](paisaje/proceso.md) · [Índice](#índice-de-la-demostración)

Se supone (CU) con la uniformidad y los factores $\sigma,\tau$ de [OSBD](#capitulo-31). El sentido de $\xi$ es opuesto al de la pendiente física. El resultado refuerza [horizonte §1](#capitulo-33), donde se identificaron listas finitas.

### 1. Enunciados

En la notación de esa nota
$$
 \rho_\xi=\rho-\frac{2\sigma\xi}{\tau T^{1/3}},\qquad
 F^T_\xi\left(\frac{i}{\tau T^{2/3}}\right)
       =\frac{h_i^{\rho_\xi}(0)-h_0^{\rho_\xi}(0)+\rho i}{\sigma T^{1/3}}.
$$
Interpolamos en el espacio y tomamos la versión continua por la **derecha en $\xi$** de [saltos §1](#capitulo-41). Los perfiles se observan en un sitio y tiempo ordinarios. Fuera del rango de pendientes de un compacto interior con margen alrededor del compacto de trabajo se puede prolongar el proceso por constantes, reteniendo los valores de los extremos. Este ajuste no afecta a los compactos de $\xi$ para $T$ grande.

En cada intervalo compacto de $\xi$ se tiene
$$
 \boxed{\qquad
        F^T\ \Longrightarrow\ G
 \quad\text{en }D\big([\xi_0,\xi_1], C_{\rm loc}(\mathbb R)\big)
               \quad\text{para la topología }J_1 ,
 \qquad}
 \tag{Proceso}
$$
donde $G$ es el horizonte estacionario de [BSS](https://arxiv.org/pdf/2203.13242), con esa versión lateral. Vale también la convergencia local en el parámetro. En cada aproximación se permite un único cambio de tiempo del parámetro para todas las coordenadas espaciales.

Sean $a<b$ y las filas enteras obtenidas por los pisos de $\tau T^{2/3}a,\tau T^{2/3}b$. Un salto visible es un cambio de por lo menos uno de los gradientes entre esas filas. En el límite se usa la no constancia espacial del incremento de perfiles en $[a,b]$, equivalente al cambio de $G_\xi(b)-G_\xi(a)$ por orden. Conjuntamente con (Proceso), las medidas de conteo de los saltos visibles en la ventana, con masa uno por parámetro de salto, convergen en ley como medidas finitas en $[\xi_0,\xi_1]$. Se admite cualquier lista finita de ventanas fijas. Si $N_T,N_\infty$ denotan los números respectivos,
$$
       \lim_{T\to\infty}\mathbb E N_T=\mathbb E N_\infty
                  =2\sqrt{2/\pi}\,(\xi_1-\xi_0)\sqrt{b-a}.
 \tag{Intensidad}
$$
Los enunciados son locales uniformes en la pendiente y valen en particular para toda sucesión $\rho=\rho_T\in K\Subset I$. El proceso a tiempo cero es independiente del paisaje **futuro**.

### 2. Aproximación por listas en una malla de pendientes

En una ventana como la del enunciado, a un intervalo $J$ de $\xi$ de longitud $l>0$ le corresponde
$$
 z_T(J)=\frac{2\sigma l}{\tau T^{1/3}}\sqrt{n_T},\qquad
 n_T=\lfloor\tau T^{2/3}b\rfloor-\lfloor\tau T^{2/3}a\rfloor .
$$
Es $\le C_{K,a,b}l$ para $T$ grande y $z_T(J)/l=\sqrt{2\chi(\rho)(b-a)}+o_K(1)$. Por [saltos](#capitulo-41), (Numero) y (Separados), la cuenta $N_T(J)$ de ese bloque satisface
$$
         \mathbb E N_T(J)\le C l,\qquad
         \mathbb E(N_T(J)-1)^+\le l\,e(l)
                \quad\text{con } e(l)\longrightarrow0\quad(l\downarrow0)
 \tag{MallaSaltos}
$$
uniformemente para $T$ grande. No hay saltos en puntos prefijados. La cuenta sobre un bloque mayor controla la de cualquier subbloque. Para trabajar en $[-A,A]$ con perfiles anclados en cero tomamos un bloque ligeramente mayor, por ejemplo $[-A-1,A+1]$.

Damos las propiedades requeridas del límite sin presuponer control de las fechas de los saltos. A índices deterministas $\xi<\eta$ la diferencia $G_\eta-G_\xi$ es no decreciente en el espacio por el orden discreto. Para un intervalo espacial $[a,b]$, (D.1) de BSS, o (Espera) y (Atomo) de [horizonte](#capitulo-33), dan
$$
 \mathbb P\big\{G_\eta(b)-G_\eta(a)\ne G_\xi(b)-G_\xi(a)\big\}
                   =1-S((\eta-\xi)^2(b-a)),
 \tag{CambioG}
$$
con $S(u)=2(1+u)\Phi(-\sqrt u)-2\sqrt u\,\phi(\sqrt u)$, donde $\Phi,\phi$ son distribución y densidad normales estándar. En efecto la separación física es $\delta=2\sigma(\eta-\xi)/(\tau T^{1/3})$, luego $n_T\delta^2/(2\chi)\to(\eta-\xi)^2(b-a)$. Al bajar $u$ a cero
$$
               1-S(u)=2\sqrt{2/\pi}\,\sqrt u+O(u).
$$
Así, en las particiones diádicas de $[\xi_0,\xi_1]$, la cantidad de intervalos con incremento positivo del observable $G_\xi(b)-G_\xi(a)$ es no decreciente con esperanza que tiende a la derecha de (Intensidad). En consecuencia es acotada casi seguramente. Esto implica que en los índices de la unión densa hay sólo una cantidad finita de valores distintos de ese observable, pues toda lista finita de esos índices aparece a un nivel común. Por monotonía, se completa a una función escalonada continua a derecha. En intervalos espaciales que contienen cero, un mismo valor del observable da el mismo perfil restringido por orden y por el ancla. La construcción en los intervalos $[-j,j]$ da una versión compatible en $C_{\rm loc}$, continua a derecha y con límites a izquierda. Coincide con los perfiles en cualquier índice determinista por (CambioG), que también excluye saltos en esos índices. Se puede tomar una lista numerable de dominios de parámetro con extremos enteros para la construcción en toda la recta. Las leyes finitas de (Horizonte) determinan la ley de esta versión. El mismo argumento de particiones en cualquier $[a,b]$ da la media límite indicada en (Intensidad).

Para un nivel fijo de partición del parámetro, la lista de perfiles del modelo y las indicadoras de cambios por intervalo de partición y ventana convergen conjuntamente a sus análogos por (Horizonte) y (Atomo). En la lista del modelo la indicadora entre dos índices fijos es exactamente la de al menos un salto del bloque, por el orden y la ausencia de saltos en índices deterministas. Para las cuentas, el error esperado de reemplazar la cantidad de cambios en cada intervalo por su indicadora se acota en total por la suma de los costos de (MallaSaltos). A paso $l$ esa suma es $\le(\xi_1-\xi_0)e(l)$. Para el límite tiende a cero por la convergencia monótona anterior. Esto prueba (Intensidad) tomando los límites en ese orden. Para la medida de conteo situamos cada salto detectado en el punto medio de su intervalo. El error adicional contra pruebas acotadas Lipschitz de norma uno es a lo sumo $l$ por salto. Esto da la convergencia de las medidas por aproximación.

Para los perfiles hacemos una aproximación también a partir de la lista. En cada intervalo usamos el perfil de su extremo izquierdo antes del punto medio y el del extremo derecho a partir de ahí. Es una aplicación continua de la lista finita para $J_1$ porque las fechas son fijas. Si en el bloque mayor no hay dos saltos en el mismo intervalo, se puede llevar cada fecha real de salto visible a su punto medio mediante una biyección creciente lineal por tramos, fijando los extremos del dominio. La desviación de la identidad es a lo sumo $l$. Tras ese cambio los perfiles aproximados coinciden exactamente con los originales en $[-A,A]$ para todo el intervalo del parámetro. La interpolación espacial del modelo no altera esta afirmación, porque las dos filas vecinas usadas están en el bloque mayor. Por (MallaSaltos) la probabilidad de fallo tiende a cero uniformemente al refinar la partición. Para la versión límite la misma propiedad vale por finitud de la cuenta en el bloque mayor. Puede usarse la métrica usual de $J_1$ con desviación uniforme del cambio de tiempo y la métrica acotada en $C_{\rm loc}$ de suma de distancias truncadas en $[-j,j]$ con pesos $2^{-j}$. El costo de ignorar $|x|>A$ en esta métrica tiende a cero. Se fija primero $A$, luego la partición y se pasa al límite en $T$. Refinando y haciendo crecer $A$ obtenemos (Proceso) conjuntamente con las medidas de conteo. Para la versión local en el índice se agotan los compactos por intervalos con extremos deterministas, donde el límite es casi seguramente continuo en los extremos.

### 3. Evolución conjunta por el paisaje

También se puede guardar el paisaje futuro y para cada $\xi$ la función de $(y,t)$, $t>0$, dada por la evolución desde $F^T_\xi$, en la misma normalización del marco central. Es decir, para $j=\lfloor cTt+\tau T^{2/3}y\rfloor$ se interpola
$$
         \frac{h_j^{\rho_\xi}(Tt)-h_0^{\rho_\xi}(0)+\rho j-Tt\,v(\rho)}
              {\sigma T^{1/3}} .
$$
A $T$ fijo en cada compacto basta un conjunto finito de antepasados a tiempo cero, casi seguramente, por los conos de Poisson en tiempo acotado y las filas terminales en una lista finita. Así las salidas interpoladas pertenecen a $D$ en el índice antes de pasar al límite. El límite en la componente de evolución es
$$
                 \sup_x\{G_\xi(x)+\mathcal L(x,0;y,t)\}.
 \tag{Familia}
$$
La convergencia es conjunta para $J_1$ en el índice con valores en el producto de los perfiles y las funciones continuas locales de $(y,t)$ tras interpolación. La interpolación de salidas se puede tomar en una malla común, con distancia uniforme a los valores originales tendiente a cero en probabilidad en cada compacto de $y,t,\xi$.

En efecto, en todo compacto de índices, por el orden de incrementos y el ancla todos los perfiles quedan en cada punto entre los dos perfiles extremos. Por ello se tiene (Lineal) de [consecuencias §2](#capitulo-32) con una constante común y una variable ajustada común, usando (EspP) para las dos pendientes extremas, incluida la deriva. El recorte (Libre) funciona simultáneamente para todos los índices, utilizando en cero el mismo candidato. En el límite se aplica el mismo argumento con las marginales brownianas con deriva y la cota global del paisaje. En una base espacial compacta el máximo es continuo para la norma uniforme y es compatible con un mismo cambio de tiempo del índice para la entrada y la salida. Más precisamente, tras representar la convergencia conjunta con el futuro, independiente de los perfiles, en cada compacto se puede usar el cambio de tiempo de (Proceso). La convergencia local uniforme resultante de las entradas y del paisaje implica la de los máximos restringidos. Para pasar de la malla espacial al continuo basta la equicontinuidad espacial de todos los perfiles límite en el compacto, consecuencia de que en un intervalo mayor sólo hay una cantidad finita de perfiles allí. Con la aproximación cruda de (Paisaje) los mismos máximos continuos aproximan uniformemente las salidas originales. Se usa un compacto mayor de parámetros de espacio y tiempo con margen para la interpolación. Al retirar las restricciones se obtiene (Familia). No se postula que el horizonte inicial sea independiente del paisaje de los tiempos negativos en el acoplamiento original.

<a id="capitulo-43"></a>

## 43 · Límites de Busemann y árboles simultáneos en OSBD

[Nota original](busemann.md) · [Índice](#índice-de-la-demostración)

**Marco.** Se supone (CU) en un intervalo abierto $I$ de pendientes y se escribe $c_\rho=v'(\rho)$. Fijamos una realización ordinaria de los relojes de Poisson bilaterales en la recta. Para $p=(i,s)$, $q=(j,t)$, $s<t$, $H(p;q)$ usa los cobros en $(s,t]$ y $-\infty$ si falta acceso. Escribimos $\nabla f_i=f_{i-1}-f_i$. Un potencial eterno es una solución de la evolución de alturas con valores finitos en la recta para todos los tiempos reales. Se usa la versión continua por derecha, con los valores anteriores a las marcas cuando se consulta una decisión de predecesor. Un camino **calibrado** por $f$ cobra en cada tramo $p,q$ el incremento $f(q)-f(p)$. Es una geodésica, es decir, cada tramo es óptimo entre sus puntas. Hacia atrás desde toda punta se pueden seguir predecesores maximizantes, con ambas opciones en empates. El cono de dependencia en tiempo finito es casi seguramente finito para toda ventana compacta. El resultado es simultáneo para todas las ventanas pues se pueden envolver por rectángulos enteros.

### 1. Dos versiones y conjunto de excepciones

Para un denso numerable determinista de $I$ tomamos los equilibrios de [A, §§3.1–3.2](../../notas/A/OSBD_integrabilidad_bulk.md). La estricta convexidad local y la tangencia en una dirección interior aseguran que cada pendiente es el único minimizador para su dirección. Los gradientes son funciones de los relojes pasados y están ordenados. A cada tiempo entero usamos los límites laterales en la pendiente, como en [saltos §1](#capitulo-41), y propagamos entre enteros por los mismos relojes. Los gradientes son enteros y cada restricción a finitas filas en un compacto interior de pendientes cambia sólo una cantidad finita de veces. La evolución en cada caja finita usa una cantidad finita de gradientes del corte anterior. Así conmuta con ambos límites, incluso para todos los tiempos intermedios y ambos lados de cada marca.

Integramos las diferencias con una sola ancla $h_0(0)=0$ para cada potencial. Para fijar las alturas en la fila cero en las otras épocas se suman o restan las transferencias $1+(\nabla h_0)^+$ en sus marcas. Las otras filas se recuperan por suma espacial y la conservación de los gradientes asegura la evolución de alturas. Denotamos los límites desde pendientes menores y mayores por $h^{\rho-}$ y $h^{\rho+}$. Esos signos siempre son laterales en la pendiente física. El valor en cualquier rectángulo acotado se puede calcular con listas finitas de gradientes y marcas, incluyendo el trayecto de anclaje. Hay sólo una cantidad finita de cambios en esa restricción para cada compacto de pendientes.

Sea
$$
    \Xi=\{\rho\in I: h^{\rho-}\ne h^{\rho+}\}.
$$
Casi seguramente, $\Xi$ es numerable y denso en $I$, y **ninguna pendiente determinista dada** pertenece a $\Xi$ con probabilidad positiva. Además para toda $\rho\in\Xi$, en cada tiempo, hay saltos de gradiente en esa pendiente en infinitas filas hacia ambos lados, con densidad espacial cero incluso contando multiplicidades.

En efecto, la numerabilidad se sigue de la finitud por caja. La continuidad en un valor determinista vale por orden y la igualdad de la diferencia de medias de un gradiente con la diferencia de pendientes, usando una familia numerable de filas y tiempos enteros. Para dos valores distintos de la lista densa sus gradientes difieren con densidad media positiva a tiempo cero por la ley de grandes números a cada pendiente. Entre ellos hay por tanto un salto. Para la densidad cero a un lado o al otro, encerramos ambas versiones entre los valores de la misma lista y usamos sus densidades espaciales a cada tiempo entero. El argumento es simultáneo al estrechar los intervalos. Entre dos enteros las alturas de una misma fila son crecientes en el tiempo. El cambio en un sitio extremo $\pm n$ es $o(n)$ uniformemente en ese intervalo para cada pendiente de la lista, por el primer momento estacionario del incremento y Borel–Cantelli. Así valen también las densidades en todos los tiempos intermedios.

Fijemos un compacto de pendientes $K=[a,b]\Subset I$, con extremos deterministas. A tiempo cero, la esperanza de la cantidad de parámetros distintos de salto en $n$ gradientes es $\le C_K(b-a)\sqrt n$ por (Numero) de [saltos](#capitulo-41), que sólo usa [bloque](#capitulo-35). Por traslación, la esperanza de la cantidad de parámetros con **primera** aparición en esos $n$ sitios, es decir con una fila más a la izquierda en toda la recta situada dentro del bloque, es $n$ veces la correspondiente a un sitio. Es a lo sumo la cota anterior. Al crecer $n$ resulta cero. Se aplica lo mismo a una última aparición, a los demás tiempos enteros y a un agotamiento de $I$.

Al evolucionar las dos versiones de una pendiente, la discrepancia se conserva por reparto y transporte hacia la derecha sin cancelaciones, simultáneamente para todas las pendientes. En tiempo acotado una unidad no puede escapar al infinito, y ninguna discrepancia aparece sin un ancestro en el corte anterior, por los conos de Poisson en ambas orientaciones desde filas y épocas enteras. De ahí que el conjunto de parámetros con discrepancia sea el mismo en todas las épocas. Las posiciones no acotadas por la derecha persisten por movimiento a la derecha, y las no acotadas por la izquierda se deducen del tiempo entero posterior. En particular con
$$
              D=h^{\rho-}-h^{\rho+},\qquad \rho\in\Xi ,
$$
$D$ es no decreciente en la fila, con límites $-\infty,+\infty$ en los extremos a cada tiempo.

### 2. Direcciones y estabilización local

Casi seguramente para ambas versiones, todas las pendientes de $I$ y todas las puntas, cada camino calibrado hacia el pasado infinito tiene dirección $c_\rho$. Por dirección entendemos
$$
                  \lim_{S\to\infty}\frac{-i(-S)}{S}
$$
para la posición $i(-S)$ del camino. De hecho, para una pendiente de la lista numerable y una punta de coordenadas enteras se aplica [G, (TubM)](../../notas/G/OSBD_RepQ_mejora_polinomica.md) a duraciones diádicas $L$, con radio $L^{2/3+1/12}$. La suma de los errores es finita y el control incluye todos los óptimos en toda la duración. Se extiende a puntas en una caja compacta por las posiciones posibles en una sección entera anterior y luego a todas las pendientes por orden. En el mismo sitio a la misma hora una pendiente mayor favorece al predecesor izquierdo, pues el signo de $\nabla h_i$ rige esa elección. De dos pendientes de la lista que encierran una dada, el camino inferior de la mayor y el superior de la menor encierran cualquier camino calibrado intermedio desde esa punta. Basta revisar cada marca y usar que un paso sólo cambia una fila. Ahora se usa la continuidad de $v'$.

Para toda sucesión de semillas $p_l=(i_l,-S_l)$ con $S_l\to\infty$ y $-i_l/S_l\to c_\rho$, ocurre lo siguiente. Hay acceso eventualmente a toda caja acotada. Cuando $\rho\notin\Xi$ se tiene, simultáneamente para todos los $q,q'$ de la caja, desde cierto índice en adelante,
$$
 \boxed{\quad H(p_l;q)-H(p_l;q')=h^\rho(q)-h^\rho(q').\quad}
 \tag{Busemann}
$$
El suceso de probabilidad uno es común a las sucesiones, incluso elegidas con los relojes. También se admite una consulta inmediatamente antes de una marca.

En efecto en una caja algo mayor encerramos $\rho$ entre dos pendientes de la lista. Sus caminos de comparación hacia todas las puntas de la caja pasan a tiempo $-S_l$ estrictamente a los dos lados de $i_l$, la pendiente mayor a la izquierda, para todo $l$ grande. Se usa la separación estricta de velocidades y la uniformidad sobre la caja probada antes. La espera y los cruces de [equilibrio local §3](#capitulo-39) dan acceso y encierran los gradientes de la semilla entre los de ambos equilibrios. Podemos elegir los dos valores tan próximos que en esa caja den exactamente las dos versiones laterales. Cuando coinciden, la igualdad de gradientes implica la de incrementos temporales al aplicar la regla en cada marca interior. Se sigue una fila de la caja y se agrega la suma espacial. Esto prueba (Busemann).

Para $\rho\in\Xi$ ambas versiones **se realizan** como límites a lo largo de sucesiones como las anteriores. Basta aproximar $\rho$ por un lado con la lista, aplicar (Busemann) en cada uno de esos valores y elegir por diagonal alturas temporales crecientes para cajas crecientes. Las dos versiones difieren en alguna caja. Así $(\text{Busemann})$ con un solo límite para todas las sucesiones vale exactamente fuera de $\Xi$. Para la aproximación a una pendiente determinista en el tubo característico, (Local) de [equilibrio local](#capitulo-39) da además una cota de error $\le C_K\sqrt n\,T^{-1/3}$ en el recinto de ancho $2n$ y duración $n^{3/2}$ especificado allí.


A cualquier pendiente, de toda sucesión como la anterior se puede extraer una subsucesión de las alturas de semilla ancladas en $(0,0)$ con estabilización exacta en cada caja. En efecto hay sólo una cantidad finita de listas posibles de gradientes, por el encaje a tiempo entero anterior y el cono de dependencia. Se incluyen las filas y tiempos necesarios para anclar. El límite $F$ es un potencial eterno con
$$
               \nabla h^{\rho-}\le\nabla F\le\nabla h^{\rho+}.
 \tag{Encaje}
$$
Para la desigualdad se estrechan los comparadores en cada caja. Si las semillas se tomaron sobre una geodésica hacia el pasado infinito, todo límite así obtenido calibra la geodésica en cada tramo, por la igualdad de incrementos desde esas semillas sobre el camino.

De hecho para cualquier geodésica hacia el pasado infinito, si el intervalo entre el límite inferior y el superior de $-i(-S)/S$ toca $v'(I)$, existe el límite. Si el intervalo no fuera un punto, en su interior habría una dirección de la lista numerable. Un camino calibrado de esa dirección hacia la misma punta cruzaría a la geodésica a antigüedades arbitrariamente grandes. Cada cruce da una posición común antes o después de una marca o en un corte ordinario. El tramo de la geodésica desde ese punto hasta la punta realiza el incremento del potencial de la lista por optimalidad. En tal tramo cada subtramo lo realiza, pues los incrementos del potencial mayoran los premios de cada camino y se suman. Por tanto la geodésica completa estaría calibrada por el potencial de la lista y tendría dirección única, una contradicción.

### 3. Coalescencia simultánea de los árboles con desempate fijado

Fijamos un desempate, siempre inferior o siempre superior. Casi seguramente, **para todas** las pendientes y en cada una de sus dos versiones por separado, los caminos elegidos hacia atrás desde dos puntos cualesquiera coinciden desde un cierto momento hacia el pasado infinito. Es suficiente considerar a tiempo cero las filas $x,x+1$, luego todas las épocas enteras por estacionariedad y las demás puntas por un corte entero común anterior. Cuando se encuentran dos elegidos siguen los mismos predecesores.

Damos una cota. Para $T$ grande tomemos $R=T^{2/3}$, $B=\sqrt R$, $L=R^{1/16}$, y un intervalo compacto $K$ interior. La probabilidad de que para alguna pendiente de $K$ una de las versiones tenga diferentes elegidos en $-T/2$ desde las filas $0,1$ a tiempo cero es
$$
                    \le C_K R^{-1/2+3/32}.
 \tag{Arboles}
$$
La existencia en ese enunciado es medible, pues cada corte finito sólo usa una caja aleatoria finita y los valores laterales allí se realizan en un denso, incluyendo los extremos deterministas de $K$.

Partimos $K$ en $O_K(B)$ intervalos de longitud $\le 1/B$, con extremos deterministas. En uno de ellos promediamos sobre $x=0,\ldots,\lfloor R\rfloor-1$. Con fallo $\le C_q L^{-q}$ para todo $q$, los orígenes en $-T$ de todos esos usos, incluidos los dos extremos del subintervalo considerado y con ambos desempates, están para el intervalo considerado en una ventana determinista $W$ de radio $C_K L R$ alrededor de $-c_*T$, usando la dirección $c_*$ del extremo izquierdo del intervalo. Basta (TubM) en las dos filas extremas y las dos pendientes extremas del intervalo, por orden de caminos y (CU).

Recortamos las entradas a $W$ y restamos su valor en una misma fila de $W$ para consultar sólo los gradientes del pasado. Hasta constante aditiva, el número de listas distintas en el intervalo tiene esperanza $\le 1+C_K\sqrt L$ por (Numero), ya que $|W|\le C_K L R$. Condicionalmente en el pasado hasta $-T$ aplicamos (RamasD) de [bloque §2](#capitulo-35) a cada lista. La esperanza del número de posiciones elegidas distintas en $-T/2$ hacia las filas de prueba es $\le C_K L$. Para justificar el radio creciente se usa su prueba, dividiendo $W$ en $O_K(L)$ partes de longitud $\le R$. La dirección corregida en cada una dista $O_K(LR/T)=o(1)$ de la central y se usa (Ramas) de [estabilidad §2](manuscrito_equilibrio.md#capitulo-10) a radio fijo. La cuenta por caminos ordenados con prefijos consistentes es idéntica con el desempate superior. Al restringir a la parte con el origen elegido, éste y su trayectoria siguen elegidos. Los precios son arbitrarios y la losa es independiente del pasado.

Por monotonía en el destino, el número de parejas de vecinos con ambos accesos y distinta posición en $-T/2$ es menor o igual a ese número de posiciones. En el éxito de localización, cada trayectoria completa figura en alguna de las listas recortadas, pues conserva su desempate. Se suma el mayorante sin condicionar en el éxito. Por traslación el costo por pareja y por intervalo es por tanto $\le C_q L^{-q}+C_K L^{3/2}/R$. La suma sobre los intervalos da (Arboles), con $q$ suficientemente alto. Se concluye por agotamiento o Borel–Cantelli diádico. La prueba sólo necesita el primer momento de la cuenta de saltos.

### 4. Encuentros con desempates arbitrarios en una pendiente prefijada

Para cada pendiente determinista, casi seguramente, en cualquier caja acotada de puntas **todos** los caminos calibrados hacia el pasado infinito comparten una sucesión de marcas a antigüedades que tienden a infinito. En efecto aplicamos [punta §5](#capitulo-40) con $h$ fijo suficientemente grande para cubrir la caja en $\mathcal V$, usando la entrada estacionaria a antigüedad $T$. El costo es $\le C_K((1+h)T^{-1/3})^\alpha$, sumable a lo largo de los $T$ diádicos. La menor antigüedad de esas losas crece al menos como una constante por $(1+h)^2T^{1/3}$. El agotamiento por cajas enteras da la conclusión. En esa pendiente toda geodésica de su dirección es calibrada, por (Busemann).

El encuentro para cualquier desempate no implica identidad de los prefijos en presencia de empates. En el §4 la pendiente se fija antes de ver los relojes. Para los saltos aleatorios se usa otra prueba en [tres ramas](#capitulo-45).

<a id="capitulo-44"></a>

## 44 · Coalescencia en presencia de empates y pendientes simultáneas

[Nota original](empates.md) · [Índice](#índice-de-la-demostración)

Se supone (CU) en el intervalo abierto $I$. Para $\rho\in K\Subset I$ usamos $c=v'(\rho)$ y las versiones laterales de [Busemann](#capitulo-43). Tomamos $B=T^{1/3}$, $R=T^{2/3}$, $T\ge1$. Por disjunción se entiende disjunción en posiciones, incluyendo ambos lados de cada marca. En toda la prueba se usan los relojes ordinarios y se permite elegir los desempates mirando la realización completa.

### 1. Estimación y alcance

Para un subintervalo determinista $J$ de $K$ y $1\le n\le R$ entero, sea $E(J,n,T)$ la existencia de **una misma** pendiente de $J$ y **una misma** versión en ella, con dos caminos calibrados que llegan a filas de $[0,n]$ en tiempo cero y son disjuntos en $[-T,0]$. No exigimos el mismo desempate. Se pueden usar los dos destinos extremos y los caminos inferior hacia cero y superior hacia $n$, por orden. Para todo $\epsilon>0$,
$$
 \boxed{\quad
       \mathbb P(E(J,n,T))\le C_{K,\epsilon}
                    (1+|J|B)(n/R)^{1-\epsilon}.
 \quad}
 \tag{Empates}
$$
Para una pendiente fija el menor de los órdenes a comparar es $n/R$ por (DosOrigenes) de [coalescencia §4](manuscrito_equilibrio.md#capitulo-8), con un desempate fijo común. En (Empates) no afirmamos la eliminación de $\epsilon$.

En particular casi seguramente **en cada pendiente de $I$ y dentro de cada versión** todos los caminos calibrados hacia cualquier caja acotada de puntas comparten una sucesión de marcas a antigüedades que crecen a infinito. Para verlo se toma $\epsilon<1/2$ y un agotamiento de $I$. A una misma época entera, desde toda ventana finita de filas, el camino inferior hacia la fila mínima y el superior hacia la máxima de la ventana se encuentran en el pasado simultáneamente para cada pendiente y versión, en el sentido de que la afirmación de existencia de encuentro vale para todas ellas. En efecto el costo de fallo tiende a cero a $n$ fijo. Los dos extremos encierran todos los demás, aun con elecciones variables en los empates. Desde una posición de encuentro se retrocede a la última marca de esa fila, que todos cobran, consultando el lado correcto de una marca si el encuentro se da allí. Esto se aplica en cada tiempo entero anterior a la caja a un intervalo finito que cubra el cono de la caja. Por numerabilidad se obtienen marcas comunes a antigüedades arbitrariamente grandes. La marca puede depender de la pendiente y versión.

Esta conclusión complementa [punta](#capitulo-40). La cota de potencia de allí para caminos que admiten pérdidas sólo se pide en torno a una pendiente determinista. Aquí se obtienen encuentros simultáneos en toda la familia de pendientes para óptimos exactos. Las dos versiones distintas en un salto deben considerarse separadamente.

### 2. Un empate a un destino fijo con orígenes en una ventana creciente

Probaremos una estimación auxiliar, detallando la uniformidad al crecer el radio. En una losa fresca de duración $t$ ponemos $b=t^{1/3}, w=b^2$. Fijamos $s$ grande con $s\le C_* w$, $r=s^{-1/1000}$, $\lambda=r^{-1/10}$. Los orígenes están dentro de un radio $D w$ respecto de la característica de un destino fijo, con $1\le D\le r^{-1/40}$, y se imponen precios deterministas arbitrarios en cualquier subconjunto no vacío. Entonces
$$
 \mathbb P\left\{\begin{array}{l}
   \text{los elegidos inferior y superior para ese destino tienen acceso}\\
   \text{y son disjuntos en el tramo de tiempos transcurridos }[t/4,t/3]
        \end{array}\right\}
          \le C_{K,C_*}s^{-23/100}.
 \tag{DosEmpates}
$$
El centrado afín $\rho(j-i)-vt$ puede incorporarse a los precios para ese destino. Restamos el mayor precio centrado de todos ellos. Desde el mejor precio el costo de tangencia del puente es a lo sumo $C_K(1+D)^2 b$ por (CU), usando la pendiente de la dirección exacta en una ampliación interior fija. Como $D^2=o(\lambda)$ y $D/b=o(1)$, por (Pu) y acceso, salvo probabilidad $O_p(r^p)$ para todo $p$, todo óptimo tiene premio centrado sin precios al menos $-\lambda b$.

Usamos [anticoncentración §§2, 5–6](manuscrito_equilibrio.md#capitulo-6) y precisamos los factores que dependen de $D$. Para (ModuloCamino) se divide el intervalo inicial en $O(1+D)$ trozos de longitud $w$. Basta la cota a radio fijo con la recta trasladada en cada trozo, pues el módulo usa diferencias de posiciones y se aplica a todos los caminos con el umbral precedente. Queda un tubo total de radio $C\lambda w$ y el módulo con constante $C\lambda$, con el mismo orden rápido de fallo. Para un número fijo de subintervalos interiores fijos como $[t/4,t/3]$ los premios centrados sin precios allí son al menos $-C\lambda b$ con igual control, restando los complementos con (CeldaUna) en el tubo, que sólo exige un número polinómico en $\lambda$ de pares de celdas. Aumentando la constante se puede tomar el mismo control para complementos de intervalos de longitud $r^4 t$ situados dentro de $[t/5,t/2]$ en una malla determinista de $O(r^{-4})$ tiempos, pues las dos duraciones complementarias son comparables a $t$.

Para excluir que los caminos permanezcan a distancia $\le r w$ uno del otro en $[t/4,t/3]$ usamos la prueba de (SinParCercano) de [estabilidad §3](manuscrito_equilibrio.md#capitulo-10) para el inferior y su rival derecho. Con destino único no se necesita contar destinos representantes. Dados los cobros del inferior, la condición de seguir elegido es decreciente en las marcas de fondo. La existencia del rival en ese tramo, a distancia $\le r w$, sin usar esos cobros y a su derecha, con premio centrado $\ge-C\lambda b$, es creciente en las marcas de fondo. Se usa Mecke y Harris como allí. Al subdividir el tramo en $m\asymp r^{-3/2}$ partes, con la constante de proporcionalidad suficientemente pequeña para (PasoNegativo), la probabilidad fresca se acota por
$$
                    \exp(C'\lambda m^{1/3}-\kappa m).
$$
Las celdas de cada corte se toman en torno al inferior ya fijado. Los redondeos se absorben porque $rw\to\infty$. Este costo es $O_p(r^p)$ para todo $p$. Queda el caso de separación $>r w$ en algún punto del tramo.

**Separación.** Hay una sublosa determinista de la malla de duración $u=r^4 t$ dentro de $[t/5,t/2]$ en que la separación es $\ge r w/2$ en todo el tramo y cada óptimo tiene oscilación transversal $\le rw/100$. Esto se refiere a la existencia entre $O(r^{-4})$ opciones prefijadas que cubren $[t/4,t/3]$, por (ModuloCamino) y $\lambda r^{4/3}=o(r)$. En ambos cortes de la sublosa se usan celdas deterministas de ancho $w_u=u^{2/3}=r^{8/3}w$. Para las dos puntas del inferior hay a lo sumo $C(1+\lambda w/w_u)^2\le C r^{-6}$ pares de celdas en el tubo. Conservamos los pares con desplazamiento transversal de centros $\le rw/50$ y ponemos una franja de radio $rw/8$ en torno a la recta que une sus centros. El inferior queda dentro de su franja y el superior fuera, con margen.

Para un par prefijado, revelamos todos los relojes fuera de esa franja de la sublosa. El máximo global con la restricción de evitar la franja durante la sublosa es un número $Z$ conocido. Si la pareja de caminos existe para esta elección, $Z$ es finito e igual al máximo global. El máximo restringido a pasar por las dos celdas y permanecer en la franja durante la sublosa también debe ser $Z$. Para estimar este empate completamos los relojes interiores con relojes independientes en el exterior durante la sublosa. El campo completado es independiente de lo revelado. Con fallo $O_p(r^p)$ para todo $p$, en él todos los premios óptimos entre las dos celdas se pueden calcular dentro de la franja. Se aplica (Tubo) en los extremos con la dirección entre centros y con radio, por ejemplo, $rw/16$ en unidades físicas. El radio relativo a $w_u$ es del orden de $r^{-5/3}$, grande y $o(u^{1/3})$, y el cambio de dirección es $O(r^{-3}/b)=o(1)$. El orden permite el encaje simultáneo. En ese éxito el máximo restringido en la franja coincide con el máximo entre esas celdas en el campo completado, añadiendo los precios de prefijo y sufijo en los dos cortes, ya conocidos. El cambio de centrado se incluye en esos precios. Si no hay parejas con precios finitos, el evento es vacío.

Por (Intervalo) con $\gamma=1/2$ de [anticoncentración §§1 y 8](manuscrito_equilibrio.md#capitulo-6) en la dirección corregida y ventanas de radio fijo, el costo del empate por par y sublosa es a lo sumo
$$
      C u^{-1/6}+O_p(r^p)=C r^{-2/3}w^{-1/4}+O_p(r^p).
$$
Se suma sobre $\le C r^{-10}$ opciones. Como $s\le C_* w$, el costo total es $O(s^{-23/100})$, con margen, probando (DosEmpates). Esta variante de la prueba de (Varios) evita usar constantes no controladas al crecer la ventana de orígenes.

### 3. Una cuenta recursiva con precios arbitrarios

Fijemos $0<\eta<1/2$ y luego
$$
             0<\zeta<\min(\eta/30,10^{-6}).
$$
Tomemos $1\le n\le R$, $s=R/n$. En la losa de duración $T$, sea $f$ una entrada determinista con precios arbitrarios sobre cualquier subconjunto de la ventana inicial de radio $s^\zeta R$ centrada en $-cT$. Los destinos ocupan una ventana de longitud $R$ empezando en cero, con un margen añadido de $n$ a la derecha. Se permite trasladar conjuntamente los centros con fase real arbitraria, consultando sólo filas enteras. Sea $Q(f)$ el número de posiciones enteras $x$ en la ventana de longitud $R$ tales que hay dos óptimos desde $f$ hacia $x,x+n$ disjuntos en posiciones en toda la duración. Se exige acceso para ambos y se cuenta a lo sumo una vez por $x$. Probaremos
$$
                   \mathbb E Q(f)\le C_{K,\eta} n s^\eta .
 \tag{CuentaEmpates}
$$
En la recursión sólo se mantiene el mismo $c$ y la misma pendiente de referencia. Cuando se cambie de centrado en una prueba de puentes se usa una ampliación interior fija de $K$.

**Recorte en un corte próximo a la salida.** Para $s$ grande elegimos $T'=2^{-j}T$ con $j$ entero de modo que
$$
 R'=(T')^{2/3},\qquad s'=R'/n\asymp s^{4/5},
 \qquad s^{4/5}/2\le s'\le s^{4/5},\qquad M=s^{\zeta/2}.
$$
Trabajamos en $[-T,0]$. Con fallo $O_p(s^{-p})$ para todo $p$, para todos los destinos $y$ de la ventana ampliada y todo óptimo con origen permitido se tiene
$$
                 |i(-T')-y+cT'|\le M R'.
 \tag{CorteEmpates}
$$
Damos el argumento de puentes para entradas sin ninguna regularidad. Se divide la ventana final en $O(1+R/R')$ grupos de longitud $\le R'$. Para los dos destinos extremos de cada grupo usamos como en (HaciaAtras) de [celdas §3](manuscrito_equilibrio.md#capitulo-7) los tiempos $t_l=2^lT'$ y radios $a_l=2^{3l/4} M R'/4$ hasta $l=j$. En $-T$ el radio cubre todos los orígenes, pues
$$
        a_j/R=(M/4)(R/R')^{1/8}\ge (M/4)s^{1/40}
                                      \gg s^\zeta+2.
$$
Para el paso de $l+1$ a $l$, sobre las dos filas extremas del radio de partida se aplica (Tubo) hacia el destino con la dirección exacta de cada puente. El cociente $a_l/t_l$ es uniformemente pequeño y $a_l/R_{t_l}=2^{l/12}M/4$. La desviación de la recta a mitad de duración es $\le 2^{-1/4}a_l+1$. Por ello con error $\le C_q(2^{l/12}M)^{-q}$ la posición de todo óptimo intermedio en ese corte está en el radio $a_l$. Se usa acceso de los extremos y orden, como en (HaciaAtras). Se puede aplicar el mismo encaje al grupo entero usando como pares extremos el origen permitido mínimo al primer destino y el máximo al último, con los óptimos inferior y superior. Los desplazamientos de los destinos en el grupo son $\le R'$, absorbidos en $MR'$ para $s$ grande. Uniendo sobre grupos y niveles y tomando $q$ suficientemente grande se obtiene (CorteEmpates). Los orígenes permitidos pueden omitirse si la lista es vacía.

**Selección anterior al último tramo.** Repartimos las posiciones $x$ en bloques de longitud a lo sumo $R'$, con $O(1+R/R')$ bloques consecutivos. Usamos la malla real de paso $R'$ y el último bloque posiblemente incompleto. Para el bloque que empieza en $z$ consideramos en tiempo $-T'$ el intervalo $W_z$ de radio $3M R'$ centrado en $z-cT'$. Por (CorteEmpates) contiene las dos posiciones necesarias, pues $n\le R'$.

En la losa inicial de duración $t=T-T'$ seleccionamos el bloque si entre los sitios de $W_z$ hay dos con óptimos disjuntos desde $f$. Se pide disjunción en toda esa losa. La selección sólo usa los relojes hasta $-T'$. Probamos que el número $N$ de bloques seleccionados satisface
$$
                             \mathbb E N\le C_K s^{3\zeta/2}.
 \tag{Seleccion}
$$
En primer lugar en la ventana que contiene todos los $W_z$, de longitud $O(R)$ ya que $M R'=o(R)$, consideramos por separado las dos reglas de elección inferior y superior desde $f$. Para cada regla las posiciones en el corte transcurrido $t/2$ son no decrecientes en los destinos con acceso. La esperanza de su número de valores distintos es $\le C_K s^\zeta$ por la prueba de (RamasD) de [bloque §2](#capitulo-35). Se divide la entrada en $O(1+s^\zeta)$ grupos de tamaño $R_t=t^{2/3}$, la salida en un número acotado de grupos de ese tamaño y se aplica (Ramas) a dirección corregida entre centros, cuyo cambio es $O_K((1+s^\zeta)/B)=o(1)$. Con probabilidad $1-O_p(s^{-p})$ para todo $p$ todos los destinos consultados tienen acceso desde cualquier sitio permitido, por la cola del cono de Poisson, la dirección interior y una unión polinómica en $T$. Si la entrada es vacía tomamos cuenta cero.

Cada cambio de una de las dos posiciones elegidas a mitad de tiempo puede afectar a lo sumo $C M$ de los $W_z$ por solapamiento. Así la cantidad media de bloques cuyo intervalo contiene un cambio es $\le C_K M s^\zeta$. En un bloque restante con todos los accesos, **cada regla tiene un único prefijo** hasta el corte medio, común a todos los destinos de $W_z$, por la consistencia del desempate. Si además se selecciona el bloque, los elegidos inferior hacia la fila menor de $W_z$ y superior hacia la mayor están disjuntos por encaje. Luego los dos prefijos hacia un mismo destino fijo del intervalo también son disjuntos. Se aplica (DosEmpates) hacia ese destino con el mismo $s$ y $D\le C_K(1+s^\zeta)\le r^{-1/40}$, pues $t\asymp T$ y las ventanas tienen la misma referencia característica. La suma de costos es $\le C_K(1+s^{1/5})s^{-23/100}$. El fallo de acceso se paga con el número total de bloques. Estos controles prueban (Seleccion).

**Paso de la cuenta.** En un bloque seleccionado se toma como dato nuevo el perfil a tiempo $-T'$ obtenido desde $f$, recortado a $W_z$. Su radio es $\le(s')^\zeta R'$ para $s$ suficientemente grande. Hasta aquí sólo se usaron los relojes hasta ese corte en la selección y en el dato nuevo. En el éxito de (CorteEmpates) toda pareja contada en $Q(f)$ está en un bloque seleccionado y deja en la losa final dos óptimos disjuntos desde el dato nuevo. En efecto sus prefijos hacia el corte son óptimos y los sufijos siguen siendo óptimos con esos precios tras recortar los orígenes. Es una inclusión de sucesos. Para estimar la cuenta final condicional en el corte se olvida el éxito de (CorteEmpates).

Si la cota (CuentaEmpates) con constante $A$ vale a la razón $s'$, resulta
$$
 \mathbb E Q(f)\le C_K s^{3\zeta/2} A n(s')^\eta+
                           C_{K,p} (R+1)s^{-p}.
$$
El primer término es a lo sumo $A n s^\eta/2$ para $s$ grande, porque $3\zeta/2<\eta/5$. Con $p=2$ y $A$ suficientemente grande la cota se conserva. Para razones acotadas sirve $Q(f)\le R+1$. La inducción se puede hacer en intervalos diádicos de $s$ ya que $s'\le s/2$ para $s$ grande. Se demuestra (CuentaEmpates).

### 4. Conclusión para todas las pendientes

Basta $|J|\le 1/B$ por subdivisión determinista. Promediamos por traslación sobre $0\le x<R$ entero con destinos $x,x+n$. En $-T$ se toma una ventana de radio $s^\zeta R$ con la característica del extremo inferior de $J$, para $s$ grande. Por (TubM) y el orden en destino y pendiente, con fallo $O_p(s^{-p})$ para cada $p$, todos los orígenes de interés quedan en la ventana. El desplazamiento de características es $O_K(R)$ y basta consultar dos destinos y dos pendientes extremas con desempates adecuados. Las versiones en extremos deterministas coinciden casi seguramente.

Recortamos todas las entradas a esa ventana y las anclamos allí. Por (Numero) de [saltos](#capitulo-41) hay en media $\le 1+C_K s^{\zeta/2}$ listas distintas, determinadas por el pasado hasta $-T$. Si la pareja original existe en el éxito de localización, sigue siendo óptima y disjunta con alguna de esas listas en la losa independiente. Condicionando sólo en el pasado, (CuentaEmpates) y la traslación dan
$$
             \mathbb P(E(J,n,T))\le C_{K,p}s^{-p}
                       + C_{K,\eta}s^{-1+\eta+\zeta/2}.
$$
Tomamos $\eta<\min(\epsilon/2,1/2)$ y absorbemos el rango acotado de $s$ en la constante. Esto prueba (Empates). La ganancia de exponente en esta prueba proviene de volver a exigir disjunción en la losa final con su cuenta espacial completa, aun si el intervalo anterior contenía un cambio del árbol. Pagar ese cambio como fallo terminal en vez de continuar la cuenta perdería la ganancia.

<a id="capitulo-45"></a>

## 45 · Exclusión de tres ramas en un salto y clasificación lateral

[Nota original](paisaje/ramas.md) · [Índice](#índice-de-la-demostración)

Se supone (CU) en $I$. Usamos las versiones de [Busemann](#capitulo-43) y la identificación [OSBD](#capitulo-31). Cada afirmación casi segura de esta nota es simultánea para los puntos y las pendientes indicados, incluidos los parámetros de salto aleatorios. La ley de los relojes es ordinaria. En un salto $\rho\in\Xi$ escribimos
$$
       h^-=h^{\rho-},\quad h^+=h^{\rho+},\qquad D=h^--h^+ .
$$
El signo de los potenciales en esta nota designa el lado de la pendiente. Una falta de acceso en un máximo variacional se representa por $-\infty$.

### 1. Tres caminos en una ventana de pendientes

Sea $K\Subset I$ un intervalo, $T\to\infty$, $R=T^{2/3}$, $B=T^{1/3}$. Consideremos un intervalo determinista $J\subset K$ de longitud $\le B^{-1}$. En el tiempo cero se permite cualquier ventana de destinos $[x,x+m]$, $0\le x\le R$, $m$ entero fijo. Escribimos $E_J$ para la existencia en $[-T,0]$ de tres geodésicas estrictamente ordenadas en posiciones, incluso antes y después de las marcas, con destinos en una misma de las ventanas. La de la izquierda debe estar calibrada por alguna versión de una pendiente de $J$, la de la derecha por alguna versión de una pendiente de $J$, posiblemente otra, y a la del medio sólo se le pide optimalidad entre sus dos puntas. Entonces
$$
                        \sup_J\mathbb P(E_J)=o_{K,m}(1).
 \tag{Tres}
$$
El resultado vale también si $m=o(R)$. Para la prueba basta tratar intervalos cerrados. Todas las condiciones son medibles porque la ventana de observación usa un cono finito y las versiones de perfiles sobre éste se recuperan de las de un denso y las pendientes extremas.

**Localización y discretización de las entradas.** Podemos reemplazar la trayectoria izquierda por la inferior desde su potencial hacia su destino, y la derecha por la superior en su caso. Esto preserva la separación estricta. Con fallo $\le C_q L^{-q}$ para cada $q$, con $L$ grande fijo, los orígenes de ambos caminos están en un intervalo $W$ de radio $C_K L R$ alrededor de $-c_*T$ para la dirección $c_*$ del extremo izquierdo de $J$. En efecto basta (TubM) en dos pendientes y dos destinos extremos por (CU) y orden. El origen del camino intermedio queda allí también. Se puede recortar a $W$ las entradas exteriores sin alterar los elegidos. El número $N$ de listas distintas de entrada hasta constante aditiva en $W$ tiene esperanza $\le 1+C_K\sqrt L$ por (Numero) de [saltos §1](#capitulo-41). Son datos del pasado hasta $-T$. Sólo después de fijarlos se usan los resultados sobre los caminos de una losa fresca. La ventana final está en un compacto de las coordenadas de la misma característica.

**Paso a geodésicas separadas.** Para $L$ fijo, formulamos la prueba para las entradas recortadas y los tres orígenes en $W$. Por (Paisaje) hay acceso con probabilidad que tiende a uno y los premios centrados entre todos esos orígenes y destinos, divididos por $B$, están acotados en probabilidad. Todas las trayectorias consideradas son óptimas entre sus propias puntas. Por (ModuloCamino) de [anticoncentración §5](manuscrito_equilibrio.md#capitulo-6) están confinadas y tienen módulo ajustado en las unidades de (Paisaje), salvo las discontinuidades de una fila que desaparecen. Para cada tramo interior determinista de duración una fracción positiva de $T$ sus premios centrados divididos por $B$ quedan también acotados en probabilidad, por el mismo confinamiento y (Paisaje) en ese tramo.

Fijados $0<a<b<1$, en el tramo de tiempos transcurridos $[aT,bT]$ excluimos que el camino del centro permanezca a distancia $\le r R$ de cualquiera de los dos exteriores. El error tiende a cero al hacer primero $T\to\infty$ y luego $r\downarrow0$. En efecto primero acotamos la pérdida del tramo en $A B$ y luego usamos (SinParCercano) de [estabilidad §§1–3](manuscrito_equilibrio.md#capitulo-10). Se aplica condicionalmente a cada entrada recortada y se suma con factor $\mathbb E N$. Para el óptimo superior la misma prueba es válida. En Mecke la condición de que siga elegido al quitar marcas de fondo vale para el desempate superior, porque no aparece ningún competidor superior empatado al quitar marcas. El primer y el último destino con un prefijo dado se prueban en los mismos lados respectivos por orden. Las cotas de (Ramas) usan sólo la consistencia de los prefijos. En la prueba de la exclusión el rival no necesita ser el elegido de otra entrada. No se ha condicionado en la existencia de la terna ni en el éxito de localización.

Si (Tres) fallara, con $L$ suficientemente grande tendríamos ternas recortadas con probabilidad separada de cero a lo largo de una sucesión. Guardamos el campo, la indicadora de existencia y una selección medible de tres trayectorias en ese caso, completando con trayectorias ficticias fijas en el complementario. En las unidades de (Paisaje) extraemos un límite conjunto. En el suceso límite de indicadora uno las tres curvas son geodésicas del mismo paisaje, por la igualdad de composición en particiones racionales y la continuidad como en [consecuencias §4](#capitulo-32). Sus puntas pueden ser aleatorias. Las tres puntas finales son una sola en la escala límite pues $m/R\to0$. Las geodésicas están ordenadas en sentido amplio. Ninguna pareja coincide en un intervalo interior de longitud positiva, por la exclusión anterior aplicada a la lista numerable de $a,b$ racionales. En efecto una coincidencia obligaría a distancia uniforme $<r$ en algún tramo fijo en las aproximaciones convergentes para cada $r>0$. Si coinciden las dos exteriores se intercala la tercera.

Por [Dauvergne, *The 27 geodesic networks in the directed landscape*, lemas 3.3(2) y 5.1](https://arxiv.org/pdf/2302.07802) el cierre de las coincidencias interiores de cada pareja, si no es vacío, es un intervalo no reducido a un punto. Así en el suceso límite no hay ningún encuentro interior. Restringiendo las tres geodésicas a la segunda mitad de la losa queda una estrella inversa de tres ramas en su extremo final a tiempo cero.

Pero por el teorema 1.5 del mismo trabajo el conjunto $\mathrm{Star}_3$ tiene dimensión de Hausdorff dos para la métrica con exponentes $1:2:3$. La proyección al tiempo con su métrica ordinaria tiene por ello dimensión a lo sumo $2/3$, pues un diámetro $d$ cuesta a lo sumo $d^3$ en la proyección. Casi seguramente el conjunto de tiempos así obtenidos tiene medida de Lebesgue nula. Por estacionariedad y Fubini la probabilidad de una estrella en cualquier posición a un tiempo prefijado es cero. Para la medibilidad se pueden parametrizar los testigos por tres curvas continuas, con igualdades de optimalidad en una lista densa de particiones, y separación positiva en cada compacto anterior al tiempo final. La proyección analítica es universalmente medible. Esto contradice la probabilidad positiva en el límite y demuestra (Tres).

### 2. Pasar de una ventana de pendientes a todos los saltos

Casi seguramente **no existen**, en un mismo salto $\rho\in\Xi$, tres geodésicas hacia el pasado infinito estrictamente ordenadas desde cierto corte hacia el pasado, con las dos exteriores calibradas allí por versiones de $\rho$. La del medio puede ser una geodésica cualquiera.

Basta probarlo hasta el corte en tiempo cero, luego trasladar a tiempos enteros. Si hubiera una terna hasta ese corte, podríamos tomar una ventana entera finita que contenga todas las puntas y además una discrepancia en $\rho$ a tiempo cero, por [Busemann §1](#capitulo-43). Por lo tanto basta una ventana $[0,m]$ fija, admitiendo traslaciones enteras en la conclusión. Agotamos $I$ con compactos deterministas $K$ de extremos que no son saltos casi seguramente.

Partimos $K$ en $O_K(B)$ intervalos $J$ de longitud $\le B^{-1}$. En cada $J$ pedimos las ternas hasta antigüedad $T$ y un salto en ese intervalo de pendientes en los $m$ gradientes de la ventana. Para cada traslación $x=0,\ldots,\lfloor R\rfloor-1$ la probabilidad es la misma. El número de esas traslaciones con un salto visible en $J$ es a lo sumo $m Z$, donde $Z$ es la masa entre las pendientes extremas de $J$ en $(0,\lfloor R\rfloor+m]$. En efecto cada aparición requiere al menos una unidad, y se cobra a lo sumo $m$ veces. En el evento pedido para cualquier traslación se tiene además $E_J$. Por (EspP) aplicado a los dos extremos y la contribución media, $\|Z\|_2\le C_K\sqrt R$ para $T$ grande según $m$. Al promediar y usar Cauchy–Schwarz obtenemos por intervalo
$$
        \frac{m}{\lfloor R\rfloor}\mathbb E[Z\mathbf1_{E_J}]
                   \le C_{K,m} R^{-1/2}\mathbb P(E_J)^{1/2}.
$$
Como $B=\sqrt R$, la suma tiende a cero por (Tres). La estimación en la losa finita basta aun para la probabilidad exterior del suceso de existencia hacia todo el pasado. Esta compensación por la masa del salto permite usar una estimación sin tasa en (Tres).

### 3. Potenciales intermedios

Casi seguramente, para cada $\rho\in\Xi$, **todos** los potenciales eternos $F$ con (Encaje) de [Busemann §2](#capitulo-43) son
$$
 \boxed{\quad F=\max\{h^-+r,\ h^++s\},\qquad
       r,s\in\mathbb R\cup\{-\infty\},\quad \max(r,s)>-\infty .\quad}
 \tag{Intermedios}
$$
La representación es única. Para valores enteros del potencial los parámetros finitos son enteros. Para el recíproco basta la propagación por máximo y el orden espacial de $D$.

Para probar la necesidad, en una sección de tiempo entero escribimos
$$
          a_i=\nabla F_i-\nabla h^-_i,\qquad
          b_i=\nabla h^+_i-\nabla F_i .
$$
Son cantidades no negativas. Si hubiera $b_i>0$ y $a_j>0$ con $i<j$, tomaríamos caminos calibrados por $h^+,F,h^-$ respectivamente hacia $i-1,i,j$. A cualquier antigüedad sus posiciones están estrictamente ordenadas. Para el primer par se aplica (Rastro) de [bloque §1](#capitulo-35) a la diferencia $F-h^+$, que crece estrictamente de $i-1$ a $i$. Para el segundo se aplica a $h^--F$ que crece estrictamente entre $i$ y $j$. La prueba por evaluación cruzada es determinista y sólo necesita el orden de los gradientes en todos los cortes. La terna es imposible por el §2.

Así todas las unidades de $a$ preceden espacialmente a las de $b$, admitiendo una fila común. Si una de las dos clases es vacía queda un potencial lateral más una constante en esa sección. Si ambas aparecen, hay un último sitio $k$ con $a_k>0$ y no hay $b_i>0$ para $i<k$. A la izquierda de $k$ se tiene $F=h^++s$ y desde $k$ inclusive $F=h^-+r$, para constantes finitas. En toda la sección $F-h^+$ es no decreciente y $F-h^-$ no creciente. Se obtiene por tanto el máximo de los dos términos. En todos los casos los parámetros se recuperan por los ínfimos respectivos de $F-h^-$ y $F-h^+$, pues $D$ no está acotado en ninguno de los dos lados. El máximo con esos parámetros se propaga exactamente a todas las secciones siguientes, y la unicidad impone los mismos parámetros desde cualquier sección entera anterior. Esto prueba (Intermedios) en todo el espacio y el tiempo.

En particular todos los límites subsecuenciales de diferencias de semillas de dirección $c_\rho$ son diferencias de potenciales de (Intermedios). Ambos términos puros se realizan por [Busemann](#capitulo-43). La clasificación de potenciales no necesita suponer que cada máximo con dos parámetros finitos se realice como límite de una sola semilla. Sí se puede realizar con dos semillas y precios, por las sucesiones que realizan las dos versiones y el anclaje.


### 4. Dos familias de geodésicas en cada salto

En toda dirección $c_\rho$ de un salto, cada geodésica que llega desde el pasado infinito está calibrada por **exactamente uno** de los dos potenciales laterales. Ambas familias llegan a todas las puntas. En cada familia dos geodésicas cualesquiera se encuentran a antigüedades arbitrariamente grandes, aunque se elijan distintos desempates. Entre distintas familias permanecen estrictamente separadas en todo el pasado suficientemente lejano.

En efecto usando orígenes en la geodésica, extraemos un potencial como en (Encaje). Por (Intermedios) se calibra por al menos uno de los términos. Para verlo tomamos una sucesión de secciones que retroceden a $-\infty$ en las que el mismo término da el máximo sobre el camino. Desde cada una de esas posiciones, la calibración por el máximo obliga a la calibración por ese término y a que éste siga dando el máximo en todo el sufijo. Basta comparar los incrementos hasta la punta y recordar que los incrementos de cada término mayoran los premios. Ambos tipos existen por la construcción recursiva de los predecesores y tienen esa dirección por [Busemann §2](#capitulo-43).

En un camino de $h^+$ el valor de $D$ decrece en sentido amplio al retroceder hacia el pasado. Afirmamos que tiende a $-\infty$. De estar acotado inferiormente elegimos en una sección entera común una fila a la izquierda y otra a la derecha con $D$ estrictamente menor que la cota inferior y estrictamente mayor que el valor en el camino, respectivamente. Hacia la primera hacemos llegar un camino de $h^+$, hacia la última uno de $h^-$. En el primero $D$ sólo puede disminuir al retroceder, y en el último sólo puede aumentar. Esto daría una terna como en el §2. El mismo razonamiento da divergencia a $+\infty$ en todo camino de $h^-$. Hay separación eventual y es imposible la calibración doble incluso en una semirrecta temporal.

Si dos caminos de $h^+$ permanecieran disjuntos desde cierto corte hacia atrás, podríamos elegir en una sección entera anterior una tercera fila a la derecha con $D$ mayor que en ambos y seguir allí un camino de $h^-$. Esto da de nuevo una terna prohibida. Para $h^-$ se toma la tercera fila del otro lado. Los encuentros a tiempos arbitrariamente negativos dan también cobros comunes a antigüedades arbitrariamente grandes. En una fila compartida se retrocede hasta su última marca, que ambos deben cobrar. Con un desempate consistente fijo se tiene coalescencia por [Busemann §3](#capitulo-43).

Finalmente, al tomar semillas sobre un camino de cualquiera de las dos familias, las diferencias se estabilizan en cada caja exactamente en las del potencial de esa familia. Si el camino es de $h^+$, para su punta $q$ y cualquier $y$ se tiene
$$
                  H(p;y)-H(p;q)\le h^+(y)-h^+(q)
$$
desde sus puntos anteriores $p$. Todo límite normalizado en $q$ queda entonces bajo $h^+-h^+(q)$ en toda la recta a cada tiempo. Como $D$ no está acotado por arriba, (Intermedios) fuerza la ausencia del término de $h^-$. El caso opuesto usa el otro extremo de $D$. La compacidad por estabilización local de [Busemann §2](#capitulo-43) concluye para la sucesión entera.

<a id="capitulo-46"></a>

## 46 · Rango de factorización en el álgebra de máximo y suma

[Nota original](paisaje/rango.md) · [Índice](#índice-de-la-demostración)

**Hipótesis y convenciones.** (CU) en $I$, con $\rho\in K\Subset I$, $c=v'(\rho)$ y $T\ge1$, $R=T^{2/3}$, $B=T^{1/3}$. En una losa ordinaria de OSBD, $H(i,j)$ es el premio desde la fila $i$ del corte inicial hasta la fila $j$ del final. Vale $-\infty$ sin acceso. Para una matriz $P$ con entradas enteras o $-\infty$, definimos $r(P)$ como el menor número de términos en una representación
$$
                         P(i,j)=\max_{1\le l\le r}
                                     \{u_l(i)+w_l(j)\}
 \tag{Factores}
$$
con valores enteros o $-\infty$ en las dos funciones. Se admite el máximo vacío. En matrices finitas se puede elegir una factorización mínima medible por enumeración. Es el rango de factorización en el álgebra max-plus. Usamos sólo su definición. En la versión real para funciones continuas permitimos factores reales. Añadir términos afines de las coordenadas y multiplicar por un escalar positivo conserva la representación con la transformación correspondiente de los factores en la versión real.

### 1. Resultado

Sean $X,Y$ dos ventanas enteras incluidas respectivamente en los intervalos de radios $D R$ centrados en $x_0,x_0+cT$ con $x_0$ real, $D\ge1$. Para cada $p\ge1$,
$$
               \boxed{\quad
             \|r(H|_{X\times Y})\|_p\le C_{K,p}(1+D)^3 .
                 \quad}
 \tag{Rango}
$$
Para $D\le e_K B$, con $e_K>0$ suficientemente chico, se puede sustituir la potencia tres por dos. Las ventanas pueden ser deterministas arbitrarias en esos intervalos. Se obtiene una representación exacta de los premios, incluidos los empates. Para el paisaje dirigido en una losa de tiempo uno se obtiene también en cada rectángulo compacto una representación casi seguramente finita por máximos de sumas de **funciones continuas** con momentos de todo orden para el número de términos. La prueba discreta de (Rango) usa la uniformidad de (Paisaje) para pendientes móviles en la exclusión de tres ramas. Una vez obtenido (Rango) localmente uniforme, para transferirlo al paisaje basta la conclusión de (Paisaje) en una pendiente.

Dos propiedades inmediatas son que el rango de un producto por máximo y suma es a lo sumo el menor de los dos rangos y que el rango de una matriz por bloques es a lo sumo la suma de los de los bloques. Para la primera basta sustituir una representación y permutar los dos máximos. Para la segunda se extienden los factores por $-\infty$ fuera de los índices del bloque. Toda matriz finita tiene rango a lo sumo la menor de sus dimensiones usando las filas o las columnas por separado.

### 2. Ajuste del rango en una ventana fija

Por restricción basta considerar intervalos completos y ahora $D$ fijo. El acceso en todas las parejas tiene fallo exponencial en $T$ para $T$ grande, por los conos desde las filas finales y la dirección interior. En ese éxito, escribamos $P_y(i)=H(i,y)$ como función de la fila inicial. Si $a<y<b$, se cumple que $P_y-P_a$ y $P_b-P_y$ son no decrecientes, por intercambio en los cruces. Y se cumple
$$
        P_y(i)\ge\max\{P_a(i)+d_1,\ P_b(i)+d_2\},
        \qquad d_1=\min_X(P_y-P_a),\qquad d_2=\min_X(P_y-P_b).
 \tag{Columnas}
$$
Si para alguna fila $i$ la desigualdad es estricta en ambos términos, hay tres óptimos estrictamente disjuntos, desde las filas $\min X,i,\max X$ a los destinos $a,y,b$, respectivamente. En efecto los dos mínimos de la definición se logran a la izquierda y a la derecha, respectivamente. La desigualdad estricta para el primero implica
$$
           H(\min X,a)+H(i,y)>H(\min X,y)+H(i,a)
$$
y la segunda da la desigualdad análoga con $i,\max X$ y $y,b$. En particular las filas son distintas. En cada par adyacente cualquier encuentro permitiría un intercambio y contradiría la desigualdad estricta. En las dos ramas exteriores podemos usar los elegidos inferior y superior.

Sea $L$ un entero grande fijo. Dividimos $Y$ por una malla de a lo sumo $L+1$ destinos, incluidos los extremos y con separación $\le 2DR/L+2$. Si no hay una terna como la anterior con los tres destinos separados en total por a lo sumo esa cantidad, todas las columnas se obtienen como en (Columnas) con igualdad a partir de las dos columnas de malla que las encierran. Entonces el rango es $\le L+1$.

La probabilidad de existencia de cualquiera de esas ternas tiende a cero en el orden $T\to\infty$, $L\to\infty$. Se aplica la prueba del §1 de [tres ramas](#capitulo-45) con las dos entradas deterministas concentradas en $\min X,\max X$, respectivamente. En detalle, de fallar esa conclusión se extraería $T_l,L_l\to\infty$ con tres óptimos disjuntos de probabilidad separada de cero, en ventanas fijas en unidades transversales y con las puntas finales a distancia total $o(R)$. Los dos exteriores se toman elegidos desde esos dos orígenes deterministas hacia **todos** los destinos, y el tercero es arbitrario. No se requiere el paso estacionario de recorte y conteo de listas. Los insumos posteriores allí se aplican directamente. El confinamiento y el módulo son los de (ModuloCamino). El rival entre ambos no puede permanecer a distancia $o(R)$ de un exterior en un subintervalo fijo, por (SinParCercano) para esas dos entradas, cada una con todos los destinos. La convergencia conjunta con el paisaje daría una estrella inversa de tres ramas a un tiempo determinista, excluida en esa nota por [Dauvergne, lemas 3.3(2), 5.1 y teorema 1.5](https://arxiv.org/pdf/2302.07802). No se paga el número $L$ de intervalos de la malla. Se excluye una terna en cualquier lugar del compacto.

Se concluye para cada $D$ fijo
$$
 \lim_{k\to\infty}\ \sup_{T\ge1,\,\rho\in K,\,x_0}
             \mathbb P\{r(H|_{X\times Y})>k\}=0 .
 \tag{AjusteRango}
$$
En duraciones acotadas basta la cota por las dimensiones. Los intervalos degenerados admiten un solo término, y una ventana vacía no exige ninguno.


### 3. Amplificación por cortes independientes

Damos la mejora a momentos sin usar tasa en (AjusteRango). Basta primero el radio unitario $D=1$. Fijamos un intervalo compacto de trabajo $K$ y otro $K^+$ ligeramente mayor, contenido en $I$. Para $k$ grande sea $K(k)$ la ampliación de $K$ por $k^{-1/4}$ a cada lado, dentro de $K^+$. Llamemos $p(k)$ al supremo de la probabilidad de rango $>k$ en ventanas de radio unitario, admitiendo las pendientes de $K(k)$, cualquier fase y $T\ge1$. Podemos considerar los intervalos completos. Para esa cola basta $2R+1>k$ por la cota de dimensión. En particular $B\ge c_0\sqrt k$.

Sea $k_0$ grande, $k\ge k_0$, $A=(k/k_0)^{1/10}$. Con probabilidad de fallo $\le C_q A^{-q}$ para cada $q$ se puede hacer la composición en tiempo medio **sólo** sobre una ventana $W$ de radio $C A R$ alrededor de $x_0+cT/2$, con $C$ fijo. Basta el acceso y (Tubo) de [anticoncentración §1](manuscrito_equilibrio.md#capitulo-6) para los dos pares extremos con el encaje allí probado. El radio usado está en el rango porque $A\le k^{1/10}=o(B)$. La composición restringida tiene rango a lo sumo el de cada una de las dos matrices parciales sobre $X\times W,W\times Y$. Estas dos matrices son independientes cuando se calculan sin imponer el éxito.

En cada mitad dividimos la ventana original correspondiente en un número acotado de grupos de radio $\le R_{T/2}$ y $W$ en $O(A)$ de esos grupos. La dirección exacta entre centros de cualquier par de grupos difiere de $c$ en $O(A/B)$, de manera que la pendiente que la realiza se desplaza en $O_K(A/B)$ por (CU). Hay una constante $C_1\ge2$ tal que se necesitan a lo sumo $C_1 A$ bloques en cada mitad. Ponemos $k'=k/(C_1 A)$. Si $k'\ge k_0$, la dirección corregida se puede usar en la definición de $p(k')$. En efecto
$$
   (k')^{-1/4}-k^{-1/4}\ge(2^{1/4}-1) k^{-1/4},
          \qquad A/B\le C k^{-2/5}.
$$
Fijamos $k_0$ suficientemente grande según las constantes geométricas. Ésta es la reserva para los cambios sucesivos de pendiente.

Si en cada bloque de una mitad el rango es $\le k'$, esa matriz parcial tiene rango $\le k$. Uniendo en los bloques y multiplicando entre las dos mitades sin condicionar, queda
$$
              p(k)\le C_q A^{-q}+
                              \big[C_1 A\,p(k')\big]^2 .
 \tag{Amplificar}
$$
Para $P\ge1$ arbitrario probaremos $p(k)\le(k_0/k)^P$ para todo $k\ge k_0$. Elegimos $q>10(P+1)$. Si se dispone de la cota en $k'$, la derecha de (Amplificar), con $z=k/k_0$, es a lo sumo
$$
                 C_q z^{-q/10}
                  + C_1^{2+2P} z^{-2P+(2+2P)/10}.
$$
Como $2P-(2+2P)/10>P$, existe $L$ fijo suficientemente grande para que a $z\ge L$ la suma sea $\le z^{-P}$ y $k'\ge k_0$. Ahora elegimos $k_0$ tan grande que a $k\in[k_0,Lk_0]$ la probabilidad sea $\le L^{-P}$, posible por (AjusteRango) en $K^+$. La inducción en rangos diádicos vale porque $k'\le k/2$. Se tienen por tanto todos los momentos en ventanas de radio uno. En este razonamiento sólo se usa $k\ge k_0$ para recurrir, así que las reservas de pendiente no exigen un número fijo de niveles.

Para $D\ge1$ general y $D\le e_K B$ con $e_K$ suficientemente pequeño, dividimos ambas ventanas en $O(1+D)$ grupos de radio $R$. El desplazamiento de dirección entre centros es $O(D/B)$, admisible dentro de un compacto interior fijo. Sumamos las normas de los rangos de los bloques por lo ya probado en ese compacto. Cuando $D>e_K B$ usamos la dimensión de la matriz, a lo sumo $C D R\le C_K D^3$. Esto concluye (Rango).

### 4. Factorización continua

Consideremos una función real continua $P$ en un rectángulo compacto no vacío. Admitir $k$ factores continuos como en (Factores) es una condición cerrada en norma uniforme. En efecto para cada término se puede sustituir sucesivamente
$$
        u_l(x)\gets\min_y(P(x,y)-w_l(y)),\qquad
        w_l(y)\gets\min_x(P(x,y)-u_l(x)).
$$
Los aumentos preservan la representación y dan a los dos factores los módulos respectivos de $P$ como mayorantes de sus oscilaciones. Esto vale también en conjuntos finitos de índices y para factores iniciales con valores $-\infty$, descartando términos nulos. Tras normalizar $u_l$ en un mismo punto mediante constantes opuestas, los dos factores quedan uniformemente acotados en función de $\|P\|_\infty$. Se repiten términos para completar una lista de $k$ y se usa Arzelà–Ascoli.

En (Paisaje) a tiempo unitario y en rectángulo compacto fijo, (Rango) da momentos de cada orden para el número de factores en la malla. Se aplica después del acceso simultáneo en ese rectángulo ampliado ligeramente, con fallo de probabilidad tendiente a cero. Se pueden usar exactamente los índices de malla que cubren el rectángulo mediante la función piso en ambas coordenadas. Los premios reescalados se representan en ellos por transformación afín de los factores. Extraemos un límite conjunto de las interpolaciones y del número de factores, con ese número tomado uno y el campo modificado a cero en caso de fallo de acceso en el rectángulo. El error de aproximación a los valores originales en la malla, extendidos por pisos, tiende a cero en probabilidad, así que se incluye también ese error. En una realización con convergencia casi segura, el número entero se estabiliza y los valores por pisos convergen uniformemente a la función continua del paisaje. La normalización precedente en la malla da funciones de las dos variables por separado con oscilaciones acotadas por los módulos del límite más dos veces la distancia uniforme al límite. Se pueden extraer subsecuencias uniformemente convergentes a factores continuos, por redes finitas cada vez más finas. El mínimo número de términos en el límite es medible por la condición cerrada y queda acotado por el límite de los números enteros. Fatou prueba los momentos. Se puede agotar la recta espacial por compactos enteros para una misma losa de tiempos prefijados.

Para este último paso, dados los momentos de (Rango), se usa (Paisaje) para una sola pendiente. El ajuste del número de columnas representativas por sí solo no da momentos del rango en el modelo discreto. Se usó la independencia entre dos mitades para pasar de (AjusteRango) a (Rango).

<a id="capitulo-47"></a>

## 47 · Cuántos sitios de un corte usan los óptimos entre dos ventanas

[Nota original](paisaje/corte.md) · [Índice](#índice-de-la-demostración)

Trabajamos bajo (CU) localmente en $\rho\in K\Subset I$, en la ley ordinaria de los relojes. Escribimos $c=v'(\rho)$, $B=T^{1/3}$, $R=T^{2/3}$, $T\ge1$. Usaremos [rango](#capitulo-46) para reducir los dos datos extremos a listas de factores. Una inserción en un intervalo de tiempo de longitud variable permite contar **todos los sitios ganadores**, incluidos los empates. Es una variante para semilla del mecanismo de (AnchoGanador) de [competencia entre corrientes §4.1](../competencia_corrientes.md). Aquí el principio de estacionariedad de los gradientes no estaría disponible para esas entradas.

### 1. Resultado

Sean $x_0$ real, $A\ge1$ fijo y dos ventanas
$$
       X=\{i: |i-x_0+cT|\le AR\},\qquad
       Y=\{j: |j-x_0-cT|\le AR\}.
$$
En el corte de tiempo cero, $\mathcal C$ es el conjunto de todas las posiciones de todas las geodésicas desde la ventana $X$ a tiempo $-T$ hasta $Y$ a tiempo $T$. Se consideran sólo parejas con acceso. Para cada entero $d$, sea $C_d$ la celda de filas $x_0+[dR,(d+1)R)$. Entonces para cada $q>0$
$$
             \boxed{\qquad \mathbb E|\mathcal C\cap C_d|
                            \le C_{K,A,q}(1+|d|)^{-q} .\qquad}
 \tag{AnchoCorte}
$$
En particular $\mathbb E|\mathcal C|\le C_{K,A}$ independientemente del tiempo y del número de puntas elegibles. Se sigue
$$
         \mathbb P\{z\in\mathcal C\}
       \le \frac{C_{K,A,q}}{R}(1+|z-x_0|/R)^{-q}
                       \qquad(z\in\mathbb Z).
 \tag{SitioCorte}
$$
Como consecuencia a cualquier pendiente en el interior de (CU), para $K$ un intervalo compacto y $z$ fijo, se tiene
$$
 \mathbb P\left\{\begin{array}{c}
   \text{algún óptimo desde }(i,-T)\text{ a }(j,T)\text{ pasa por }(z,0),\\
            i,j\in\mathbb Z,\quad (j-i)/(2T)\in v'(K)
       \end{array}\right\}
                  \le C_K\big(T^{-2/3}+|K|T^{-1/3}\big).
 \tag{DireccionesCorte}
$$
La constante se puede tomar común para los subintervalos de un compacto interior prefijado.

### 2. Una losa creciente entre dos pares de datos

Basta $T$ grande. Si una geodésica contribuye a $\mathcal C$, también es óptima a partir de su posición a cualquier tiempo de $[-T,-T+B]$. Con fallo exponencial en $R$ todos esos nuevos inicios están en la ventana ampliada $X'$ de radio $(A+2)R$ y el mismo centro que $X$. Basta el cono hacia adelante en duración $B$ desde la fila extrema derecha de $X$, dominado por el camino que avanza a la primera marca disponible en cada fila sucesiva. Al pagar el fallo en (AnchoCorte) sólo importan $O_A(1+B)$ celdas, por la orientación espacial entre las ventanas, y cada una tiene $\le R+1$ posiciones. El error admite así todo el decaimiento pedido.

Para $u\in[0,B]$ consideramos entonces la duración izquierda $T-B+u$ y la derecha $T$, con entrada en $X'$ y salida en $Y$. Denotamos por $\mathcal C(u)$ el conjunto correspondiente de filas visitadas en el corte entre esas dos duraciones. Su ley marginal es la obtenida recortando el tiempo izquierdo, con las ventanas indicadas. Basta acotar la esperanza de
$$
                  B^{-1}\int_0^B|\mathcal C(u)\cap C_d|\,du .
$$
La comparación anterior se hace para cada $u$ con el mismo ambiente original. Ahora elegimos otro acoplamiento en $u$ para calcular este promedio.

Tomamos cuatro losas independientes de duraciones
$$
               T/2,\quad T/2-B,\quad T/2,\quad T/2 ,
$$
en ese orden, y entre la segunda y la tercera agregamos un intervalo variable con Poisson independiente en el tiempo $[0,u]$. El corte de observación es al **final** del intervalo añadido, antes de la tercera losa. Al aumentar $u$ se agregan marcas al final de la porción ya revelada, manteniendo las cuatro losas fijas. A $u$ dado se obtiene la ley pedida. En toda la cuenta centramos los premios de cada losa fija de longitud $t$ por $\rho(j-i)-tv$ sumado al premio crudo y en el intervalo añadido sólo sumamos $\rho(j-i)$, sin restar $uv$. Cada centrado se suma exactamente por concatenación, y los máximos entre extremos fijos son no decrecientes en $u$, pues se puede esperar verticalmente en el intervalo agregado.

En las dos secciones interiores que separan las cuatro losas fijas por fuera del par central, dividimos las filas en celdas $U_a,V_b$ de longitud $R$ con índices $a,b\in\mathbb Z$, trasladando los intervalos $[aR,(a+1)R)$ por $x_0-cT/2$ y los de índice $b$ por $x_0+cT/2$. Denotamos por $P_a,Q_b$ las matrices centradas de las losas primera y cuarta, restringidas respectivamente a $X'\times U_a,V_b\times Y$. Escribimos
$$
 P_a(i,k)=\max_l(\alpha_l(i)+f_l(k)),\qquad
 Q_b(m,j)=\max_h(g_h(m)+\omega_h(j)),
$$
por (Rango) y la transformación afín. Los factores dependen de la celda correspondiente. Eliminando términos vacíos y ajustando constantes, imponemos
$$
         \max_{U_a}f_l=\max_{V_b}g_h=0,\qquad
         \alpha_l(i)\le P_a^*:=\max P_a,\qquad
         \omega_h(j)\le Q_b^*:=\max Q_b.
$$
El número de términos $r_a,r'_b$ en cada matriz tiene normas de orden fijo acotadas por $C_{K,A,p}(1+|a|)^3,C_{K,A,p}(1+|b|)^3$, respectivamente. Todos estos datos están disponibles antes de revelar el intervalo añadido, incluidas las filas iniciales y finales que pueden consultarse. No hace falta una elección de factores óptima después del centrado.


### 3. Contar inserciones en el corte

Llamamos $J$ al mínimo de los premios centrados óptimos entre $X'$ y $Y$ en las cuatro losas sin el intervalo añadido. Sea $G$ el suceso de acceso de todas esas parejas a $u=0$. El fallo tiene costo exponencial en $T$ por la dirección interior. Se puede pagar como en el §2. $J$ es finito en $G$ y se determina con las cuatro losas fijas.

Escribamos $L_u(k,x)$ para el núcleo centrado de la segunda losa con el intervalo añadido hasta $u$, y $F(x,m)$ para el de la tercera. Para celdas y factores $a,b,l,h$ fijos ponemos
$$
 M(u)=\max_{k\in U_a,\,m\in V_b,\,x\in\mathbb Z}
              \{f_l(k)+L_u(k,x)+F(x,m)+g_h(m)\}.
$$
Es un máximo no decreciente en $u$, con valor $-\infty$ si no hay acceso para ninguna pareja admisible. Para un sitio $x$ que aparece en $\mathcal C(u)$ existen celdas, factores y puntas $i,j,k,m$ tales que la concatenación que da ese paso realiza el máximo $M(u)$ usando $x$, y $\alpha_l(i)+M(u)+\omega_h(j)$ es el óptimo para $i,j$. En efecto se toman las dos celdas de la trayectoria, se eligen términos que alcanzan los dos premios exteriores y se usa la maximización interior. Una mejora estricta en el máximo interno mejoraría el premio entre $i,j$.

En el intervalo añadido contamos cada marca de una fila $x\in C_d$ tal que $x\in\mathcal C(u-)$ antes de esa marca, en $G$. Por compensación, la esperanza de la cuenta es
$$
                 \int_0^B\mathbb E[\mathbf1_G|\mathcal C(u)\cap C_d|]\,du .
 \tag{Insertar}
$$
Se puede condicionar en las cuatro losas fijas. En el intervalo añadido la consulta es predecible y hay un número finito de filas a considerar, pues un camino entre $X',Y$ permanece entre sus filas extremas. Los tiempos deterministas no llevan marcas casi seguramente.

Cargamos cada una de esas marcas a una elección de $a,b,l,h$ como arriba antes de la marca. Esa inserción **aumenta $M$ por lo menos en uno** porque se puede cobrar verticalmente en la fila $x$ y seguir por la tercera losa sin modificar la trayectoria. Aparte, en cada marca cargada se tiene
$$
 J-P_a^*-Q_b^*\le M(u-)\le L_{ad}^*+F_{db}^*,\qquad
 L_{ad}^*=\max_{U_a\times C_d} L_B,\qquad
 F_{db}^*=\max_{C_d\times V_b} F .
 \tag{RangoCarga}
$$
Para la izquierda basta la monotonía de la altura completa entre $i,j$ en $u$. Para la derecha se usan los factores internos no positivos, el sitio ganado en $C_d$ y la monotonía a extremos fijos de $L_u$ hasta $B$. Las cotas superiores pueden depender de **todo** el intervalo añadido. Sólo se usan después de (Insertar) para contar en la realización completa.

En consecuencia por cada elección de $a,b,l,h$ el número de marcas cobradas a ese índice está acotado en $G$ por
$$
                   (1+P_a^*+Q_b^*+L_{ad}^*+F_{db}^*-J)^+ .
 \tag{Cobrar}
$$
Si algún máximo requerido vale $-\infty$ se usa cero. En efecto los valores anteriores de $M$ en las marcas cargadas están en el intervalo (RangoCarga) y difieren sucesivamente en al menos uno. No se ha supuesto nada sobre el número de empates de un óptimo ni la distribución del incremento al insertar fuera de los sitios ganadores.

### 4. Costos y sumación

Por (CeldaUna) de [anticoncentración §2](manuscrito_equilibrio.md#capitulo-6), para algún $k_*>0$ las partes positivas de las cuatro variables
$$
   P_a^*/B+k_*|a|,\qquad Q_b^*/B+k_*|b|,\qquad
   L_{ad}^*/B+k_*|d-a|,\qquad F_{db}^*/B+k_*|b-d|
$$
tienen todas sus normas fijas acotadas uniformemente en los índices y en $T$ grande, con constantes según $K,A$. En efecto se subdividen las ventanas en un número acotado de celdas de ancho $(T/2)^{2/3}$ y se usa la penalización lineal en la distancia de índices. En $L_B$ la duración conjunta es $T/2$ y la falta del término $-Bv$ añade sólo $v$ en las unidades indicadas. Además $\mathbf1_G J^-/B$ tiene todas las normas fijas acotadas, usando cero fuera de $G$. Basta [G, §14.1 (Todos)](../../notas/G/OSBD_RepQ_mejora_polinomica.md) con (PresionFinal) en la duración $2T-B$, cuyas ventanas tienen coordenadas centrales acotadas en unidades transversales. El desplazamiento adicional $cB$ se absorbe en ellas.

La suma de las cuatro distancias es al menos una constante por $|a|+|b|+|d|$. De ahí que el lado derecho de (Cobrar), tomado cero fuera de $G$, tenga segunda norma
$$
                 \le C_{K,A,p} B(1+|a|+|b|+|d|)^{-p}
$$
para todo $p$ fijo, por momentos de orden suficientemente alto. Se multiplica por $r_a r'_b$ y se usa Cauchy–Schwarz con los momentos de orden cuatro del §2. Sumando sobre $a,b$ y tomando $p$ grande según $q$ se obtiene $C_{K,A,q}B(1+|d|)^{-q}$ para (Insertar). Dividir por $B$ y usar los recortes iniciales prueba (AnchoCorte).

Para (SitioCorte) trasladamos por los enteros $0\le l<R$ el sitio $z$ con ambas ventanas. Todas esas pruebas implican la visita del sitio $z+l$ por algún óptimo en el mismo par de ventanas, ampliado a radio $(A+1)R$. Los sitios $z+l$ son distintos, en a lo sumo dos celdas consecutivas. La esperanza de la suma de las indicadoras originales es $\lceil R\rceil$ veces la misma probabilidad por traslación. Se concluye aplicando (AnchoCorte).

Finalmente para (DireccionesCorte) se cubre $v'(K)$ por $O_K(1+|K|B)$ intervalos de radio $1/B$ con centros $c$ del mismo rango. Agrupamos también el medio espacial $(i+j)/2$ en $z+[dR,(d+1)R)$. Con cada par de índices ambas puntas pertenecen a las ventanas del §1 con centro $x_0=z+dR$ y $A=3$. Por (SitioCorte) el costo es $\le C_{K,q}R^{-1}(1+|d|)^{-q}$. La suma da la afirmación para todo el conjunto de direcciones.


### 5. Cotas inferiores y tiempos no simétricos

Para $A$ suficientemente grande según $K$ y $1\le n\le R$ se tiene, para $T$ grande,
$$
        \mathbb P\{\mathcal C\cap[x_0,x_0+n]\ne\varnothing\}
                                 \asymp_{K,A} n/R .
 \tag{Tocar}
$$
El mayorante sale de (SitioCorte). Para el minorante elegimos el puente entre los dos centros redondeados. Con probabilidad $\ge1/2$ tiene acceso y un punto en el corte a distancia $\le L R$ de $x_0$ con $L$ fijo por (Tubo). Cubrimos esa ventana por $O_L(R/n)$ traslaciones enteras del intervalo de prueba, cubriendo todas las filas con las tolerancias de redondeo. La probabilidad de visita para ese puente a cada traslación es a lo sumo la de visita a la ventana original para algún puente de las ventanas ampliadas, por traslación y porque sus extremos desplazados entran allí para $A\ge L+4$. Se concluye por la unión. La misma prueba da un minorante de orden $1/R$ en un sitio entero central fijo si se cubre por sitios.

Las cotas anteriores valen para duraciones izquierda y derecha $a_0 T,b_0 T$ con $0<e\le a_0,b_0\le E$ fijos o variables, usando centros $x_0-c a_0 T,x_0+c b_0 T$, y dirección $(j-i)/((a_0+b_0)T)$. Las constantes admiten dependencia en $e,E$. Detallamos los cambios. En el recorte de duración $B$ se usa el mismo cono y las cuatro duraciones fijas son ahora $a_0 T/2,a_0 T/2-B,b_0 T/2,b_0 T/2$. Los centros de $U_a,V_b$ cambian a $x_0-c a_0 T/2,x_0+c b_0 T/2$. Cada ancho $R$ se cubre por $O_{e,E}(1)$ celdas de la duración correspondiente, con la penalización de índices en (CeldaUna) reducida a lo sumo por un factor fijo. El tiempo de $J$ pasa a $(a_0+b_0)T-B$. Los argumentos de carga y de (AnchoCorte) no tienen otro cambio. En la suma de direcciones se usa el centro espacial $(b_0 i+a_0 j)/(a_0+b_0)$ y $A=2+E$. La prueba inferior usa la misma trayectoria entre centros con (Tubo) en un corte a fracción $a_0/(a_0+b_0)$.

### 6. Exclusión de geodésicas biinfinitas en direcciones interiores

Casi seguramente no hay geodésica biinfinita que admita como punto de acumulación en $v'(I)$ alguna de las velocidades
$$
      \frac{\pi(0)-\pi(-t)}{t},\qquad
      \frac{\pi(t)-\pi(0)}{t},\qquad
      \frac{\pi(t)-\pi(-s)}{s+t}\qquad(s,t\to\infty).
 \tag{SinBi}
$$
En la tercera prueba las duraciones pueden crecer a ritmos distintos. Esta conclusión sólo excluye las direcciones indicadas.

Fijamos la fila entera $z=\pi(0)$, y ponemos $T_l=2^l$. Aplicamos (DireccionesCorte) del §5 y Borel–Cantelli a todos los pares positivos racionales $a_0,b_0\le 2$ y a un agotamiento numerable del intervalo $v'(I)$ por compactos interiores. Así para cada par fijo y cada compacto no hay óptimos por $(z,0)$ con esas duraciones y dirección en ese compacto para $l$ suficientemente grande.

Justificamos la aproximación de duraciones reales, aun si una de las fracciones tiende a cero. Todos los caminos por $(z,0)$ permanecen en $[z-5T_l,z+5T_l]$ durante $[-2T_l,2T_l]$ para $l$ suficientemente grande, por los conos de Poisson y Borel–Cantelli. Para todo entero $m\ge1$ fijo, dividimos esa franja temporal en intervalos de longitud $T_l/m$. En cada intervalo, desde cualquier fila de ese rango, el mayor avance posible es $\le 3T_l/m$ para $l$ grande, casi seguramente. Basta la cola de Poisson en la estrategia de primer avance y la unión sobre $O(mT_l)$ elecciones. Por monotonía de la fila, una variación temporal de hasta $T_l/m$ en cualquiera de las dos puntas altera su posición en a lo sumo $6T_l/m$.

Si alguna de las tres pruebas diera una velocidad límite interior en una sucesión, tomamos $T_l$ tal que la mayor duración esté en $[T_l,2T_l)$ y admitimos cero de un lado para las dos primeras. Redondeamos las duraciones divididas por $T_l$ hacia arriba a la malla positiva $1/m,\ldots,2$, sustituyendo el cero por $1/m$. Para $l$ suficientemente grande esto cambia el promedio de velocidad en $O(1/m)$ por las cotas anteriores y el denominador $\ge T_l$. Se elige $m$ fijo tan grande que las nuevas velocidades queden en un mismo compacto interior. Un par racional se repetiría infinitas veces, contradiciendo la primera aplicación de Borel–Cantelli. Se une sobre los sitios $z$. La demostración se hace con óptimos exactos sin especificar ninguna regla de desempate.

<a id="capitulo-48"></a>

## 48 · Campo estacionario bilateral y separación de características

[Nota original](paisaje/direcciones.md) · [Índice](#índice-de-la-demostración)

Suponemos (CU) en $I$. Los parámetros centrales $\rho=\rho_T$ varían en $K\Subset I$. Usamos [OSBD](#capitulo-31) con $c=v'(\rho)$, $\sigma^3=v''(\rho)\chi(\rho)^2/2$ y $\tau=2\sigma^2/\chi$, de modo que $\tau^2=2\sigma v''(\rho)$. Escribimos $B=T^{1/3},R=T^{2/3}$. Para un intercepto entero determinista $x_T$, sea
$$
             i(y,t)= x_T+\lfloor cTt+\tau R y\rfloor.
$$
En los relojes bilaterales ordinarios usamos (Paisaje) con esas filas en los dos extremos y con los mismos centrados y unidades. Llamamos $A_T$ al campo obtenido. Se permiten tiempos positivos y negativos. En este marco tomamos también todos los equilibrios de [proceso](#capitulo-42), incluyendo su evolución hacia el pasado con el ancla en tiempo cero. Sea
$$
  \rho_\xi=\rho-\frac{2\sigma\xi}{\tau B},\qquad
  V^T_\xi(y,t)=
    \frac{h^{\rho_\xi}_{i(y,t)}(Tt)-h^{\rho_\xi}_{x_T}(0)
                 +\rho(i(y,t)-x_T)-Tt\,v(\rho)}{\sigma B}.
$$
Adoptamos la versión continua por derecha en $\xi$, es decir, desde pendientes físicas menores. Como en esa nota se puede prolongar por constantes fuera de las pendientes interiores con margen fijo. Las convergencias de campos se enuncian tras interpolación común en espacio y tiempo.

### 1. Un solo marco, con todo el pasado

Se tiene conjuntamente
$$
              (A_T,V^T)\Longrightarrow(\mathcal L,V)
 \tag{Bilateral}
$$
con la convergencia de (Paisaje) y para el segundo campo en la topología $J_1$ local del índice $\xi$ con valores en $C_{\rm loc}(\mathbb R^2)$. El proceso $V$ es una función medible del paisaje. En particular para cada $\xi$ determinista y $q=(y,t)$,
$$
         V_\xi(q)=\lim_{s\to\infty}
            \{\mathcal L(\xi s,-s;q)-\mathcal L(\xi s,-s;0,0)\}.
 \tag{Lejos}
$$
La igualdad con las diferencias a la derecha es exacta eventualmente, de modo simultáneo en compactos de $q$. Aquí se usa la convención de límite de Busemann desde el pasado. En $t=0$ se tiene el horizonte estacionario de [BSS](https://arxiv.org/pdf/2203.13242). Las diferencias de $V$ dentro de cada semiplano temporal hasta un corte son función del paisaje hasta ese corte, y son independientes del paisaje posterior.

**Ajuste.** Para un compacto de tiempos $[-D,D]$ se inicia la observación a tiempo $-D-1$. Allí se reancla cada equilibrio en $i(0,-D-1)$. Por traslación y estacionariedad su proceso en $\xi$ es el de (Proceso), con el posible ajuste horizontal de una fila por la fase de la malla. El paisaje posterior es independiente del perfil reanclado. (Familia) de [proceso §3](#capitulo-42) da la convergencia conjunta de las alturas relativas a esa ancla para todos los tiempos de $[-D,D]$ y el paisaje de la parte posterior. Las fases de una fila se absorben por la convergencia local uniforme tras el cambio de tiempo en el índice. Se resta la evaluación en $(0,0)$ de cada altura centrada con la misma ancla anterior. Esto es continuo para el mismo cambio en $\xi$. Así se obtiene el ajuste de las restricciones, incluso con el campo completo por ajuste marginal. Las interpolaciones en mallas comunes pueden tomarse con error uniforme tendiente a cero en probabilidad en cada compacto de $(\xi,y,t)$ por (Familia) en el intervalo ampliado. La justificación no toma el perfil de tiempo cero independiente de su propio pasado.

Se puede agotar por $D$ entero creciente. En cualquier lista finita de cajas cabe usar un único dominio mayor y un único cambio de tiempo. Las leyes límite de las restricciones son compatibles por continuidad de las restricciones espaciales y temporales. En un intervalo compacto de índice, esto da ajuste con valores en $C_{\rm loc}$ mediante la métrica de suma truncada de las distancias en cajas. Por ejemplo se puede prolongar la restricción en una caja a todo el plano proyectando cada coordenada sobre su intervalo. La distancia en esa métrica entre el original y la prolongación es a lo sumo la cola de los pesos de las cajas. Esa aproximación es continua en $J_1$ y permite pasar a la ley conjunta. Para el agotamiento en $\xi$ los extremos prefijados son de continuidad casi segura por (Proceso) en la sección anterior y (Familia). Estos argumentos muestran también que no hay saltos en índices deterministas como función con valores en los campos completos.

**Acoplamiento por semillas remotas.** Dado $D\ge1$ y $|\xi|\le D$ determinista, en todo límite conjunto de los campos, para $L$ suficientemente grande según $D$, salvo probabilidad $\le C_{K,D} L^{-1/3}$ se tiene
$$
 \begin{aligned}
   V_\xi(y,t)
     &=\mathcal L(z,-s;y,t)-\mathcal L(z,-s;0,0)
       && (|y|,|t|\le D),\\
   &\hspace{10mm} L\le s\le 2L,\qquad |z-\xi s|\le D L^{2/3} .
 \end{aligned}
 \tag{LejosExacto}
$$
Se pide simultáneamente para todas las semillas y destinos en esas ventanas, a $\xi$ fijo.

En efecto $c_\xi=v'(\rho_\xi)$ verifica $B(c-c_\xi)=\tau\xi+o_K(1)$ por la continuidad de $v''$. Aplicamos (Local) de [equilibrio local](#capitulo-39) en el marco de $\rho_\xi$, con duración de referencia $LT$, tiempo final $DT$ y centro espacial entero próximo a $x_T+cDT$. El recinto de observación con $n=\lceil C_D R\rceil$ cubre todos los destinos de la fórmula si $C_D$ es suficientemente grande según el compacto de pendientes y $D$, pues el cambio de característica en duración $2DT$ es $O_{K,D}(R)$. Para las semillas la diferencia entre su fila y la característica del comparador trazada hacia atrás desde el centro final es, salvo redondeo,
$$
           \tau R(z-\xi s)+R s\,o_K(1)+O_{K,D}(R).
$$
A $L$ fijo, para $T$ suficientemente grande esto es $O_{K,D}((LT)^{2/3})$ con constante independiente de $L\ge D+1$. Las duraciones vistas desde $DT$ están entre $LT$ y $3LT$. Así el costo en (Local) es $\le C_{K,D}L^{-1/3}$. En el éxito hay acceso y la igualdad de diferencias se mantiene en la escala del marco central, con sus mismos términos afines. La interpolación puede introducir un error que tiende a cero en probabilidad en el compacto con $L$ fijo. En el límite, a ese índice determinista de continuidad, la igualdad simultánea es cerrada por la norma uniforme. Se aplica primero con un error fijo positivo y luego se hace descender a cero, obteniendo (LejosExacto).

Al tomar $L=2^j$ el fallo es sumable, lo que prueba (Lejos). Para una lista densa numerable se deducen los campos de esos índices del paisaje por esta fórmula y la continuidad en $q$. La versión continua por derecha en $\xi$ recupera todos los demás, también en cajas y por agotamiento. Se identifica así el único acoplamiento límite en (Bilateral). Para incrementos de dos puntas anteriores a un mismo corte el término del ancla en (Lejos) se cancela, con lo que bastan los núcleos hasta ese corte. La continuidad por derecha y en las puntas da el enunciado simultáneo para esos incrementos.

### 2. Marcos que se separan

Para una lista finita de marcos indexados por $a$ usamos parámetros centrales $(x_T^a,\rho_T^a)$ deterministas, $c_T^a=v'(\rho_T^a)$, y sus unidades respectivas. Se usa la misma realización de relojes. Si para cada $a\ne b$,
$$
                 \frac{|x_T^a-x_T^b|}{R}
                          +B |c_T^a-c_T^b|\longrightarrow\infty,
 \tag{Separacion}
$$
entonces los pares de (Bilateral) convergen conjuntamente a **copias independientes** del mismo par. Se usa el producto de las topologías de cada marco, con su propio cambio de índice en $J_1$. En particular se admiten varios rayos desde el mismo sitio inicial y direcciones que se aproximan con separación mucho mayor que $T^{-1/3}$.

**Prueba.** Por ajuste marginal basta considerar un límite conjunto. Para cada par los vectores con componentes $(x_T^a-x_T^b)/R$ y $B(c_T^a-c_T^b)$ tienen norma divergente. Extraemos direcciones normalizadas convergentes para todos los pares, con vectores límite $(d_{ab},e_{ab})$ de norma uno. Fuera de los ceros del conjunto finito de funciones $s\mapsto d_{ab}+s e_{ab}$, en cada intervalo temporal compacto que los evite la separación horizontal de las dos rectas centrales en unidades $R$ tiende uniformemente a infinito. Llamamos $F$ al conjunto finito de esos ceros.

Consideremos listas finitas de evaluaciones de los núcleos cuyas dos épocas, con todo el intervalo entre ellas, están en una misma componente de $\mathbb R\setminus F$ para cada evaluación. En tiempo físico se restringen los óptimos a tubos de radio $M R$ alrededor de la recta de su propio marco. Con $M$ grande el costo en probabilidad de cambiar cualquiera de los premios es $\le C_q M^{-q}$ para cada $q$, primero en límite superior en $T$, por (Tubo) de [anticoncentración](manuscrito_equilibrio.md#capitulo-6) aplicado con las duraciones correspondientes y con acceso. A $M$ fijo las uniones de tubos de marcos distintos son disjuntas eventualmente, pues basta separar los marcos en los tiempos comunes de la lista. Los premios restringidos en esos grupos son independientes. Se deja crecer $M$ después del límite y se recupera independencia entre marcos para todas las evaluaciones de ese tipo. La interpolación no altera el argumento en la lista finita.

Por una colección densa numerable de esas evaluaciones y la continuidad, se tiene independencia de las restricciones respectivas a todas las losas entre ceros. También están determinados sus valores hasta las fronteras con duración positiva, mediante límites interiores. Para cualquier evaluación cruzando un cero, la composición del paisaje en esos cortes recupera el valor como supremo sobre las filas intermedias reales. El supremo es medible usando las racionales por continuidad. Se usan sólo los ceros estrictamente interiores al intervalo de la evaluación y una cantidad finita de factores. Así cada paisaje completo está determinado por sus restricciones, y los paisajes son independientes. En cada marco $V$ está determinado por su propio paisaje por (Lejos). Esto fija la ley conjunta, aunque se haya extraído la dirección de separación. Se retira la extracción.

### 3. Marcos con separaciones finitas

Para completar el caso de listas de núcleos, si en dos marcos convergen las separaciones
$$
           \frac{x_T^b-x_T^a}{\tau_a R}\to d,\qquad
           \frac{B(c_T^b-c_T^a)}{\tau_a}\to e ,
$$
el segundo paisaje se obtiene del primero por la transformación
$$
 \mathcal L_b(x,s;y,t)=
 \mathcal L_a(x+d+es,s;y+d+et,t)+2e(y-x)+e^2(t-s).
 \tag{Cizalla}
$$
En efecto $\rho_b-\rho_a=\tau_a e/(B v''(\rho_a))+o(B^{-1})$ y los cocientes de unidades tienden a uno. Las puntas en el marco $a$ tienen las coordenadas trasladadas indicadas, hasta errores uniformes nulos en compactos. El término de cambio de centrado es
$$
         \frac{(\rho_b-\rho_a)(j-i)-T(t-s)(v_b-v_a)}{\sigma_b B}
                       =2e(y-x)+e^2(t-s)+o(1)
$$
por desarrollo cuadrático uniforme y $\tau_a^2=2\sigma_a v''(\rho_a)$. Los redondeos se absorben en el módulo de los campos. Por (Lejos) también queda fijado el acoplamiento de sus familias estacionarias, recuperando cada una en su propio paisaje. En una lista general se extraen separaciones convergentes o divergentes por pares. Las de separación acotada dan clases por la desigualdad triangular y las cotas de las unidades. Se aplica (Separacion) a los representantes y (Cizalla) dentro de cada clase.


En particular con separaciones finitas
$$
 V^b_\xi(y,t)=V^a_{\xi-e}(y+d+et,t)-V^a_{\xi-e}(d,0)+2ey+e^2t .
$$
Para cada $\xi$ fijo se sustituyen los núcleos de (Cizalla) en (Lejos). El origen en el primer marco es $(d+(\xi-e)s,-s)$ a antigüedad $s$, cubierto por (LejosExacto) para las dos puntas. La identidad se extiende por continuidad por derecha en el índice desde un denso numerable. En la convergencia conjunta no se exige una única reparametrización en $J_1$ para varios marcos, aun cuando sus índices de salto puedan corresponderse en el límite.

<a id="capitulo-49"></a>

## 49 · Récords en el semieje de un equilibrio con deriva

[Nota original](records.md) · [Índice](#índice-de-la-demostración)

Bajo (CU), consideramos una pendiente $\rho=-\delta<0$ en $K\Subset I$ y el equilibrio ordinario. No exigimos $0\in I$ salvo para estudiar $\delta\downarrow0$ dentro de un compacto. En la coordenada reflejada $i$ escribimos $a_i(t)=h_{-i}^\rho(t)$, de modo que el movimiento de un camino físico en esta coordenada es hacia la izquierda. Una traslación espacial fija del origen de filas es libre. El incremento medio por fila de $a$ es $-\delta$. A un mismo tiempo, que omitimos, pongamos
$$
   M_j=\sup_{i\ge j}a_i,\qquad b_i=\max(a_i,a_{i+1}),\qquad
   Z=M_0-b_0,\qquad Z'=M_0-a_0.
$$
Estos máximos se alcanzan casi seguramente por la ley de grandes números, y $M_j-a_j$ tiene todos los momentos para $\delta>0$ por (EspP) y suma diádica con la deriva. En efecto en $[2^l,2^{l+1}]$ la oscilación centrada desde cero tiene norma de orden $p>2$ a lo sumo $C_p 2^{l/2}$ por la desigualdad de máximo de [celdas §1](manuscrito_equilibrio.md#capitulo-7), mientras que la deriva resta al menos $\delta 2^l$. Por estacionariedad de incrementos,
$$
                    \mathbb E(M_0-M_n)=\delta n .
 \tag{Caida}
$$

### 1. Resultado y reducción

Localmente uniformes en la pendiente, para todo $h\ge0$,
$$
  \boxed{\quad
    \mathbb P(Z\le h)\ \asymp_K\ \mathbb P(Z'\le h)
                         \ \asymp_K\ \min(1,\delta(1+h)).
  \quad}
 \tag{Record}
$$
En particular se incluye la masa en cero. Se probará además, para cada $p>0$ y $n\ge1$,
$$
        \mathbb E\left[\left(\frac{M_0-M_n}{\sqrt n}\right)^p\right]
             \asymp_{K,p} z(1+z)^{p-1},\qquad z=\delta\sqrt n .
 \tag{MomentosRecord}
$$
La comparación para la masa en cero también se relaciona con (PremioPonderado) de [coincidencia espacial](../coincidencia_espacial.md). Aquí se trabaja directamente en el ancho $(1+h)^2$ para aprovechar la escala completa de la deriva.

Sea $P_n$ el suceso
$$
             \max_{0\le i<n}a_i\ge M_n-\sqrt n,\qquad p_n=\mathbb P(P_n).
$$
Aumentar $n$ preserva el suceso. Para un umbral entero $n_0$ grande a fijar escribimos, para esta pendiente,
$$
                   A=\max\left(1,\sup_{n\ge n_0}
                                      \frac{p_n}{\delta\sqrt n}\right).
$$
Es finito por $\delta>0$. El paso central será acotar $A$ uniformemente en el compacto. Para ello usamos dos realizaciones de la dinámica compartiendo todos los relojes salvo en un tubo a modificar. A diferencia de [bloque](#capitulo-35), no hay una segunda pendiente que suministre directamente un suceso necesario en todo corte del pasado. El sustituto es un competidor desde el mejor sitio de una cola anterior.

### 2. Pasar una casi victoria al pasado

Para $n\ge n_0$ ponemos $T=n^{3/2}$. Sea $D$ grande con $D/\sqrt n$ suficientemente pequeño según $K$. Consideremos los tiempos y radios
$$
 t_l=2^l T,\quad R_l=t_l^{2/3},\quad B_l=t_l^{1/3},\quad
 D_l=D\,2^{l/12},\quad r_l=D_l R_l= Dn\,2^{3l/4}.
$$
Se permite agregar un número acotado de consultas de localización de óptimos a otros destinos fijos, incluso en una segunda realización obtenida cambiando una región determinista en $[-T,0]$ por Poisson independiente. Las dos realizaciones se prolongan con los mismos relojes hacia el pasado anterior a $-T$, con idéntica entrada allí. Se usan los dos ambientes **sin condicionar**. Escribimos $\mathcal F_{-t_l}$ para el pasado común hasta $-t_l$.

Un índice bueno $l$ satisface tres requisitos.

* En $-t_l$ todos los orígenes de los óptimos hacia los destinos $0,n$ a tiempo cero y los adicionales indicados están a distancia $\le r_l$ de sus centros $i+c t_l$ en la coordenada reflejada. Por orden en los destinos intermedios originales todos los orígenes están en $[ct_l-r_l,ct_l+n+r_l]$.
* Los premios de puente a cualquiera de las filas $0,\ldots,n$ desde orígenes a distancia $\le 2r_l$ de $c t_l$, con centrado $\rho(j-i)-t_l v$ para origen $j$ y destino $i$, son $\le D_l^2 B_l$ en la primera realización.
* Ponemos $k_l=\lfloor ct_l\rfloor$ y tomamos una fila $j_l$ de máximo del perfil de la primera realización en el corte de antigüedad $t_l$ sobre $j\ge k_l+\lceil 3r_l\rceil$. Elegimos la menor en empate. Hay acceso desde ella a la fila $j_l-k_l$ en tiempo cero y su premio centrado es $\ge-D_l^2 B_l$.

Los fallos de los dos últimos puntos tienen probabilidad condicional en $\mathcal F_{-t_l}$ de orden $O_q(D_l^{-q})$ para todo $q$. Para la cota superior se usan $O(D_l)$ parejas de celdas en (CeldaUna) de [anticoncentración](manuscrito_equilibrio.md#capitulo-6). La inferior usa (Pu) con dirección característica redondeada y el cono de Poisson, pues el origen está fijado por los datos del pasado. La primera exigencia tiene el mismo control incondicional por (OriM). Hay un primer índice bueno casi seguramente.


Si ocurre $P_n$ y $l$ es bueno, elegimos un destino $i$ ganador en $[0,n)$ y un origen $j$ de su óptimo. Por comparación con el competidor anterior, pues $j_l-k_l\ge n$,
$$
 a_j(-t_l)\ge a_{j_l}(-t_l)
               -\sqrt n-2D_l^2 B_l - C\delta r_l .
$$
Se usó $|j-i-k_l|\le r_l+n+1\le2r_l+1$. Tomamos un bloque de longitud $m_l=\lceil C_0 D_l^6 R_l\rceil$ que empieza en $k_l-\lceil 3 r_l\rceil$, con $C_0$ suficientemente grande. Contiene a $j$ y su cola empieza a la derecha del umbral usado para $j_l$. Si $\delta\sqrt{m_l}\le1$, el costo de altura de la desigualdad es $\le\sqrt{m_l}$ por la elección de $C_0$. En consecuencia se necesita $P_{m_l}$ trasladado en ese corte. Si $\delta\sqrt{m_l}>1$ usamos el espacio completo. En ambos casos queda un suceso del pasado de probabilidad
$$
                   \le A\delta\sqrt{m_l}\le C A\delta D_l^3 B_l .
 \tag{TestRecord}
$$
La última expresión puede ser mayor que uno.

Si el primer índice bueno es $l\ge1$, el fallo a $l-1$ cuesta $C_q D_{l-1}^{-q}$ condicionalmente en $\mathcal F_{-t_l}$, en el sentido de que el suceso de transición está contenido en uno de ese costo. Para las pruebas de premios se usa la torre. Para un fallo de localización se aplica el paso de (HaciaAtras) de [celdas §3](manuscrito_equilibrio.md#capitulo-7). El óptimo infractor se prolonga hasta $-t_l$ y su posición en ese corte está dentro del radio bueno. Se controlan los puentes desde los dos extremos de ese radio al destino. A mitad de tiempo la recta tiene desviación $\le 2^{-1/4}r_{l-1}+1$ y (Tubo) a direcciones corregidas deja el margen requerido en todos los óptimos. Es un test de la losa fresca, en cualquiera de las dos realizaciones, y $r_l/t_l$ decrece. Se suma sobre la lista fija de destinos sin dependencia en su ubicación.


Sumando (TestRecord) por los costos anteriores, con $q$ suficientemente grande, resulta para cualquier $p$ que
$$
   \mathbb P(P_n,\ 0\text{ no es bueno})\le C_p D^{-p} A\delta\sqrt n.
 \tag{FueraRecord}
$$
Si $E$ tiene probabilidad condicional $\le b$ dada $\mathcal F_{-T}$, entonces
$$
                    \mathbb P(P_n,E)\le C\sqrt b\, A\delta\sqrt n .
 \tag{RaroRecord}
$$
Se usa un $D$ grande **fijo** para (RaroRecord), se toma el término $l=0$ con factor $b$ y en las transiciones el mínimo entre $b$ y $C_q D_{l-1}^{-q}$, mayorándolo por su media geométrica. No se condiciona en el índice elegido. En (FueraRecord) se permite el $D$ variable en el rango indicado. En estas dos estimaciones $n_0$ debe ser suficientemente grande según los radios fijos que se elijan, pero las constantes del lado derecho no dependen de $n_0$.

### 3. Aumentar el premio de un bloque sin cambiar la cola lejana

Suponemos $n\ge n_0$ y $\delta\sqrt n\le1$. Primero fijamos $D$ grande de modo que el costo en (FueraRecord) sea $\le A\delta\sqrt n/8$ en la primera realización. Conservamos $P_n$ con el índice cero bueno. Para la fila $i$ ganadora en $[0,n)$ y el origen $j$ del §2 el premio centrado del puente de $j$ a $i$ es $\le D^2\sqrt n$ y $|j-cT|\le 2 D n$.

Remuestreamos independientemente los relojes en el tubo $|j-cu|\le H n$ a antigüedad $0\le u\le T$, con $H$ fijo grande según $D$, y sin alterar los otros. Con probabilidad $\ge p_*>0$ independiente del ambiente antiguo las nuevas marcas en ese tubo permiten **todos** los puentes entre las dos ventanas anteriores con premio centrado $\ge(D^2+3)\sqrt n$. En efecto usamos el primer punto de [coalescencia §5](manuscrito_equilibrio.md#capitulo-8) con las ventanas y la altura indicadas. Por (Tubo) en los dos pares extremos y el encaje de los demás, eligiendo $H$ grande se conserva al menos la mitad de la probabilidad positiva, uniforme para $n$ grande según las constantes. La exigencia de puentes confinados se lee en el tubo. Al reanclar ambas realizaciones en el corte $-T$, se ha ganado entonces en el máximo del bloque al menos $3\sqrt n$ sobre su valor original.

Tomamos un entero $L>8H$ grande según $p_*$ y las demás constantes. En la nueva realización pedimos que un óptimo elegido hacia $Ln$ esté todo el tiempo en
$$
                       |j-Ln-cu|\le Ln/2,\qquad 0\le u\le T .
$$
La probabilidad de fallo junto a $P_n$ de la primera realización es $\le C_q L^{-q} A\delta\sqrt n$ para cada $q$. En efecto la localización del origen se pide a radio $Ln/8$ por (FueraRecord) con la consulta adicional en la segunda realización, ahora con parámetro $L/8$. Para el resto exigimos los puentes desde los extremos de ese radio en la segunda realización a $Ln$, que por (Tubo) a sus propias direcciones admiten ese margen excepto con probabilidad $\le C_q L^{-2q}$. Esta última prueba usa sólo la losa reciente en el ambiente nuevo y se aplica (RaroRecord) antes de condicionar en ningún éxito. Aumentamos $L$ para pagar a lo sumo $p_* A\delta\sqrt n/8$ y después $n_0$ para todos los usos anteriores.

En el éxito, por orden al desempatar consistentemente, para cada destino a la derecha de $Ln$ en la coordenada reflejada hay un óptimo de la nueva realización que evita también el tubo. Por lo tanto $M_{Ln}^{\rm nuevo}\le M_{Ln}^{\rm viejo}$ con ancla común en $-T$. Así sobre los éxitos de la modificación y del confinamiento partiendo del evento conservado se tiene
$$
                     M_0^{\rm nuevo}\ge M_{Ln}^{\rm nuevo}+2\sqrt n .
$$
El ambiente nuevo tiene marginal ordinaria. Usando (Caida) para él y la independencia del ensayo confinado respecto del ambiente original obtenemos
$$
                   p_* (p_n-A\delta\sqrt n/8)
                        -p_* A\delta\sqrt n/8
                          \le L\delta\sqrt n/2 .
$$
Al dividir y tomar supremo se concluye $A\le C_K$, pues para $\delta\sqrt n>1$ basta uno. Para $n<n_0$ se usa $p_n\le p_{n_0}$ aumentando la constante por $\sqrt{n_0}$. Queda
$$
                         p_n\le C_K\min(1,\delta\sqrt n).
 \tag{BloqueRecord}
$$
El orden de elección de los radios evita comparar el costo del fallo a radio $D$ con una probabilidad de inserción que depende de ese mismo radio.


### 4. El tamaño del descenso y la distancia al máximo

Para $n\ge n_0$ sea $W_n$ la oscilación de $a_i+\delta i$ en $[0,n]$, dividida por $\sqrt n$. Para $u$ grande,
$$
                 \mathbb P(P_n,\ W_n>u)
                             \le C_{K,p}u^{-p}\delta\sqrt n
                                      \qquad(p>0).
 \tag{OscRecord}
$$
Usamos [celdas §3, Oscilación](manuscrito_equilibrio.md#capitulo-7), con la coordenada reflejada. El fallo se cubre por sucesos recientes de duración $t_l=2^{l+1}u n^{3/2}$ y costo $\le C_q(2^l u)^{-q}$. Por monotonía de $P_n$ podemos aplicar (RaroRecord) con $m_l=\lceil t_l^{2/3}\rceil$ en vez de $n$, pues $m_l^{3/2}\ge t_l$. La suma queda acotada por
$$
        C_q\delta\sqrt n\sum_{l\ge0}(2^l u)^{1/3-q/2}.
$$
Se elige $q$ según $p$. Para $1\le n<n_0$, usamos $P_{n_0}$ y $W_n\le\sqrt{n_0} W_{n_0}$, ampliando constantes fijas.

En $z=\delta\sqrt n\le1$, la variable $U_n=(M_0-M_n)/\sqrt n$ se anula fuera de $P_n$, y en ese suceso $0\le U_n\le W_n+1$ por el candidato $a_n$. Así todos sus momentos positivos cuestan $\le C_{K,p} z$. Como $\mathbb E U_n=z$, por (BloqueRecord) podemos descartar $U_n\le\varepsilon$ perdiendo a lo sumo $z/4$ de la primera media con $\varepsilon$ fija chica. Por (OscRecord) se descarta también $W_n\ge C_*$ con pérdida $\le z/4$ eligiendo $C_*$ grande fijo. En el resto $U_n\le1+C_*$, de modo que
$$
               \mathbb P(U_n>\varepsilon,\ W_n<C_*)\ge c_K z .
 \tag{CaidaVisible}
$$
Esto da el minorante de cada momento. Para $z\ge1$ basta $U_n\le W_n+z$ y los momentos ordinarios de $W_n$ por (EspP). La primera media $z$ y la segunda de orden a lo sumo $z^2$ dan probabilidad uniformemente positiva de $U_n\ge z/2$. Se ha probado (MomentosRecord).

En (Record), para la cota superior $Z\le h$ implica $P_n$ con $n=\max(2,\lceil h^2\rceil)$. Para el minorante notamos primero
$$
                       \mathbb P(Z'=0)\ge c_K\min(1,\delta)
$$
por las estimaciones anteriores para $n=1$, pues $M_0>M_1$ implica $Z'=0$. En el suceso de (CaidaVisible), como el máximo se realiza antes de $n$, se tiene $Z'\le (1+C_*)\sqrt n$. Para $h\ge 2(1+C_*)$ y $\delta\le 1/2$ elegimos $n$ como la parte entera de $\min((h/(1+C_*))^2,\delta^{-2})$. Entonces $\delta\sqrt n$ es comparable a $\min(1,\delta h)$. Los demás rangos se cubren con la masa en cero y se usa $Z\le Z'$. Esto completa (Record).

En particular, si $J$ es la última posición donde se alcanza $M_0$, entonces $\{J<n\}=\{M_0>M_n\}$. Su probabilidad es comparable a $\min(1,\delta\sqrt n)$, incluida la escala microscópica. Las constantes se refieren al equilibrio ordinario en la recta, con un origen fijo.

<a id="capitulo-50"></a>

## 50 · Cuenta espacial de los bloques próximos a un récord

[Nota original](cobertura_records.md) · [Índice](#índice-de-la-demostración)

Se suponen las hipótesis de [récords](#capitulo-49), en particular (CU) y $\rho=-\delta<0$ en un compacto interior $K$. Conservamos $a_i=h^\rho_{-i}$ y $M_i=\max_{j\ge i}a_j$. Denotamos por $P_n(x)$ el suceso $P_n$ de esa nota trasladado a $x$, a saber
$$
                   \max_{x\le i<x+n}a_i\ge M_{x+n}-\sqrt n .
$$
Son observaciones a tiempo cero en la ley ordinaria. Para $m=Jn$, $J,n$ enteros positivos, ponemos
$$
        Q=\sum_{i=0}^{J-1}\mathbf1_{P_n(in)},\qquad
        F_p(z)=z^{1/p}(1+z)^{1-1/p},\qquad
        D_p(m,n)=\sqrt{m/n}\,F_p(\delta\sqrt m).
$$
Probaremos para todo $1\le p<\infty$,
$$
                       \|Q\|_p\le C_{K,p} D_p(m,n) .
 \tag{CubrirRecord}
$$
La prueba guarda la orientación del semieje al cambiar una parte de los relojes. Para un bloque dado, se vuelve a exigir el conteo en los bloques **posteriores** que quedan inalterados. La sola información del primer momento no daría la estimación.

### 1. Cobrar localizaciones fallidas en norma de momento

El caso $p=1$ es (BloqueRecord). Fijamos $p>1$ y un umbral $n_0$ grande a elegir. Para esta pendiente sea $A_p\ge1$ el supremo, ampliado a uno si hace falta, del cociente $\|Q\|_p/D_p(m,n)$ para $n\ge n_0$, $J\ge1$. Es finito por $Q\le J$ y $F_p(z)\ge z$. Si $\delta\sqrt n>1$, la cota trivial ya sirve con constante uno. Consideramos entonces $\delta\sqrt n\le1$ y $n\ge n_0$.

En cada posición $in$ se emplearán los ensayos de [récords §§2–3](#capitulo-49) trasladados. Se permiten copias de relojes independientes para las modificaciones en los distintos ensayos y todas usan el mismo ambiente original. Los tubos de modificación están sólo en los últimos $T=n^{3/2}$ tiempos. Vamos a precisar cómo se controlan juntas las excepciones. Escribimos $D_p=D_p(m,n)$ en la prueba. Para los tres requisitos de índice bueno allí y parámetro $D$ del radio, sea $B_i$ el fallo en el índice cero. Entonces para todo $q$,
$$
               \left\|\sum_{i<J}\mathbf1_{P_n(in)}\mathbf1_{B_i}\right\|_p
                  \le C_{K,p,q} D^{-q} A_p D_p .
 \tag{FueraVarios}
$$
Se entiende $i\ge0$ en las sumas. Como allí se admiten exigencias de localización adicionales en la nueva realización. Las filas consultadas para el índice $i$ son traslaciones de las consultadas para el índice cero.


En efecto a escala $l$ en la prueba de (TestRecord) se redondea $m_l$ por exceso al múltiplo de $n$ siguiente, sin mover el comienzo. El suceso necesario se conserva por monotonía. Escribimos $m_l=b_l n$ con $b_l\le C D^6 2^{2l}$. Para cada $i$ el indicio en el pasado es $P_{m_l}$ en el corte anterior con inicio trasladado por $in$, o el suceso total cuando $\delta\sqrt{m_l}>1$. El número de esos indicios tiene norma $p$ a lo sumo
$$
                            C b_l A_p D_p .
$$
En el primer caso agrupamos los $i$ por residuos módulo $b_l$. Cada grupo tiene paso $m_l$ y está cubierto por una cuenta de longitud total $\le m+m_l$. Por $F_p(Cz)\le C F_p(z)$ para $C\ge1$, se tiene $D_p(m+m_l,m_l)\le 2D_p(m,n)$ si $m_l\le m$. Si $m_l>m$ hay sólo $J$ grupos de un elemento y $J D_p(m_l,m_l)\le b_l D_p(m,n)$ por la misma desigualdad. En el caso del suceso total se usa $D_p\ge J\delta\sqrt n>J/\sqrt{b_l}$.

En el índice $l\ge1$ la transición del fallo al primer éxito exige, además del indicio, una prueba de probabilidad condicional $\le C_{q'} D_{l-1}^{-q'}$ dado el pasado común hasta $-t_l$. Las pruebas pueden ser distintas según la posición. Por la desigualdad triangular en norma condicional $p$, la norma de la suma de los productos es a lo sumo la norma del número de indicios multiplicada por $(C_{q'} D_{l-1}^{-q'})^{1/p}$. Sumando con $q'$ suficientemente grande obtenemos (FueraVarios). También, para sucesos $E_i$ de probabilidad condicional $\le b$ dado el pasado hasta $-T$, vale
$$
            \left\|\sum_{i<J}\mathbf1_{P_n(in)}\mathbf1_{E_i}\right\|_p
                  \le C_{K,p} b^{1/(2p)} A_p D_p .
 \tag{RaroVarios}
$$
Se toma $D$ fijo, el término $l=0$ con factor $b^{1/p}$ y en las transiciones la media geométrica de los costos antes de extraer la raíz. No hace falta independencia de las excepciones en una misma escala.


### 2. Modificación en un sitio de la lista

Escribimos $q_i=\mathbf1_{P_n(in)}$ y $Q_i=\sum_{i+L\le j<J} q_j$, para $L$ entero a elegir. Con las constantes de [récords §3](#capitulo-49), el ensayo en $i$ usa el reemplazo del tubo de radio $Hn$ en torno a su característica. Para cada ensayo denotamos por un acento los datos de la realización modificada en ese ensayo únicamente. Las distintas copias no se combinan en un ambiente común. A un suceso $O_i$ del original y un éxito $E_i^*$ de probabilidad $\ge p_*$ sólo de las marcas de reemplazo les pedimos esas mismas condiciones de índice cero bueno a radio $D$ y de puentes altos, respectivamente. Se usa $L>8H$ y $n_0$ suficientemente grande al final. Llamamos $F_i$ al fallo de que tanto la trayectoria elegida hacia $(i+L)n$ en el original como la elegida en el modificado estén en sus tubos de radio $Ln/2$.

Para cualquier $\varepsilon>0$ se puede fijar $D$ primero, luego $H,p_*$ y por último $L,n_0$ para que
$$
 \left\|\sum_{i<J} q_i\mathbf1_{O_i^c}\right\|_p
                    \le\varepsilon A_p D_p,\qquad
 \left\|\sum_{i<J} q_i\mathbf1_{F_i}\right\|_p
                    \le\varepsilon p_* A_p D_p .
 \tag{CostosRecord}
$$
Para el primer costo basta (FueraVarios). Para el segundo, como en el §3 de esa nota, usamos la localización hacia $(i+L)n$ en los dos ambientes como consultas adicionales, ahora a radio $Ln/8$ en (FueraVarios). Para las desviaciones en los puentes desde los extremos de esos radios se usa (RaroVarios) con el costo de (Tubo) menor que cualquier potencia inversa de $L$. Estas pruebas se aplican antes de pedir $E_i^*$.

Si ocurre $q_i=1$, en $O_i\cap E_i^*\cap F_i^c$ se tiene
$$
       M'_{in}-M'_{(i+L)n}\ge2\sqrt n,\qquad Q'_i=Q_i .
$$
En efecto por orden todos los destinos desde $(i+L)n$ hacia la derecha de la coordenada reflejada mantienen su valor por comparación en los dos sentidos, con ancla común anterior. La ganancia de la primera parte es la del ensayo del bloque. Esta vez necesitamos la coincidencia en toda la cola, por lo que se han usado las dos trayectorias de control.

### 3. Absorción y cuenta deslizante

Hay una constante $C_p$ **independiente de $L$** tal que
$$
               Q^p\le (4L)^{p-1}Q+C_p\sum_{i<J}q_i Q_i^{p-1}.
$$
Para $Q\ge4L$ basta considerar los primeros $\lfloor Q/2\rfloor$ índices ocupados, para los que $Q_i\ge Q/4$. El primer sumando tiene esperanza $\le C_{K,p,L}D_p^p$ por (BloqueRecord), pues $\mathbb E Q\le C_K J\delta\sqrt n$ y $D_p^p\ge J^{p/2}\delta\sqrt m\ge J\delta\sqrt n$.

Por independencia del éxito confinado, (CostosRecord), Hölder y la identidad de leyes marginales para cada modificación,
$$
 \begin{aligned}
      p_*\,\mathbb E \sum_{i<J} q_i Q_i^{p-1}
       &\le 2\varepsilon p_* (A_p D_p)^p
          +\frac1{2\sqrt n}
             \mathbb E\sum_{i<J}(M_{in}-M_{(i+L)n})Q_i^{p-1} .
 \end{aligned}
$$
El primer error conserva la probabilidad de éxito. Si el éxito tiene media mayor que $p_*$ se retiene con moneda auxiliar independiente con probabilidad que iguala su media a $p_*$. La suma con fallo de $O_i$ se multiplica por $p_*$ al promediar la copia y la moneda antes de usar Hölder. Para los $F_i$ no se requiere esa independencia. En el último término se han quitado todas las condiciones después de usar las variables modificadas, antes de volver a la ley original.

La suma de descensos sin los factores de las cuentas se acota por $L(M_0-M_{(J+L)n})$, por monotonía y el solapamiento de los intervalos. Por (MomentosRecord) su norma $p$ dividida por $\sqrt n$ es $\le C_{K,p,L}D_p$, ya que $(J+L)n\le (1+L)m$. Usando $Q_i\le Q$ y Hölder, se sigue
$$
         A_p^p\le 1+C_{K,p,L}+2C_p\varepsilon A_p^p
                        + C_{K,p,L,p_*} A_p^{p-1}.
$$
Elegimos $\varepsilon<1/(4C_p)$ antes de los radios. La desigualdad acota $A_p$ uniformemente. Para $n<n_0$ redondeamos la longitud del bloque hacia arriba a $n_0$ sin cambiar el inicio, y agrupamos en residuos de período $n_0$ en los índices $i$. Se puede cubrir cada grupo por la lista de paso $n_0$ de longitud total $\le m+n_0$, pues los desplazamientos son múltiplos de $n_0$. Las constantes fijas se absorben. Esto prueba (CubrirRecord).

Para $1\le n\le m$ enteros cualesquiera, agrupando en residuos módulo $n$, con traslación arbitraria del origen, se deduce
$$
   \left\|\frac1m\sum_{x=0}^{m-1}\mathbf1_{P_n(x)}\right\|_p
             \le C_{K,p}\sqrt{n/m}\,F_p(\delta\sqrt m).
 \tag{DeslizarRecord}
$$
Se amplía la longitud total a lo sumo a $2m$. En particular para $\delta\sqrt m\ge1$ el lado derecho es de orden $\delta\sqrt n$.

<a id="capitulo-51"></a>

## 51 · Del plano a la semilla en la semirrecta

[Nota original](semirrecta.md) · [Índice](#índice-de-la-demostración)

Se supone (CU) en $I$, con $\rho$ en un compacto interior $K$. Usamos $c=v'(\rho)$, $B=T^{1/3}$, $R=T^{2/3}$ y los mismos relojes ordinarios para todos los datos iniciales. La semilla comienza con altura cero en la primera fila $x$ y las demás alturas en $-\infty$. El plano tiene todas las alturas cero a partir de esa primera fila. En la fila $j\ge x$ al tiempo $T$ son, respectivamente,
$$
        H(x,j),\qquad K_x(j)=\max_{x\le i\le j}H(i,j).
$$
La letra $K$ sin índice sigue designando el compacto. Usamos $-\infty$ sin acceso de la semilla y
$$
             G(x,j)=K_x(j)-H(x,j)\qquad(+\infty\text{ sin acceso}).
$$
Las afirmaciones de momento usarán explícitamente el piso de la semilla en cero en esa excepción.

El contraste es con el [manuscrito de la línea del eje, teoremas A y B](../../eje/avances/manuscrito_eje.md) y [eje, 61](../../eje/avances/61_bordes_logaritmicos.md), consultados el 13 de diciembre de 2026. Allí se acotan las filas omitidas y el costo de recuperarlas en cajas con razón temporal $\ell$ divergente. El argumento usa esa divergencia y horizontes hasta potencias fijas de $\ell$. Para $j-x\sim cT$ la razón queda acotada. Usamos en cambio la inversión **exacta** de la lista en la última marca y el equilibrio reflejado, con una distinción de fases según el signo y tamaño de la pendiente. Los nombres de las dos formas en [A, §2](../../notas/A/OSBD_integrabilidad_bulk.md) se conservan. Aquí $g$ se expresa por unidad de tiempo y $k-1$ cuenta los avances desde cero.

### 1. Probabilidad de una ganancia pequeña

Para $A\ge1$ fijo, $T$ suficientemente grande según $A,K$, suponemos
$$
                  |j-cT|\le AR,\qquad \rho B\le A,\qquad
                  d=|\rho|+B^{-1}.
$$
Se tiene para todo $h\ge0$,
$$
  \boxed{\qquad
       \mathbb P\{G(0,j)\le h\}
                \asymp_{K,A}\min\{1,d(1+h)\}.
       \qquad}
 \tag{PlanoCerca}
$$
Se incluyen la ventana crítica cuando $0\in I$, las pendientes negativas fijas y las pendientes negativas que tienden a cero. En particular, en la característica de pendiente cero, la probabilidad **exacta** de empate entre plano y semilla en los mismos relojes es de orden $T^{-1/3}$. En cada pendiente fija negativa es de orden uno. Más adelante daremos la ley límite para estas últimas pendientes.

### 2. Invertir desde la última marca y encerrar incrementos

Si hay una marca de $j$ en $(0,T]$, sea $s_*$ la última. Invertimos las dos coordenadas de los relojes y denotamos sus premios por $\widehat H$. Para $p=(-j,-s_*)$, usando en la cronología invertida el punto **después** de la marca en $p$, escribamos
$$
            f(i)=\widehat H(p;-i,0),\qquad b^p_i=\max(f(i),f(i+1)).
$$
Se tiene simultáneamente para todo $i\le j$,
$$
                            H(i,j)=1+b^p_i .
 \tag{UltimaMarca}
$$
En efecto un óptimo con acceso cobra esa última marca, verticalmente o al entrar en $j$. Las listas de cobros anteriores tienen índices no decrecientes a pasos de cero o uno con primer índice en $\{i,i+1\}$, añadiendo la marca de $j$ para incluir el caso vacío. Al invertir y negar las filas se comienza en $-j$ con esa marca ya cobrada y se termina en $-i$ o $-i-1$. El recorrido vacío se permite si coincide la fila inicial con una final. La inversión recíproca preserva la lista, admitiendo omitir marcas verticales, lo que no afecta el máximo. Así se incluyen el no acceso y $i=j$. Es una versión con la última marca fijada de (Reflejar) de [presión §1](manuscrito_equilibrio.md#capitulo-5).

En estos mismos relojes invertidos tomamos los perfiles de equilibrio ordinarios $a_i^\lambda=\widehat h_{-i}^\lambda(0)$, $b_i^\lambda=\max(a_i^\lambda,a_{i+1}^\lambda)$. Para $u_0\le u\le u_* B$, con $u_0$ grande según $K,A$ y $u_*$ fijo pequeño según $K$, usamos
$$
           \rho_-=\rho-u/B,\qquad \rho_+=\rho+u/B .
$$
Todas las pendientes se mantienen en una ampliación compacta interior. La primera es negativa y $\delta_u=-\rho_-\asymp_{K,A}|\rho|+u/B$ si $u_0>2A+2$. Se omite $j$ en $K_x(j)$ y en algunos premios a destino común.

Con fallo $\le C_{K,A,q} u^{-q}$ para cada $q$ ocurre simultáneamente lo siguiente, admitiendo cualquier $j$ en el rango indicado.

* Hay última marca con $T-B\le s_*\le T$ y acceso desde todos los inicios en $[-5R,5R]$. Para $-4R\le x\le y\le4R$ se tiene
$$
 b_y^{\rho_-}-b_x^{\rho_-}
       \ \le\ H(y,j)-H(x,j)\
       \le\ b_y^{\rho_+}-b_x^{\rho_+}.
 \tag{Mascara}
$$
  La cota superior vale también hasta $y=j$ si $|x|\le 4R$.
* Para cada $x\in[-2R,2R]$ la cola desde $x$ del perfil $b^{\rho_-}$ alcanza su máximo en $[x,4R]$.

Para el primer punto la ausencia de marca en la última duración $B$ cuesta un polinomio en $T$ por $e^{-B}$. Los óptimos de comparación hacia las filas extremas de $[-5R-2,5R+2]$ en el tiempo cero invertido, en duración $T$, a antigüedades $s\in[T-B,T]$ están a ambos lados de **todas** las filas $-j$, los de $\rho_+$ a la izquierda y los de $\rho_-$ a la derecha, por (TubM) y la separación $\ge\kappa_K u R$ de centros respecto del original en duración $T$, absorbiendo el error $O(B)$ del tiempo. Los márgenes pueden tomarse de más de dos filas aun a ambos lados de una marca. Aplicando el cruce de [equilibrio local §3](#capitulo-39) en las filas físicas invertidas, se obtienen acceso y (Mascara) primero con $f$ y $a$ en lugar de las máscaras. Para la cota superior hacia un sitio arbitrariamente a la izquierda de la referencia en esa recta, basta el comparador de $\rho_+$ hacia la referencia y el cruce con cualquier ganador hacia el sitio de prueba. Si no hay conexión para ese sitio de prueba, la cota superior es automática. Para pasar a las máscaras, para $y\ge x+1$ se usan todas las parejas $i\in\{x,x+1\},l\in\{y,y+1\}$, pues $l\ge i$. Si $f(l)-f(i)\le a_l-a_i$ para todas, entonces $b_y^p-b_x^p\le b_y-b_x$, aplicando la desigualdad al máximo en $l$ y usando el $i$ que maximiza $a_i$. El otro sentido se obtiene invirtiendo los papeles.

Para el segundo punto basta que $a_i^{\rho_-}<a_{\lceil2R\rceil}^{\rho_-}$ para todo $i>\lfloor4R\rfloor$. La cota para la excepción es $C_q(\delta_u\sqrt R)^{-q}$ por la estimación diádica del máximo de los incrementos centrados, como en [récords](#capitulo-49). Denotamos por $E_u$ el suceso conjunto. No se ha condicionado en una última marca aleatoria para afirmar la independencia del pasado de un equilibrio.


### 3. Mayorante de (PlanoCerca)

Ponemos $m=\lfloor R\rfloor$, $n=\max(2,\lceil h^2\rceil)$. Si $n>m$ o $d(1+h)\ge1$ basta aumentar la constante. Por traslación promediamos sobre $x=0,\ldots,m-1$ la prueba de $G(x,j+x)\le h$. Usamos los sucesos $E_u$ del §2 aumentando $A$ en dos. En el éxito la prueba implica
$$
                     M_x^{\rho_-}-b_x^{\rho_-}\le h
                   \quad\Longrightarrow\quad P_n^{\rho_-}(x),
$$
con la notación de [récords](#capitulo-49). El máximo $M_x^{\rho_-}$ es también el del perfil $a^{\rho_-}$ desde $x$. Para el primer paso usamos la cota inferior de (Mascara) y el segundo requisito de $E_u$.

Se toma el primer éxito entre $u_0,2u_0,4u_0,\ldots\le u_* B$. La probabilidad de no tener ninguno es $\le C_q B^{-q}$ por el último ensayo. El promedio de las indicadoras de $P_n^{\rho_-}(x)$ tiene segunda norma $\le C_K\delta_u\sqrt n$ por (DeslizarRecord) de [cobertura de récords](#capitulo-50), pues $\delta_u\sqrt m\ge1$ tomando $u_0$ grande. En el primer ensayo se usa esa cota directamente, y en cada posterior se multiplica por la raíz del costo del fallo anterior por Cauchy–Schwarz. La suma es $\le C_{K,A}d(1+h)$ al tomar $q>2$. La estimación promedia con las mismas alturas de equilibrio para todas las traslaciones, sin pedir independencia de éstas respecto de $E_u$.

### 4. Un descenso del máximo sobre los inicios permitidos

Para el minorante necesitamos constantes $k,p>0$ según $K,A$ tales que
$$
        \mathbb P\{K_{-\lfloor3m/4\rfloor}-K_{-\lfloor m/2\rfloor}
                                          \ge k d R\}\ge p .
 \tag{Descenso}
$$
En el desarrollo siguiente escribimos
$$
              U(i,j)=H(i,j)+\rho(j-i)-Tv(\rho),
$$
de manera que, hasta la constante común, el puntaje del inicio $i$ es $U(i,j)+\rho i$.

Si $-\rho B$ es grande, el candidato $i=-\lfloor3m/4\rfloor$ tiene premio centrado $\ge-C B$ con probabilidad $\ge 3/4$ por (Pu) a dirección corregida y acceso. Con probabilidad $\ge3/4$ todos los premios centrados al mismo destino son $\le C B$ por el máximo libre y (PresionFinal). En esta intersección la ventaja frente a todos los inicios $i\ge-\lfloor m/2\rfloor$ es de al menos $|\rho|(m/4-1)-2CB$. Fijando suficientemente grande el umbral de $-\rho B$ queda (Descenso).

En el resto del rango $|\rho| B$ está acotado. Para $T$ grande, si hay esas pendientes, $0\in I$ por compacidad y puede usarse la característica $c_0=v'(0)$. Se tiene $|j-c_0T|\le C R$. Trabajamos con premios centrados por la pendiente cero, sin término espacial en los precios de entrada. En el primer tramo de duración $\lambda T$, $0<\lambda<1/8$, aplicamos (Premios) de [premios locales](manuscrito_equilibrio.md#capitulo-15) con un centro en $-5/8$ en las coordenadas $(i-c_0 t)/R$, radio $r=1/32$, penalización uno y error $1/20$. Todo camino activo comienza estrictamente entre los dos umbrales de los inicios para $T$ grande.

En el tramo restante, con probabilidad $\ge1/2$ se imponen dos cotas simultáneas a los premios centrados en unidades de $B$. Desde una fila de coordenada transversal $y$ hasta $j$ el premio es $\le C-2|y|$ en toda la recta y es $\ge-C$ si $|y+5/8|\le r$, incluido el acceso. Se usan (Libre) de [consecuencias §2](#capitulo-32), con coeficiente ajustado a las unidades físicas, y [G, (Todos)](../../notas/G/OSBD_RepQ_mejora_polinomica.md) a duraciones comparables a $T$. La constante puede fijarse uniforme para $\lambda\le1/8$ antes de elegir $\lambda$.

Un primer tramo inactivo tiene premio $\le(1+|y|)^{1/20}/20$ usando su extremo final en (Inactivo). Por tanto el supremo total con ese tipo de tramo está acotado por una constante. Elegimos la altura pedida a (Premios) tan grande que un candidato activo seguido por la continuación al destino supere ese supremo en al menos uno. Se elige entonces $\lambda$ suficientemente chico y se utiliza la probabilidad positiva uniforme del ensayo con ambos controles locales y de fondo. Por independencia temporal queda, con probabilidad separada de cero, una ventaja $\ge B$. En este régimen $d R\le C' B$, lo que prueba (Descenso).


### 5. Transferir el descenso a un sitio fijo

Fijamos un solo $u$ suficientemente grande en el §2 para que el fallo de $E_u$ cueste $\le p/2$ con el $p$ de (Descenso). En particular $\delta_u\asymp_{K,A}d$, $|\rho_+|\le C_{K,A}d$. Para $1\le n\le m/4$ con $d\sqrt n\le C_0$ donde $C_0$ es cualquier constante prefijada, tomemos los $x$ enteros en
$$
                       -m\le x<-\lfloor m/2\rfloor .
$$
Escribimos $D_x=K_x-K_{x+n}$. En $E_u$ se tiene
$$
                 0\le D_x\le M_x^{\rho_-}-M_{x+n}^{\rho_-}.
 \tag{CaidaComparada}
$$
En efecto si $D_x>0$ un ganador $i$ de $K_x$ está en $[x,x+n)$. Tomamos $l$ en $[x+n,4R]$ que realiza el máximo de $b^{\rho_-}$ desde $x+n$, posible por $E_u$. Entonces $K_x-K_{x+n}\le H(i,j)-H(l,j)\le b_i^{\rho_-}-b_l^{\rho_-}$ por (Mascara), como se quería. En particular $D_x>0$ exige $P_n^{\rho_-}(x)$ en el éxito. Por (MomentosRecord),
$$
                  \mathbb E[\mathbf1_{E_u}D_x^2]
                             \le C n\, d\sqrt n .
$$
Las constantes en este paso pueden depender de $C_0$.

Por suma telescópica, usando $n\le m/4$ y el orden,
$$
      \sum_x D_x\ge n(K_{-\lfloor3m/4\rfloor}-K_{-\lfloor m/2\rfloor}).
$$
De (Descenso) y la elección de $u$ se deduce
$$
            \frac1m\sum_x\mathbb E[\mathbf1_{E_u}D_x]\ge c_1 n d.
 \tag{MediaCaida}
$$
En particular con $n=1$ podemos escoger $C_0\ge\sup_K|\rho|+1$ y por Cauchy–Schwarz en el espacio y en probabilidad obtenemos
$$
                  \frac1m\sum_x\mathbb P(E_u,D_x>0)\ge c_2 d .
$$
Para ese ancho, $D_x>0$ implica $G(x,j)=0$.

Para el ancho general definimos $W_x$ como la oscilación de $a_i^{\rho_+}-\rho_+ i$ en $[x,x+n]$ dividida por $\sqrt n$. Sobre $E_u$ con $D_x>0$, por la cota superior de (Mascara), se tiene
$$
               G(x,j)=H(i,j)-H(x,j)
                            \le (W_x+C_{K,A}C_0)\sqrt n .
$$
Además para todo $q$ y $L$ grande
$$
              \mathbb P(E_u,D_x>0,W_x>L)\le C_q L^{-q}d\sqrt n .
$$
En efecto se impone $P_n^{\rho_-}(x)$ y se repite (OscRecord) de [récords §4](#capitulo-49). La oscilación que se cubre con pruebas recientes por [celdas §3](manuscrito_equilibrio.md#capitulo-7) puede ser de otra pendiente de la ampliación interior. Las pruebas sólo usan los relojes recientes y (RaroRecord) se aplica con la pendiente $\rho_-$. Los anchos por debajo del umbral fijo se cubren ampliando la ventana como en esa prueba.

Por la segunda media anterior podemos elegir $L$ fijo para que la contribución a (MediaCaida) de $W_x>L$ sea a lo sumo $c_1 n d/2$. Cauchy–Schwarz sobre el resto implica para algún $C_2$ fijo
$$
                 \frac1m\sum_x \mathbb P\{G(x,j)\le C_2\sqrt n\}
                              \ge c_3 d\sqrt n .
$$

Por último la ley de $G(x,j)$ es la de $G(0,j-x)$, y $G(0,j')$ es no decreciente en $j'\ge0$ en un mismo ambiente. La primera afirmación es traslación. Para la segunda, si la semilla tiene acceso al destino más lejano lo tiene también al más cercano, por espera después de llegar. Las diferencias de premio de un inicio mayor frente a cero son no decrecientes en el destino por intercambio de trayectorias. Los nuevos inicios admitidos en el plano pueden sólo aumentar la diferencia. Se mantiene la monotonía con el valor $+\infty$ en ausencia de acceso. Como aquí $x\le0$, cada probabilidad promediada minora la de la misma prueba en $G(0,j)$. Esto da primero el piso $c_2 d$ en cero. Para $h$ grande y $d$ chico tomamos $n$ la parte entera de
$$
                  \min\{(h/C_2)^2,\ m/4,\ d^{-2}\}.
$$
Como $d\ge1/B$, $d\sqrt n$ es comparable a $\min(1,d(1+h))$ en ese rango. Para $h$ acotado o $d$ separado de cero se usa la masa en cero. Esto prueba (PlanoCerca).


### 6. Ley de toda la ganancia para pendiente negativa

Sea $\rho=-\delta<0$ con $w=\delta B\to\infty$. En los relojes invertidos del §2 sea $Z_\rho=M_0^\rho-b_0^\rho$ el de [récords](#capitulo-49). Para $0<\epsilon<1$,
$$
   \boxed{\quad
       \mathbb P\{\exists j,\ |j-cT|\le A R:
                          G(0,j)\ne Z_\rho\}
                   \le C_{K,A,\epsilon}w^{-1+\epsilon}.
       \quad}
 \tag{Ganancia}
$$
En particular hay convergencia en variación total, y la ganancia tiene una misma versión exacta en toda la ventana de destinos con la probabilidad indicada. Para cualquier dato inicial entre la semilla y el plano, incluso elegido con los relojes, la diferencia con la semilla queda entre cero y esa ganancia cuando hay acceso.

Tomamos $n=\lceil w^{2\epsilon}/\delta^2\rceil+2=o(R)$. Aplicamos (Local) de [equilibrio local](#capitulo-39) a la pendiente $\rho$ en los relojes invertidos con las semillas $p=(-j,-s_*)$ del §2, en el tiempo final cero y con radio $n$. Con fallo $\le C_{K,A}\sqrt{n/R}+C_A (R+1)e^{-B}$ las diferencias de $f$ entre los índices $0,\ldots,n$ coinciden con las de $a^\rho$. Se han usado todos los $j$ a la vez porque $T-B\le s_*\le T$ y $|j-cs_*|\le C_A R$. Por (UltimaMarca) las diferencias de la semilla como función del inicio hasta $n-1$ coinciden con las de $b^\rho$.

Para limitar ambas ganancias a esos índices basta que las diferencias respecto de cero para $i\ge n$ sean estrictamente negativas, hasta $j$ en la comparación finita. Sea $\rho'=\rho+\gamma\delta$ con $0<\gamma\le1/2$ fija suficientemente pequeña para permanecer en una ampliación compacta interior. Se usa la cota **superior** de (Mascara) con $u=\gamma w$ y con $u_*$ elegido como allí, tomando $\gamma$ más chica si hace falta. El costo es $O_q(w^{-q})$. Por la oscilación diádica y la deriva, en las dos pendientes $\rho,\rho'$ la probabilidad de que haya $i\ge n$ con $a_i\ge a_0$ es $\le C_{K,q}(\delta\sqrt n)^{-q}$. Se elige $q$ grande según $\epsilon$. Así se prueba (Ganancia).

El enunciado admite momentos de todo orden positivo para $\delta$ veces la ganancia, sustituyendo $G$ por $K_0-H^+$ si falta acceso. En efecto $\delta Z_\rho$ tiene normas de todo orden uniformes por la suma diádica con deriva a partir de la escala $\lceil\delta^{-2}\rceil$ y el máximo centrado en los sitios anteriores. La misma afirmación vale con $\rho'$ y el mismo factor $\delta$. En el éxito de comparación con $\rho'$ la ganancia finita es menor o igual a $Z_{\rho'}$. En el complemento, de costo $O_q(w^{-q})$, se usa que el supremo de las ganancias con piso en la ventana dividido por $B$ tiene momentos uniformes. Para el plano basta el máximo de los premios centrados, pues $\rho i\le0$, usando (Libre) de [consecuencias §2](#capitulo-32), y para la semilla el déficit en la ventana por (Todos) de [G] con piso. Multiplicando por $w$ y usando Hölder con $q$ grande se tiene integrabilidad uniforme a cada orden fijo. Con (Ganancia) se deduce que la diferencia escalada con $\delta Z_\rho$ tiende a cero en cada norma de momento positiva, también para el supremo de los errores sobre $j$.

Para $\rho$ fija negativa la ley de $Z_\rho$ tiene masa positiva tanto en cero como en valores estrictamente positivos. Para cero basta (Record). Para la positividad se puede congelar en la evolución del equilibrio reflejado las filas $0,1$ y hacer sonar en un tiempo fijo la fila $2$ suficientes veces, partiendo de un cilindro acotado de probabilidad positiva, para que $a_2>\max(a_0,a_1)$. La probabilidad es positiva por la independencia del futuro y se usa estacionariedad.

Si $0\in I$, $\delta\to0$ y $w\to\infty$, entonces
$$
              \delta G(0,j)\ \Longrightarrow\
                        {\rm Exp}\big(2/\chi(0)\big)
 \tag{GananciaExp}
$$
con parámetro de tasa y con la convención de piso en los momentos. En efecto por (IB) con pendientes móviles el perfil $\delta(a_{\lfloor z/\delta^2\rfloor}-a_0)$ converge en $z\ge0$ localmente a $\sqrt{\chi(0)}B_0(z)-z$ con $B_0$ browniano estándar. Los redondeos de la escala se absorben por continuidad del límite y $\delta(b_0-a_0)\to0$ en toda norma fija. La deriva y los máximos diádicos permiten recortar el supremo con error tendiente a cero al ampliar el compacto. El máximo del browniano con esa deriva tiene la ley indicada, por parada de la martingala exponencial con parámetro $2/\chi(0)$ entre un nivel positivo y uno negativo, enviando el negativo a $-\infty$. Se concluye por (Ganancia).

<a id="capitulo-52"></a>

## 52 · Tres regímenes de la semirrecta y campos reiniciados

[Nota original](paisaje/transicion.md) · [Índice](#índice-de-la-demostración)

Suponemos (CU) y las convenciones de [OSBD](#capitulo-31), con $\rho=\rho_T\in K\Subset I$, $c=v'(\rho)$, $R=T^{2/3}$, $B=T^{1/3}$. En cada caja de puntas
$$
         i=\lfloor cTs+\tau R x\rfloor,\qquad
         j=\lfloor cTt+\tau R y\rfloor,\qquad s<t ,
$$
usamos las filas $i,\ldots,j$ y los tiempos $(Ts,Tt]$. Al reiniciar se prohíben las filas a la izquierda de $i$. La inicialización $F$ da altura cero en toda la semirrecta, la semilla $S$ sólo en la primera fila, con valor $-\infty$ en el resto. Los datos $G$ entre $S$ y $F$ tienen $G_i=0$, $G_l\le0$ para $l>i$ y admiten $-\infty$. El campo centrado es
$$
       A^G_T(x,s;y,t)=
       \frac{\max_{i\le l\le j}\{G_l+H_{Ts,Tt}(l,j)\}
                           +\rho(j-i)-T(t-s)v(\rho)}{\sigma B}.
$$
En la ausencia de acceso se puede extender el premio de la semilla con piso cero para la interpolación. Se enuncian los resultados en compactos interiores de las cuatro variables, donde simultáneamente hay acceso desde las primeras filas con probabilidad tendiente a uno. Los costos enteros del cambio de perfil en una ventana a tiempo inicial fijo se estudian en [semirrecta](#capitulo-51).

### 1. Pendiente negativa separada en unidades críticas

Si $\rho B\to-\infty$, en la misma realización
$$
   \sup_{(x,s;y,t)\in C}\;\sup_{S\le G\le F}
                    |A^G_T(x,s;y,t)-A^S_T(x,s;y,t)|
                 \xrightarrow{\mathbb P}0
 \tag{Reinicio}
$$
para todo compacto $C$ de $s<t$. En el suceso de accesos basta la diferencia entre el plano y la semilla y se admiten elecciones de $G$ dependiendo de los relojes y la caja. Para cada tal elección medible las interpolaciones convergen al paisaje dirigido, incluso conjuntamente para varias elecciones. Para la altura a tiempo $T$ en la columna $k$, con $c=(k-1)/T$ y primera fila cero, esto da la misma ley Tracy–Widom GUE con centro $Tg(c)$ y escala $\sigma B$ que en (GUE) de [consecuencias §1](#capitulo-32).

### 2. Ventana crítica

Si $\rho B$ tiene límite finito, entonces $0\in I$ por la compacidad de $K$ y
$$
           \lambda=\lim_T \frac{\rho\tau B}{\sigma}
$$
existe. El límite del campo del plano conjuntamente con la semilla es
$$
 \boxed{\quad
     A^F_T(x,s;y,t)\ \Longrightarrow\
           \sup_{z\ge x}\{\lambda(z-x)+\mathcal L(z,s;y,t)\}.
 \quad}
 \tag{Transicion}
$$
Se usa el mismo paisaje que para la semilla. En particular en la dirección crítica fija $c_0=v'(0)$ y a $s=x=y=0,t=1$, la ley del plano centrada por $Tv(0)$ es la del supremo en $z\ge0$ de $\mathcal A_2(z)-z^2$ en unidades $\sigma(0)B$. La ley de la diferencia con la semilla se toma con ambas funciones en el mismo paisaje.

**Prueba de los dos apartados.** En las coordenadas de origen $z_l=(l-cTs)/(\tau R)$ el premio del plano es el máximo de los premios de semilla en las filas $l\ge i$ añadiendo
$$
                  \frac{\rho(l-i)}{\sigma B}
                        =\frac{\rho\tau B}{\sigma}(z_l-z_i)
$$
en las unidades del campo. Los $z_l$ corresponden exactamente a la malla de filas al tiempo $Ts$, con $z_i=x+O_K(R^{-1})$. Al usar los valores en la malla se especifica la fila entera, sin ambigüedad en el piso.

En ambos casos el coeficiente está acotado por arriba. Se usa (Libre) de [consecuencias §2](#capitulo-32) con una penalización mayor que esa cota positiva más uno, uniformemente en todos los tiempos del compacto. Para explicitar esta extensión, por (Trayecto) de [coronas §1](manuscrito_equilibrio.md#capitulo-11) se puede acotar simultáneamente el premio desde cualquier fila hasta cualquiera de las puntas finales en la característica de pendiente $\rho\pm a/B$ dentro de una losa fija que contiene todos los tiempos usados. Los destinos relativos en esas coordenadas siguen en un compacto por (CU). Al volver al centrado original, la corrección es
$$
       \frac{T(t-s)(v(\rho+\alpha)-v(\rho))-\alpha(j-l)}{\sigma B},
                   \qquad \alpha=\pm a/B.
$$
Se toma el signo opuesto al de $z_l$ y la cota es $C_{K,C,a}-a\tau |z_l|/\sigma$, eligiendo $a$ suficientemente grande. En la fila $i$ hay un candidato que da un minorante ajustado simultáneo por (Paisaje). Podemos recortar los $z_l$ a un compacto determinista con error de probabilidad arbitrariamente pequeño.

En el primer caso, en ese compacto el supremo de los premios de semilla es ajustado y, para cada $\epsilon>0$, el costo de $z_l-z_i\ge\epsilon$ tiende uniformemente a infinito. Se concluye por la equicontinuidad en probabilidad de (Paisaje), dejando bajar $\epsilon$. En el segundo caso, en la base compacta se pasa al máximo por continuidad uniforme y densidad de las mallas. El recorte en el paisaje es válido por su caída parabólica uniforme para las otras coordenadas del compacto, como en [consecuencias §2](#capitulo-32). Así el campo límite es continuo. Los argumentos incluyen la aproximación de los valores originales por interpolaciones continuas en mallas comunes, usando un compacto algo mayor. En (Reinicio) la diferencia con la semilla se acota en el suceso de accesos antes de interpolar.


### 3. Interior del régimen plano

Aquí se supone $0\in I$. Sea $c_0=v'(0)$ y usemos $\sigma_0,\tau_0$ de esa pendiente. En las cajas ancladas en la primera fila cero a tiempo cero, consideremos $t$ en un compacto de $(0,\infty)$ y $y$ en un compacto real. Sea
$$
      j=x_T+\lfloor c_0 Tt+\tau_0 R y\rfloor,\qquad x_T/R\to+\infty
$$
con $x_T$ un entero determinista. En la semirrecta iniciada desde el plano,
$$
           \frac{h_F(Tt,j)-Tt\,v(0)}{\sigma_0 B}
            \ \Longrightarrow\ \sup_{z\in\mathbb R}\mathcal L(z,0;y,t)
 \tag{PlanoInterior}
$$
con convergencia local uniforme tras interpolación. Con probabilidad tendiente a uno hay igualdad exacta del campo original en ese compacto con la evolución del plano de la recta entera. En efecto, al trasladar el origen a $x_T$ se trata del caso afín de [consecuencias §2](#capitulo-32). El recorte de los orígenes del máximo en esa nota encierra todos los óptimos en una ventana de radio $O_{\mathbb P}(R)$, que está contenida en las filas $\ge0$ con probabilidad tendiente a uno. En $t=1$ la ley puntual es $F_{\rm GOE}(4^{1/3}z)$ en el umbral $z$, con el proceso de Airy$_1$ especificado allí.

En particular esto se aplica con $t=1$, $y=0$ y $x_T=k-1-\lfloor c_0 T\rfloor$ si $((k-1)/T-c_0)T^{1/3}\to+\infty$. No se exige que $(k-1)/T$ en ese caso sea la dirección de otra pendiente en $I$. Si se observan varias ventanas de este tipo con interceptos separados por distancias mucho mayores que $R$, los procesos límite son independientes por (Separacion) de [direcciones](#capitulo-48) y el mismo recorte. En los tres regímenes se conserva la distinción entre los centros de semilla y del plano en [A, (Plano)](../../notas/A/OSBD_integrabilidad_bulk.md).

Los argumentos de este archivo no transfieren la cota de coste logarítmico en $\ell$ de [eje, 61]. Una separación negativa fija de la pendiente da un coste en unidades de altura ajustado en una caja determinista por (Ganancia), mientras que en la ventana crítica se necesita el máximo en un semieje de (Transicion).
