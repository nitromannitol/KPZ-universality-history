# Diámetro y ocupación temporal de los núcleos en el anillo

**Identidades y cotas parciales bajo (CU).** Se distinguen la varianza que queda al promediar los extremos y la varianza media al dejarlos fijos. En la medida de las listas de inserción de [objetivo.md](objetivo.md) §36 se calculan por la longitud de una intersección y de una unión de intervalos, respectivamente. En un fallo esto restringe la parte de la proyección de la primera frecuencia de §38 que puede sostener el exceso. Las listas relevantes pueden cubrirse con pocos intervalos cortos incluso a escalas que disminuyen como potencias. El conjunto de intervalos depende de la lista de argumentos del núcleo.

## 1. Dos varianzas y una medida de listas

Se usa la ley ordinaria del anillo de período $P\ge2$, masa entera y pendiente $r=k/P$. Las alturas directas $h$ y la máscara traspuesta $b$ son independientes y tienen sus leyes estacionarias en gradientes, con torsiones $-k,k$, y son independientes de los relojes $\omega$ de la losa. Se anclan en un sitio fijo en los extremos exteriores. En la notación de [objetivo.md](objetivo.md) §§19 y 36 ponemos
$$
 \begin{aligned}
 X_s&=M(h(s),b),\qquad F_s=\mathbb E_\omega X_s,\\
 U(s)&=\mathbb E_{h,b}\operatorname{Var}_\omega X_s,\qquad
 I(s)=\operatorname{Var}_\omega \mathbb E_{h,b} X_s,\\
 C(s)&=\|F_s-\mathbb E_h F_s-\mathbb E_b F_s+
                                  \mathbb E_{h,b}F_s\|_2^2 .
 \end{aligned}
$$
Los anclajes no intervienen en estas tres funciones, pues sus contribuciones son sumandos dependientes sólo de cada extremo.

Para $l\ge1$, con $K_l$ el núcleo ordenado de (CambiarMarca), usamos la medida
$$
 d\mathfrak m_l(w)=\sum_{\mathbf i}|K_l(\mathbf i;w)|^2\,dw,\qquad
             \mathfrak m=\bigoplus_{l\ge1}\mathfrak m_l
$$
en listas de separaciones sucesivas $w=(w_1,\ldots,w_{l-1})$ positivas. Para $l=1$ esto significa una masa $c_0=V^2/P$ en la lista vacía, $V=v_P(r)$. Escribimos
$$
  t_1=0,\qquad t_j=\sum_{a<j}w_a,\qquad
  S_w=\{t_1,\ldots,t_l\},\qquad L(w)=t_l .
$$
Por (DosGrados) y (ContactoRuido),
$$
 \int d\mathfrak m=D_k,\qquad
 \int l\,d\mathfrak m=\mathbb E\sum_i p_i^2,\qquad
 \int d\mathfrak m_l=c_{l-1}.
$$
No se supone una interpretación de las listas como trayectorias óptimas del modelo ni como todas las marcas presentes en el intervalo. Las identidades siguientes valen a período fijo sin (CU).

**Proposición.** Con $A(s),B(s)$ de (EnergiaExtremos) y $s\ge0$,
$$
 \boxed{\begin{aligned}
 I(s)&=\int(s-L(w))^+\,d\mathfrak m,\\
 C(s)&=\int\sum_{a<l}(w_a-s)^+\,d\mathfrak m,\\
 A(s)&=D_k+\int\#\{a:w_a>s\}\,d\mathfrak m,\\
 U(s)&=sD_k+\int\sum_{a<l}\min(w_a,s)\,d\mathfrak m
               =sD_k+C(0)-C(s).
 \end{aligned}}
 \tag{IntervalosLista}
$$
En particular $U(s)$ integra la longitud de la unión de los intervalos $[t_i,t_i+s]$ e $I(s)$ la de su intersección. Además
$$
 \boxed{\begin{aligned}
   \mathfrak m\{L\le s\}&=I'_+(s),\\
   \int\sum_{a<l}\mathbf1_{\{w_a\in E\}}\,d\mathfrak m
                              &=\int_E B(s)\,ds
                         &&(E\subset(0,\infty)\text{ boreliano}),\\
   \int L\,d\mathfrak m&=C(0)=\int_0^\infty s B(s)\,ds.
 \end{aligned}}
 \tag{LongitudesLista}
$$

**Prueba.** En la proyección de $X_s$ sobre sus relojes interiores, el núcleo de una lista ordenada no vacía en $(0,s)$ es $K_l$ por (CambiarMarca), porque los extremos se integran en sus leyes ordinarias independientes. Se usan las identificaciones por Mecke y la isometría de §36, sin factorial al ordenar los tiempos. La primera coordenada temporal puede variar en un intervalo de longitud $(s-L(w))^+$. Esto prueba la identidad de $I$.

