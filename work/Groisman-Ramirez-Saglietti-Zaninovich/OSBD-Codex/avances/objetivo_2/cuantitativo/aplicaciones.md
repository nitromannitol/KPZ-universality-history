# Corriente estacionaria, inicio plano y corte de un camino

Mantenemos las convenciones de [entrada](entrada.md) a tiempo físico $T$ y denotamos $x_i=i\Delta_T$, $m=cT+O(1)$ entero. Se admiten parámetros en los compactos interiores de las notas anteriores. En las aplicaciones siguientes "error de potencia" significa una cota $C T^{-a}$ con algún $a>0$ localmente uniforme. Para los pares se usa la distancia de las funciones de distribución en (Elegido) de [posición](posicion.md). Los errores para momentos pueden tener exponentes dependientes del orden.

## 1. Un destino común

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

**Comparación de rectángulos.** En $|x_i|\le R=\nu(\log T)^{1/3}$, con $\nu$ suficientemente pequeño, fijando primero la entrada independiente, se cambia la sección de origen variable por la de referencia con error de potencia por (SeccionInversa) de [módulo](modulo.md). En esa ley la sección es $U(-x_i)$. Para $E$ de equilibrio, por el acoplamiento de [entrada §2](entrada.md) en las entradas, también válido en este radio, se puede exigir $\max|E_i-\beta(x_i)|\le T^{-b}$ con error de potencia, para algún $b>0$. Se usa independencia conjunta de las dos entradas acopladas respecto de $U$ y (NivelAiry) condicionalmente en ellas. Esto prueba la primera condición de (Elegido).

**Recorte.** Para $D$ grande con $D\le d T^{1/3}$ y $d$ suficientemente pequeño, salvo costo $C e^{-d'D^3}$,
$$
      Y_0\ge -C D^2,\qquad
               Y_i\le C D^2-k' D |x_i|\quad\text{en toda la red}.
$$
Se usan (PisoCaja) y (TechoRecta) de [techos](techos.md). En el techo la parte determinista se absorbe para $D$ grande. La entrada de equilibrio satisface simultáneamente $|E_i|\le D^2+(k/4)D|x_i|$ por (Ventanas) de [coeficiente §2](../coeficiente.md) tomando penalización $k\sigma D T^{-1/3}/(4\tau)$ y umbral $\sigma D^2 T^{1/3}$ en la escala original. Para el browniano basta la martingala exponencial. Se obtiene la segunda condición de (Elegido) con $D$ múltiplo suficientemente pequeño de $R$, quedando de nuevo un error de potencia.

**Momentos.** Para $M_T=\max_i Y_i$ y la posición $Z_T$ de cualquier elección con déficit a lo sumo uno se tienen momentos uniformes de todo orden. En efecto las cotas anteriores dan por integración el control hasta el último $D$, y en el fallo a ese nivel usamos segundas normas de cada potencia de crecimiento polinómico en $T$. Para justificarlas, si $N$ es el máximo número de marcas cobradas por un camino que termina en $m$, $\mathbb P(N\ge l)\le (2T)^l/l!$ por conteo hacia atrás. Todo origen posible está en $[m-N,m]$. El precio centrado y el desplazamiento espacial son de tamaño polinómico en $1+T+N$ en ese conjunto entre las opciones finitas. Para las entradas se usan los máximos del equilibrio o del browniano condicionando en $N$, independiente de ellas. Siempre está la opción vertical. Con esto se pueden aplicar los resultados sobre momentos de [posición §1](posicion.md) para las elecciones de déficit permitido allí.

En particular para $f=0$ se obtienen las siguientes tasas en las identificaciones de [consecuencias §2 del tomo II](../paisaje/consecuencias.md).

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


## 2. Un instante interior de un camino de semilla

Para $m=cT+O(1)$ entero y $0<p<1$ en un compacto interior, ponemos
$$
   T_1=pT,\quad T_2=(1-p)T,\quad m_1=\lfloor c T_1\rfloor,\quad
   m_2=m-m_1.
$$
Entre las puntas $(0,0)$ y $(m,T)$, sea $M_T$ el premio óptimo centrado en la escala de [semilla](semilla.md) y $Z_T$ la posición en el corte $T_1$ de cualquier óptimo, restando $m_1$ y dividiendo por $\tau T^{2/3}$. En fallo de acceso tomamos $H^+$ para el premio y posición cero para esta variable. Entonces $(M_T,Z_T)$ tiene error de potencia en el sentido de (Elegido), incluyendo los momentos polinómicos, respecto del máximo y la posición de máximo de
$$
     X_p(x)=p^{1/3} U_1\big(x/p^{2/3}\big)
                  +(1-p)^{1/3} U_2\big(-x/(1-p)^{2/3}\big).
 \tag{CorteAiry}
$$
Son el precio y la posición al tiempo $p$ de la geodésica del paisaje entre $(0,0)$ y $(0,1)$, por composición en dos losas independientes, existencia de la geodésica como en [consecuencias §4](../paisaje/consecuencias.md) y unicidad del máximo. Se admiten posiciones de caminos con pérdida $\le T^{-a}$ en estas unidades para cualquier $a>0$ fijo. Un cambio de ancla de $m_1$ a $c T_1$ cuesta $O(T^{-2/3})$ en posición y se absorbe por (LugarAiry).

En efecto la lista de premios por $m_1+i$ es, en la red $x_i=i\Delta_T$,
$$
          Y_i=p^{1/3} D_{T_1}^{(1)}(0;x_i/p^{2/3})
           +(1-p)^{1/3}D_{T_2}^{(2)}(x_i/(1-p)^{2/3};0),
$$
con dos campos independientes y desplazamientos centrales $m_1,m_2$. Los argumentos están en las dos redes propias. El máximo en $i$ da $M_T$ en acceso. Un camino de déficit $\le q$ sólo pasa por filas de déficit $\le q$ en esa maximización. Para comparar un rectángulo de $Y_i$ se condiciona en el segundo sumando y se cambia el primero por (SemillaPotencia). Luego se condiciona en la primera línea nueva y se cambia el segundo por (SeccionInversa). Una restricción que tiene un sumando ausente es inactiva para umbrales finitos. Se trabaja con $\nu$ reducido según el compacto de $p$ para que ambas ventanas cubran el radio $R$ de [posición](posicion.md).

El piso en $x_i=0$ y el techo global se obtienen sumando (PisoCaja) y (TechoRecta) en las dos escalas, como en §1. Esto da (Elegido) y (Diametro) con exponente uniforme para ese compacto. Las posiciones de los caminos con acceso están determinísticamente en una ventana de radio $CT^{1/3}$ y la probabilidad de fallo de acceso es exponencial en $T$. Por el recorte a todos los niveles $1\le D\le dT^{1/3}$ se obtienen momentos uniformes de todo orden de la posición, y para la altura ya se tienen por [techos](techos.md). Esto concluye la comparación conjunta, también condicionando en el acceso.

