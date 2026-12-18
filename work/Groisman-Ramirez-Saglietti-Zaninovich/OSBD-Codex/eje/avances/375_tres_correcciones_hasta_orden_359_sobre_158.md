# Tres correcciones hasta orden 359 sobre 158

**15 de diciembre de 2026. Objetivo A.** Se integran el borde de parejas de [370], la ganancia por soporte de [372], la diferencia a todo orden de [373] y las etapas de [374]. Las longitudes que agotan el margen en el término con $H^{-2/3}$ de la suma simple ya son mayores que la pendiente temporal por una potencia fija.

## 1. Resultado y hojas

Para todo $\epsilon>0$, con el grupo $T$ de [265, (1)] en sus intervalos deterministas y las constantes de [161, §1],
$$
  \boxed{\begin{aligned}
     g_3(\ell)&=\ell+2\sqrt\ell-\kappa/\ell+
                    b_P/\ell^{3/2}-c_{\rm fis}/\ell^2,\\
     |g(\ell)-g_3(\ell)|+|T(\ell,U)|
                 &\le C_\epsilon \ell^{-359/158+\epsilon}.
  \end{aligned}}                                                   \tag{1}
$$
El rango suficiente para las tres correcciones pasa a **$a<657/815$** en la altura y las dos cartas del campo.

Tomamos
$$
 \Gamma=\frac{104}{237},\quad q=\frac{11}6+\Gamma=\frac{359}{158},
 \quad R_{\rm alto}=2^{\lfloor(1+3\Gamma)\log_2\ell\rfloor},
 \quad H_0=2^{\lfloor(1-3\Gamma/2)\log_2\ell\rfloor}.
$$
En la raíz de $M=\lceil\ell^{120}\rceil$ filas de Poisson independientes de tasa uno, tiempo $M\ell$, usamos el árbol de [340, §2], con $R_*=2^{\lfloor5\log_2\ell\rfloor}$. Con $s_h=\sqrt\ell h^{1/3}$, $q_h=h/\ell$ y $v(\ell)=\ell+2\sqrt\ell-g(\ell)$, [340, (3)] aproxima $v$ por la suma de las medias de $D$ de los bloques de altura $R_{\rm alto}$ dividida por $R_*$, a precio $C_\alpha\ell^\alpha/(\ell s_{R_{\rm alto}})\le C'_\alpha\ell^{-q+\alpha}$ para todo $\alpha>0$. Son costos en la raíz de extremos fijos, sin fijar los cortes del bloque y con visitas exigidas sólo allí, con la convención de [117]. Usamos márgenes $\ge M/5$ en toda la construcción.

En cada bloque dividimos por mitades hasta altura $H_0$. En esas hojas [370, (4)] da la suma de los individuales menos las parejas vecinas interiores a precio por fila $C_\alpha\ell^{-5/2+\alpha}H_0^{2/3}\le C_\alpha\ell^{-q+\alpha}$. Completar las parejas en la media cuesta $O(\ell^{-2}/H_0)$ por [265, §2] y [160, (1)], admisible por $\Gamma<7/15$. Para los padres de altura $H$ en esta continuación del árbol, con hijos $A_1,A_2$, demostraremos para toda pérdida $\alpha>0$
$$
     |\mathbb E\delta(A_1,A_2)|\le C_\alpha\ell^\alpha P_H,
       \qquad P_H=H\ell^{-q}=q_H\ell^{-5/6-\Gamma}.                 \tag{2}
$$

## 2. Grupos y variantes de la malla

Sea $x=\log_\ell H-1$, $u=\min(x,0)$, $p=\max(x,0)/2$ y $Q_H=\ell^u$. Se tiene $-3\Gamma/2<x\le3\Gamma$. Usamos [129, (3)] con
$$
    y=3(x-\Gamma)/5,\quad
      l=\lfloor\ell^{1+y}/16\rfloor,\qquad m=\lfloor l/4\rfloor .
