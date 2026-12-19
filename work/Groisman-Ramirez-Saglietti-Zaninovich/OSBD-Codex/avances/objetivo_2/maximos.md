# Tres posiciones y máximos del perfil límite

**Proposición bajo (CU).** Sea $X=B_*$ cualquier límite espacial de [contactos](contactos.md) §6, con la ley de muestreo ordinaria indicada allí. Para todo $N>0$ sea
$$
 U(x)=\max_{x\le s\le x+1}X(s),\quad 0\le x\le N,\qquad
 M=\max_{0\le s\le N+1}X(s),\qquad
 Z_N=\int_0^N e^{U(x)-M}\,dx .
$$
Hay constantes absolutas $C<\infty$, $\pi>0$ tales que
$$
                  \mathbb P_*(Z_N\le C)\ge\pi .
 \tag{Pocos}
$$
En este suceso, para cada $h\ge0$ hay a lo sumo $C'e^h$ celdas unitarias de la malla entera que tocan el conjunto $\{X\ge M-h\}$ en el intervalo. No se necesita independencia de los incrementos del perfil ni un límite único.

## 1. Un cálculo con dos temperaturas

Fijamos $\alpha,\beta>0$, $d>1$ y $g(t)=\max(-1,\min(1,t/d))$. Para $Q=Q_\delta$ de (CampoSuave), $0<\delta<1$, ponemos
$$
 \begin{aligned}
 F(x)&=\alpha^{-1}\log\int_x^{x+1}e^{\alpha Q(s)}\,ds,
 & w_x(s)&=\mathbf1_{[x,x+1]}(s)e^{\alpha(Q(s)-F(x))},\\
 p_x&=\frac{e^{\beta F(x)}}{\int_0^N e^{\beta F(y)}\,dy},
 & V_x&=\int_0^N g(x-y)p_y\,dy .
 \end{aligned}
$$
Los centros $x,y,z$ varían en $[0,N]$. Las letras $s,t$ de los pesos $w$ varían en $[0,N+1]$. Las integrales usan Lebesgue. Escribimos
$$
 \bar A_\delta(x,y)=\iint w_x(s)w_y(t) A_\delta(s,t)\,ds\,dt .
$$
Por antisimetría vale $\bar A_\delta(x,x)=0$. La ley del perfil se conserva en la esperanza de todos los términos.

Aplicando (CampoSuave) resulta
$$
 c\,\mathbb E_*\int p_xV_x F'(x)\,dx
 =\beta\,\mathbb E_*\iint p_x p_y\bar A_\delta(x,y)
                              [g(x-y)-2V_x]\,dx\,dy .
 \tag{TresPesos}
$$
En efecto $F'(x)=\int w_x(s)Q'(s)\,ds$ por traslación. Para ensayar $Q'(s)$ se usa el producto $p_xV_x w_x(s)$. La derivada de $w_x(s)$ aporta un término diagonal y uno proporcional a $w_x(s)w_x(t)$, ambos nulos por antisimetría al integrar. La derivada de $p_xV_x$ en $Q(t)$ tiene densidad
$$
 \beta p_x\left[V_x w_x(t)+\int p_y(g(x-y)-2V_x)w_y(t)\,dy\right].
$$
También se anula la primera parte al integrar contra $w_x(s)A_\delta(s,t)$.

Se puede efectuar todo el cálculo con cuadraturas uniformes finitas de los centros y de los desplazamientos en $[0,1]$, incluyendo los pesos de cuadratura en las probabilidades. Cada función ensayada es suave, invariante por constantes y tiene derivadas acotadas a cuadratura fija. El primer miembro antes de usar (CampoSuave) es entonces la suma con el promedio ponderado de $Q'(x+u)$, donde $u$ recorre los desplazamientos. Los medios cuadráticos de los supremos de $Q'$ están acotados para $\delta$ fijo por los momentos de la oscilación de $X$. Esta oscilación en compactos tiene momentos exponenciales de todo parámetro fijo ya en el límite. En efecto por (BEu) todo incremento límite de longitud $l$ tiene transformada acotada por $\exp(C\lambda^2 l)$ para cada $\lambda$ real, por reescalado y Fatou. En una malla diádica de un intervalo fijo se suman los máximos de incrementos usando umbrales proporcionales a $u\,2^{-j/4}$ en el nivel $j$ y la unión de las colas gaussianas para $u\ge1$. Los cocientes de los pesos respecto de las medidas uniformes de cuadratura están acotados por exponenciales de esa oscilación. Para $\delta$ fijo, $A_\delta$ es continuo en $s,t$ para casi todo perfil y su supremo tiene momentos de todo orden por la integral de $|A|$ en un compacto ampliado. Esto justifica las cuadraturas y el paso a la esperanza.


