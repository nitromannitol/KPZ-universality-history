# Tres correcciones hasta orden 227/102

**15 de diciembre de 2026. Objetivo A.** Integramos la ganancia en una lista ordenada [346], la disjunción con un suceso exterior [347]–[348] y la segunda prueba de duración [349]. El parámetro activo continúa siendo el de los bloques de tamaño comparable a $\ell$.

## 1. Enunciado y reducción

En las condiciones de [345, §1], para la forma por fila $g$ y las constantes de [161], ponemos
$$
  g_3(\ell)=\ell+2\sqrt\ell-\kappa/\ell
                       +b_P/\ell^{3/2}-c_{\rm fis}/\ell^2.
$$
Para todo $\epsilon>0$ se tiene
$$
             \boxed{|g(\ell)-g_3(\ell)|
                     \le C_\epsilon\ell^{-227/102+\epsilon}.}     \tag{1}
$$
La comparación se hace a $\lambda=\ell$, en las filas independientes de tasa uno de la raíz de [340, §2] con $M=\lceil\ell^{120}\rceil$. Usamos el mismo árbol que en [345], con
$$
 \Gamma=\frac{20}{51},\qquad
 R=2^{\lfloor(1+3\Gamma)\log_2\ell\rfloor},\qquad
 H_0=2^{\lfloor(\log_2\ell)/4\rfloor}.
$$
Para cada padre determinista de altura $H$ con $H_0<H\le R$ y mitades $A_1,A_2$ basta
$$
   |\mathbb E\delta(A_1,A_2)|\le C_\alpha\ell^\alpha P_H,\qquad
   P_H=q_H\ell^{-5/6-\Gamma},\qquad q_H=H/\ell                     \tag{2}
$$
para todo $\alpha>0$. En efecto $11/6+\Gamma=227/102<9/4$. El precio de calibración de [340, (3)] dividido por fila es $C_\alpha\ell^\alpha/(\ell s_R)$ y los de las hojas y del borde de pareja en [345, §5] son $C_\alpha\ell^{-9/4+\alpha}$. La convención de [117] fija el signo $\delta(A_1,A_2)=D_{A_1}+D_{A_2}-D_{A_1\cup A_2}$ y anula los costos en inviabilidad. Se usa el módulo de la media.

## 2. Esquina y mallas

Sean
$$
 x=\log_\ell H-1,\qquad u=\min(x,0),\qquad
 p=\max(x,0)/2,\qquad Q_H=\min(1,q_H).
$$
La esquina de ancho $l$ de [129, (3)] cuesta, salvo la pérdida arbitraria,
$$
       C\ell^{-5/2}l^{5/3}
       +C\begin{cases}
          \ell^{-2+1/50},&x\le1/2,\\
          \ell^{-2+1/25+10/9},&x>1/2.
         \end{cases}
$$
En el primer caso se toma [252, (2)] con $\iota=1/100$ en vez de $1/50$, pues con la elección de [345, §2] la potencia relativa en $x=-3/4$ sería $79/5100>0$. Con el nuevo valor es $-23/5100$. En el segundo se usa [344, (2)] con $\rho=1/3$, $\gamma=\eta=1/50$, pues $1+3\Gamma<2+2/9-1/50$. Los precios independientes de $l$ caben en (2) por $x\ge-3/4$ y $x>1/2$ en cada uso.

Para $x\le-3\Gamma/2$ basta la esquina completa $l=H/2$ ya que $2x/3+\Gamma\le0$. En $-3\Gamma/2<x\le3\Gamma$ elegimos como en [345]
$$
     y=3(x-\Gamma)/5,\qquad l=\lfloor\ell^{1+y}/16\rfloor,\qquad
     m=\lfloor l/4\rfloor .
$$
La potencia relativa a $P_H$ del primer costo es $5y/3-x+\Gamma=0$. En las tres diferencias restantes de [129, (3)] los grupos $A,J$ tienen longitudes en $[H/4,H]$ y están separados de una frontera $f$ por al menos $m$ filas libres de cada lado. Desde esa frontera las distancias hasta sus extremos más lejanos son $\le 2H$. No hay visitas previas. Como $y\in[-3\Gamma/2,x]$, $m$ crece al menos como potencia fija y $m\le H/4$.