$$
Como $y\le x$, el ancho cabe y los tres pares fuera de la esquina son de longitudes en $[7H/16,H/2]$, separados por $l$ o $2l$ filas. En la esquina el precio con pérdida arbitraria es $\ell^{-5/2}l^{5/3}$ más
$$
 \begin{cases}
   \ell^{-2+2\gamma},& x\le19/20,\\
   \ell^{-2+2\gamma+10\rho/3},&x>19/20 ,
 \end{cases}
 \qquad \gamma=1/200,\qquad \rho=49/100.
$$
Se aplica [252, (2)] con $\iota=\gamma$ y [344, (2)] con $\eta=\gamma$, respectivamente. En el segundo caso $1+3\Gamma<2+2\rho/3-\eta$. El primer precio cabe por $5y/3-x+\Gamma=0$. Los otros dos caben porque
$$
      -2+2\gamma+5/6+\Gamma+
                  \max(3\Gamma/2,10\rho/3-19/20)<0 .
$$
La esquina se controla en primera media. Para los demás pares se controla el módulo de la media.

En cada par $A,J$ se usa una frontera en la mitad del hueco, salvo las elecciones siguientes. El margen indicado por $Y$ se escribe $m_1\asymp\ell^{1+Y}$, con $m_1$ filas libres a cada lado. Las distancias hasta los extremos lejanos desde esa frontera son $\le2H$.

* En $-1/5\le x\le3/10$ usamos [374, (2)] con $Y_*=y+3/25-3p/5$. En este tramo $-2/5<y<Y_*<\min(0,x)$ y en la parte positiva $y>-7/25$, con márgenes fijos. Se toman los $Y_j$ y $Y_*$ de esa nota.
* En $1\le x\le3\Gamma$ retiramos de $A$ sus últimas $R=\lfloor\ell^{1+y+1/8}/16\rfloor$ filas. Como $0<y<y+1/8<x$ con márgenes, $R\ge\ell$ y $R=o(H)$. Se usa $\delta(A^-,J)$ con una nueva frontera a mitad de su hueco y $m_1=\lfloor R/4\rfloor$, o sea $Y=y+1/8$. Para la diferencia $\delta(A,J)-\delta(A^-,J)$ conservamos la frontera y el margen iniciales, $Y=y$, en [373].
* En los restantes intervalos de $x$ se usa directamente $Y=y$, $m_1=m$.

## 3. Elección de los pasos y los precios

Escribimos
$$
 \begin{aligned}
   x_1&=-8/25,\qquad x_2=16/25,\qquad
     \sigma=5/6+Y/3,\quad \Delta=\Gamma+u-Y/3,\\
   a_d&=\Delta/4+
     \begin{cases}
       -1/12-x/3,& x_1\le x\le-1/4,\\
       -1/32,&\text{diferencia de [373]},\\
       0,&\text{en otro caso},
     \end{cases}\\
   d&=s_{m_1}\ell^{-a_d-\theta},\quad D=\sigma-a_d,\qquad
                 z=p+5/6+x/3-2D .
 \end{aligned}
$$
En $[x_1,x_2]$ se toma además $e=s_{m_1}\ell^{-1/10}$. El orden de [156] es $n=64$. Los parámetros $\theta,\xi>0$ se tomarán suficientemente pequeños frente a la pérdida permitida. Si $x\le0$ se usan $b=B=\lceil\ell^\xi\rceil$ y cargos nulos. Cuando $x>0$ se toman $b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil$ y $B=b+\lceil C(1+q_H)\rceil$. Los cargos corresponden a [126, §4] con [138, §1] hasta $x_2$, y después a [340, §4]. Se usa el cargo común para las dos izquierdas dentro de cada diferencia de [374] y los cargos separados de [373, §2] en la diferencia de alturas grandes.