Por otra parte,
$$
 \int p_x V_x F'(x)\,dx
 =\beta^{-1}\left[p_N V_N-p_0 V_0-\iint p_xp_y g'(x-y)\,dx\,dy\right].
$$
El borde es no negativo. Como $g'(t)=\mathbf1_{\{|t|<d\}}/d$ casi por doquier, esto da un minorante para el primer miembro de (TresPesos).

## 2. El signo de la integral triple

Se sustituye $V_x$ en el segundo miembro de (TresPesos), se introduce una tercera muestra $z$ y se antisimetriza en $x,y$. El corchete se reemplaza por $g(x-y)+g(y-z)+g(z-x)$. Promediando las tres permutaciones cíclicas queda
$$
 \frac{\beta}3\mathbb E_*\iiint p_xp_yp_z\,
  [\bar A_\delta(x,y)+\bar A_\delta(y,z)+\bar A_\delta(z,x)]
  [g(x-y)+g(y-z)+g(z-x)]\,dx\,dy\,dz .
 \tag{Ciclo}
$$
Pasamos $\delta\downarrow0$ en el minorante y en (Ciclo), a $\alpha,\beta,d,N$ fijos. Así $Q$ se sustituye por $X$ y $A_\delta$ por $A$. En efecto $A_\delta\to A$ en $L^2_{\rm loc}(ds\,dt\,\mathbb P_*)$ por promedios de traslaciones y los pesos convergen puntualmente con dominación exponencial como en §1. Denotamos por $\bar A$ la nueva integral de los núcleos.

El producto de los dos corchetes es simétrico. Supongamos $x<y<z$. El corchete con $g$ es no positivo por subaditividad en los positivos, vale cero si $z-x\le d$ y vale $-1$ cuando ambos espacios consecutivos son al menos $d$. Cuando $z-x>d$, el primer corchete es no negativo. Para verlo, definimos
$$
 J(s,t,u)=A(s,t)+A(t,u)+A(u,s).
$$
Es alternante y por (Nucleo) vale al menos $v/2$ para casi todo $s<t<u$, casi seguramente. Integrando con tres muestras de $w_x,w_y,w_z$ y ordenándolas, el corchete de $\bar A$ es
$$
 \int_{s<t<u} J(s,t,u)
   \det\begin{pmatrix}w_x(s)&w_x(t)&w_x(u)\\
                       w_y(s)&w_y(t)&w_y(u)\\
                       w_z(s)&w_z(t)&w_z(u)\end{pmatrix}\,ds\,dt\,du .
$$
El determinante tiene el signo del de los indicadores de los tres intervalos. Las filas extremas tienen soportes disjuntos y ordenados, ya que $z-x>d>1$. Si alguna es cero el resultado es inmediato. De lo contrario al menos una de las filas extremas tiene una sola entrada uno, forzosamente en la primera columna si es la primera fila o en la última si es la última, salvo una columna entera nula. Al expandir, el menor de dos filas ordenadas y columnas ordenadas es no negativo. En efecto si existen los dos accesos cruzados entre intervalos y puntos, existen los dos directos. Esto prueba el signo. Si las tres ventanas están separadas, los puntos muestreados están ya ordenados y el primer corchete vale al menos $v/2$. No se ha usado positividad de todos los menores de tres intervalos superpuestos.

## 3. Estimación de concentración

Dado el perfil, tomamos tres centros independientes con densidad $p$, ahora construida desde $X$. Sean $P_2$ la probabilidad promediada de que los dos primeros estén a distancia menor que $d$, y $P_3$ la de que los tres se encuentren dos a dos a distancia al menos $d$. Del minorante del §1 y del mayorante de (Ciclo) del §2,
$$
 -\frac c{\beta d}P_2\le-\frac{\beta v}6 P_3,
 \qquad P_3\ge1-3P_2 .
$$
Por tanto
$$
             P_2\ge\left(3+\frac{6c}{v\beta^2d}\right)^{-1}.
 \tag{Cerca}
$$
Mandar $\alpha\to\infty$ a $N$ fijo da la misma cota para la densidad proporcional a $e^{\beta U(x)}$, por continuidad y convergencia acotada de las probabilidades. Tomando $\beta=1,d=2$ obtenemos $P_2\ge1/6$, ya que $0<c<1\le v$. Condicionalmente al perfil la probabilidad es a lo sumo $\min(1,4/Z_N)$. De aquí se puede tomar $C=48$, $\pi=1/12$ en (Pocos).

Para contar las celdas con un punto a distancia de altura $\le h$ del máximo se separan las que tocan las dos franjas de borde de longitud uno. Por cada celda restante elegimos uno de esos puntos $s$. Todos los centros en $[s-1,s]$ aportan al menos $e^{-h}$ al integrando de $Z_N$. Esos intervalos tienen superposición de multiplicidad a lo sumo tres. Se obtiene la conclusión con una constante absoluta, también cuando $N$ es pequeño.

**Alcance.** La probabilidad positiva en (Pocos) es uniforme en el ancho de la ventana. La proposición no afirma una cota superior para la esperanza de $Z_N$. En la aplicación a la presión se usa sólo el suceso de probabilidad positiva.