Para $C$ se toma la expansión en los dos semiejes de relojes que generan $h,b$. Por el doble centrado sólo quedan argumentos con al menos un punto de cada lado. Los núcleos son otra vez $K_l$ porque los anclajes aditivos de un único lado desaparecen en la diferencia mixta. Igual que en (GiroIntervalo) de §38.1, ahora sin promediar giros, si $a$ es el último punto de la izquierda hay una longitud $(w_a-s)^+$ para colocarlo. Esto da la fórmula de $C$ y prueba finitud del momento de $L$. Basta segunda norma de los rangos de alturas a período fijo.

Para $A$, $\nabla_i^h F_s$ es el predictor de $p_i$ en cero al revelar los relojes pasados y los posteriores a $s$, integrando los de $(0,s]$. En el término cuyo punto distinguido es el $a$-ésimo de la lista se impone $w_a>s$ si $a<l$. Para $a=l$ no hay restricción y el total correspondiente es $D_k$. Así se obtiene $A$, incluyendo $s=0$. Como por (EnergiaExtremos) se tiene $U(s)=\int_0^s A(u)\,du$ y $A'=-B$, las otras identidades se siguen por Tonelli, la continuidad absoluta de las medidas en los intervalos positivos y la derivada por la derecha para $I$. En la prueba del momento con $B$ no se necesita un decaimiento previo en $s$.

## 2. Cotas de varianza en el récord

En el resto de la nota suponemos (CU) y trabajamos bajo el **fallo** de la potencia $2<p\le3$, en los parámetros de [objetivo.md](objetivo.md) §§34.3 y 38.3. Fijados $2<p_-<p_0<p$ con la potencia $p_0$ disponible en la ampliación y el entero $J$ suficientemente grande, tenemos
$$
 H\to\infty,\quad c_* H^{p_0}\le t=o(H^p),\quad R=\sqrt{tH},\quad
 P=2\lceil J^{7/6}R/2\rceil,\quad r=k/P,\quad T=J\tau t.
$$
$k$ es el entero más cercano a $P\rho$, siendo $\rho$ la pendiente del récord, y $\tau>0$ es la constante de la excursión. Llamamos $c=v'(r)$. Las constantes que siguen pueden depender de $J$ y los otros parámetros fijos. Son uniformes en las pendientes consideradas para el récord suficientemente avanzado. No se presupone la cota de presión a potencia $p$.

En este régimen se cumple
$$
 \boxed{\displaystyle
 C(0)\le C_J H^2,\qquad
 U(s)\le C_J H^2(s/t)^{2/p}\qquad(t^{1/4}\le s\le t).}
 \tag{VarianzaLista}
$$
Damos el detalle del segundo control, una extensión al récord de (TiempoMascara) de [multilineas.md](multilineas.md) §18.1.

### 2.1. Estimaciones que se usan

En $t^{1/4}\le u\le t$ ponemos
$$
     b_u=H(u/t)^{1/p},\qquad B_u=\min(\sqrt u,b_u),
                \qquad R_u=\sqrt{uB_u}.
$$
Los insumos son los de [cruces.md](cruces.md) §§2–3 y [armonica_anillo.md](armonica_anillo.md) §2.