Tomamos $x_1=-1/5$, $x_2=2/5$. Usamos los cargos y topes de [345, §3] cambiando el punto $9/50$ por $x_2$. Hasta cero van los cargos nulos y $B=b=\lceil\ell^\xi\rceil$. En $0<x\le x_2$ usamos [126, §4] con [138, §1] y centro $v_2$. Para $x>x_2$ usamos [340, §4] con $v$. En todo $x>0$, $b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil$, $B=b+\lceil C(1+q_H)\rceil$ con $C$ suficientemente grande. Sean
$$
  \begin{gathered}
   s_h=\sqrt\ell\,h^{1/3},\qquad
   \Delta=\Gamma+u-y/3,\quad a=\Delta/4,\quad
   \sigma=5/6+y/3,\quad d=s_m\ell^{-a-\theta},\\
   T_d=b s_H/d^2,\quad L_H=b^2Q_H^2/s_m,\quad
              T_* =T_d(d/s_m+T_d).
  \end{gathered}
$$
Se tiene $\Delta\ge0$ y, salvo $\theta,\xi$ arbitrariamente pequeños y constantes, las potencias de $s_m,d,T_d$ son $\sigma$,
$$
              D=\sigma-a=5/6+p/2-\Gamma/2,\qquad
              z=x/3-5/6+\Gamma .
$$
En particular $D>1/2$, $D-p>0$ y $z\le-5/102$ con márgenes fijos. El factor $\ell^{-\theta}$ da el margen superior en $d/s_m$ y se toma $\xi$ suficientemente pequeño tras $\theta$. Se tiene $T_d\le1$, $B=o(s_M)$, $d\ge\sqrt\ell\,\ell^{\eta'}$ y $2b\le d\ell^{-\eta'}$ para algún $\eta'>0$. En $x\le x_2$ se tiene además $B\le d\ell^{-\eta'}$, $m\le\ell^{6/5}$ con margen. Si $x\le0$,
$$
          m^3/H\gtrsim\ell^{2+4x/5-9\Gamma/5}\ge\ell^{2-3\Gamma}.
$$
En $[x_1,x_2]$ elegimos $e=s_m\ell^{-1/10}$. Allí $\sigma-1/10>1/2$ y $\sigma-1/10>\max(x,0)$ uniformemente. Se satisfacen los márgenes de [336] y [349], reduciendo $\eta'$ si hace falta.

## 3. Un solo precio para los grupos separados

En todas las alturas usamos orden $n=12$ en la expansión finita de [156]. Para cada diferencia con grupos separados del §2 queda, a pérdida arbitraria, el siguiente precio del módulo de la media,
$$
 \begin{split}
  &T_* q_H (Q_H H^{-2/3}+1/s_H)\\
  &\qquad + L_H\big((d/s_m)^4+b/d+T_d^{12}\big)+W_H,
      \qquad W_H=q_H Q_H H^{-1/3} b/s_H .                          \tag{3}
 \end{split}
$$
Para $x\le0$ es [348, (7)]. Para $0<x\le x_2$ se usa [156, (1)] y a continuación [340, (4)], ambas con el tope de [346, (6)] en la suma simple seleccionada. La aplicación es la de [345, §3] con la regla interior prolongada en el corredor, pues [346] opera en el mismo alcance de [338]. En los órdenes desde dos basta $T_d^j\le T_d^2$ en la primera línea.