Sin $\theta,\xi$ ni las pérdidas de las cotas, $D,z$ son las potencias de $d,T_d=b s_H/d^2$. Se verifican
$$
 \begin{gathered}
   \Delta\ge0,\quad a_d\ge0,\qquad D>\max(1/2,p),\qquad
                                  z\le-23/1264,\\
   D>2p,\quad 1+Y<6/5\quad (x\le x_2),\qquad
                \sigma-1/10>\max(1/2,2p)\quad(x_1\le x\le x_2),\\
                3(1+Y)>1+x\quad (x\le0).
 \end{gathered}
$$
Las desigualdades estrictas tienen márgenes fijos. Se comprueban sustituyendo los extremos de los tramos afines de §4, y en [374] ambos extremos del intervalo de $Y$. Así $T_d\le1$, $2b\ll d\ll s_{m_1}$ con márgenes de potencia usando $\theta>0$, $B=o(s_M)$ y se cumplen los requisitos de [348, §5], [349, §1], [346, (6)] y [373] donde se utilizan. En particular $B\ll\min(d,e)$ en todo $[x_1,x_2]$, y $B\ll d$ para $x\le x_2$.

Pongamos
$$
 L_H=b^2Q_H^2/s_{m_1},\qquad
 W_H=q_H Q_H H^{-1/3}b/s_H,\qquad
 \mathcal M=L_H\big((d/s_{m_1})^4+b/d+T_d^n\big).
$$
Como en [369, §3], el precio para los grupos separados, con pérdidas arbitrarias, es inicialmente
$$
 T_d(d/s_{m_1}+T_d)q_H(Q_H H^{-2/3}+1/s_H)+\mathcal M+W_H .      \tag{3}
$$
Se aplica [348, (7)] en $x\le0$. Para $0<x\le x_2$ se usa [156, (1)] con [346, (6)] en la suma simple, y después [340, (4)] con la misma mejora. En $[x_1,x_2]$ se reemplaza $W_H$ por [350, (4)], aplicando [349] en el primer orden y [156, (7)] en los demás. La prueba no requiere los puntos de cambio ni el orden de [350].

Se introducen tres cambios.

1. Para $x\le-1/4$ el término de (3) con $T_d(d/s_{m_1})q_H/s_H$ lleva además el factor $Z_H(q_H)$ de [372, (3)]. Se usa [372, (4)] y se conserva el precio anterior para el cuadrático, dado que $Z_H(q_H)$ es acotado. El cambio se produce en el residuo después de separar la duración, por lo que se mantiene también cuando se usa [349].
2. Para las etapas de [374], en el término $T_d(d/s_{m_1})q_H Q_H H^{-2/3}$ se usan las dos potencias de [374, (3)] y en el resto se puede conservar la elección $Y=y$, con la pérdida por el número de etapas.
3. Para la diferencia de [373] se usa **en lugar de (3)** el precio
$$
             \frac{b_0}{b}
                   \big[T_d q_H(H^{-2/3}+1/s_H)+\mathcal M\big]+W_H ,
 \qquad b_0=\lceil\ell^\xi(1+\sqrt{R/\ell})\rceil .               \tag{4}
$$
Su ganancia en exponente es $g_*=(x-y-1/8)/2$ en los términos indicados. Ponemos $g_*=0$ en todos los demás casos. Esta diferencia no necesita la mejora de la suma simple.

## 4. Comprobación afín

Dividimos por $P_H$ y escribimos
$$
 \begin{aligned}
   J&=z+5/6+\Gamma-a_d,\qquad K_2=2z+5/6+\Gamma,\qquad
        I=J-2(1+x)/3+u,\\
   w&=\Gamma-1/3+(u-p)/3,\qquad
       E=\Gamma-1/3+p-(x+Y)/3,\\
   z_e&=5/6+x/3-2\sigma+1/5 .
 \end{aligned}
$$
Las letras $J,I$ en esta tabla representan exponentes. La palabra «directa» para la suma simple incluye los grupos de (3) fuera de [374]. La fila con $Z_H$ toma las cuatro potencias $\frac34 x,-1/2-2x/3,-1/6+x/3,x$ pues $H>\ell^{1/4}$.

