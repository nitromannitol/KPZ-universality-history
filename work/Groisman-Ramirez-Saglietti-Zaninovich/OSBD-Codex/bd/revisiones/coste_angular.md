# Coste del déficit simultáneo en una ventana a cualquier precio interior

15 de diciembre de 2026, Santiago. Versión 1. Propuesta de prueba y autorrevisión, pendiente de un control independiente. Separa del dictamen de [147 v1 §§1–4](../avances/147_ventana_plano.md) una extensión de (1071)–(1072). La idea de ensanchar la banda según la velocidad y el número de piezas cuando éste no supera la duración de cada pieza proviene del coordinador.

## 1. Fórmula

BD bilateral clásico en la recta, con adhesión lateral, relojes Poisson independientes de tasa uno y ley ordinaria. Se conserva cada reloj al retornar. En $(s,t]$ una ruta puede esperar, cobrar uno por una marca en su columna, o saltar a un vecino a precio cero al sonar la columna de llegada. Puede omitir marcas. Usamos [001 v2 §1](../avances/001_insercion.md) y [002 v2 §1](../avances/002_afin.md). Para una ruta de $i$ a $j$ con premio físico $P$ sea
$$
 Z_q=P+q(j-i)-(t-s)v(q).
$$
Denotamos el máximo por $Z^*_{q;s,t}(i,j)$, igual a $-\infty$ sin acceso. Para la recta inicial $-qi$ se tiene $W_T(q;y)-Tv(q)=\max_i Z^*_{q;0,T}(i,y)$. El precio $q$ recorre un compacto de pendientes interiores. Lo ampliamos dentro del interior para incluir su reflexión, el intervalo entre ambos y un margen. Pongamos
$$
 \chi=v'(q),\qquad p=|q|,\qquad \alpha=|\chi|,\qquad
 d=zT^{1/3},\qquad W=\sqrt{dT},\qquad \xi(i,s)=i-\chi s.
$$
Dados $0<\delta<1$ fijo, $R\ge1$ y centro real $a$, consideremos los dos sucesos
$$
 E_1=\left\{\max_{|y-a|\le RW}(W_T(q;y)-Tv(q))\le-d\right\},
 \qquad
 E_2=\left\{\sup_{\mathcal V} Z^*_{q;s,t}(i,j)\le-d\right\},
$$
donde $\mathcal V$ pide $0\le s<t\le T$, $t-s\ge\delta T$ y $|\xi(i,s)-a|,|\xi(j,t)-a|\le RW$. En ambos casos son consultas en los mismos relojes. La medibilidad sigue agotando los conos finitos y separando por las marcas como en [124 v1 §1](../avances/124_ventanas.md).

Cada suceso $E$ usa un par de parámetros
$$
 (L,r_{\min})=
 \begin{cases}
 (T,0)& E=E_1,\\
 (\delta T,(\alpha-2RW/(\delta T))^+)& E=E_2.
 \end{cases}
$$
Con $1/0=+\infty$ definimos
$$
 \begin{aligned}
 A(r)&=d-L[v(p)-g(r)-pr],\qquad 0\le r\le\alpha,\\
 f(D)&=(D^+)^{5/2}/T^{3/2},\qquad F(r)=f(A(r)),\\
 \Gamma&=\max_{r_{\min}\le r\le\alpha}\min\{F(r),1/r\}.
 \end{aligned}
 \tag{CA1}
$$
**Afirmación.** Hay $\epsilon,c,C>0$ y $T_0$ según el compacto y $\delta$ tales que, para $T\ge T_0$, $1\le z\le\epsilon T^{2/3}$,
$$
      \exp(-C RW\Gamma)\ \le\ \mathbb P(E)\ \le\ \exp(-c RW\Gamma).
 \tag{CA2}
$$
Para $E_1$ no interviene $\delta$. Las constantes son uniformes en todos los datos deterministas, incluso $R$ que puede crecer. La estimación es para cada elección de los datos por separado. Determina el orden del logaritmo de la probabilidad. No identifica su coeficiente asintótico.

