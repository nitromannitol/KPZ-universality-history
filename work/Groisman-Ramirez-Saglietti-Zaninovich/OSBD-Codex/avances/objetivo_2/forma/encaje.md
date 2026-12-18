# Encaje de los equilibrios sin hipótesis de curvatura

**Resultados sin (CU), localmente uniformes en $r<r_*$.** La condición (Geom) de [C, §5](../../../notas/C/OSBD_covarianzas_KPZ.md) y [E, §3](../../../notas/E/OSBD_limite_singular.md) vale de ambos lados. En particular se tienen momentos exponenciales para un gradiente y la localización de su exceso por sucesos raros de los relojes recientes. Además, todo óptimo estacionario de antigüedad $T$ hacia un punto fijo se mantiene en una banda de radio $C T(\log T)^{-1/1000}$ salvo probabilidad a lo sumo $C e^{-d T^{1/4}}$. Las fórmulas precisas se dan abajo. Usamos la recta, con $\mu_r$ ordinaria y lecturas a tiempos deterministas.

## 1. Precios separados por velocidad

Fijamos un intervalo compacto de pendientes contenido en $(-\infty,r_*)$, con ampliación fija dentro del mismo abierto. Denotamos por $c=v'(r)$ la dirección y por $R(u)=-g'(u)$ la inversa, por [concavidad](concavidad.md). Para $0<\delta\le\delta_0$ pequeño, los apoyos de $[c-3\delta,c+3\delta]$ están en la ampliación. En ella se tiene por [ModuloV](modulo_v.md)
$$
                 R(u+l)-R(u)\ge \exp(-C l^{-1000}),\qquad l>0 .
 \tag{Separar}
