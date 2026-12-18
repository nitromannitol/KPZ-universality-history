# Retiradas hasta la escala del grupo y orden 71 sobre 30

**15 de diciembre de 2026. Objetivo A.** En todas las alturas se retiran por etapas las visitas de un extremo. En alturas bajas y alrededor del cruce $H=\ell$ entran los precios de cambio de [408]–[411]. Para alturas grandes la retirada por etapas da espacio suficiente para usar el precio de la duración sin segunda malla en las restas.

## 1. Enunciado

Para la forma física por fila de [56], las tres constantes explícitas de [161, §1] y $T(\ell,U)$ de [265, (1)], uniformemente en los intervalos deterministas $U$ de esa nota y para todo $\epsilon>0$,
$$
 \boxed{\begin{aligned}
    g_3(\ell)&=\ell+2\sqrt\ell-\kappa/\ell
                               +b_P/\ell^{3/2}-c_{\rm fis}/\ell^2,\\
    |g(\ell)-g_3(\ell)|+|T(\ell,U)|
                      &\le C_\epsilon\ell^{-71/30+\epsilon}.
 \end{aligned}}                                                      \tag{1}
$$
En la altura y en las tres cartas del campo, con la pendiente aproximada de [115] cuando corresponde, basta $0<a<43/53$ fijo. Véase §6.

Empleamos exactamente la raíz y el árbol de [405, §1] con
$$
 \begin{gathered}
     \Gamma=8/15,\quad q=11/6+\Gamma=71/30,\quad
     P_H=H\ell^{-q}=q_H\ell^{-5/6-\Gamma},\\
     q_h=h/\ell,\quad s_h=\sqrt\ell h^{1/3},\quad
     H_0=2^{\lfloor(1-3\Gamma/2)\log_2\ell\rfloor},
      \qquad R_{\rm alto}=2^{\lfloor(1+3\Gamma)\log_2\ell\rfloor}.
 \end{gathered}
$$
Las $M=\lceil\ell^{120}\rceil$ filas tienen relojes independientes de Poisson de tasa uno, la duración es $M\ell$ y se usa la ley ordinaria, con la convención de [117]. El bloque de $R_*=2^{\lfloor5\log_2\ell\rfloor}$ filas se toma centrado en $U$. Por [340, (3)] y [400, §3] el costo de calibración dividido por fila es $O_\epsilon(\ell^{-q+\epsilon})$ y basta demostrar, para cada $\alpha>0$ y cada padre determinista de altura $2H_0\le H\le R_{\rm alto}$ con hijos $A_1,A_2$ y $r_*=\max A_1$,
$$
     |\mathbb E(\delta(A_1,A_2)-Z_{r_*})|
                               \le C_\alpha\ell^\alpha P_H .         \tag{2}
$$
Aquí $Z_{r_*}$ es la pareja del corte. La cuenta de [400] la conserva también en los padres de altura menor que $\ell$.

Sean
$$
 \begin{gathered}
     x=\log_\ell H-1\in(-4/5,8/5],\quad y=3(x-\Gamma)/5,\quad
                         l=\lfloor\ell^{1+y}/16\rfloor,\\
     u=\min(x,0),\qquad p=\max(x,0)/2,\qquad Q_H=\ell^u .
 \end{gathered}
$$
Se tiene $-4/5\le y\le x$ y $l\le H/16$. Descomponemos por [129, (3)] en la esquina y tres interacciones de grupos con hueco $l$ o $2l$. Para $x\le0$ la esquina menos $Z_{r_*}$ ya cumple (2) por [400, §3]. Para $x>0$ la pareja cuesta por separado $O(\ell^{-2})$ en media y la esquina se cobra como en [405], variando el último radio. Hasta $x=99/100$ usamos [252, (2)] con $\iota=1/1000$ y $\zeta=1/100$. En $[99/100,7/5]$ y $[7/5,8/5]$ usamos [403, (2)] con $\rho=3/4$ y $19/20$ respectivamente, $\gamma=\eta=1/1000$. En ambos casos $1+x\le 2+2\rho/3-\eta$. El término $\ell^{-5/2}l^{5/3}$ tiene potencia relativa a $P_H$ igual a $5y/3-x+\Gamma=0$. Los demás tienen potencia negativa pues
$$
        -2+2/1000+2\rho+5/6+\Gamma-x<0
