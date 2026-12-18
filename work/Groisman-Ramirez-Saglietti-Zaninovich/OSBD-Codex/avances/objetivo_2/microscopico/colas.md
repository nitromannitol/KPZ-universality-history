# Colas del entorno y de la posición de una unidad

## 1. Las alturas bajo el sesgo

Para el par de [límite](limite.md) con ley $\Pi_I$ o $\Pi_\rho$, anclamos ambas alturas en cero y las centramos cada una por su propia pendiente $r=\rho_\pm$ o $\rho$ respectivamente. Para cada una y todo entero $m\ge1$,
$$
    \mathbb P_{\rm u}\left\{\max_{|i|\le m}|h_i+r i|>u\sqrt m\right\}
          \le C\exp\{-d u\min(u,\sqrt m)\},\qquad u\ge1.
 \tag{ColaUnidad}
$$
Las constantes son locales uniformes como antes. En particular las dos configuraciones tienen las pendientes indicadas como densidades espaciales casi seguras en ambos semiejes. Esto usa la cota y Borel–Cantelli. Para la altura de $\xi$ de [una unidad](una.md), en la ley $\mathcal D_\rho$ se tiene el mismo control, por la representación como máximo o sumando el error en cero. En la ley $\mathcal D_I$ se usa pendiente $\rho_+$ en el semieje izquierdo y $\rho_-$ en el derecho, y se tiene el mismo control. En efecto, para $H^{K-1}$ el semieje derecho desde cero usa $h^-$ y en el izquierdo al reanclar hay además el desplazamiento $K-1-D_0\in[-\omega_0,0]$. Este error se acota por las dos diferencias iniciales de una fila y un término de deriva, todos controlados por la primera afirmación.

En la ley ordinaria el precio de la oscilación $>u\sqrt m$ de un perfil centrado en una ventana de tamaño $3m$ es $\le C e^{-d_0 u\min(u,\sqrt m)}$ por (Ventanas) de [coeficiente §2](../coeficiente.md). Escribamos $U=u\min(u,\sqrt m)$ y $z=\delta\sqrt m$. Para $\Pi_I$ promediamos la ubicación de la unidad en las filas $1,\ldots,m$ mediante la regla de [muestreo §1](muestreo.md). Si la oscilación relativa al sitio marcado supera el umbral se requiere la oscilación ordinaria anterior sobre el intervalo de $-m$ a $2m$. Por (MasaCorta) y (EspP) la segunda norma de la masa en $(0,m]$ es $\le C\sqrt m(z+\sqrt z)$. Cauchy–Schwarz y división por $\delta m$ dan el mayorante
$$
                      C(1+z^{-1/2})e^{-d_0 U/2}.
$$
Esto sirve si $z\ge e^{-a U}$ para $a>0$ suficientemente chico.

En el resto, incluyendo la pendiente única, comparamos en el bloque de radio $m$ con un intervalo de igual extremo inferior e incremento $\delta'=e^{-aU}/\sqrt m$ en una ampliación interior. Basta $u$ grande para que quepa. Por (UnidadTV) el error es $\le C e^{-a\gamma U}$. La diferencia de centrados en las unidades del umbral sin el factor $u$ es $\le e^{-aU}$. Usamos el mayorante anterior en el nuevo intervalo al umbral $u/2$ y elegimos $a<d_0/8$. Esto prueba (ColaUnidad).

## 2. Desvío en el tiempo característico

Sea $T\ge1$, $R=T^{2/3}$, y supongamos $\delta T^{1/3}\le A$ con $A$ fijo, incluyendo la ley puntual con $\delta=0$. Centramos a $r_0$ en el intervalo o en la pendiente puntual y ponemos $c=v'(r_0)$. Para la unidad de (UnaUnidad),
$$
   \mathbb P_{\rm u}\{|X(T)-cT|\ge u R\}
             \le C_A e^{-d_A u^3}\quad(1\le u\le T^{1/3}),
 \tag{ColaPosicion}
$$
y para $u\ge T^{1/3}$ se tiene un mayorante $C_A e^{-d_A u R}$.

Probamos primero la cota a $u$ grande con $u\le d_2 T^{1/3}$ para un $d_2>0$ chico fijo. Usamos los dos perfiles verdaderos, reanclados individualmente, y las desigualdades de evaluación cruzada (Entre) de [transporte](../paisaje/transporte.md) con los niveles correspondientes a la numeración de §1 de [una unidad](una.md). Si hacia $j=\lfloor cT+u R/2\rfloor$ el origen de un ganador de $h^+$ es $\ge0$, entonces $D_j(T)\ge D_0(0)\ge K$ y $X(T)\le j$. Si hacia $j'=\lceil cT-u R/2\rceil$ el origen de un ganador de $h^-$ es $<0$, se tiene $D_{j'}(T)\le D_{-1}(0)<K$ y $X(T)>j'$. Basta localizar los dos orígenes.

Usamos $x=i/R$ y $y=(j-cT)/R$ o $(j'-cT)/R$ en las unidades de [entradas](entradas.md), con $y=\pm u/2+O(1/R)$. El premio centrado dividido por $\sqrt R$ hacia ese destino, para cualquier $x$, y el de la fila $x_0$ más próxima a $y$ satisfacen simultáneamente
$$
             P(x,y)\le C D^2-k D|x-y|,\qquad
                          P(x_0,y)\ge-C D^2
$$
salvo costo $C e^{-dD^3}$ por (TechoRecta) y (PisoCaja) de [techos](../cuantitativo/techos.md) con coordenadas trasladadas a $x_0$ y factores fijos absorbidos. Tomamos $D=\epsilon u$ con $\epsilon>0$ pequeño fijo. Para cada $\theta>0$ fijo, con excepción $\le C_\theta e^{-d_\theta u^3}$, ambas entradas $F=(h_i+r_0 i)/\sqrt R$ satisfacen
$$
                       |F(x)|\le\theta u(u+|x|).
$$
En efecto en radio $m=\lceil 2^l u R\rceil$, $l\ge0$, aplicamos (ColaUnidad) con umbral proporcional a $\theta 2^l u^2\sqrt R$ en unidades físicas. El exponente es al menos $d_\theta 2^l u^3$ usando $u\le T^{1/3}$. Se suman las coronas y se absorbe la deriva de módulo $\le A|x|$ a $u$ grande.

Para orígenes con el signo prohibido, $|x-y|\ge u/3$ y $|x|\le|x-y|+u$. El término $k\epsilon u|x-y|$ supera la suma de los dos errores de techo y piso y las dos pérdidas de entrada, eligiendo primero $\epsilon$ chico según $C,k$ y después $\theta$ suficientemente chico según $\epsilon$. Así esos orígenes pierden contra $x_0$.

Para $d_2 T^{1/3}\le u\le 3 T^{1/3}$ se reduce el exponente en la cota al umbral $d_2 T^{1/3}$ y se absorbe el rango de $T$ acotado. Para $u\ge3T^{1/3}$ la etiqueta no retrocede y avanzar $uR$ requiere una cadena de marcas en filas sucesivas desde cero. Su probabilidad se acota por la cola de una Poisson de media $T$ al nivel $uR$. Esto da las dos conclusiones.

En particular para $p>0$ fijo y $T\ge1$ en ese régimen $\|X(T)-cT\|_p\le C_{p,A} T^{2/3}$. Desde cualquier tiempo anterior determinista la misma cota se cumple para el incremento por invariancia del entorno marcado, con la restricción de deriva aplicada a la longitud del incremento. En duraciones menores que uno basta el mayorante por una Poisson en la cuenta de avances.

