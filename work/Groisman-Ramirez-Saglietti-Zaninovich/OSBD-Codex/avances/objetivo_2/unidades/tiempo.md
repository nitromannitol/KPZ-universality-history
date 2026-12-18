# Una discrepancia rara en el corte temporal

## 1. Transporte con costo relativo

Bajo (CU), en el equilibrio ordinario de la recta y para pendientes $\rho,\rho+\delta$ en un compacto interior, escribimos $h^-,h^+$ respectivamente para las dos alturas, con nivel fijado en el sitio cero a tiempo cero. Sea
$$
 \begin{gathered}
     D_i(s)=h^-_i(s)-h^+_i(s),\qquad c=v'(\rho),\qquad
     s_n=\sqrt{\chi(\rho)n/2},\quad l=\delta n/(2s_n),\\
     r=\rho+\delta/2,\qquad
       Y^\pm(i,s)=h_i^\pm(s)-h_0^\pm(0)+ri-v(r)s .
 \end{gathered}
$$
En esta nota $n\ge1$ es entero, $0<l\le A$ con $A$ fijo. Las constantes son locales uniformes en la pendiente y admiten dependencia de $A$. No se pone cota inferior a $\delta$.

Sea $B\ge2$ fijo y sea $E$ la presencia de una discrepancia espacial a tiempo cero en $[-Bn,Bn]$. Dados $0<\epsilon<1/12$ y $p>0$, hay un evento bueno cuyo complemento intersectado con $E$ cuesta $\le C_{B,p,\epsilon} l n^{-p}$. En el evento bueno, para todos los enteros $|i|\le Bn$ y reales $0\le s\le Bn/c$,
$$
  \begin{aligned}
    D_{\lfloor i-cs-w\rfloor}(0)&\le D_i(s)
                            \le D_{\lceil i-cs+w\rceil}(0),\\
    |Y^\pm(i,s)-Y^\pm(j,0)|&\le C n^{1/3+\epsilon}
                        \qquad(|j-i+cs|\le w),\qquad
                             w=n^{2/3+\epsilon}.
  \end{aligned}
 \tag{TransporteRaro}
$$
Se toma $n$ suficientemente grande. Son lecturas crudas y las cotas valen también para límites temporales por izquierda, ampliando el margen de la primera si hace falta en redondeos. El evento se construye con margen estricto para evitar esa ampliación.

El punto delicado es que una excepción absoluta de costo $n^{-p}$ puede ser mucho más probable que $E$. Emplearemos (Raro) y (Corto) de [bloque §1](../bloque.md). Si una prueba de fallo $F$ depende sólo de los relojes desde $-t$ en adelante, $t$ suficientemente grande y determinista, estas estimaciones dan
$$
           \mathbb P(E\cap F)
            \le C_B\, l\sqrt{\mathbb P(F)}
                      \sqrt{1+(t^{2/3}+\delta t)/n}.
 \tag{PruebaRara}
$$
En efecto la condición exigida dado el pasado hasta $-t$ es la probabilidad ordinaria de la prueba, y el bloque de $E$ se escribe con sus dos puntas enteras. Para un suceso de los relojes del futuro desde cero basta independencia y $\mathbb P(E)\le C_B l$.

## 2. Orígenes y oscilación de la entrada

Primero miramos todos los tiempos físicos enteros $n^{1/6}\le m\le Bn/c+1$. Para las dos pendientes y cada fila indicada, a tiempo cero todos los orígenes de óptimos hacia $(i,m)$ están en $i-cm\pm w/4$ con el costo requerido. En efecto usamos (HaciaAtras) de [celdas §3](../celdas.md) desde el destino con duración inicial $m$ y radio
$$
                   a_0=\epsilon_1 n^{\epsilon/2}m^{2/3}.
$$
La constante $\epsilon_1>0$ se toma fija y $a_0/m\to0$ uniformemente pues $\epsilon/2<1/18$. La corrección de centro es $O(\delta m)=O_A(\sqrt n)$ en toda la caja. Cada infracción se cubre por pruebas de los relojes desde $m-2^{k+1}m$ con costos $\le C_q (2^{k/12}n^{\epsilon/2})^{-q}$, $k\ge0$, de orden arbitrario. Usando (PruebaRara) con $t=2^{k+1}m$ la raíz final de esa cota cuesta a lo sumo $C_{A,B}2^{k/2}$. Podemos sumar en $k$ y en la lista de $O_B(n^2)$ consultas eligiendo $q$ grande. Para tiempos enteros menores basta el cono de Poisson de [espera §3](../saltos/espera.md), que desde cada fila tiene radio $\le 3 n^{1/6}$ para todos esos tiempos, con excepción exponencial en $n^{1/6}$ independiente de $E$. Por (Entre) de [transporte §1](../paisaje/transporte.md) y monotonía de $D$ en tiempo se obtiene la primera cota de (TransporteRaro).

Pedimos además que en $|j|\le(2B+3)n$ el perfil $Y^\pm(j,0)$ oscile a lo sumo $C n^{1/3+\epsilon}$ entre cualesquiera dos filas a distancia $\le 3w+5$. Usamos (Oscilación) de [celdas §3](../celdas.md) en ventanas de longitud $L=\lceil 8w\rceil$ con parámetro $z=n^{\epsilon/2}$. Se usan $O_B(n)$ ventanas con centros enteros que cubren todas esas parejas. La corrección del centrado por la pendiente de cada perfil a $r$ cuesta $O(\delta w)$, menor que el umbral. Las pruebas de fallo se miden en los últimos $t=2^{k+1} z L^{3/2}$ con costos $\le C_q z^{-q}2^{-kq}$. En (PruebaRara) el último factor se acota por $C_B n^2 2^{k/2}$, suficiente para la suma. Esto da la oscilación anunciada.

