# Control del coste angular de las dos ventanas

**Dictamen favorable para (CA1)–(CA10) de [coste_angular.md](coste_angular.md) v1.** No encontré una brecha matemática en el canal, el paso a dos fechas libres, la exclusión de accesos ni las zonas de transición. El caso de una holgura espacial nula a fecha inicial fija en §4 requiere efectivamente $\delta<1$ y la disponibilidad de fechas iniciales variables. En adenda aparte propongo la extensión de las dos estimaciones y de la fórmula explícita antes de conocer la curvatura clásica.

2026-12-15 07:37:13 -0300, Santiago de Chile. SHA-256 de la propuesta examinada `b229c0f6da39a2d1131e7a84ddd14a6b6495b90d2ddefe73615165441e2ff27c`. Revisión independiente de la formulación de revision_base. Participé en el antecedente de [146](../avances/146_cola_izquierda.md) v1 §2 y en insumos de la ganancia a escala fija. El examen de esa parte incluye autorrevisión.

BD clásico bilateral en la recta, adhesión lateral a la columna de llegada, mismos relojes de Poisson unitarios incluso al retornar. Ley ordinaria sin condicionar en el acceso. Precio en un compacto interior ampliado con su reflexión, toda la franja entre ambos y margen. Una elección determinista de precio, centro, nivel, duración, radio y fracción mínima, con constantes uniformes según el enunciado. Las fechas y posiciones examinadas dentro de cada ventana sí pueden escogerse al ver las marcas. En $E_1$ se permiten orígenes libres a la fecha cero. En $E_2$ ambas posiciones y ambas épocas son variables, con duración mínima $\delta T$, $0<\delta<1$ fija. Se conserva el valor $-\infty$ del núcleo sin acceso. La prueba no cambia a una maximización de la lectura con piso.

## 1. Cruce y cambios de precio

Usé [001](../avances/001_insercion.md) v2 §1, [002](../avances/002_afin.md) v2 §§1,4, [108](../avances/108_curvatura.md) v1 §1 y [109](../avances/109_exponentes.md) v1 §2. La reflexión preserva en ley el premio y refleja el centro y la dirección. Escribo $p=|q|$, $\alpha=c(p)$, $\Delta=v(p)-v(0)$, $U_r=g(r)-v(0)+pr$. Por (782), compactos y simetría, $\alpha\asymp p$, $\Delta\asymp p^2$ y $\Delta/\alpha\asymp p$ para $p>0$. La cuerda de $U_r$ da el piso de (CA3). La derivada $p-p_r$ asegura crecimiento. El caso $p=0$ admite directamente $r_0=0$ en la rama sin cruce, con $\Gamma=f(d)$.

Se cumple $W f(d)=d^3/T=z^3$. En cruce interior $F(r_0)=1/r_0\ge1$ da $A(r_0)\ge T^{3/5}$, útil para el redondeo. Si $r_{\min}>r_0$ el máximo de (CA1) queda en el borde izquierdo. En $r_{\min}=r_0$ coinciden ambas expresiones. Para la ruta de duración $L$ y desplazamiento $n$, al restar los dos centros se obtiene exactamente
$$
 Z_p-Z_{p_r}
     =-L[v(p)-g(r)-pr]+(p-p_r)(n-rL).
$$
El último término tiene módulo uniformemente acotado entre las puntas redondeadas. Por tanto $Z_{p_r}>-A(r)/2$ implica $Z_p>-d$ para los ensayos de §4. En $E_1$ el origen de esa ruta concreta es una de las ofertas de la recta.

## 2. El canal y el acceso verdadero

En §3 el dato (1067) de 146 v1 §2 es para el defecto de la lectura **con piso** en un tubo de radio $t^{2/3}$ entre las dos puntas, con desviación permitida del desplazamiento de orden $t^{2/3}$. Aquí esa desviación es a lo sumo uno. En $u\le t\le2u$, el radio más el error de redondeo cabe en $10 b^2$, y $t^{1/3}/b\le 2^{1/3}$. A menor parámetro el momento del defecto en el canal queda por tanto acotado. El techo determinista $Ct$ usa $|n_J-rt|\le1$, $t$ grande y el piso.