$$
en cada tramo con $\rho$ como se indicó y con $\rho=0$ en el de [252].

## 2. Retiradas y geometría

En cada par separado los dos intervalos miden entre $7H/16$ y $H/2$. Fijamos
$$
     Y_*=\begin{cases}
        \min(x,9/50), &x\le12/25,\\
        \min(x,4x/3-2/5), &x\ge12/25 .
     \end{cases}
$$
En $12/25$ se puede usar cualquiera de las dos reglas. En ambas $y\le Y_*\le x$. Para $j=0,1,\ldots$ con $Y=y+j\log_\ell 2\le Y_*$ retiramos del intervalo izquierdo actual sus $R=2^j l$ últimas filas. En cada etapa se resta la interacción posterior a retirar esas filas de la anterior, con el mismo grupo derecho $J$. Al final se agrega la interacción del par que queda. Sólo se usa la identidad telescópica de [374, (2)]. Todos los grupos son deterministas.

En una resta el hueco antes de retirar mide $R$ o $R+l$. Tomamos la frontera $f$ en su centro, redondeando hacia abajo, y $m=\lfloor R/4\rfloor$ a ambos lados, comunes a las dos interacciones de la resta. Así $m\asymp R\asymp\ell^{1+Y}$, $f-\max A^+\le2R$ y la parte retirada $I$ es adyacente a $A^-$. Se retiran en total a lo sumo $H/8$ filas y todos los grupos miden entre $H/4$ y $H$. Para el último par, llamado **alejado**, se usa el hueco final, la misma regla de centro y $m$ la cuarta parte entera de la última cantidad retirada. Ahora asignamos $Y=Y_*$ y también $m\asymp\ell^{1+Y}$ por la elección del último $j$.

Distinguimos tres clases de **restas**, en el orden indicado.

1. **Corta.** Si $x\le3/10$ e $Y\le0$.
2. **Alta.** Si $x\ge12/25$ y $R\ge\ell$.
3. **Media.** Las demás.

Para la clase media basta la unión de los dos dominios cerrados
$$
 \begin{gathered}
        0\le x\le12/25,\quad 0\le Y\le9/50,\\
        3/10\le x\le27/50,\quad Y\le1/100,
 \end{gathered}
$$
siempre intersectados con $y\le Y\le x$. En efecto si $x\ge12/25$ y $R<\ell$ entonces $Y\le\log_\ell(32)$, y $y\le Y$ da $x\le8/15+(5/3)\log_\ell(32)$. Se toma $\ell$ suficientemente grande. En estas restas $m\le\ell^{6/5}$ y $R\ge\ell^{18/25}$ con margen, porque en el segundo dominio $y\ge-7/50$. En las altas $Y\ge0$ y $Y\le\min(x,4x/3-2/5)$. En las cortas positivas $1+Y\ge17/25>3/5$, $R\le\ell$, $H\le\ell^{13/10}$. En todas las de $x\le0$ y en el alejado correspondiente
$$
                      2+3Y-x\ge 2+3y-x\ge 2/5 ,
$$
lo que da $m^3/H\ge\ell^{1/3}$ para $\ell$ grande. Los márgenes de ambas caras, también para las alturas de [152] y [336], se deducen de $m\le H/4$, las distancias totales $O(H)$ y los márgenes de la raíz.

## 3. Parámetros y precios de las interacciones

Definimos los exponentes
$$
 \begin{aligned}
   \sigma&=5/6+Y/3,\quad \Delta=\Gamma+u-Y/3,\quad
      E=\Gamma-1/3+p-(x+Y)/3,\\
   g_*&=
    \begin{cases}
        p+u-Y,&\text{corta},\\
        (x-\max(Y,0))/2,&\text{media o alta},\\
        0,&\text{alejada}.
    \end{cases}
 \end{aligned}                                                       \tag{3}