* La oscilación de $h_i+ri$ al tiempo ordinario tiene norma de cada orden finito $Q$ acotada por $C_{Q,J}H$. Basta aplicar la prueba de (Rango) de [cruces.md](cruces.md) §3 en duración $t$, pues $P\ge K R$ y $P/R=O_J(1)$. En efecto desde el máximo inicial se alcanzan todos los destinos con déficit simultáneo a escala $H$ en norma $Q$ salvo fallo menor que toda potencia inversa, por el árbol de (SimN) de [multilineas.md](multilineas.md) §12.2 en una ventana de ancho $O_J(R)$. Para los primeros desplazamientos de tolerancia $O_J(R_u)$ se aplica el ajuste de pendiente de [cruces.md](cruces.md) §2, que mantiene el mismo requisito $P\ge K R_u$ centrando el puente en su propia dirección. Los subtramos hasta el último nivel, de longitud al menos $t^{1/4}$, están en el margen de esa prueba. Las aristas del nivel $j$ tienen máximo de errores en norma $Q'$ a lo sumo $C_{Q',J}2^{j/Q'}H2^{-j/p}$ para $Q'>\max(Q,p)$.
  El costo final de acceso es $O(t^{1/4})=o(H)$. La cota superior viene del máximo desde la recta por (SuperiorArmonica), y en el fallo se absorbe la oscilación inicial multiplicada por la probabilidad condicional de fallo, usando la cota cruda de oscilación por la inicial más $(1+r^+)$ veces el conteo total de marcas. Esto da el control de momentos por estacionariedad. Se obtiene en particular la primera cota de (VarianzaLista) por proyección, pues se pueden restar del máximo en $C(0)$ las constantes de anclaje y el máximo con un perfil directo lineal.
* La diferencia de velocidades cumple $0\le v(r)-V\le C_J H/t$ por (BordesArmonica). El exceso positivo del premio inclinado en $r$ sobre $uv(r)$, maximizado en todos los caminos de la losa de duración $u$, tiene norma $Q$ a lo sumo $C_Q B_u\log(2+P/R_u)$ por (SuperiorArmonica). Esta última expresión es $O_{Q,J}(H)$ porque $R/R_u\le (t/u)^{3/4}$.
* Para un puente desde una fila dada con desplazamiento $n$ tal que $|n-cu|\le3$, el déficit respecto de $uv(r)-rn$ tiene norma $Q$ a lo sumo $C_Q B_u$ salvo fallo de probabilidad $\le C_D u^{-D}$ a cualquier orden fijo. Es (Ban) con los momentos de [cruces.md](cruces.md) §2 y sirve también condicionalmente si la fila inicial se elige antes de la losa. Se puede usar $P\ge K R_u$ en todo el rango.

### 2.2. Elevar el control a segunda norma

Para una máscara fija $b$ sea
$$
    Z_l(u)=\max_i(h_{i+l}(u)+rl+b_i)-uV,\qquad
    Z=Z_{\lfloor cs\rfloor}(s)-Z_0(0).
$$
No se reanclan las alturas en la evolución. Cada $Z_l(u)$ tiene la misma media, por traslación de los gradientes, su pendiente media $r$ y la velocidad $V$. En intervalos deterministas de duración $u\in[t^{1/4},t]$ se obtiene
$$
 \|(Z_l(v)-Z_{l+n}(v+u))^+\|_Q\le C_{Q,J}B_u,
                   \qquad |n-cu|\le3 .
 \tag{BajarLista}
$$
En efecto se conecta al ganador del primer máximo con el mismo índice de máscara al final usando el puente de §2.1 y $V\le v(r)$. En el fallo una vertical hasta el destino permite pagar a lo sumo $uV$ más la oscilación corregida al inicio del tramo. Los momentos altos de esa oscilación y la probabilidad condicional superpolinómica del fallo hacen despreciable esta contribución, puesto que $t\le u^4$. También se tiene $\|Z^+\|_Q\le C_{Q,J} H$ por la oscilación inicial y el exceso positivo del máximo de todos los caminos de duración $s$, sumando $s(v(r)-V)$.

Tomemos $0<\lambda<\min(1/4,(p-2)/3)$ y
$$
                   x_*=(t/s)^{1/(p-\lambda)}.
$$
Para $x_0\le x\le x_*$ con $x_0$ fijo grande se cumple
$$
             \mathbb P(Z> x b_s)\le C_J x^{-p+2\lambda}.
 \tag{ColaLista}
$$
En efecto ensayamos incrementos con la misma ley que $Z$ en $v=jL_*$, $1\le j$ y $v\le s_*-2L_*$, con
$$
      s_*=sx^{p-\lambda},\qquad L_*=3sx^\lambda .
$$
Los incrementos son $Z_{\lfloor cv\rfloor+\lfloor cs\rfloor}(v+s)-Z_{\lfloor cv\rfloor}(v)$, de igual ley por estacionariedad y traslación.
Las conexiones entre un fin y todo comienzo posterior, con la inicial y la terminal en $Z_{\lfloor cs_*\rfloor}(s_*)$, cumplen (BajarLista), pues sus duraciones están entre $s$ y $s_*\le t$ y los errores de desplazamiento son a lo sumo tres. Como $B_u\le b_{s_*}=b_s x^{1-\lambda/p}$, el exceso de la caída en cada conexión sobre $z/4$ con $z=x b_s$ tiene media a lo sumo $C_{Q,J}z x^{-\lambda Q/p}$. Se suman todas las $O(x^{2p})$ posibilidades, obteniendo una variable de media $O_J(z)$ al tomar $Q$ grande. Si hay $n$ éxitos, la diferencia total de extremo a extremo domina $nz-(n+1)z/4$ menos esa variable. Su media es cero, luego $\mathbb E n\le C_J$, lo que da (ColaLista).

Al integrar la cola hasta $x_*$ se obtiene un costo $O_J(b_s^2)$ en segunda media. Para $x>x_*$ usamos $\|Z^+\|_Q\le C_{Q,J}H$, con $Q>2p/\lambda$, y
$$
 H^Q(x_* b_s)^{2-Q}
      =b_s^2 x_*^{2-\lambda Q/p}\le b_s^2.
$$
Si $x_*<x_0$ ya se tiene $H\le C b_s$. El signo negativo se cubre directamente por (BajarLista). Esto da $\mathbb E Z^2\le C_J b_s^2$. Para pasar a $U(s)$ se fija la máscara y se toma como predictor del máximo final $\max_i(h_{i-\lfloor cs\rfloor}(0)-r\lfloor cs\rfloor+b_i)+sV$. Su error tiene la ley de $Z$ por traslación y se integra en $b$. Queda demostrado (VarianzaLista).

## 3. Diámetro y cantidad de celdas ocupadas

Llamamos $N_s(w)$ al número de celdas consecutivas de longitud $s$ que contienen puntos de $S_w$. Cualquier origen de malla sirve, incluso elegido en función de $w$. Para todo $s>0$,
$$
     N_s(w)\le \frac2s\left(s+\sum_{a<l}\min(w_a,s)\right).
$$
En efecto se puede elegir un punto de cada celda ocupada de una misma paridad y los intervalos de longitud $s$ desde esos puntos son disjuntos salvo extremos. Se aplica esto a las dos paridades. También
$$
 \#\{a:w_a>s\} \le N_s(w),\qquad
 \sum_{w_a\le s} w_a\le s+\sum_{a<l}\min(w_a,s).
$$
En el récord de §2, con $d_*=1-2/p$, obtenemos
$$
 \boxed{\begin{aligned}
  D_k&\asymp_J H^2/t,\\
  \mathfrak m\{L>At\}&\le C_J D_k/A && (A>0),\\
  \int N_s\,d\mathfrak m&\le C_J D_k(t/s)^{d_*}
                         &&(t^{1/4}\le s\le t),\\
  \int\sum_{w_a\le s} w_a\,d\mathfrak m
      &\le C_J t D_k(s/t)^{2/p} &&(t^{1/4}\le s\le t).
 \end{aligned}}
 \tag{OcupacionLista}
$$
Para la cota inferior de $D_k$ usamos (DosElevaciones) y (CorteGiro) de [objetivo.md](objetivo.md) §38 con todos los grados. La superior sale de $tD_k\le U(t)$. El resto es (IntervalosLista), (LongitudesLista) y (VarianzaLista). Además el diámetro tiene media comparable con $t$ en la medida de probabilidad $\mathfrak m/D_k$, pues (ListasSeparadas) da masa $\ge c_J D_k$ con $T<L\le3T$ tras retirar la proyección de giro por Jensen.

La última observación permite precisar la dimensión de la cobertura del conjunto de tiempos, sin una hipótesis de independencia de las separaciones. Para $\epsilon>0$ fijo,
$$
 \int\sup_{t^{1/4}\le s\le t}
           \big[(s/t)^{d_*+\epsilon} N_s(w)\big]\,d\mathfrak m
                          \le C_{J,\epsilon}D_k .
 \tag{MallasLista}
$$
Se aplica (OcupacionLista) en los $s=t2^{-j}$ del rango y se suma con pesos $2^{-\epsilon j}$. Entre tamaños consecutivos una celda de la escala mayor toca a lo sumo cuatro de la escala menor, también en el último tramo hasta $t^{1/4}$. El supremo puede reemplazarse por una mayorante medible con esas mallas diádicas.

La probabilidad $\mathfrak m/D_k$ induce una ley en los conjuntos finitos no vacíos $t^{-1} S_w$. Por el control de $L$ son ajustados para la distancia de Hausdorff de conjuntos compactos de $[0,\infty)$. En efecto todos contienen cero y los compactos no vacíos de $[0,A]$ forman un espacio compacto para esa distancia, por aproximación diagonal mediante mallas finitas. En cualquier ley límite los conjuntos tienen dimensión superior de caja a lo sumo $d_*$ casi seguramente. Para verlo se fija un número de niveles $j\le n$, con $s_j=2^{-j}$ en tiempos reescalados. El evento de ser cubierto a cada nivel por a lo sumo $C_*2^{j(d_*+\epsilon)}$ intervalos **cerrados** de largo $s_j$ es cerrado, pues en conjuntos convergentes se pueden elegir las cubiertas en un compacto común y extraer las posiciones de los extremos. Por (MallasLista) la probabilidad en la ley límite es al menos $1-C_{J,\epsilon}/C_*$, independientemente de $n$.
Se hace $n\to\infty$, después $C_*\to\infty$ y finalmente $\epsilon\to0$ por una sucesión. En particular la dimensión queda acotada por $1/3$ si se trabaja en un fallo de la potencia cúbica. Este límite está referido a las listas en la isometría y no a los tiempos de las marcas de un óptimo.

## 4. Restricciones simultáneas para la primera frecuencia

Para precisar la aplicación a §38.1 de la nota principal, sea $\zeta=\exp(2\pi{\rm i}/P)$ y consideremos sobre las filas la transformada unitaria
$$
  \widehat K_l(\theta;w)
       =P^{-l/2}\sum_{\mathbf i}
                 K_l(\mathbf i;w)\zeta^{-\sum_j \theta_j i_j},
       \qquad \theta\in(\mathbb Z/P)^l.
$$
Por invariancia ante traslación de todas las filas, sólo pueden aparecer términos con $\sum_j\theta_j=0$ módulo $P$. Definimos la medida $\mathfrak n$ en $(l,w,\theta)$ de densidad $|\widehat K_l(\theta;w)|^2$ respecto de conteo por Lebesgue, con marginal $\mathfrak m$ en $(l,w)$. Ponemos
$$
                  m_a(\theta)=\sum_{j>a}\theta_j .
$$
Entonces
$$
  \sum_{\mathbf i}|K_{l,a}^{(1)}(\mathbf i;w)|^2
    =\sum_{\theta:m_a(\theta)=-1}|\widehat K_l(\theta;w)|^2 .
$$
En efecto al usar la transformada inversa el promedio con $\zeta^d$ de las traslaciones posteriores sólo conserva esa clase, y se usa Parseval. Se pueden cambiar todos los signos por conjugación.

Para $T=J\tau t$ se define una medida en $(l,w,\theta,a,x)$ por
$$
 \begin{split}
 d\mathfrak q
    =\mathbf1_{\{a<l,\ m_a=-1\}}
     \mathbf1_{\{0\le x\le w_a-T,\ x+t_a\le T,\
                      w_a-T-x+L-t_{a+1}\le T\}}\,dx\,d\mathfrak n,
 \end{split}
$$
con suma en $a=1,\ldots,l-1$. La lista en los tiempos absolutos de la proyección se sitúa en $y_j=t_j-t_a-x$. Así $y_1,\ldots,y_a$ están en $[-T,0]$ y los restantes en $[T,2T]$. Por (GiroIntervalo) y (DosElevaciones),
$$
 \mathfrak q(\text{total})
      =\|\mathbb E[W(T;h,b)\mid\mathcal H_{T,T}]\|_2^2
      \ge c_J H^2 .
$$
Su marginal en $(l,w,\theta)$ está dominada por $2T\,\mathfrak n$, pues $L\le3T$ y sólo aportan $w_a>T$ salvo nulos. De este modo la misma cota de ocupación de §3 vale para $\mathfrak q/H^2$, incluso en las mallas de los tiempos absolutos $y_j$.

Por consiguiente, para $\epsilon>0$ fijo, una masa al menos $c'_J H^2$ de esta proyección verifica a la vez
$$
 \boxed{\begin{gathered}
 b_*\log P<l-1\le C_*t/H^2,\qquad L\le3T,\quad
                     w_a>T,\quad m_a=-1,\\
  \#\{\text{celdas de paso }s\text{ ocupadas por los }y_j\}
      \le C_{J,\epsilon}(t/s)^{d_*+\epsilon}
                         \qquad(t^{1/4}\le s\le t).
 \end{gathered}}
 \tag{FrecuenciaDispersa}
$$
Se usan las cotas de los grados retirados en §38.5, la comparación con $2T\,\mathfrak n$ y Markov en (MallasLista). Se pueden pedir todas las mallas a la vez. En particular, para llegar a (ArmonicaContacto), bastaría acotar la suma de (ListasSeparadas) **sólo** con esta condición extra sobre el soporte temporal, en las escalas del fallo. Se puede usar en ella $S_w$ en lugar de $y_j$ aumentando la constante.

Hay también una variante sin elegir las celdas en las listas. Para $t^{1/4}\le s\le t$ particionamos los dos intervalos exteriores de $\mathcal H_{T,T}$ por una malla de paso $s$, con celdas truncadas en los extremos. Cada celda se descarta con probabilidad $u$ independientemente de las otras y de todos los relojes. Sea $\mathcal H'$ la información que incluye el resultado de esas elecciones y los relojes en las celdas conservadas. Entonces
$$
 \boxed{\displaystyle
 0\le\|\mathbb E[W\mid\mathcal H_{T,T}]\|_2^2
       -\|\mathbb E[W\mid\mathcal H']\|_2^2
       \le C_J H^2\,u(t/s)^{d_*},\qquad W=W(T;h,b).}
 \tag{BorrarCeldas}
$$
En efecto condicionalmente a las elecciones se restringe el núcleo a las listas cuyos puntos están en las celdas conservadas. Una lista que toca $n$ celdas se pierde con probabilidad $1-(1-u)^n\le un$. Se aplica directamente (OcupacionLista), sin el $\epsilon$ que se pagó por el control simultáneo. Esta variante trata conjuntos de tiempos en que se ocultan **todas** las filas a la vez.

## 5. Frecuencias espaciales de las demás separaciones

Además del requisito sobre $m_a$ en (FrecuenciaDispersa), hay un control de la frecuencia en todos los otros intervalos. Escribimos
$$
   \xi=(p+1)/(2p),\qquad \nu=2/(p+1),\qquad
   |m|_P=\min_{j\in\mathbb Z}|m-jP|.
$$
Para $0<\lambda<2\nu$ se cumple
$$
 \boxed{\displaystyle
   \int\sum_{a<l}w_a
           (|m_a|_P\wedge t^{\xi/8})^\lambda\,d\mathfrak n
                        \le C_{J,\lambda} H^2 .}
 \tag{FrecuenciaTiempo}
$$
En particular se puede añadir a (FrecuenciaDispersa), reteniendo una fracción positiva del minorante,
$$
      |m_j|_P\le C_{J,\lambda}(t/w_j)^{1/\lambda}
               \quad\text{si}\quad w_j\ge t^{1-\lambda\xi/16},
               \qquad 1\le j<l .
 \tag{ModosGrandes}
$$
En efecto tras dividir la suma de (FrecuenciaTiempo) por $t$, su primera media bajo $\mathfrak q/H^2$ queda acotada. En el evento en que esa suma normalizada está acotada por una constante grande, para las separaciones indicadas el truncamiento no alcanza a activarse cuando el récord está avanzado.

### 5.1. Giro estático a escala del récord

La estimación necesaria es una variante de [multilineas.md](multilineas.md) §16. Para $1\le n\le t^{\xi/8}$ y $|d|\le P/n$ se tiene
$$
        \|M(h,\tau_d b)-M(h,b)\|_2
                              \le C_J H n^{-\nu}.
 \tag{VariacionLista}
$$
Sea $s=t n^{-1/\xi}$, de modo que $s\ge t^{7/8}$ y $b_s=H n^{-\nu}$. Con las definiciones de §2.2,
$$
           M(h,\tau_d b)=Z_{-d}(0).
$$
Se puede condicionar en $b$ al comparar los términos. Para la parte positiva de $Z_{-d}(0)-Z_0(0)$ basta controlar por $C_J b_s$ las dos normas
$$
        \|(Z_{\lfloor cs\rfloor}(s)-Z_0(0))^+\|_2,\qquad
        \|(Z_{-d}(0)-Z_{\lfloor cs\rfloor}(s))^+\|_2.
$$
La primera ya se probó en §2.2. Para la segunda se conecta al ganador inicial con su copia desplazada en $\lfloor cs\rfloor+d$ sitios. El desplazamiento difiere del característico en a lo sumo $1+P/n\le C_J\sqrt{s b_s}$. Se aplica (Ban) exactamente a la pendiente $r'$ con $v'(r')=(\lfloor cs\rfloor+d)/s$. Para detallar el margen,
$$
 |r'-r|\le C_J \sqrt{b_s/s}
    \le C_J\,t^{1/12}(t^{7/8})^{-1/3}
    \le C_J t^{-3/16}.
$$
En esta desigualdad se usa $b_s/s\le C t^{1/2-1/3}s^{1/3-1}$ por $p_0>2$ y $p\le3$. Así el ajuste entra en [cruces.md](cruces.md) §2 y se mantiene $P\ge K R_s$ para el puente centrado en la dirección corregida. El costo de volver a $r$ por (CU) es $O_J(s|r'-r|^2)=O_J(b_s)$. En el fallo se procede como en (BajarLista). Para el otro signo se usa la invariancia en rotaciones del perfil directo con $-d$. Esto prueba (VariacionLista).

### 5.2. Isometría y suma por coronas

Aplicamos la proyección mixta de §1 a la diferencia de máximos en (VariacionLista). Como en (GiroIntervalo), el traslado de las coordenadas posteriores del núcleo es por $-d$, ahora sin promediar el giro. Para las listas con $a$ puntos anteriores y $l-a$ posteriores el factor de Fourier es $\zeta^{-d m_a}-1$. El punto de corte tiene longitud disponible $w_a$. Por contracción,
$$
  \int\sum_{a<l}w_a\,|\zeta^{-d m_a}-1|^2\,d\mathfrak n
            \le C_J H^2 n^{-2\nu}\qquad(0\le d\le P/n).
$$
Al promediar en los enteros $0\le d\le\lfloor P/n\rfloor$, si $|m|_P\ge n$ el factor medio es al menos uno. En efecto el módulo de la media de las exponenciales es a lo sumo
$$
       \frac1{(\lfloor P/n\rfloor+1)|\sin(\pi m/P)|}
                          \le \frac{n}{2|m|_P}.
$$
Se obtiene por tanto
$$
   \int\sum_{a<l}w_a\mathbf1_{\{|m_a|_P\ge n\}}\,d\mathfrak n
                              \le C_J H^2 n^{-2\nu}.
$$
Multiplicamos por $n^\lambda$ y sumamos en los diádicos $n$ hasta $t^{\xi/8}$. Como $\lambda<2\nu$, esto prueba (FrecuenciaTiempo).

**Alcance.** Las listas pueden tener pocas celdas de tiempo ocupadas y frecuencias acumuladas acotadas en casi todo el tiempo, pero conservar grados altos por muchas inserciones muy juntas. La prueba restringe la parte de la primera frecuencia que requiere control. No establece una mejora en la potencia de presión.


## 6. La frecuencia total de un intervalo breve ocupado

**Resultado parcial.** La cota de frecuencias en separaciones largas de §5 va en el otro sentido para las frecuencias que entran en un intervalo corto ocupado por la lista. La restricción incluye intervalos con muchos puntos y el caso de frecuencia total cero. Usamos una potencia de presión disponible $p_0>2$ en la ampliación y un exponente $a>2(p_0+1)/(p_0-1)$.

En el régimen de §4, para cualquier intervalo determinista $B$ de longitud $s>0$ contenido en uno de los dos intervalos exteriores de la proyección de §38.1, definimos
$$
          \Theta_B=\sum_{j:y_j\in B}\theta_j .
$$
Entonces, con $D_P=\log(2P)$ en este apartado y $L\ge0$,
$$
 \boxed{\displaystyle
 \mathfrak q\{B\cap\{y_j\}\ne\varnothing,\ |\Theta_B|_P\le L\}
        \le C_K \frac{s(1+L)}P(1+s)^a D_P^{2a+2}.}
 \tag{ModoBreve}
$$
Aquí $\{y_j\}$ designa el conjunto de todos los tiempos de la lista. La estimación vale para la medida de §4 a cualquier $P,T$ sin suponer fallo y sin usar la cota inferior de la proyección.

### 6.1. Un conteo con el peso de las respuestas

En el par ordinario e independiente $h,b$, sean $m_i=h_i+b_i$, $M=\max_i m_i$, $p_i=M(\Phi_i h,b)-M(h,b)$, $f_i=1+(h_{i-1}-h_i)^+$. Para $z\ge D_P^2$ se cumple
$$
  \mathbb E\left[\#\{i:m_i\ge M-z\}\sum_i p_i\right]
                      \le C_K D_P (1+z)^a.
 \tag{PesoBreve}
$$

En efecto para $\lambda=1/(1+z)$ y $J_\lambda=\sum_i e^{\lambda(m_i-M)}$, por (CuentaAfin) de [afinidad.md](afinidad.md) §8 y suma por franjas de ancho $1+z$ se tiene $\mathbb E J_\lambda\le C_K(1+z)^a$. Aplicando el generador en $h$ a $J_\lambda$ con la máscara fija y luego integrando en la máscara,
$$
 \mathbb E J_\lambda\sum_i\frac{1-e^{-\lambda p_i}}{\lambda}
  =\mathbb E\sum_i e^{\lambda(m_i+f_i-p_i-M)}
                   \frac{1-e^{-\lambda f_i}}{\lambda}.
$$
Salvo probabilidad $O(P^{-20})$ todos los $f_i$ son menores que $C_*D_P$, por (ExpN) de [multilineas.md](multilineas.md) §10. En ese evento el lado izquierdo dentro de la media domina $c_* J_\lambda\sum_i p_i$ y el derecho se acota por $C D_P J_\lambda$. En la excepción el integrando derecho cuesta a lo sumo $\sum_i f_i$ y el producto que se quiere acotar a lo sumo $P\sum_i f_i$. Por Cauchy–Schwarz su aporte es acotado. Esto da (PesoBreve) pues los sitios a costo $\le z$ aportan al menos $e^{-1}$ a $J_\lambda$.

### 6.2. Un bloque de relojes trasladado con los mismos extremos

Tomemos ahora $X_s=M(h(s),b)$ de §1. Dada una realización de los relojes de la losa, $\rho_d$ traslada sus filas por $d$ lugares, conservando los perfiles exteriores. Escribimos $X_s^d$ para el valor con estos relojes y a tiempo $u\in(0,s)$ calculamos en esa realización los perfiles $h^d,b^d$ en el corte, por evolución directa y traspuesta. En ellos se denotan $p_i^d$ los aumentos del máximo.

Para cada $u$ y $d$, los perfiles son ordinarios e independientes, por lo que salvo probabilidad $O(P^{-20})$ todas las amplitudes $p_i^d$ simultáneamente en $i,d$ están acotadas por $C D_P$ y todos los gradientes de los perfiles en los dos extremos originales tienen módulo $\le C D_P$. Se usa (ExpN) en ambos perfiles y se observa que los gradientes de la máscara son acotados por la suma de dos módulos de gradientes del reflejado. Podemos pedir además que en cada camino de la losa se cobren a lo sumo $C(s+D_P)$ marcas. En efecto por unión sobre posición inicial y palabras de $n$ decisiones se tiene costo $\le P 2^n\mathbb P(\mathrm{Pois}(s)\ge n)$ para la existencia de un camino que cobra $n$ marcas, como en [premio_espacial.md](premio_espacial.md) §1, usando Markov fuerte aunque se vuelva a una fila. Los giros sólo cambian los nombres de las filas.

Así cada altura en el corte está a distancia $\le C(s+D_P)D_P$ de su altura en la misma fila en el extremo original respectivo. Basta comparar con la vertical y acotar las diferencias de entrada telescopando gradientes en el levantamiento. En el evento de estas cotas, si $p_i^d>0$ entonces $i$ es candidato a costo $\le z=C(1+s)D_P^2$ en el corte de **cada** realización trasladada, aumentando $C$ una vez. En efecto en la propia lo es a costo $\le C D_P$, y cada máximo y cada candidato cambian en a lo sumo $O((s+D_P)D_P)$.

Para $j\in\mathbb Z/P$ sea $\Pi_j$ la media de los giros de los relojes de la losa con pesos $\zeta^{jd}$. La diferencia por inserción en $(i,u)$ de $\Pi_j X_s$ es $P^{-1}\sum_d\zeta^{jd}p_{i+d}^d$. Para cada $d'$ fijo denotemos por $C^{d'}$ la cantidad de candidatos en su corte a costo $z$. Entonces en el evento anterior
$$
            \sum_d p_{i+d}^d\le C D_P C^{d'}
$$
por la condición necesaria y porque $i+d$ recorre todos los sitios. Por tanto
$$
 \sum_i|\Delta_{i,u}\Pi_j X_s|^2
   \le \frac{C D_P}{P^2}\sum_{d'} C^{d'}\sum_i p_{i+d'}^{d'} .
$$
Se aplica (PesoBreve) en cada sumando. En la excepción se usa Jensen en los giros y Cauchy–Schwarz con los cuartos momentos de las amplitudes en cada realización, de modo que su costo en media es $O(P^{-9})$. Integrando en $u$ y usando la desigualdad de Poincaré de Poisson en los relojes de la losa a extremos fijos, que se obtiene por ponderación de cada masa por su grado como en (CostosGrados) de la nota principal, resulta
$$
   \mathbb E_{h,b}\operatorname{Var}_\omega(\Pi_j X_s)
         \le C_K \frac{s}{P}(1+s)^a D_P^{2a+2}.
 \tag{ProyectarBreve}
$$
Para variables complejas se usa el módulo al cuadrado.

### 6.3. Aplicación a la proyección del giro

En la expansión de $\mathbb E[W\mid\mathcal H_{T,T}]$, conservar los grados positivos en el intervalo $B$ es restar el promedio en todos los relojes de $B$. Denotemos la operación por $\mathcal D_B$. Promediar rotaciones espaciales de esos relojes con los pesos anteriores proyecta además en la frecuencia total $\Theta_B$ con el signo correspondiente, pues cada argumento situado en $B$ se traslada por la misma cantidad. Estas operaciones conmutan con el giro de todos los relojes posteriores a $T$ y con la proyección en $\mathcal H_{T,T}$. Los anclajes pueden elegirse en $-T,2T$ con evolución hasta los cortes en cero y $T$, ya que en el giro de la máscara se anulan los términos aditivos.

En detalle, para cada giro $d$ de la máscara se evalúa primero el máximo con sus marcas centrales sin promediar, evolucionando desde los dos extremos exteriores y trasladando por $-d$ los relojes del último intervalo y el perfil de su frontera final con la corrección de torsión. Al trasponer hacia $B$ las marcas a su derecha y propagar las anteriores queda exactamente la función $X_s$ de §6.2 con dos perfiles de borde ordinarios e independientes entre sí y de los relojes de $B$. Estos últimos pueden estar rotados por $-d$, lo que conmuta con $\mathcal D_B$ y con sus propias rotaciones. Los perfiles de borde pueden tener constantes aditivas que sólo dependen del exterior de $B$, eliminadas por $\mathcal D_B$. Al promediar en los relojes centrales y condicionar en $\mathcal H_{T,T}$ se usan contracciones en segunda norma. Por Jensen para el promedio con pesos de módulo uno sobre los $d$, (ProyectarBreve) vale también para la segunda norma al cuadrado de cada frecuencia de $\mathcal D_B\mathbb E[W\mid\mathcal H_{T,T}]$. Por isometría y suma en a lo sumo $1+2L$ frecuencias se demuestra (ModoBreve).

Aquí la elección del signo en la transformada es irrelevante al reunir $|\Theta_B|_P\le L$. En (GiroIntervalo) el núcleo físico es el conjugado de $K_{l,a}^{(1)}$ y conjugando se invierten todas las frecuencias a la vez.

En particular sean $\gamma,\eta>0$ con $a\gamma+\eta<1/2$. En el fallo se puede añadir a (FrecuenciaDispersa) la condición de que **cada celda ocupada** en una partición determinista de los intervalos exteriores en celdas de duración $\le P^\gamma$ tenga frecuencia total de módulo cíclico $>P^\eta$. La masa retirada es, por suma,
$$
 \le C_K T P^{-1+\eta+a\gamma}(\log(2P))^{2a+2}=o_J(H^2),
$$
usando $t/H^2\le\sqrt R$ y $P\asymp_J R$. Se puede tomar a la vez una familia de $O(\log P)$ particiones deterministas. La primera frecuencia a ambos lados del intervalo central requiere entonces cancelaciones entre bloques ocupados distintos. La cota no excluye tales cancelaciones.