$$
Si $s_1<s_2$ son pendientes con $l=v'(s_2)-v'(s_1)>0$, se sigue
$$
      v(s_1)+v(s_2)-2v((s_1+s_2)/2)\ge\exp(-C' l^{-1000}) .
 \tag{JensenMin}
$$
En efecto la diferencia es la integral en $0\le y\le(s_2-s_1)/2$ de $v'(s_2-y)-v'(s_1+y)$. En el intervalo inicial de longitud $\exp(-C''l^{-1000})$ el integrando es al menos $l/2$ por (Separar) aplicado a las dos cuartas partes exteriores del intervalo de velocidades. Se absorbe el factor $l/2$ aumentando la constante.

En particular sirven para (Geom) las dos sucesiones
$$
        r_k^\pm=R(c\pm\delta/(k+1)),\qquad k\ge0 .
$$
Los logaritmos de los inversos de sus pérdidas de Jensen consecutivas son a lo sumo $C\delta^{-1000}(k+2)^{2000}$. Esto es sumable con peso $2^{-k}$, y los límites son $r$.

## 2. Comparación desde tiempos finitos

Escribimos $Y_s^z(n)=h_s^z(0)-h_s^z(n)$ para la diferencia desde el perfil lineal de pendiente $z$ a tiempo $-s$, leída en cero. Trabajamos siempre con los mismos relojes en las losas comunes. Sea $1\le s\le S$. Para pendientes $u_0<u_1$ de la ampliación, $l=v'(u_1)-v'(u_0)$, y $1\le n\le sl/4$, vale
$$
     \mathbb P\{Y_s^{u_0}(n)>Y_S^{u_1}(n)\}
       +\mathbb P\{Y_s^{u_1}(n)<Y_S^{u_0}(n)\}
         \le C(1+S)^2\exp\{-d s^2 e^{-C l^{-1000}}/S\}.
 \tag{DosTiempos}
$$
Es la comparación de [C, (Paso)] con las pendientes auxiliares elegidas por velocidad. Para aclarar, en la losa final de longitud $s$ el desplazamiento óptimo con la pendiente inferior, sea de horizonte corto o largo, es a lo sumo $s(v'(u_0)+l/3)$ fuera de la excepción. Con la superior es al menos $s(v'(u_1)-l/3)$. Para la primera cota tomamos $z=R(v'(u_0)+l/4)$ y comparamos con el máximo afín a $z$ en esa losa. El tramo de desplazamiento $m$, con precio $u_0$, debe cobrar al menos $s v(u_0)-2\epsilon s$ incluido el precio, pues el máximo total difiere de su forma a lo sumo en $\epsilon s$ y el de la losa anterior de longitud $S-s$ también, en todas las filas posibles. Para un horizonte corto basta la primera comparación. Al sustituir el precio por $z$ se gana $(z-u_0)m$, y el máximo nuevo es a lo sumo $s v(z)+\epsilon s$. Se toma $\epsilon$ positivo de orden $\exp(-C_1 l^{-1000})$ tan pequeño que $3\epsilon/(z-u_0)\le l/12$, permitido por (Separar). El caso superior usa $z=R(v'(u_1)-l/4)$, con el mismo $\epsilon$ reduciéndolo si hace falta. Estos controles para todos los óptimos usan (Gauss) verificado en [puntual §1](puntual.md), la unión sobre las $O(1+s)$ filas posibles al exigir $m\le 3s$, y el cono de Poisson para esa última condición. Si la losa anterior dura menos de uno sirve (Cam) a tiempo uno. La cota conjunta es la de (DosTiempos). Se han redondeado sólo las cotas del cono.

Para la primera comparación de (DosTiempos) se parte en el extremo final de cero con la pendiente inferior y de $n$ con la superior. El orden se invierte en el corte de tiempo $-s$ porque la diferencia de desplazamientos es al menos $sl/3$. Se intercambian las colas tras un encuentro. En la segunda comparación se parte también de cero con la pendiente inferior, ahora de horizonte largo, y de $n$ con la superior. Las posiciones antes del encuentro y las recompensas de las entradas respectivas se conservan en la suma de los dos caminos. Esto prueba (DosTiempos).

## 3. Encaje a un tiempo elegido

Sea $T\ge\exp(C_0\delta^{-1000})$, con $C_0$ grande fijo. Para $1\le n\le\delta T/10$,
$$
       Y_T^{r_0^-}(n)-2\le S_n\le Y_T^{r_0^+}(n)+2
 \tag{EntreRectas}
$$
salvo probabilidad $C e^{-d T^{1/3}}$. Más precisamente, el fallo de cualquiera de los dos lados está contenido, salvo un nulo, en la unión sobre $k\ge0$ de sucesos determinados por los relojes de las últimas $T_{k+1}$ unidades en filas a distancia $\le 5T_{k+1}+4$ de cero, con
$$
       T_k=T^{(3/2)^k},\qquad \mathbb P(E_k)\le C e^{-d T_k^{1/3}} .
 \tag{Local}
$$
Se pueden trasladar juntos la observación y las filas. Esta afirmación se refiere al acoplamiento dado por los propios relojes pasados del equilibrio.

Aplicamos (DosTiempos) entre $T_k$ y $T_{k+1}$ con las pendientes consecutivas de cada signo. Las velocidades difieren en $l_k=\delta/((k+1)(k+2))$. Por elección de $C_0$ se tiene $n\le T_k l_k/4$ y
$$
           C l_k^{-1000}\le(\log T_k)/12
$$
en todos los niveles, pues una potencia de $k+2$ dividida por $(3/2)^k$ tiene supremo finito. El exponente antes de absorber el prefactor es al menos de orden $T_k^{5/12}$. Se declaran fallidos también los ensayos si los conos requieren salir de la ventana espacial indicada, con costo adicional exponencialmente pequeño. Así se obtienen (Local) y los órdenes consecutivos. Para cualquier horizonte $U$ entre $T_m$ y $T_{m+1}$ la comparación terminal de $T_m$ con $U$ a la pendiente $r$ se controla con el mismo límite, pues la diferencia de velocidades es mayor o igual a $l_m$.

Para pasar al equilibrio justificamos la inclusión conjunta. Fijado $J$, para $U\ge T_J$ la probabilidad de un fallo de (EntreRectas) con la diferencia desde la recta redondeada de pendiente $r$ a tiempo $-U$ en vez de $S_n$, y sin fallos $E_k$ con $k<J$, es a lo sumo $\sum_{k\ge J} C e^{-d T_k^{1/3}}$. En efecto la recta redondeada con fase uniforme difiere de la real en a lo sumo uno en cada altura, y se usan los órdenes y la comparación terminal. Promediamos en $U$ y pasamos al límite en las leyes de los gradientes en el corte $-T_J$. Desde la entrada redondeada, las medias de Cesàro de las leyes convergen a $\mu_r$ por [A, §3.1](../../../notas/A/OSBD_integrabilidad_bulk.md). En detalle se conservan la traslación espacial y la media $r$ por la fase y la conservación. La corriente media dividida por la duración tiende a $v(r)$ por comparación de las alturas con la recta. Se obtiene igualdad del costo por Fatou en todo límite, igual que en [límite de colas](limite_colas.md), y ello da la identificación. El corte es independiente de las marcas posteriores, que determinan todas las pruebas de índice $<J$ y las dos rectas de (EntreRectas) cuando $J\ge1$. Para obtener la diferencia del perfil desde el corte basta truncar el cono con error arbitrariamente pequeño y usar convergencia en variación total de las marginales en conjuntos finitos de filas, por discreción. Haciendo $J\to\infty$ se obtiene la inclusión anunciada.

## 4. Colas exponenciales

Para $\delta$ fijo, $T=C_\delta(n+z+1)$ con $C_\delta$ suficientemente grande, en (EntreRectas) se puede cambiar $T_k$ por $T_k=T C_*^{(3/2)^k-1}$ con $C_*=\exp(C_0\delta^{-1000})$ grande fijo, $T\ge C_*$. En efecto
$$
 \frac{T_k^2}{T_{k+1}}=T C_*^{(3/2)^k/2-1}
      =T C_*^{-1/2}(C_*^{(3/2)^k-1})^{1/2}
$$
y el exponente de (DosTiempos) es al menos $d T C_*^{-7/12}(C_*^{(3/2)^k-1})^{5/12}$ por la elección de $C_0$. Aquí $C_*$ depende sólo de $\delta$ y del compacto. Se absorbe el prefactor al tomar $C_\delta$ grande. Valen las inclusiones precedentes con costos en (Local) reemplazados por
$$
               C_\delta e^{-d_\delta T(C_*^{(3/2)^k-1})^{1/3}} .
 \tag{LocalExp}
$$
Usando (Gauss) en las dos puntas de cada recta, para $z\ge0$ se tiene
$$
 \mathbb P\{S_n\notin[n r_0^--z,\ n r_0^++z]\}
       \le C_\delta(1+n)^2
             \exp\{-d_\delta\min(z^2/n,z)\}.
 \tag{LateralesExp}
$$
Se absorbe el factor dependiente de $z$ para $z>n$ y se ajusta la constante para $z$ acotado, incluido el error dos de redondeo. En particular
$$
                       \sup_r\mathbb E_{\mu_r}e^{d|\eta_0|}<\infty
 \tag{GradExp}
$$
para algún $d>0$ en el compacto de pendientes elegido. Para $n=1$ la excedencia de $C+z$ está contenida en la unión de los ensayos de (LocalExp) con $T=C_\delta(2+z)$ y de la prueba inicial correspondiente de (Gauss), localizada en el mismo tipo de ventana por el cono. Esa prueba cuesta $C e^{-d z}$ y usa duración $T$. En particular, para toda potencia fija $p$ la suma de los costos de los ensayos ponderados por $(1+\text{duración})^p$ es a lo sumo $C_p e^{-d_p z}$. Esto vale también al exigir la excedencia en un sitio prefijado a una antigüedad adicional $s$, multiplicando la cota ponderada por $(1+s)^p$.


## 5. Orígenes y caminos

Para cada duración $T\ge\exp(C_2\delta^{-1000})$, $C_2$ suficientemente grande, con probabilidad al menos $1-C e^{-d T^{1/4}}$, todos los óptimos desde el equilibrio hacia el destino cero en tiempo cero satisfacen
$$
          |m-cT|\le 2\delta T,
 \tag{OrigenLog}
$$
donde $-m$ es la fila a tiempo $-T$. Además el premio con la altura de entrada tiene esa misma restricción para todo camino con pérdida $\le T^{3/4}$ respecto del óptimo, aumentando $C_2$.

En efecto, salvo error exponencial se tiene $m\le3T$ por el cono. Para descartar excesos por la derecha en desplazamiento tomamos $m_0=\lfloor(c+\delta)T\rfloor$, y para el otro lado $m_0=\lceil(c-\delta)T\rceil$. En el corte $-T$, para $m\ge m_0$ se aplica (EntreRectas) al incremento entre $-m$ y $-m_0$ con horizonte $S=40T/\delta$. Con $z=R(c+\delta)$ se obtiene
$$
      h_{-m}(-T)-h_{-m_0}(-T)\le z(m-m_0)+T^{3/4}.
$$
Para $m<m_0$ la misma cota usa el otro lado de (EntreRectas) y $z=R(c-\delta)$. Se ha usado (Gauss) en las rectas a duración $S$, con costo de probabilidad $\le C(1+S)e^{-d\delta T^{1/2}}$ por punta. En todas estas estimaciones y las siguientes las uniones sobre $O(T)$ filas son permisibles. El precio cero de la comparación en $m=m_0$ se entiende directamente.

Para $m>(c+2\delta)T$ tomamos $z'=R(c+3\delta/2)$. El premio de las marcas desde $-m$ es a lo sumo $T v(z')-z'm+T^{3/4}$ por (Gauss) para ese precio en el destino. Con $g(c+\delta)=v(z)-(c+\delta)z$ y la estimación de la entrada queda
$$
 \begin{aligned}
 h_{-m}(-T)+H_{-T,0}(-m,0)-h_{-m_0}(-T)
     &\le Tg(c+\delta)\\
     &\quad -\tfrac12\delta T(z'-z)+O(T^{3/4}) .
 \end{aligned}
$$
En efecto, $v(z')-v(z)\le(c+3\delta/2)(z'-z)$. Por (Separar) se tiene $\delta T(z'-z)\ge T^{7/8}$ aumentando $C_2$. El candidato desde $-m_0$ alcanza $Tg(c+\delta)-O(T^{3/4})$ sobre su entrada por [ControlInicial](puntual.md) y Lipschitz local, salvo error de probabilidad $\le C(1+T)e^{-d T^{1/2}}$. Esto descarta ese rango incluso con la tolerancia. Para $m<(c-2\delta)T$ se toma $z'=R(c-3\delta/2)$ y se usa $v(z')-v(z)\le(c-3\delta/2)(z'-z)$, con pérdida al menos $\delta T(z-z')/2$ frente al candidato de velocidad $c-\delta$ salvo los mismos errores. La elección de la velocidad del competidor igual a la de la recta comparadora es importante. Con velocidad $c$ en el competidor quedaría un costo positivo $T(v(z)-cz-g(c))$ sin control relativo. Esto concluye (OrigenLog).


Para $T$ grande tomamos $\delta=(2C_2/\log T)^{1/1000}$. Aplicamos (OrigenLog) a las antigüedades enteras entre $\lceil T^{1/2}\rceil$ y $\lceil T\rceil$, y al propio $T$. Para los óptimos iniciados en el corte $-T$ sólo se usan las observaciones dentro de él. En cada tiempo intermedio el subcamino con la altura estacionaria de ese tiempo tiene pérdida a lo sumo la pérdida total, por la fórmula del máximo. Para pérdida total $\le T^{3/8}$ se reúnen así todas las pruebas necesarias. En los primeros $T^{1/2}+1$ tiempos desde la punta se usa sólo la monotonía de la fila, y entre tiempos enteros la misma monotonía. En consecuencia,
$$
 \mathbb P\{\exists\,\pi\text{ de pérdida }\le T^{3/8}:
         \sup_{0\le u\le T}|i(-u)+cu|> C T/(\log T)^{1/1000}\}
      \le C e^{-d T^{1/8}} .
 \tag{BandaLog}
$$
Para el exponente $1/4$ anunciado al comienzo basta iniciar las pruebas en $\lceil\delta T\rceil$ con $\delta=(2 C_2/\log T)^{1/1000}$. En efecto en la demostración de (OrigenLog) la cota de fallo antes de debilitarla es $C e^{-d t^{1/3}}$ a duración $t$, pues el encaje cuesta $C e^{-d S^{1/3}}$, el error de las rectas $C(1+S)e^{-d\delta t^{1/2}}$ por punta y el resto se absorbe. Como $\delta\ge( C_2/\log t)^{1/1000}$ en ese rango para $T$ grande, la unión cuesta $\le C e^{-d' T^{1/4}}$ y la pérdida admisible puede ser $(\delta T)^{3/4}$. El control de las primeras $\lceil\delta T\rceil$ unidades por monotonía conserva el radio anunciado.