$$
En la clase alta con $\Delta\le g_*$ basta el costo directo de [405, (8)] y no se necesita malla. En las restantes altas y los otros casos usamos
$$
 \begin{gathered}
   a_d=\begin{cases}
        (\Delta-g_*)/4,&\text{alta},\\
        \max(\Delta-g_*,E+u)/4,&\text{otros casos},
       \end{cases}\\
   D=\sigma-a_d,\qquad a_e=9/100,\qquad
      d=s_m\ell^{-a_d-\theta},\quad e=s_m\ell^{-a_e},\quad n=64 .
 \end{gathered}
$$
Aquí $\theta>0$ es una pérdida arbitrariamente pequeña. El paso $e$ sólo se utiliza para cortas, medias y alejadas en $-3/5\le x\le6/5$. Usamos $b=B=\lceil\ell^\xi\rceil$ para $x\le0$ y para $x>0$
$$
       b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil,\qquad
       B=b+\lceil C(1+q_H)\rceil
$$
con $C$ suficientemente grande y $\xi>0$ arbitrariamente pequeño. Aparte de los márgenes de §2, se verifican en §5, antes de $\theta,\xi$,
$$
 \begin{aligned}
   a_d&\ge0,\qquad D>\max(1/2,p),\qquad
         z=p+5/6+x/3-2D\le-1/10,\\
   \sigma-a_e&>\max(1/2,p) \quad\text{en los usos de }e .
 \end{aligned}
$$
En cortas y medias $D>\max(1/2,2p)$ y también $\sigma-a_e>\max(1/2,2p)$ en los usos del segundo paso. En efecto para cortas con $x<-3/5$ basta $D>1/2$ y en las demás se controlan ambos. Se tiene $B=o(s_M)$ en toda la prueba. En consecuencia con pérdidas suficientemente pequeñas se conservan los márgenes estrictos sobre $d,e$ y $b$ o $B$ según la aplicación. En el caso directo $\sigma>p$ con margen.

Escribamos
$$
 \begin{gathered}
  L_H=b^2 Q_H^2/s_m,\quad T_d=b s_H/d^2,\quad T'_e=s_H/e^2,\quad
  W_H=q_H Q_H H^{-1/3} b/s_H,\quad
  g_0=\begin{cases}p,&\text{corta},\\g_*,&\text{resto}.\end{cases}
 \end{gathered}
$$
Cada precio a continuación admite factores $C_\beta\ell^\beta$ para $\beta$ arbitrariamente pequeño. Se estima el módulo de la media. El precio directo de la resta alta cuando se usa es $\ell^{-g_*}L_H$. Para las otras altas usamos [401, (2)], es decir
$$
      \ell^{-g_*}
       \{T_d q_H(H^{-2/3}+1/s_H)+W_H\}+\mathcal M,\qquad
    \mathcal M=L_H\{\ell^{-g_*}((d/s_m)^4+b/d)+\ell^{-g_0}T_d^n\}.
                                                                    \tag{4}
$$
En ambos casos usamos [373, §§2–3] con el cargo a pérdida exacta y el pago de entrada. El factor por la amplitud de la diferencia es de orden $\sqrt{R/H}\asymp\ell^{-g_*}$. Se tiene $H\le\ell^{13/5}$ y [373] incluye todas las alturas de $m$ aquí usadas salvo las condiciones de pasos, innecesarias en la cota directa por [405, §3].

En las cortas, medias y alejadas basta
$$
 \begin{aligned}
  &q_H T_d\frac{d}{s_m}\{P_1 H^{-2/3}+P_2/s_H\}\\
  &\quad+q_H T_d^2(Q_H H^{-2/3}+1/s_H)+\mathcal M+\mathcal V .
 \end{aligned}                                                       \tag{5}
$$
Sea $Z=1$ en $x>0$ y $Z=\widetilde Z_H(q_H)$ de [390, (3)] en $x\le0$. En (5) usamos las opciones de esta tabla.