Si $k>u$, $s=ku/\lfloor u\rfloor$ pertenece a $[k,2k]$. En cualquier hijo de un corte binario de largo padre $t\le s$ todos los sitios entre las dos puntas se mantienen a distancia $\le rt/2+2$ de la recta, aún considerando las dos caras de los saltos. La conexión monótona usa esperas independientes en sitios sucesivos distintos. Por el margen $r\le1-\eta$ su fallo está acotado por $C e^{-ct}$, y si el desplazamiento es nulo basta la lista vacía. En la inducción de (CA7) el error cuesta $C e^{-ct+C c_2t/b}$ usando el techo del padre, y se multiplican momentos sin condicionar. Hay a lo sumo $s/u$ hojas. La unión de fallos se paga sólo para los bloques principales cuando se vuelve al núcleo sin piso. La misma construcción de acceso en el bloque entero queda en radio $2rk+2$.

Si $k\le u$, cada bloque es una hoja en (CA7). Los pasos de acceso de duración en $[P_0/2,P_0]$ con $P_0=\max(k,b^2)$ necesitan radio $\le rP_0+2$. El prefactor del fallo es $\le C k(b+1)$, absorbido por las dos cotas inferiores de $P_0$. No se exige que los máximos de bloque pasen por los cortes de ese certificado. En ambos casos la suma de los logaritmos de momentos es $\le C_2 k$ y $D/(kb)\ge\rho^{-2/3}$. Se fija $\rho$ después de esas constantes, el nivel de $D/T^{1/3}$ que asegura $k$ grande después de $\rho$, y $\epsilon$ pequeño para el umbral de $u$. Los niveles acotados usan [090](../avances/090_ganancia.md) v1 §1, (640), y [124](../avances/124_ventanas.md) v1 §1, (909), tomando primero la probabilidad positiva de ganancia y luego el nivel fijo del control de diámetro.

## 3. Los dos tiempos libres y las ventanas próximas al borde

Con $H_0=RW-2$ y $\lambda=\alpha-r$, la cota $r\ge r'_{\min}$ da $\lambda L\le2H_0$. El intervalo de valores de $x$ en el inicio $s$ tiene largo $2H_0-\lambda L$ y barre una distancia $\lambda(T-L)$ al recorrer los inicios admisibles. Si el largo fuera cero, el barrido seguiría valiendo $2H_0(1-\delta)/\delta$. En general la unión es un intervalo de largo al menos $2H_0\min(1,(1-\delta)/\delta)$. La constante puede degenerar en $\delta=1$. En $E_1$ sólo se usa la llegada y hay largo $2H_0$ directamente.

La perturbación de $r_{\min}$ es a lo sumo $4/L$. Se cobra como en (CA8) por $\Gamma\le\epsilon^{5/2}T$. Cada $x$ ensayado tiene su propia fecha determinista. Los canales son disjuntos en espacio-tiempo por separación de interceptos, incluso si varias fechas se solapan. El evento de éxito restringido permite omitir todas las marcas fuera del canal, pues sólo se usa la marca de la columna de llegada, incluida en el canal. La independencia es de los conjuntos deterministas de puntos de Poisson. El entero de canales da un piso $c_\delta RW/h$ aun si sólo se prueba uno. Por (CA5),
$$
 k/b^2\asymp_\delta F(r),\qquad
       k/(b^2+rk)\ge\tfrac12\min(k/b^2,1/r).
$$
En la zona de parámetro acotado $\Gamma\le F(r)\le C T^{-2/3}$ y basta el fallo estrictamente menor que uno por canal. Se obtiene el techo sin prefactor exterior.

## 4. Asociación, columnas silenciosas y transiciones

La asociación de sucesos decrecientes de [089](../avances/089_fijacion.md) v1 §5 permite multiplicar probabilidades incluso en ventanas que se superponen. En [141](../avances/141_deficit_simultaneo.md) v1 §2, (1019) acepta ambos tiempos libres y una sola punta acotada. Se puede soltar la penalización sin imponer restricción en la otra punta. La cuenta da
$$
   \frac{RW}{\sqrt{DT}}\frac{D^3}{T}
                     = RW f(D)
$$
para (CA9), ya que $D\le d$ y $R\ge1$ absorben el último intervalo. El precio es el de la consulta de (CA9) y la coordenada transversal se calcula a ese precio.

En la rama de §6 se tiene $1/\alpha\le\Gamma$ por (CA4). (907) con una punta acotada rige también en subintervalos cualesquiera, conserva la propiedad decreciente solicitada y en $Z_p>-d$ da el radio $C_JW$. Los $O(1+\sqrt z)$ fallos quedan absorbidos al fijar $J$ grande. El múltiplo de $L/4$ cabe entre $s+L/4$ y $t-L/4$ para toda duración $\ge L$. Las posiciones a los dos lados del intervalo silenciado quedan estrictamente separadas por la columna aun tras redondeo. Una ruta con retornos debe igualmente entrar en ella. La probabilidad de silencio se toma por celda y por época y se usa asociación también con el control de diámetro.