La velocidad $r$ ensayada en (CA1) tiene dos efectos. Al apartarse de la característica se reduce la cantidad de déficit que hace falta imponer. En cambio se pueden ensayar más recorridos independientes si cada uno necesita menos espacio transversal para garantizar acceso. Cuando la velocidad mínima de la segunda consulta impide acercarse a cero, es posible excluir incluso todos los accesos a un coste comparable. La optimización tiene una sola variable y se reduce a un cruce.

## 2. El cruce y el precio en cada dirección

Por reflexión suponemos $q=p\ge0$, $\chi=\alpha$. Se refleja también el centro $a$ si correspondía. Por [108 v1 §1](../avances/108_curvatura.md), (782), y [109 v1 §2](../avances/109_exponentes.md), (793)–(795), se tiene $\alpha\le1-\eta$ con $\eta>0$, $g(0)=v(0)$, $\alpha\asymp p$, $\Delta=v(p)-v(0)\asymp p^2$. Para $0\le r\le\alpha$ la pendiente $p_r=-g'(r)$ pertenece a $[0,p]$ y satisface
$$
 v'(p_r)=r,\qquad v(p_r)=g(r)+p_r r .
$$
La diferencia $U(r)=g(r)-v(0)+pr$ es cóncava, con $U(0)=0$ y $U(\alpha)=\Delta$. Luego, con una constante positiva uniforme $c_1$,
$$
              c_1pr\le U(r)\le pr,\qquad
              A(r)=d-L\Delta+L U(r).
 \tag{CA3}
$$
La primera desigualdad se obtiene por la cuerda si $\alpha>0$ y es trivial si $\alpha=0$. La segunda usa la simetría y concavidad de $g$. Como $U'(r)=p-p_r\ge0$, $F$ es continua no decreciente, $A(\alpha)=d$ y $W F(\alpha)=z^3$.

Si $\alpha F(\alpha)\le1$, tomamos $r_0=\alpha$ y $\Gamma=F(\alpha)$. Si $\alpha F(\alpha)>1$, hay un único $r_0\in(0,\alpha)$ con $r_0F(r_0)=1$, pues $rF(r)$ es estrictamente creciente desde que es positivo. En este caso
$$
              \Gamma=1/\max(r_0,r_{\min}).
 \tag{CA4}
$$

En ambos casos $A(r_0)\ge T^{1/3}$, pues en el cruce $F(r_0)=1/r_0\ge1$ da incluso $A(r_0)\ge T^{3/5}$. Además
$$
       \Gamma\le F(\alpha)\le\epsilon^{5/2}T,\qquad
       RW\Gamma\ge R\min(z^3,W/\alpha)\ge R.
$$

## 3. Un canal móvil con fallo exponencial

Usamos [146 v1 §2](../avances/146_cola_izquierda.md), (1067), para el momento exponencial local, y probamos aquí la cota de acceso a la precisión necesaria. Fijemos $0\le r\le\alpha$, una recta espacial $x+rt$, un intervalo determinista de duración $L$ y las dos puntas redondeadas al entero más próximo sobre esa recta, con una convención fija. Sea $T^{1/3}\le D\le d$.

Para $D/T^{1/3}$ mayor que una constante fija grande, elegimos
$$
       k=\lfloor\rho D^{3/2}/\sqrt L\rfloor,\qquad
       u=L/k,\qquad b=u^{1/3},\qquad
       h=10(b^2+r k).
 \tag{CA5}
$$
La constante $\rho>0$ se fijará pequeña antes de elegir el umbral para $D/T^{1/3}$. Así $k$ es grande y $k\ge\rho D^{3/2}/(2\sqrt L)$. Reduciendo luego $\epsilon$ tenemos $u$ y $b$ suficientemente grandes ya que $k/L\le\rho(d/L)^{3/2}$. En el canal $|i-x-rt|\le h$ se exige conservar ambas caras de cada salto. Probaremos
$$
 \mathbb P\{\text{no hay ruta en el canal entre esas puntas con } Z_{p_r}>-D/2\}\le e^{-c k}.
 \tag{CA6}
$$