| Caso | $P_1$ | $P_2$ |
|---|---|---|
| Corta, $x\le0$ | $q_H\ell^{2(Y-x)/3}$ | $Z\ell^{(Y-x)/3}$ |
| Corta, $x>0$ | $\ell^{-p+\min(0,(x+2Y)/3)}$ | $\ell^{-p}$ |
| Media | $\ell^{-g_*}$ | $\ell^{-g_*}$ |
| Alejada | $Q_H$ | $Z$ |

## 4. Justificación de (5) y duración

* Para las cortas con $x\le0$ aplicamos [410, (2)]. Se usa $(R/H)^{1/3}\asymp\ell^{(Y-x)/3}$ y se aumenta el soporte dentro de $\widetilde Z_H$ a $q_H$. Los cargos son nulos y se han comprobado los márgenes de $m$.
* Para las cortas con $x>0$ usamos [389, (1)] y [409, (1)]. Ambos cargos izquierdos son el mismo por [368, §2]. La razón de amplitudes es de orden $\ell^{-p}$ y el soporte de [389] en el primer precio es $\min(1,q_H(R/H)^{2/3})$. Sólo en el nodo malo y el vecino se paga además $q_R/Q_H\asymp\ell^Y$. Esto explica la diferencia entre $g_*$ y $g_0$ en (4).
* Para las medias usamos [379, (1)]. Se eligen los cargos de su §2 y se acota $P_R$ de esa nota por uno. Su razón de amplitudes es $\asymp\ell^{-g_*}$ aun si $R$ está a distancia de un factor constante de $\ell$. Las condiciones de [379, §1] se verifican por los dos dominios del §2 de aquí y los márgenes de los pasos.
* Para las alejadas con $x\le0$ usamos [348, (7)] con [390, §2] en la suma simple. Para $x>0$ se toma [340, (4)] con la mejora de [346, (6)] en lugar de [340, (5)], exactamente como en [405, §3]. El tope del pago a la entrada en la inversión es $2b$ por [248, §2]. El control de amplitud de [338, §1] y [346] aplica con ese tope en toda esta región.