En §7 la condición $\alpha T\le K_\delta W$ asegura que una única ventana física cuesta $O_\delta(RW)$ en longitud. Si $j-i>m_0$, el mayor múltiplo de $m_0$ menor o igual que $j$ pertenece a $(i,j]$ y a la región silenciada, incluso para columnas negativas. Ninguna permanencia en una columna silenciosa ni el hecho de partir en ella invalida esta necesidad de ingreso. Cuando $r_{\min}>r_0$ la exclusión de accesos da el evento de $E_2$ con el verdadero $-\infty$. En la otra rama se usa (CA9) a precio cero y $Z_p=Z_0+p(j-i)-(t-s)\Delta$, con el límite superior $p m_0$ válido también para desplazamientos negativos. El coste de una columna extra, $T$, queda cubierto porque $r_0 L$ o $r_{\min}L$ es $\le K_\delta W$, y el redondeo es admisible por $r_0 L\ge\delta/\epsilon^{5/2}$. La elección $c_3<c_1$ deja el signo correcto en la igualdad de cierre de §7.

## 5. Las expresiones de §§8–9

En la zona $\alpha T\le c W$ se tiene $L\Delta\le d/2$ para $c$ suficientemente pequeño y se puede ensayar $r=0$. Para precio fijo no nulo el cociente $z^3/W=z^{5/2}T^{-2/3}$ diverge si $z=T^\gamma$ con $\gamma>4/15$. En la transición de §8.3, $p\asymp\sqrt z\,T^{-1/3}$ y $\alpha f(d)\asymp z^3/T$. Cuando $T\Delta=d$, $A(r_0)\asymp Tp r_0$ y la ecuación da $p^{5/2}T r_0^{7/2}\asymp1$. Se sigue $RW/r_0\asymp R z^{6/7}T^{5/7}$. Los cocientes frente a $RT$ y $Rz^3$ son, respectivamente, de órdenes $(z^3/T)^{2/7}$ y $(T/z^3)^{5/7}$.

En (CA10), $D_0 f(D_0)=pT$. Para $B\ge0$ en cruce, $A_0+B\ge cD_0$ y $A_0\le C D_0$ resultan directamente por monotonía al comparar $(A_0+B) f(A_0)$ con $pT$. Para $B<0$, $A_0>B_-$ y $A_0\ge cD_0$. El subcaso $A_0\ge2B_-$ implica $A_0\le C D_0$, suficiente para ambos términos. Si no hay cruce y $B_-<d/2$, se tiene $d+B_+\le C p^2 T$ y $p f(d)\le C$. Por eso $d f(d)\le C pT$, $d\le C D_0$ y $(D_0+B_+) f(d)\le C pT$. La expresión explícita respeta también la igualdad del umbral y la restricción de acceso.


---

# Adenda propuesta. Las dos ventanas antes de la curvatura clásica

Propongo la siguiente prueba, pendiente de control independiente. Se mantienen $E_1,E_2$, $L$, $r_{\min}$ y $A(r)$ de la fuente con un radio adaptado y un nivel físico $d$ que se precisan abajo. Se deduce el análogo de (CA2) **a todos los precios** y también el de (CA10). No se usan (782), (795), 124 ni 146. Además de la regla, la asociación y la simetría de los archivos anteriores, uso [088](../avances/088_duplicacion.md) v1 §6, (619)–(621), [091](../avances/091_tramos.md) v1 §1, (654), [090](../avances/090_ganancia.md) v1 §1, (640), [141](../avances/141_deficit_simultaneo.md) v1 §§1–2, (1019), y [148](../avances/148_cajas_ampliadas.md) v1 §§1–4, (1073)–(1074). Es suficiente la prueba de (640) de [140](../avances/140_ganancia_caja.md) v1 §4. En particular tampoco se presupone la ley de una entrada browniana.

## A. Unidades y fórmula