Dividimos la duración en $N=\min(k,\lfloor u\rfloor)$ bloques iguales de largo $s=L/N$, con puntas redondeadas en todos los cortes. Si $k\le u$, vale $s=u$. Si $k>u$, vale $k\le s\le2k$. En un bloque o subbloque $J$ de largo $t\ge u$ tomemos el máximo físico restringido $H_J$ entre sus puntas redondeadas y pongamos, con $n_J$ su desplazamiento,
$$
        D_J=\big(t v(p_r)-p_r n_J-\max(0,H_J)\big)^+ .
$$
Siempre $D_J\le Ct$. Para cada bloque principal tendremos con constantes fijas
$$
           \log\mathbb E e^{c_2 D_J/b}\le C_2 s/u .
 \tag{CA7}
$$
En efecto, se biseca todo bloque de largo $t>2u$ con el mismo redondeo de la recta. Para las hojas de largo $t\in[u,2u]$, $|n_J-rt|\le1$ y el tubo con radio $t^{2/3}$ alrededor de la cuerda redondeada está dentro del canal, pues $t^{2/3}+1\le 2b^2+1$. Restringir el máximo a ese tubo sólo aumenta el defecto. Se aplica (1067) con $A_0=1$ y $c_2$ pequeño para dar una constante al logaritmo del momento de cada hoja.

Sólo hay divisiones si $k>u$. En cada hijo de largo $t/2$ hay acceso dentro del canal salvo fallo de probabilidad $\le C e^{-c t}$. En efecto, el desplazamiento absoluto es $\le rt/2+1$, con $r\le1-\eta$. La ruta dirigida siempre hacia el otro extremo espera las marcas sucesivas de sitios vecinos distintos. El tiempo requerido para sus saltos tiene ley de suma de ese número de exponenciales independientes unitarias. La cola de exceder $t/2$ es exponencial por el margen de velocidad, y para desplazamiento nulo basta esperar.

La espera antes o después de los saltos se mantiene en el canal ya que todo el segmento entre los extremos redondeados queda a distancia $\le rt/2+2\le rk+2$ de la línea en cada instante del hijo.

En acceso de ambos hijos se tiene $D_J\le D_{J_1}+D_{J_2}$ por concatenación y aditividad de los términos de centrado. En caso contrario usamos la cota determinista. Con $M(J)=\mathbb E e^{c_2 D_J/b}$ resulta
$$
 M(J)\le M(J_1)M(J_2)+C e^{-ct+C c_2 t/b}
                         \le C' M(J_1)M(J_2).
$$
Aquí los hijos son independientes sin condicionar, $M\ge1$ y $b$ es grande. Hay a lo sumo $s/u$ hojas y menos de $2s/u$ nodos. Esto prueba (CA7).

Sumando ahora los $N$ defectos de los bloques principales, independientes en tiempo, obtenemos
$$
 \mathbb P\left\{\sum_J D_J\ge D/2\right\}
                 \le\exp\{C_2 k-c_2 D/(2b)\}\le e^{-k}.
$$
En la última desigualdad se usa $D/(kb)=D/(k^{2/3}L^{1/3})\ge\rho^{-2/3}$ y se fija $\rho$ pequeño. Las constantes de (CA7) se obtuvieron antes de esta elección.