Para $\mathcal V$ en (5) basta $W_H$ fuera de $[-3/5,6/5]$. Dentro de ese intervalo se usa
$$
 \begin{aligned}
    \mathcal V={}&W_H T_d+ q_H H^{-1/3}\bigg[
      \frac{b Q_H}{s_m}
           \big\{(d/s_m)^4+(e/s_m)^4+U_d+U'_e\big\}\\
            &\hspace{34mm} +T'_e q_H(H^{-2/3}+1/s_H)
                                      +q_H H^{-1/3}/s_H\bigg],\\
     U_d={}&T_d(d/s_m+T_d),\qquad U'_e=T'_e(e/s_m+T'_e).
 \end{aligned}                                                       \tag{6}
$$
En efecto [156, (7)] con [348, §5] o [340, §4] permite el primer término en órdenes desde dos por $T_d\le1$. Para el producto simple con la duración, antes de la selección para el residuo, usamos [411, (1)] si $x\le0$. En las restas cortas positivas y medias se toma [391, (1)], en las alejadas positivas [402, (1)]. En las restas se paga para cada signo por separado. Los cargos iguales de [368, §2] cuando $R\le\ell$ difieren en $O(1)$ de los de [126, §4], como admite [389, §4], por lo que no alteran la regularidad usada en [391]. La duración entra por $|\kappa_{\sqrt\ell}p'(\ell)|w_H\le C q_H H^{-1/3}$, con la notación para omisiones de [348]. Esto justifica (6) sin cargar ninguna mejora de [409] a la duración.

## 5. Cálculo de máximos

Antes de las pérdidas, $z$ es la potencia de $T_d$, $\Delta$ la de $L_H/P_H$ y
$$
 \begin{gathered}
   z_e=5/6+x/3-2\sigma+2a_e,\quad
   A=z+5/6+\Gamma-a_d,\quad K_2=2z+5/6+\Gamma,\\
   w=\Gamma-1/3+(u-p)/3.
 \end{gathered}
$$
Sea $I=A-2(1+x)/3+\log_\ell P_1$. Para $J_2=A-5/6-x/3$ sumamos además la potencia de $P_2/Z$ en cada fila de la tabla. Las potencias usadas para el factor $Z$ en $x\le0$ se mayoran con el máximo $Z_*$ de
$$
  x,\quad -1/6+x/3,\qquad
       \begin{cases}
          1/4+3x/4,&x\le-1/2,\\
          3x/4,\ -1/2-2x/3,&x\ge-1/2 .
       \end{cases}
$$
Se puede ensayar cada rama en la igualdad por [390, (3)]. A continuación se dan los máximos tras dividir por $P_H$, excepto en la primera fila que controla el paso. En (4) se utiliza $A+a_d$ para el término sin el factor $d/s_m$.

| Uso | Potencia | Máximo |
|---|---|---|
| Paso | $z$ | $-1/10$ |
| Nodo malo | $\Delta-g_*-4a_d$ | $0$ |
| Vecino | $\Delta-g_*+p-D$ | $-37/600$ |
| Resto | $\Delta-g_0+64z$ | $-32/5$ |
| Simple, las tres clases de (5) | $I$ | $0$ |
| Simple con soporte | $J_2+Z_*$ | $-13/600$ |
| Simple en $x\ge0$ | $J_2$ | $-1/150$ |
| Órdenes desde dos | $K_2-2(1+x)/3+u$ | $-1/20$ |
| Órdenes desde dos | $K_2-5/6-x/3$ | $-7/60$ |
| Alta con malla | $A+a_d-2(1+x)/3-g_*$ | $-11/75$ |
| Alta con malla | $A+a_d-5/6-x/3-g_*$ | $-23/150$ |
| Alta, duración | $w-g_*$ | $0$ |
| Alta directa | $\Delta-g_*$ | $0$ |
| Duración directa | $w$ | $0$ |
| Duración desde orden dos | $w+z$ | $-1/8$ |
| Duración simple | $E-4a_d+u$ | $0$ |
| Duración simple | $E-4a_e+u$ | $-4/75$ |
| Duración simple | $E+z-a_d+u$ | $-151/6000$ |
| Duración simple | $E+2z+u$ | $-73/375$ |
| Duración simple | $E+z_e-a_e+u$ | $-67/300$ |
| Duración simple | $E+2z_e+u$ | $-43/75$ |
| Duración simple | $\Gamma-1/6+z_e$ | $-1/30$ |
| Duración simple | $\Gamma-1/3+x/3+z_e$ | $-12/125$ |
| Duración simple | $\Gamma-2/3$ | $-2/15$ |


Estos cálculos son finitos. Se da su reproducción con fracciones en [balance_412.py](balance_412.py). Se cortan $-4/5\le x\le8/5$, $y\le Y\le x$ por las rectas verticales de abscisas
$$
   -3/5,\ -1/2,\ 0,\ 9/50,\ 3/10,\ 12/25,\ \Gamma,\ 27/50,\ 6/5,\ 7/5
$$
y las rectas $Y=0,9/50,1/100$, $Y=4x/3-2/5$ y
$$
 \begin{gathered}
   x+2Y=0,\qquad\Gamma-x/2+Y/6=0,\\
   1/3-2x/3+Y=0,\quad 1/3-2x/3=0,\quad 1/3-2x/3+Y/2=0.
 \end{gathered}
$$
La segunda de la primera línea trata el cambio de cota directa a malla. La segunda línea trata los empates en $4a_d$ de cortas y medias. En alejadas $\Delta-E-u=1/3+x/3-p>0$. Todos los dominios, incluidos los dos segmentos posibles de alejados en la transición de $12/25$, quedan cubiertos por caras cerradas de esta partición. Cada prueba en cada cara es afín o se descompone en pruebas afines como la del máximo de $Z_*$. En las fronteras se comprueban las dos expresiones límite adyacentes y las dos ramas de $Z_*$ cuando corresponde. Para aplicar los lemas a una etapa efectiva rige la clasificación de §2 por $H,R$ sin ampliar sus rangos. En particular en $x=0$, $Y<0$ se controla también en la corta el segundo precio del lado positivo con $P_2=1$. El primer precio tiene límites iguales. Basta ensayar los vértices de cada cara por convexidad, incluyendo en las caras de dimensión uno sus dos extremos. Hay 77 intersecciones distintas en el dominio y el cálculo de los máximos evalúa 1368 potencias. Las desigualdades estrictas para los pasos tienen márgenes uniformes por finitud.

Los redondeos de $l,m$, las razones de amplitudes y los factores constantes en $R$ cambian los costos por factores acotados. Para $a_d=0$ la pérdida $\theta$ asegura igualmente $d/s_m\to0$. Se eligen $\theta,\xi$ y las pérdidas de los lemas con suma suficientemente pequeña según $\alpha$, usando que $n$ es fijo y las potencias sólo cambian en $O(\theta+\xi)$ con constante uniforme. Las sumas de $O(\log\ell)$ etapas y de las tres interacciones prueban (2).

## 6. Signo, altura y campo

Por [117, (1)] la suma de los dos costos menos el costo conjunto es la interacción. Se suman (2) y las cotas de [400, §3] sobre los $R_*/H$ padres por altura y se divide por $R_*$. Como en [405, §5], tomando $\alpha<\epsilon/2$, [265, §2] da la pérdida
$$
    v(\ell)=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
                        -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-q+\epsilon}).