Escribo $\sigma_t(w)$ para la escala de altura a precio $w$, $c(w)=v'(w)$ y $U(w,h)=c(w+h)-c(w-h)$. No confundir $U(w,h)$ con $U_r=g(r)-v(0)+pr$. Para cada $0<D\le\epsilon T$ sean $h_w(D)>0$ y las magnitudes siguientes
$$
 \begin{aligned}
   D &= T h_w(D) U(w,h_w(D)),\\
   m_w(D)&=D h_w(D),\qquad
   W_w(D)=D/h_w(D),\qquad f_w(D)=D h_w(D)^3 .
 \end{aligned}
 \tag{AC1}
$$
Ponemos $f_w(0)=0$. La solución es única, y pequeña uniformemente para $\epsilon$ pequeño.

Con $m=m_w(D)$ y $b=1/h_w(D)$, (620) da exactamente
$$
    b=\sigma_{T/m}(w),\quad D=m b,\quad W_w(D)=m b^2,\quad
       f_w(D)=m/b^2,\quad W_w(D) f_w(D)=m^2.
 \tag{AC2}
$$
No hace falta que $m$ sea entero. Para $D=\sigma_T(w)$ se tiene $m=1$. Las funciones $m,W,f$ son crecientes en $D$, pues $W=T U(w,h)$. Si $0<a\le1$, $a h_w(D)\le h_w(aD)\le h_w(D)$, de donde
$$
 a^4 f_w(D)\le f_w(aD)\le a f_w(D).
 \tag{AC3}
$$
Asimismo si $|w'-w|\le C h_w(D)$, entonces $h_{w'}(D)\asymp_C h_w(D)$ por inclusión en ambos sentidos de intervalos ampliados, (619) y el factor $h$ en (AC1). Esto da comparabilidad de las demás unidades al **mismo** nivel $D$.

Tras reflexión $p=q\ge0$, $\alpha=c(p)$. Fijemos $\lambda_*>0$. El rango será
$$
               \lambda_* \sigma_T(p)\le d\le\epsilon T,
                  \qquad W\asymp W_p(d)
 \tag{AC4}