Falta eliminar el piso artificial en los **bloques principales**. Si $k>u$, la ruta monótona en cada uno de ellos cabe en el canal porque $rs+2\le2rk+2$. La probabilidad de algún fallo es $\le C N e^{-c s}\le e^{-c' k}$ para $k$ grande.

Si $k\le u$, tomamos $P_0=\max(k,b^2)\le u$ y en cada bloque hacemos $\lceil u/P_0\rceil\le b+1$ pasos iguales de duración entre $P_0/2$ y $P_0$. Redondeamos en cada corte. Los recorridos monótonos dentro de cada paso están a distancia $\le rP_0+2\le rk+b^2+2$ de la recta y dan acceso en todos los bloques salvo probabilidad
$$
        C k (b+1)e^{-c P_0}\le e^{-c' k}.
$$
Se absorbió el prefactor usando $P_0\ge k$ y $P_0\ge b^2$. Estos pasos sirven sólo de certificados de acceso. El máximo empleado en el momento exponencial permite todas las rutas del canal, incluidos retornos. Al tener acceso en todos los bloques, concatenar los respectivos máximos genuinos da premio corregido $\ge-\sum_J D_J$. Esto prueba (CA6) sin usar independencia entre el certificado y el premio.

Para $1\le D/T^{1/3}$ hasta el umbral anterior inclusive basta un canal de radio $h=C_3 T^{2/3}$ y una probabilidad de éxito positiva uniforme. En efecto, por [090 v1 §1](../avances/090_ganancia.md), (640), y (795), a precio $p_r$ las puntas redondeadas tienen $Z^*_{p_r}>0$ con probabilidad $\ge p_0>0$. Se trasladan a la primera punta y se usa $|n_J-rL|\le1$. Por (909) de 124 con un nivel fijo suficientemente grande, toda óptima está en el canal salvo fallo de probabilidad $\le p_0/2$, fijando $C_3$ grande. El éxito con $Z_{p_r}>0$ en el canal tiene así probabilidad $\ge p_0/2$.

## 4. El techo de probabilidad y las fechas libres

Para dejar margen al redondeo, usamos $r'_{\min}=0$ en $E_1$ y $r'_{\min}=(\alpha-(2RW-4)/L)^+$ en $E_2$. Elegimos $r=\max(r_0,r'_{\min})$. Entonces $r\le\alpha$ para $T$ grande y
$$
  A(r)\ge T^{1/3},\qquad F(r)\ge\Gamma,\qquad
                 r\le\Gamma^{-1}+4/L\le C_\delta\Gamma^{-1}.
 \tag{CA8}
$$
Para la última cota basta $\Gamma\le\epsilon^{5/2}T$ y $L\ge\delta T$, tomando la misma convención de constantes sin $\delta$ en $E_1$.

Buscamos rectas $x+rt$ que durante un intervalo de duración $L$ unan puntas de prueba válidas. En $E_1$ basta $|x+rT-a|\le RW-2$ y se parte a tiempo cero. En $E_2$, pongamos $H_0=RW-2$ y $\lambda=\alpha-r\ge0$. Para la salida a tiempo $s$ las dos puntas antes del redondeo tienen la holgura requerida si
$$
      a-H_0+\lambda(s+L)\le x\le a+H_0+\lambda s .
$$
Este intervalo no es vacío porque $\lambda L\le2H_0$. Cuando $s$ recorre $[0,T-L]$, la unión es un intervalo de longitud
$$
      2H_0+\lambda(T-2L)
          \ \ge\ 2H_0\min\{1,(1-\delta)/\delta\}.
$$
Esto vale incluso si para cada $s$ sólo quedaba un punto. La disponibilidad de fechas distintas evita perder la cantidad de canales cerca de la restricción geométrica de velocidad. Para cada $x$ que vayamos a usar se elige antes de muestrear una fecha admisible, por ejemplo la primera. En ambos casos hay así un intervalo de orden al menos $RW$ para elegir $x$.

Pongamos $D=A(r)$. Para cualquier ruta entre las puntas redondeadas, con desplazamiento $n$, rige
$$
 Z_p= Z_{p_r}-L[v(p)-g(r)-pr]+(p-p_r)(n-rL).
$$
Como $|n-rL|\le1$ y $D\ge T^{1/3}$, el suceso $E$ obliga a que en **cada** canal ensayado no haya una ruta con $Z_{p_r}>-D/2$, para $T$ grande. Efectivamente en $E_1$ la oferta desde un origen concreto está acotada por el máximo afín. En $E_2$ ambas puntas redondeadas son admisibles.

Con separación $3h$ en $x$ caben al menos $c_\delta RW/h$ canales, tomando uno si el intervalo es corto. Los canales son conjuntos disjuntos de $\mathbb Z\times[0,T]$ porque todas las rectas son paralelas. Pueden solaparse sus proyecciones sobre el eje temporal. El éxito restringido utiliza sólo los puntos de Poisson del canal. Esto vale también para saltos laterales porque basta la marca en la columna de llegada. Por independencia de las restricciones a conjuntos deterministas disjuntos, en el caso grande de §3,
$$
   \mathbb P(E)\le \exp\left\{-c RW\frac{k}{b^2+rk}\right\}
                          \le\exp\{-c' RW\Gamma\}.
$$
En efecto
$$
       k/b^2=k^{5/3}/L^{2/3}\asymp_\delta D^{5/2}/T^{3/2}=F(r)
$$
y $k/(b^2+rk)\ge\tfrac12\min(k/b^2,1/r)$. Basta (CA8). En el caso acotado, $F(r)\le C T^{-2/3}$ y la probabilidad de fallo por canal es a lo sumo $1-p_0/2$, lo que da el mismo techo con otras constantes.

## 5. El piso por déficit en todas las rutas

Todos los sucesos que usaremos para construir el piso son decrecientes por adición de marcas. Las rutas viejas siguen disponibles con sus antiguos premios y diámetros. Por asociación de Poisson, [089 v1 §5](../avances/089_fijacion.md), podemos intersectar sucesos con una cota inferior dada por el producto de sus probabilidades. Esto no requiere ninguna separación entre las regiones donde se toman los máximos.

Para un precio auxiliar $w$ en el compacto ampliado, un intervalo determinista $I$ de largo $\le C_* RW$ y $T^{1/3}\le D\le d$ tenemos
$$
 \mathbb P\left\{\text{toda ruta en }[0,T]\text{ de duración }\ge L\text{ con }j-v'(w)t\in I\text{ cumple } Z_w\le-D\right\}
                  \ge\exp\{-C RW f(D)\}.
 \tag{CA9}
$$
En efecto cubrimos $I$ con $\le C RW/\sqrt{DT}$ intervalos de radio $\sqrt{DT}$. Usamos aquí $RW\ge\sqrt{DT}$. En [141 v1 §2](../avances/141_deficit_simultaneo.md), (1019), tomamos $k'=\lceil D^{3/2}/\sqrt T\rceil$, $u'=T/k'$. Por (795),
$$
       k'\sigma_{u'}(w)\asymp D,\qquad
       k'\sigma_{u'}(w)^2\asymp\sqrt{DT}.
$$
Se escogen constantes fijas de nivel y radio que cubran los parámetros pedidos, usando duración mínima $T/2$ para $E_1$ y $\delta T$ para $E_2$. Se reduce $\epsilon$ para que $k'$ sea admisible y $u'$ grande. Cada intervalo cuesta a lo sumo $C(k')^2\le C' D^3/T$ en logaritmo negativo. La asociación da (CA9).

En el caso $\alpha F(\alpha)\le1$, elegimos $w=p,D=d$ y un intervalo de radio $RW$ centrado en $a-\alpha T$ para $E_1$, en $a$ para $E_2$. Esto concluye el piso, pues $f(d)=\Gamma$. Resta el caso de cruce de (CA4).

## 6. Columnas sin marcas durante intervalos cortos

Supongamos $\alpha T\ge K_\delta W$ con $K_\delta$ fijo grande a elegir. Cubrimos el intervalo de llegadas transversales del final de §5 por a lo sumo $2R$ celdas de radio $W$. En cada una de centro $a'$ hay un suceso decreciente de probabilidad al menos $1/2$ en el cual toda ruta con llegada en ella y $Z_p>-d$ se mantiene en
$$
           |i-a'-\alpha t|\le C_4 W
$$
durante toda su duración. En efecto se cubre la celda con $\le C(1+\sqrt z)$ ventanas de radio $T^{2/3}$ y se pide sólo (907) de 124 en todas ellas con parámetro $m=J z^{3/2}$. Su fallo cuesta $\le C(1+\sqrt z)e^{-cJ z^{3/2}}\le1/2$ fijando $J$ grande y reduciendo luego $\epsilon$ para garantizar $m\le c_0 T$. En (907) la restricción $Z_p>-d$ implica un diámetro en coordenada transversal de a lo sumo
$$
              C(T/m)^{1/3}(T^{1/3}m^{2/3}+d)\le C_J W.
$$
Se incluye el radio de la celda en $C_4$. Sólo se pidió el techo para todas las rutas, que es decreciente incluso al restringir la condición de llegada a ventanas que se solapan.

Para cada fecha $\theta$ múltiplo de $L/4$ en $[L/4,T-L/4]$ imponemos además que la columna más próxima a $a'+\alpha\theta$ no tenga marcas durante $(\theta-\ell,\theta+\ell]$, donde
$$
       \ell=(C_4+3)W/\alpha\le L/4
$$
al fijar $K_\delta$ grande. Cada intervalo de duración al menos $L$ contiene uno de estos intervalos completos, buscando $\theta$ a distancia $\ge L/4$ de ambos extremos. Una ruta confinada como arriba estaría estrictamente a la izquierda de la columna en $\theta-\ell$ y estrictamente a su derecha en $\theta+\ell$. Como sólo puede pasar de una posición a la otra saltando a la columna al sonar ésta, resulta imposible. Los retornos no alteran la obligación de entrar al menos una vez.

Hay $O_\delta(1)$ fechas y el coste de silenciar cada columna es $2\ell$ en logaritmo negativo. Por asociación con el techo y entre todas las celdas resulta
$$
           \mathbb P(E)\ge e^{-C RW/\alpha}
                        \ge e^{-C RW\Gamma},
$$
usando $W/\alpha\ge1$ y (CA4). La condición $\alpha T\ge K_\delta W$ puede incluir una ventana espacial mucho mayor que $\alpha T$, pues se trabaja celda a celda.

## 7. Columnas sin marcas durante la losa completa

Resta (CA4) con $\alpha T\le K_\delta W$. Las llegadas **físicas** de todas las consultas de $E$ caen ahora en un intervalo $I$ de largo $\le C_\delta RW$. Para $E_1$ se usa $[a-RW,a+RW]$, para $E_2$ basta $[a-RW,a+RW+\alpha T]$.

Para un entero $m_0\ge1$, silenciamos en $(0,T]$ las columnas múltiplos de $m_0$ que están en $I$ o hasta una separación $m_0$ a su izquierda. Esto cuesta a lo sumo $CT(1+RW/m_0)$ en logaritmo negativo. Toda ruta con llegada $j\in I$ debe tener $j-i\le m_0$. En efecto, si $j-i>m_0$ hay una columna silenciada en $(i,j]$ que debe recibir un salto. Este argumento no prohíbe partir en una columna sin marcas ni esperar allí.

En todo el caso de cruce, $r_0=1/F(r_0)\ge1/(\epsilon^{5/2}T)$ y $r_0 L\ge\delta/\epsilon^{5/2}$. Así el redondeo de un múltiplo fijo de $r_0 L$ no afecta las comparaciones siguientes, reduciendo $\epsilon$.

* Si $r_{\min}>r_0$, necesariamente se trata de $E_2$. Cada consulta admisible tiene $j-i\ge\alpha L-2RW=r_{\min}L$. Basta $m_0=\lfloor r_{\min}L/2\rfloor$. Quedan excluidos todos los accesos, así que $E_2$ se cumple por la convención genuina $-\infty$. Como $r_{\min}L\le\alpha T\le K_\delta W$, el coste es $\le C_\delta RW/r_{\min}=C_\delta RW\Gamma$.
* Si $r_{\min}\le r_0$, tomamos $m_0=\lfloor c_3 r_0 L\rfloor$ con $0<c_3<c_1$ de (CA3). El coste es $\le C_\delta RW/r_0$ por $r_0 L\le K_\delta W$. Intersectamos con (CA9) a precio **cero** en el mismo $I$ y con nivel $D=A(r_0)\in[T^{1/3},d]$. El coste adicional queda acotado por $C_\delta RW F(r_0)=C_\delta RW/r_0$.

En el segundo caso, por asociación se suman ambos costes como cota superior. En la intersección toda ruta de prueba cumple
$$
 \begin{aligned}
       Z_p &= Z_0+p(j-i)-(t-s)\Delta\\
           &\le -A(r_0)+c_3 p r_0 L-L\Delta\\
           &= -d-L U(r_0)+c_3 p r_0 L\le-d .
 \end{aligned}
$$
La última desigualdad usa (CA3). Incluso un desplazamiento arbitrariamente negativo satisface el requisito. Por (CA4) esto concluye la prueba de (CA2), también cuando $r_{\min}=r_0$.

## 8. Regímenes y comparación con la ventana vertical

1. Si $\alpha T\le cW$ para $c$ pequeño, $L\Delta\le d/2$ y $r_{\min}=0$. Ensayar $r=0$ en (CA1) da $\Gamma\asymp f(d)$ y se recupera el coste $R z^3$ de 147. También se obtiene exactamente $RW\Gamma=Rz^3$ cuando $\alpha f(d)\le1$, a cualquier precio. Para $\alpha=0$ se aplica la misma fórmula.
2. A todo precio, el ensayo $r=\alpha$ da $\mathbb P(E)\le\exp\{-cR\min(z^3,W/\alpha)\}$. Si $\alpha T\ge K_\delta W$, esta cota es del orden correcto en el exponente, combinando §§5–6. Para un precio fijo no nulo y $z=T^\gamma$ con $4/15<\gamma<2/3$, el coste es de orden $R\sqrt z\,T^{2/3}$ con constantes que aquí pueden depender del precio. Como $\sqrt z\,T^{2/3}=o(z^3)$, esto refuta una prolongación cúbica sin restricción angular.

3. En la transición hay más información que el mínimo del punto anterior. Para $E_1$, elijamos $p$ con $T\Delta=d$ y $T^{1/3}\ll z\ll T^{2/3}$, entendiendo ambas separaciones en sentido asintótico de cociente tendiendo a cero. Esta elección existe y es única cerca de cero por (782) y la simetría, tomando $p>0$. Entonces $p\asymp\sqrt z\,T^{-1/3}$ y $\alpha F(\alpha)\asymp z^3/T\to\infty$. En el cruce, $A(r_0)=T U(r_0)\asymp Tp r_0$ por (CA3), luego
$$
      r_0\asymp p^{-5/7}T^{-2/7},\qquad
      RW\Gamma\asymp R z^{6/7}T^{5/7}.
$$
Este coste es asintóticamente mayor que $R W/\alpha\asymp RT$ y menor que $R z^3$.

## 9. Una forma explícita equivalente

También se puede prescindir de la optimización de (CA1) conservando constantes uniformes. Para $p>0$ ponemos
$$
  B=L\Delta-d,\qquad B_+=\max(B,0),\quad B_-=\max(-B,0),
  \qquad D_0=(p^2T^5)^{1/7}.
$$
Entonces
$$
 \Gamma\asymp
    \min\left\{f(d),\,\frac1{r_{\min}},\, f(B_-)+\frac{pT}{B_++D_0}\right\}.
 \tag{CA10}
$$
La precisión de $B=L\Delta-d$ es relevante. Reemplazar $\Delta$ por un múltiplo arbitrario de $p^2$ al calcular esa diferencia puede cambiar el orden.

Para verificar (CA10), obsérvese $D_0 f(D_0)=pT$. Si hay cruce, $A_0=A(r_0)>0$ satisface
$$
       (A_0+B) f(A_0)\asymp pT,
$$
ya que $A_0+B=L U(r_0)\asymp pT r_0$. Para $B\ge0$, se deduce $A_0\le C D_0$ y $A_0+B\ge c D_0$, sustituyendo sucesivamente el menor y el mayor de los dos argumentos en el producto. Así $A_0+B\asymp D_0+B$ y $f(A_0)\asymp pT/(D_0+B)$. Para $B<0$, $A_0>B_-$ y $A_0\ge c D_0$. Si $A_0\ge2B_-$ se tiene $A_0\le C D_0$ por la misma ecuación. Por tanto $A_0\asymp B_-+D_0$ y $f(A_0)\asymp f(B_-)+pT/D_0$. Ambos casos dan (CA10) por (CA4), pues $f(A_0)\le f(d)$.

Sin cruce $\alpha f(d)\le1$ y $\Gamma=f(d)\le1/r_{\min}$. Si $B_-\ge d/2$ resulta $f(B_-)\ge c f(d)$. En el caso restante $d\le2L\Delta\le C p^2T$ y $B_+\le C p^2T$. Como $p f(d)\le C$, se obtiene $(d+B_+) f(d)\le C pT$. Luego $d\le C D_0$ por $D_0 f(D_0)=pT$, y así $(D_0+B_+) f(d)\le C' pT$. Esto verifica el último caso de (CA10).