## 3. Alturas

Para los tiempos enteros $m\ge n^{1/6}$ de §2 usamos el piso desde $j_0=i-\lfloor cm\rfloor$ y el techo de origen libre
$$
       W_m^i(r)=\max_j\{H_{0,m}(j,i)+r(i-j)\}.
$$
Uniformemente en la lista, con costo $\le C_p n^{-p}$ para cada $p$ y usando sólo el futuro,
$$
  -C n^{1/3+\epsilon}
      \le H_{0,m}(j_0,i)+r(i-j_0)-m v(r)
      \le W_m^i(r)-m v(r)\le C n^{1/3+\epsilon}.
$$
Para el techo usamos (UC) de [coeficiente §1](../coeficiente.md) con parámetro $n^{-1/3}$. Para el piso usamos [F, (Pu)](../../../notas/F/OSBD_Bernstein_apertura.md) a potencia tres en la característica de $\rho$, con sus momentos de todo orden y la excepción de falta de acceso exponencial en $m$. En (Pu) se usa (PresionFinal) con constante $M$ fija y parámetro mínimo $b=\kappa n^{-1/3}$, donde $\kappa$ se toma pequeño para que $M m b^3\le1$ en toda la lista, con margen de velocidad fijo en un compacto ampliado. El cambio a $r$ cuesta $O(1+m\delta^2)$ por (CU). Para tiempos menores sólo necesitamos el techo y el piso vertical de premio no negativo, a costo en el centrado de $O(n^{1/6})$. En el máximo de cada equilibrio comparamos los valores $Y^\pm(j,0)$ de los orígenes óptimos y del piso con el de la fila consultada, usando §2. Así se obtiene la cota de alturas a tiempos enteros, con margen para mover $j$ unas pocas filas. Se pasa a tiempos reales por monotonía de las alturas sin centrar y costo acotado de la corrección temporal. Esto demuestra (TransporteRaro).

## 4. Sustituir la presencia de una discrepancia

Sea $t>0$, $n=\lfloor ct\rfloor\ge1$, $l$ como antes. Comparemos los dos eventos
$$
   E_n=\{D_n(0)>D_0(0)\},\qquad
   F_t=\{D_n(t)<D_n(0)\}.
$$
El primero dice que hay masa en $(0,n]$ a tiempo cero. El segundo pide el primer envío discrepante en la fila $n$ antes de $t$ o en $t$. Para $0<\epsilon<1/12$,
$$
            \mathbb P(E_n\mathbin{\triangle}F_t)
                   \le C_{A,\epsilon} l\,n^{-1/3+\epsilon}.
 \tag{MismaPresencia}
$$
En efecto fijemos $B$ grande. Fuera del evento $E$ de §1 la contribución de $F_t$ es exponencialmente pequeña con el factor $l$. Como en [espera §3](../saltos/espera.md), si hay un evento debe haber masa a la entrada en $(n-P_t,n]$, con $P_t$ Poisson independiente de la entrada. Fuera de $E$ se requiere $P_t>Bn$, por lo cual basta por (Corto)
$$
       C\delta\,\mathbb E[\sqrt{P_t}\,\mathbf1_{\{P_t>Bn\}}]
                                          \le C_B l e^{-d_B n}.
$$
Tomamos $B>4/\inf c$ con el ínfimo en el compacto. Dentro de $E$ aplicamos (TransporteRaro). Para $m=\lceil w\rceil+3<n/2$ y $n$ grande queda
$$
       \{D_n(0)>D_m(0)\}\ \subset\ F_t\
                     \subset\ \{D_n(0)>D_{-m}(0)\}
$$
al restringir los tres sucesos al éxito de la banda. La misma inclusión vale para $E_n$. Así, con $p_j=\mathbb P(E_j)$ para el par de pendientes y manteniendo el significado espacial de $E_j$, el costo se acota por
$$
    C l n^{-2}+p_{n+m}-p_{n-m}\le C l n^{-2}+C m\delta/\sqrt n.
$$
Se usaron la concavidad discreta por [Palm](../palm.md) y (Corto), que acotan cada incremento desde $n-m$ por $p_{n-m}/(n-m)$. Esto prueba (MismaPresencia) para $n$ grande, y para $n$ acotado basta (Corto) y la misma cota con el cono sin restricción.

Por traslación la probabilidad de $F_t$ es $\mathbb P(\mathcal T_\delta\le t)$ de [transporte](../paisaje/transporte.md). Para $N=2\chi/\delta^2$ y $1\le t\le A N/c$ obtenemos, con $\Lambda_t=\exp((\log(2+t))^{1/40})$ y algún $e>0$,
$$
  \left|\mathbb P(\mathcal T_\delta\le t)-
                     \left(1-S_0(ct/N)\right)\right|
            \le C_A \sqrt{ct/N}\,\Lambda_t^{-e}.
 \tag{TiempoRelativo}
$$
En efecto se usa (AtomoRelativo) de [uniforme](uniforme.md) con la cota adecuada para $l$. Pasar de $n$ a $ct$ en $S_0$ cuesta a lo sumo $C/\sqrt{n N}$ cuando $n\ge1$ por la derivada de (Cola). Para $t$ acotado, incluso si $n=0$, basta la cota superior con el cono y $1-S_0(x)\le C\sqrt x$. Se puede tomar el mismo $e$ para los dos tipos de esperas en el rango escrito. La constante es local uniforme en $\rho$.

El uso de la diferencia de dos probabilidades anidadas en (MismaPresencia) evita pagar la probabilidad de una masa en un intervalo aislado de ancho $w$, que sólo daría una ganancia de orden $(w/n)^{1/2}$.