En $[x_1,x_2]$ se reemplaza $W_H$ por
$$
 W_H T_d+q_H H^{-1/3}
  \left[
    \frac b{s_m}\{(d/s_m)^4+(e/s_m)^4+T_d+T'_e\}
      +T'_e q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\right],
    \qquad T'_e=s_H/e^2.                                          \tag{4}
$$
En efecto en [156, §6] usamos (7) de esa nota desde el segundo orden y [349, (1)] en el primero, incluyendo el factor de la derivada de la probabilidad de omisión multiplicado por $w_H=s_H^2$. Es el mismo producto en los usos de [348]. El ensayo recíproco en el primer orden parte de $S_1$ sin seleccionar. Para la duración puede elegir sus propios selectores.

## 4. Balance exacto

Todavía sin las pérdidas, $L_H/P_H$ tiene potencia $\Delta$ y $L_H(d/s_m)^4/P_H$ tiene potencia cero. Sean
$$
 \begin{aligned}
 J_0&=z+5/6+\Gamma-a,  & J_2&=2z+5/6+\Gamma,\\
 w&=\Gamma-1/3+(u-p)/3,& E&=\Gamma-1/3+p-(x+y)/3,\\
 z_e&=5/6+x/3-2\sigma+1/5 .
 \end{aligned}
$$
Los dos primeros corresponden a los dos sumandos de $T_* q_H/P_H$. Los dos siguientes a $W_H/P_H$ y $q_H H^{-1/3}b/(s_m P_H)$. El último es la potencia de $T'_e$. Todos los precios restantes, relativos a $P_H$, se controlan por la tabla.

| Uso | Potencia relativa | Máximo |
|---|---|---|
| (3) | $\Delta+p-D$ | $-11/102$ |
| (3) | $\Delta+12z$ | $-6/17$ |
| (3) | $J_0-2(1+x)/3+u$ | $0$ |
| (3) | $J_0-5/6-x/3$ | $-5/102$ |
| (3) | $J_2-2(1+x)/3+u$ | $-11/34$ |
| (3) | $J_2-5/6-x/3$ | $-5/51$ |
| (3), fuera de $[x_1,x_2]$ | $w$ | $-2/255$ |
| (4) | $w+z$ | $-161/510$ |
| (4) | $E-4a$ | $-1/15$ |
| (4) | $E-2/5$ | $-199/1275$ |
| (4) | $E+z$ | $-469/2550$ |
| (4) | $E+z_e$ | $-559/2550$ |
| (4) | $\Gamma-1/6+z_e$ | $-101/425$ |
| (4) | $\Gamma-1/3+x/3+z_e$ | $-793/2550$ |
| (4) | $\Gamma-2/3$ | $-14/51$ |

Por afinidad en cada tramo basta sustituir $-3\Gamma/2,x_1,0,x_2,3\Gamma$ dentro del rango respectivo, incluyendo los extremos. El cálculo racional está en [balance_350.py](balance_350.py). El único cero de la tabla corresponde a
$$
    \frac{17\Gamma}{10}-\frac23+
      \begin{cases}
           7x/15,&x\le0,\\
           -17x/60,&x\ge0 .
      \end{cases}
$$
En particular el equilibrio de esta fila en $x=0$ con $\Delta-4a=0$ determina el valor de $\Gamma$. El argumento que separa los dos sumandos de $T_*$ evita presuponer que $z+a$ sea negativo en todo el rango. Los exponentes omitidos se acotan por una constante fija por la suma de $\theta,\xi$ y las pérdidas de las notas aplicadas, elegidas en ese orden suficientemente pequeñas según $\alpha$. Las excepciones admiten potencias mayores que los grados fijos de uniones y momentos. Se concluye (2).

## 5. Forma y dos cartas del campo

El árbol y las medias en la raíz de [265, §2] dan como en [345, §5], absorbiendo la cantidad logarítmica de niveles,
$$
    v(\ell)=\kappa_{\sqrt\ell}p(\ell)-\ell^{-2}j(\ell)
                        +O_\epsilon(\ell^{-227/102+\epsilon}),
          \qquad p(\ell)=(1+\sqrt\ell)^{-2}.
$$
Por [143, (1)] y [160, (1)] se obtiene (1), con $c_{\rm fis}=c_{\rm ind}-J_*$. También $T(\ell,U)=O_\epsilon(\ell^{-227/102+\epsilon})$ para el grupo restante de [265, (1)]. Este orden aún no distingue los términos posibles en cinco medios.

Para los perfiles de [75] entre semilla y plano, $t=k\ell$ y $k\le\ell^\nu$ de grado fijo $\nu\ge1$, [75, (1)] y [63, (1)] dan con centro $kg_3$ y divisor $\sqrt\ell k^{1/3}$ distancia de Kolmogórov a TW GUE a lo sumo
$$
     C_{\nu,\gamma',\epsilon}
      (\ell^{-\gamma'}+k^{-2/3}+k^{2/3}\ell^{-139/51+\epsilon}),
                          \qquad 0<\gamma'<1/2 .
$$
Para el campo conservamos $\widehat b_\ell=1+\ell^{-1/2}+\kappa\ell^{-2}$ y el error independiente $O_\epsilon(\ell^{-5/2+\epsilon})$ de [115, (2)]. Por [260, §3] el cambio de los centros de [59] y [209] con $g_3,\widehat b_\ell$, usando en [209] el número efectivo de avances, cuesta en un compacto $\mathcal C$ a lo sumo
$$
    C_{\epsilon,\mathcal C}
          (K^{2/3}\ell^{-139/51+\epsilon}+K^{1/3}\ell^{-2+\epsilon})
$$
en las unidades de [326]. Se obtiene allí para $K,\ell\to\infty$ y $K\le\ell^\nu$ con $\nu<139/34$ fijo la misma convergencia conjunta en el acoplamiento de esa nota, uniforme en probabilidad en compactos de $s<t$, a $\mathcal L(x,s;y,t)$ para perfiles y visitas y a $\mathcal L(-x,s;-y,t)$ en la carta física. Con el mismo grado se obtiene la ley puntual para $k,\ell\to\infty$. En particular sirve **$0<a<139/173$ fijo** en $k=t^{a+o(1)}$. La igualdad queda abierta con estas tres correcciones. El resultado de centro exacto sigue admitiendo todas las sucesiones de [326]. $\square$
