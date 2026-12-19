# Corrientes en un cambio de pendiente y observaciones separadas

El resultado es abstracto y condicional a tres propiedades de un núcleo de tiempo unitario. Las pruebas usan series formales. En particular no necesitan pasar una identidad de momentos exponenciales a un dominio complejo.

## 1. Hipótesis en unidades naturales de una losa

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

## 2. Series del cambio de pendiente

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

## 3. Momentos con una observación arbitraria en el medio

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

## 4. Variación total después de dejar huecos más largos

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