$$
con constantes de comparación fijas. Por ejemplo se puede tomar el radio angular
$$
   W=T\sup\{|r'-\alpha|:\ -1\le r'\le1,\
                 v(p)-g(r')-pr'\le d/T\},
$$
donde $r'$ en este supremo representa una velocidad de prueba, o el radio correspondiente a un solo lado de la característica. En efecto (621) a $h=h_p(d)$ da pérdidas comparables a $d/T$ a distancia $U(p,h)$, y por convexidad de la pérdida respecto de la velocidad se obtiene la comparación de radios. Es equivalente tomar $W=W_p(d)$.

Precisamente, para $R\ge1$, se usa el radio elegido $W$ en los dos sucesos de §1 de la fuente y se calcula con **ese valor** la restricción
$$
       r_{\min}=0\quad(E_1),\qquad
       r_{\min}=(\alpha-2RW/(\delta T))^+\quad(E_2).
$$
Reemplazar $W$ por otro radio comparable sólo en esta resta no está justificado. Se preservan $L=T$ o $\delta T$ respectivamente y $A(r)=d-L[v(p)-g(r)-pr]$, $0\le r\le\alpha$, $p_r=-g'(r)$. Sea
$$
 \begin{aligned}
  G &= \max_{r_{\min}\le r\le\alpha}
           \min\{f_{p_r}(A(r)^+),1/r\},\\
       e^{-C RW G}&\ \le\ \mathbb P(E)\ \le\ e^{-c RW G}.
 \end{aligned}
 \tag{AC5}
$$
La segunda línea es la afirmación. Rige con las uniformidades de la fuente, añadiendo las constantes de (AC4). Más abajo se da una expresión de $G$ sin maximizar. La función con subíndice móvil en (AC5) no se supone monótona.

La razón para elegir estas unidades es que una prueba a velocidad $r$ y déficit restante $D$ permite un fallo de orden $\exp(-c m_{p_r}(D))$ en una banda de ancho del orden de $b^2+r m_{p_r}(D)$. Se combinan el coste de premio y la posibilidad de cortar todo acceso haciendo que una columna quede sin marcas.

## B. Momentos dentro de una banda de ancho fijo durante las subdivisiones

Consideremos una recta $x+rt$, $0\le r\le\alpha$, y un intervalo de duración $s$ con extremos redondeados sobre ella. Se usa la misma regla determinista de redondeo en todos los cortes. Sea $w=p_r$, $B_s=\sigma_s(w)$, y fijemos una banda de radio $H\ge C_0 B_s^2$ alrededor de esa recta. Como siempre se conservan ambas caras de cada salto. Denotemos por $H_J$ el máximo físico restringido a la banda en el intervalo $J$ y por $n_J$ el desplazamiento entre las filas redondeadas. Sea
$$
        D_J=\big(s v(w)-w n_J-\max(0,H_J)\big)^+ .
$$
Vale para todo $l\ge1$ fijo
$$
               D_J\le C s,\qquad \|D_J\|_l\le C_l B_s
                         \quad (s\ge1).
 \tag{AC6}
$$
Extendemos $B_s$ por uno para duraciones bajo un umbral fijo.

Para probar la segunda cota, elijamos $0<\theta\le\Theta<1/2$ de (654). Para entero $j$ grande hasta $\lceil s/B_s\rceil$ cortemos en $j$ piezas iguales con puntas redondeadas y usemos (1074) en cada pieza con parámetro $a_j=\lceil j^{\theta/2}\rceil$. La duración elemental $s/(ja_j)$ tiende uniformemente a infinito al crecer $s$, pues $B_s\ge c s^\theta$. Las puntas distan de su eje transversal a lo sumo uno. En caso de éxito las óptimas de todas las piezas tienen diámetro transversal a lo sumo
$$
       C a_j B_{s/(ja_j)}^2
                 \le C' j^{-2\theta} a_j^{1-2\theta} B_s^2=o_j(B_s^2).
$$
Para $j$ grande el diámetro más una unidad cabe en la banda.

Concatenando, salvo fallo $\le Cj e^{-c a_j}$,
$$
      D_J\le C j a_j B_{s/(ja_j)}
                     \le C' j^{1-\theta} a_j^{1-\theta} B_s\le C'' j B_s .
$$
Aumentando $C''$ el último nivel cubre el máximo determinista. La cola es sumable a toda potencia, lo que prueba (AC6). El hecho de trabajar en una banda de radio $C_0 B_s^2$ se mantiene al subdividir sin cambiar el radio físico porque $B_t$ es creciente en $t$.

Sea ahora $P$ grande, fijo en el árbol de subdivisiones, y supongamos también $H\ge rP+2$. Defino una variable $D'_J\le D_J$ del siguiente modo. Elijo un entero $N$ fijo grande para que $B_{s/N}/B_s\le\gamma<1$ cuando $s$ es grande, por (654). Si $s\le P$ dejo $D'_J=D_J$. Si $s>P$, divido el intervalo en $N$ partes iguales y repito en cada una hasta longitudes en $(P/N,P]$. Exijo acceso en la banda entre las puntas redondeadas de **cada** hoja de esta partición. Si alguna falla, pongo $D'_J=0$, y en éxito dejo $D'_J=D_J$. En cualquier intervalo de duración $t\le P$ basta la ruta monótona entre las puntas, con fallo $\le C e^{-ct}$ por el margen de $r$ y el radio $rP+2$. En particular si $s\ge P$,
$$
   \mathbb P\{H_J=-\infty\ \text{o}\ D'_J\ne D_J\}
                            \le C(1+s/P)e^{-c'P}.
 \tag{AC7}
$$
Se paga el fallo de acceso a la escala $P$ antes de pedir la estimación exponencial. Un fallo a escala $B_s^2$ con pérdida posible de orden $s$ en el defecto con piso no se absorbe automáticamente por $e^{-c B_s^2}$ si no se conoce $s=O(B_s^3)$.

Para algún $\lambda>0$ independiente de $P$ vale
$$
                    \mathbb E e^{\lambda D'_J/B_s}\le2.
 \tag{AC8}
$$
Si $s>P$ se tiene en todas las muestras $D'_J\le\sum_{i=1}^N D'_{J_i}$ por la definición en las ramas de fallo y la concatenación en las demás. Si $s\le P$, la misma desigualdad rige fuera de un fallo de acceso de coste $C N e^{-cs/N}$ en las hijas. Son independientes las $N$ variables de las hijas respectivas. No hay condicionamiento. Para $X=D'_{J_i}/B_s$ la hipótesis inductiva da $\mathbb E e^{\lambda X/\gamma}\le2$ y (AC6) da $\|X\|_{1/(1-\gamma)}\le C$. Por Hölder,
$$
                 \mathbb E e^{\lambda X}
                   \le1+\lambda\mathbb E X e^{\lambda X}\le1+C'\lambda .
$$
El momento del padre es a lo sumo
$$
           (1+C'\lambda)^N+C N e^{-cs/N+C\lambda s/B_s}.
$$
Primero se fija un umbral de $s$ grande que acote el segundo término por $1/2$ para $0<\lambda\le1$. Luego se reduce $\lambda$ para que el primero quede en $3/2$ y para cubrir directamente la base acotada usando $D'_J\le Cs$. Este argumento, inspirado en (1076), prueba (AC8) para todos los intervalos y anclas deterministas. En $s\le P$ da el momento del defecto con piso sin supresión.

## C. Canal de duración total $L$

Para $w=p_r$ tomamos un nivel $D\le d$ con $m=m_w(D)$ mayor que una constante grande. En todas las aplicaciones $D$ será el déficit restante $A(r)$. Sean
$$
    k=\lfloor\rho m\rfloor,\qquad u=L/k,\qquad b=\sigma_u(w),
          \qquad H=C_2(b^2+r k).
$$

El radio $H$ se toma durante toda la duración, siempre alrededor de la misma recta $x+rt$. Las constantes de las estimaciones siguientes se obtienen para $u,k$ grandes, con $C_2$ suficientemente grande fijo, sin depender de $\rho$. Para $0<\rho<\delta/2$ y $k\ge\rho m/2$, por (654) y (AC2),
$$
          k b\le C \rho^{1-\Theta} D,\qquad
                  k/b^2\asymp_{\rho,\delta} f_w(D).
 \tag{AC9}
$$
El cociente de $u$ y $T/m$ está entre $\delta/\rho$ y $2/\rho$.

Si $k\le u$, en cada bloque de duración $u$ aplicamos (AC7)–(AC8) con $P=\max(k,b^2)\le u$. El radio cumple ambas exigencias. El fallo agregado de (AC7) es
$$
       \le C k(1+u/P)e^{-cP}\le e^{-c'k},
$$
pues $P\ge k$ y $P\ge b^2\ge c u^{2\theta}$. La suma de los $k$ defectos modificados tiene logaritmo del momento a parámetro $\lambda/b$ acotado por $C k$, por independencia. En éxito, los máximos verdaderos de los bloques se pueden concatenar y el defecto está acotado por esa suma.

Si $k>u$, partimos en $\lfloor u\rfloor$ bloques de duración $s\in[k,2k]$. Se toma $P=2k$. Hay acceso monótono con fallo $\le Ce^{-ct}$ en cada subintervalo determinista de largo $t\le s$ con sus puntas redondeadas. Bisequemos los bloques que excedan $2u$ hasta longitudes $t\in[u,2u]$. En esas hojas $B_t\le C b$, $H\ge C_0 B_t^2$ y $t\le P$, así que (AC8) da el momento del defecto con piso a parámetro $\lambda'/b$ para $\lambda'>0$ fijo suficientemente pequeño.

En un nodo de longitud $t>2u$ la suma del producto de los momentos de sus dos hijas y $C e^{-ct/2+C\lambda't/b}$ domina el momento del padre al mismo parámetro, por concatenación si ambas hijas tienen acceso y el techo $Ct$ en fallo. Basta así una constante por el producto. Hay $O(k)$ nodos en total, luego el logaritmo de momento de la suma de los defectos de bloques es $\le Ck$. El fallo de acceso en algún **bloque** cuesta $\le C u e^{-c k}\le e^{-c'k}$. Aquí se usa la inducción del defecto con piso para no pagar simultáneamente todos los accesos de las hojas.

En ambos casos, por (AC9) y Markov, el fallo de poder pagar menos de $D/2$ en la suma tiene probabilidad a lo sumo $\exp(C k-\lambda' D/(2b))\le e^{-k}$ fijando $\rho$ pequeño. Después fijamos el umbral para $m$ y reducimos $\epsilon$ para que $u$ sea grande. Así queda
$$
  \mathbb P\{\text{no hay ruta de las puntas en la banda con } Z_w>-D/2\}
                      \le e^{-c k}.
 \tag{AC10}
$$
Es una afirmación sobre la lectura restringida, con el verdadero criterio de acceso.

Si $m_w(D)$ está entre dos constantes positivas, basta una probabilidad positiva uniforme de obtener $Z_w>0$ en radio $C B_T(w)^2$. Esto sale de (640) a duración $L$ y (1074) en la misma duración con parámetro fijo suficientemente grande para que el fallo de diámetro sea menor que media probabilidad de ganancia. Tanto $B_L$ como la escala en ese nivel fijo son comparables con $B_T(w)$ por (654), con constantes según los parámetros ya fijados. En este caso $f_w(D)\asymp B_T(w)^{-2}$.