| Uso | Potencia relativa | Máximo |
|---|---|---|
| Nodo malo | $\Delta-4a_d-g_*$ | $0$ |
| Vecino | $\Delta+p-D-g_*$ | $-59/1580$ |
| Resto | $\Delta+n z-g_*$ | $-7797/6320$ |
| Simple directa | $I$ | $-269/47400$ |
| Alejada de [374] | $I(Y_*)$ | $-253/23700$ |
| Etapas de [374] | $I(y)-p-u+\min(0,(2x+y)/3)$ | $0$ |
| Simple con $Z_H$ | $J-5/6-x/3$ más su potencia | $-4/237$ |
| Simple sin $Z_H$ | $J-5/6-x/3$ | $-59/1580$ |
| Desde orden dos | $K_2-2(1+x)/3+u$ | $-29/158$ |
| Desde orden dos | $K_2-5/6-x/3$ | $-4/237$ |
| Primera parte de (4) | $J+a_d-2(1+x)/3-g_*$ | $-538/1185$ |
| Primera parte de (4) | $J+a_d-5/6-x/3-g_*$ | $-227/790$ |
| Duración directa | $w$ | $-7/5925$ |
| Desde orden dos | $w+z$ | $-2161/11850$ |
| Duración simple | $E-4a_d$ | $0$ |
| Duración simple | $E-2/5$ | $-1069/29625$ |
| Duración simple | $E+z$ | $-183/19750$ |
| Duración simple | $E+z_e$ | $-1433/19750$ |
| Duración simple | $\Gamma-1/6+z_e$ | $-4868/29625$ |
| Duración simple | $\Gamma-1/3+x/3+z_e$ | $-10763/59250$ |
| Duración simple | $\Gamma-2/3$ | $-18/79$ |

La potencia de $L_H/P_H$ es $\Delta$. Las tres primeras filas agotan el precio de malla, y las dos filas de la primera parte de (4) sustituyen sólo a las filas simple y cuadráticas en esa diferencia. Las ocho últimas filas son las de [350, (4)] en su rango de uso. Se toma la clausura de cada intervalo por separado.

Los máximos se verifican por sustitución en los puntos admisibles de
$$
    -3\Gamma/2,\quad -8/25,\quad-1/4,\quad -1/5,\quad 0,\quad
                    8/79,\quad 3/10,\quad16/25,\quad 1,\quad3\Gamma .
$$
Es el cálculo racional de `balance_375.py`. Para el uso de [374] se aplica primero la monotonía de esa nota para los $Y$ intermedios. Las demás potencias son afines entre los puntos listados en cada uso. En particular con $Y=y$ y $a_d=\Delta/4$ se obtiene
$$
      I=\frac{17}{10}\Gamma-\frac23+
           \begin{cases}
             7x/15,&x\le0,\\
             -17x/60,&x\ge0.
           \end{cases}
$$
El precio de las etapas crece con pendiente $1/3$ hasta cero y $1/12$ entre cero y $3\Gamma/13$. A partir de allí decrece con pendiente $-47/60$. En $x=3\Gamma/13=8/79$ se tiene $79\Gamma/52-2/3=0$. Esto explica la elección del exponente y señala una limitación si se dejan fijos la elección de $y$ y el ahorro de soporte.

El orden $n$ es fijo. Para obtener (2) se elige primero $\theta$ pequeño, luego $\xi$ pequeño y después las pérdidas de todas las entradas de media. Los precios son un número finito de productos de grado fijo, y la única suma de comparaciones en (2) que crece dentro de un padre tiene longitud logarítmica. Por ello basta que la variación total de potencia en cada producto sea menor que $\alpha/2$, manteniendo todos los márgenes estrictos. Se piden los fallos a orden arbitrariamente grande antes de sumar. Esto demuestra (2).

## 5. Forma y centros