$$
Por [143, (1)], [160, (1)] y [161, §1] la combinación $c_{\rm fis}=c_{\rm ind}-J_*>0$ queda restada en la forma. Como $j(\ell)-J_*=O_\epsilon(\ell^{-1/2+\epsilon})$, también se obtiene la cota del grupo $T$ por [265, (2)]. Esto da (1).

En [407, §1] con $d=k$, $\lambda=\ell=t/k$ la distancia de Kolmogórov de la altura con centro $k g_3(\ell)$ y escala $\sqrt\ell k^{1/3}$ a Tracy–Widom GUE es a lo sumo
$$
    C_{\epsilon,\gamma,B_0}\big(\ell^{-\gamma}+k^{-2/3}
                                  +k^{2/3}\ell^{-43/15+\epsilon}\big),
                     \qquad 0<\gamma<1/2 .
$$
Se usa la densidad acotada como en [63, (1)] y se admite el parámetro de perturbación $B_0$ (llamado $B$ en [407, §1]), entre semilla y plano o con visitas completas, con o sin piso.

En [406, (4)] para $T=K\ell$ y centros de [326, (2)–(4)], sustituimos además $b_\ell$ por $\widehat b_\ell=1+\ell^{-1/2}+\kappa\ell^{-2}$, conservando los índices efectivos en tiempos físicos. Por [115, (2)] y (1) se agrega al lado derecho de [406, (4)] a lo sumo
$$
        C_{\epsilon,\mathcal C}\big(K^{2/3}\ell^{-43/15+\epsilon}
                                        +K^{1/3}\ell^{-2+\epsilon}\big)
$$
en cada compacto de $s<t$, para todos los perfiles y extremos de esa nota. Se obtiene el mismo cambio determinista con los crudos en el evento de acceso común. Para escalas nominales y perturbaciones que se anulan en las unidades de [406, (4)] basta $K,\ell\to\infty$, $K\le\ell^\nu$ con $\nu<43/10$ fijo para la convergencia uniforme en probabilidad sobre compactos en el acoplamiento de allí. Se usa el paisaje usual en perfiles y visitas y su reflexión espacial en tiempos físicos. El mismo rango basta para la altura con $k$ en lugar de $K$. De aquí $a<43/53$ para potencias positivas fijas en el tiempo respectivo.

El umbral es suficiente. La igualdad y el coeficiente total de orden cinco medios quedan abiertos. En $x=Y=0$ el costo de nodo malo exige $4a_d\ge\Gamma$ y la suma simple exige $\Gamma+a_d\le2/3$. Por tanto el balance de estos dos precios ya no admite aumentar $\Gamma$ sólo ajustando $d$. $\square$