Por [117, (1)], cada división del padre resta $\delta(A_1,A_2)$ de la suma de los costos de los hijos para recuperar el del padre. Por nivel hay $R_*/H$ padres, así que el precio por fila es el de (2) dividido por $H$. Con $\alpha$ menor que $\epsilon/2$ se absorben todos los niveles. Por §1 y las medias individuales y de parejas de [265, §2] en la misma raíz,
$$
    v(\ell)=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
                   -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-q+\epsilon}).
$$
Los márgenes para las medias se obtienen también tomando $U_*$ centrado en un intervalo de los tamaños de [265]. Por [143, (1)] y [160, (1)] en la pérdida queda $+c_{\rm fis}/\ell^2$ con $c_{\rm fis}=c_{\rm ind}-J_*$. Al pasar a la forma se invierte el signo. La identidad [265, (2)] con $j(\ell)-J_*=O_\epsilon(\ell^{-1/2+\epsilon})$ da la misma cota para $T$, uniformemente en los $U$ de aquella nota. Así se obtiene (1). Sigue abierto el término total de orden cinco medios, incluso la posible cancelación del logaritmo de [303].

Para $k,\ell=t/k\to\infty$ con $k\le\ell^\nu$, $\nu\ge1$ fijo, por [75, (1)] y [63, (1)] la altura entre semilla y plano de [75], con centro $kg_3(\ell)$ y divisor $\sqrt\ell k^{1/3}$, tiene distancia de Kolmogórov a Tracy–Widom GUE a lo sumo
$$
           C_{\epsilon,\gamma',\nu}
          (\ell^{-\gamma'}+k^{-2/3}+k^{2/3}\ell^{-219/79+\epsilon}),
                 \qquad 0<\gamma'<1/2 .
$$
Para el campo, [115, (2)] por separado da error $O_\epsilon(\ell^{-5/2+\epsilon})$ de la pendiente
$\widehat b_\ell=1+\ell^{-1/2}+\kappa\ell^{-2}$. Como en [369, §5] se aplica [260, §3] con los índices efectivos en la carta física, manteniendo la base y los extremos de los campos de [326]. Las sustituciones por $g_3,\widehat b_\ell$ cuestan en las unidades del campo, uniformemente en cada compacto $\mathcal C$ de $s<t$,
$$
        C_{\epsilon,\mathcal C}
                (K^{2/3}\ell^{-219/79+\epsilon}+K^{1/3}\ell^{-2+\epsilon}).
$$
Con $K,\ell\to\infty$ y $K\le\ell^\nu$ para $\nu<657/158$ fijo queda en el acoplamiento de [87, (1)] la convergencia uniforme en probabilidad en compactos a $\mathcal L(x,s;y,t)$ para los perfiles y visitas, y a $\mathcal L(-x,s;-y,t)$ en los tiempos físicos. El mismo grado basta para la altura, cubriendo los grados menores que uno por el grado uno en la tasa. Para $k=t^{a+o(1)}$ o su análogo del campo basta $0<a<657/815$ fijo. La igualdad para estos centros queda abierta. 
Para precisar la aplicación, en grado fijo bastan las escalas exactas de [87] en un compacto ligeramente mayor. En las puntas iniciales de perfiles se consulta la abscisa $(\widehat w x+\delta)/w_K$ y en visitas $x+\delta/w_K$, con $|\delta|\le D_K=o(s_K)$. Para toda inclusión de marcas en visitas se encierra entre los dos intervalos cerrados que se obtienen al retraer o ampliar cada punta en una unidad. En cortes físicos se consulta $s'=i/K$, $X=(Ts+\delta-\ell i)/w_K$ para el índice efectivo, como en [209, §1]. Se procede igual en las puntas finales. Aun con $E_K=o(W)$ en los índices físicos las coordenadas consultadas convergen uniformemente a las nominales, reflejadas en esta última carta. Los cambios de centro exacto cuestan $O(D_K+1)$ antes de dividir, por [209, §1] y la acotación de $b_\ell$. Bastan la continuidad del paisaje y $\widehat s/s_K\to1$. Así se usan las libertades de [326, (2)–(4)] sin depender del paso de identificación para grados arbitrarios. $\square$
