# El orden 43 sobre 18 con tres correcciones

**15 de diciembre de 2026. Objetivo A.** Sustituimos el precio del conteo en [412] por [417]. Al crecer el exponente hasta $43/18$, la altura exigida por la calibración llega al extremo del alcance de [403] para la esquina. Mantenemos un margen fijo arbitrariamente pequeño en la calibración.

## 1. Resultado y alturas

Para $g$ de [56], con las constantes de [161, §1] y $T(\ell,U)$ de [265, (1)] uniformemente en los intervalos deterministas de esa nota, para todo $\epsilon>0$ fijo,
$$
 \boxed{\begin{aligned}
       g_3(\ell)&=\ell+2\sqrt\ell-\kappa/\ell
                                +b_P/\ell^{3/2}-c_{\rm fis}/\ell^2,\\
       |g(\ell)-g_3(\ell)|+|T(\ell,U)|
                               &\le C_\epsilon\ell^{-43/18+\epsilon}.
 \end{aligned}}                                                       \tag{1}
$$
Con este centro y la pendiente de [115, (2)] cuando corresponde, para altura y campos basta $0<a<13/16$ fijo.

Usamos $\lambda=\ell$, las $M=\lceil\ell^{120}\rceil$ filas de Poisson ordinarias independientes de tasa uno de [412, §1], tiempo $M\ell$, $R_*=2^{\lfloor5\log_2\ell\rfloor}$ y el mismo emplazamiento del bloque en $U$. Ponemos, con $0<\tau<\min(\epsilon,1/100)$,
$$
  \begin{gathered}
   \Gamma=5/9,\quad q=11/6+\Gamma=43/18,\quad
        P_H=H\ell^{-q},\qquad q_h=h/\ell,\quad s_h=\sqrt\ell h^{1/3},\\
   H_0=2^{\lfloor(\log_2\ell)/6\rfloor},\qquad
     R_{\rm alto}=2^{\lfloor(8/3-\tau)\log_2\ell\rfloor}.
  \end{gathered}
$$
El error de calibración de [340, (3)] es $O_\beta(\ell^{-q+\tau/3+\beta})$ para toda $\beta>0$. En el árbol de [400, §3] entre estas alturas, el costo por fila de las parejas faltantes entre bloques altos es $O(\ell^{-2}/R_{\rm alto})$ y el de las hojas $O_\beta(\ell^{-5/2+\beta}H_0^{2/3})$. Sigue bastando [412, (2)] a pérdida arbitraria para $2H_0\le H\le R_{\rm alto}$, con el nuevo $P_H$ y el mismo signo de la pareja $Z_{r_*}$ restada a la interacción de los dos hijos en el corte $r_*$.

En cada padre sean
$$
 \begin{gathered}
 x=\log_\ell H-1\in(-5/6,5/3-\tau],\quad y=3(x-\Gamma)/5,
       \qquad l=\lfloor\ell^{1+y}/16\rfloor,\quad -5/6\le y\le x,\\
    u=\min(x,0),\quad p=\max(x,0)/2,\quad Q_H=\ell^u .
 \end{gathered}
$$
Se usa [129, (3)]. Para $x\le0$ la esquina menos la pareja está cubierta por [400, §3]. Para $x>0$ se paga la pareja por separado a costo $O(\ell^{-2})$. En $0<x\le99/100$ se usa [252, (2)] con $\iota=1/1000$ y $\zeta=1/100$. En $[99/100,7/5]$ y $[7/5,5/3-\tau]$ se usa [403, (2)] con $\gamma=1/1000$ y, respectivamente,
$$
           (\rho,\eta)=(3/4,1/1000),\qquad(1-\tau,\tau/4).
$$
En el último tramo $1+x\le 2+2\rho/3-\eta-\tau/12$. El término de la esquina en $\ell^{-5/2}l^{5/3}$ tiene potencia relativa $5y/3-x+\Gamma=0$. Los demás se cubren pues $-2+2/1000+2\rho+5/6+\Gamma-x<0$ en cada tramo positivo, usando $\rho=0$ en el de [252] y aun $\rho=1$ **sólo en la cuenta del precio** del último.

## 2. Etapas de cada par separado

Como en [412, §2], de cada par de hueco $l$ o $2l$ se retiran sucesivamente las últimas $R=2^j l$ filas del intervalo izquierdo, para $j=0,1,\ldots$ con
$$
  Y=y+j\log_\ell 2\le Y_*,
  \qquad
  Y_*=\begin{cases}
       \min(x,9/50),& x\le12/25,\\
       \min(x,4x/3-4/9),& x>12/25 .
       \end{cases}
$$
En ambos tramos $y\le Y_*\le x$. Se resta la interacción posterior de la anterior y se agrega al final la interacción del par alejado con $Y=Y_*$. Se usa el centro del hueco antes de cada retirada para $f$ y $m=\lfloor R/4\rfloor$, también para el alejado con el hueco final y el último $R$. Los redondeos y la última etapa conservan $m\asymp R\asymp\ell^{1+Y}$. La suma retirada es $\le H/8$ y el hueco en la resta mide $R$ o $R+l$. Hay al menos $m$ filas libres a cada lado de la frontera, $f-\max A^+=O(R)$, y todos los grupos tienen entre $H/4$ y $H$ filas como en [412].

Las restas se clasifican así.

* **Corta** si $x\le19/50$ e $Y\le0$. Para $x\le0$ se usa [410] y para $x>0$ se usan [389], [409] y [416, §1]. En el segundo caso $1+Y\ge2/3$, $H\le\ell^{69/50}$ y $R\le\ell$. Para $x\le0$ incluso en la alejada $2+3Y-x\ge1/3$, de modo que $m^3/H\ge\ell^{1/4}$ para $\ell$ grande.
* **Media** en las restantes de $x\le12/25$. Para verificar las cotas se incluye todo el dominio cerrado con $0\le x\le12/25$, $Y\le9/50$ y alguna de las condiciones $Y\ge0$ o $x\ge19/50$, siempre con $y\le Y\le x$. En las restas efectivas $H>\ell$ y se cumplen las hipótesis de tamaño de [379, §1], en particular $1+Y\ge1-79/750>18/25$.
* **Alta** para $x>12/25$. Se puede tener $R<\ell$. Aplicamos [401] con [416, §2], usando el cargo por longitud y el pago de entrada. En efecto $1+Y\ge1-17/375>9/10$ y $1+Y+1/2-p>1/4$, que dejan margen para (3) de [416]. En la alejada final siempre se usa [417] con sus propias reglas.

En las cortas y medias, $m\le\ell^{6/5}$ y se aplica [417] con cargos de $v_2$ para $H>\ell$ y cero en otro caso. Mantenemos $b,B,\xi$ de [412, §3]. En particular $b$ tiene potencia $p+\xi$ y $B=o(s_M)$.

## 3. Mallas y potencias

Repetimos las definiciones de [412, §§3–5] con estos valores de $\Gamma,x,Y$. En detalle,
$$
 \begin{gathered}
    \sigma=5/6+Y/3,\quad \Delta=\Gamma+u-Y/3,\qquad
    E=\Gamma-1/3+p-(x+Y)/3,\qquad w=\Gamma-1/3+(u-p)/3,\\
    g_*=\begin{cases}
       p+u-Y,&\text{corta},\\
       (x-\max(0,Y))/2,&\text{media o alta},\\
       0,&\text{alejada},
    \end{cases}
    \qquad
    g_0=\begin{cases}p,&\text{corta},\\g_*,&\text{demás}.\end{cases}
 \end{gathered}
$$
Para las altas con $\Delta\le g_*$ usamos sólo [416, (4)]. En las demás situaciones tomamos
$$
 \begin{gathered}
    4a_d=\begin{cases}
        \Delta-g_*,&\text{alta},\\
        \max(\Delta-g_*,E+u),&\text{otras},
    \end{cases}\qquad D=\sigma-a_d,\qquad
       d=s_m\ell^{-a_d-\theta},\qquad n=64.
 \end{gathered}
$$
$\theta$ es aquí una pérdida positiva arbitrariamente pequeña, distinta de la razón de amplitudes que en [417] lleva esa letra. Dicha razón tiene potencia $-g_0$ y la del nodo malo en [417] es $-g_*$. En las clases que usan [417], para $-2/3\le x\le4/3$ se emplea [412, (6)] para la duración, con
$$
       e=s_m\ell^{-a_e},\qquad
       a_e=\begin{cases}3/50,& x\le-1/4,\\9/100,&x>-1/4.\end{cases}
$$
En las mismas clases fuera de ese intervalo usamos la duración directa $W_H=q_H Q_H H^{-1/3} b/s_H$. En las altas con malla basta [401, (2)] en la extensión de [416], con duración acotada por $C\ell^{-g_*} W_H$ antes de pérdidas.

Con $\xi,\theta$ aún en cero, el cálculo de §4 comprueba $a_d\ge0$, $D>\max(1/2,p)$ y $\sigma-a_e>\max(1/2,p)$ cuando se usa $e$. En cortas y medias se tiene además $D>2p$ y $\sigma-a_e>2p$ en sus usos. Para $x<-2/3$ en las cortas esto último sobre $D$ es automático. En el caso directo $\sigma>p$. Por finitud todos los márgenes estrictos se mantienen para pérdidas suficientemente pequeñas. Así se satisfacen los márgenes de [417], [401] y los de [411], [391] o [402] para las duraciones, según [412, §4]. En particular para las alejadas de $H>\ell$ y para las altas se exige el margen sobre $2b$ al usar la malla, ya que se emplea el pago de entrada. No se requiere que $d$ supere $B$ en esas aplicaciones.

Después de dividir por $P_H$ y antes de pérdidas, las potencias se calculan con
$$
 \begin{gathered}
 z=p+5/6+x/3-2D,\qquad z_e=5/6+x/3-2\sigma+2a_e,\\
 A=z+5/6+\Gamma-a_d,\quad K_2=2z+5/6+\Gamma,\qquad
 J_2=A-5/6-x/3,\\
 \psi=\begin{cases}Y,&\text{corta},\\u,&\text{otras},\end{cases}\qquad
   \zeta=\begin{cases}(Y-x)/3,&\text{corta},\\0,&\text{otras}.\end{cases}
 \end{gathered}
$$
La primera contribución de [417, (1)] tiene potencia
$$
                I=\Gamma-2/3+p-g_0-Y+\psi.
$$
Para su segundo término, en $x\ge0$ usamos la potencia
$$
              J_+=J_2-g_0+\min(0,\zeta+\max(0,x+\zeta)).
$$
En $x\le0$ usamos
$$
 \begin{aligned}
     J_-&=J_2+\zeta+Z_*,\\
     Z_*&=\max\left\{x,\ -1/6+x/3,\
       \begin{cases}
            1/4+3(x+\zeta)/4,& x\le-1/2,\\
            \max(3(x+\zeta)/4,-1/2-2x/3),& x>-1/2 .
       \end{cases}\right\}
 \end{aligned}
$$
por [390, (3)] con $P=\ell^{x+\zeta}$ a factores constantes. El $x=0$ efectivo usa $J_-$, con los dos límites controlados en el cálculo. Se ensayan también ambos lados en $x=-1/2$. Es importante conservar $\zeta$ en la potencia del soporte en $Z_*$. Por ejemplo en $x=-1/2$, $Y=y$ con la rama izquierda, pagar $P=\ell^x$ en su lugar da un costo relativo de potencia positiva.

## 4. Balance racional

La primera fila comprueba el paso y las restantes dan los máximos de cada potencia relativa a $P_H$. Para las altas con malla se restituye $a_d$ en la potencia $A$ de la suma simple, ya que [401, (2)] no tiene $d/s_m$ en ese término.

| Uso | Potencia | Máximo |
|---|---|---|
| Paso | $z$ | $-5/72$ |
| Nodo malo | $\Delta-g_*-4a_d$ | $0$ |
| Vecino | $\Delta-g_*+p-D$ | $-61/1800$ |
| Resto | $\Delta-g_0+64z$ | $-40/9$ |
| Conteo, corta | $I$ | $-1/9$ |
| Conteo, media | $I$ | $-13/2250$ |
| Conteo, alejada | $I$ | $-23/450$ |
| Costo menos conteo | $J_-$ | $-1/72$ |
| Costo menos conteo | $J_+$ | $-61/1800$ |
| Órdenes desde dos | $K_2-2(1+x)/3+u$ | $-7/300$ |
| Órdenes desde dos | $K_2-5/6-x/3$ | $-19/300$ |
| Alta con malla | $A+a_d-2(1+x)/3-g_*$ | $-17/225$ |
| Alta con malla | $A+a_d-5/6-x/3-g_*$ | $-37/450$ |
| Alta, duración | $w-g_*$ | $0$ |
| Alta directa | $\Delta-g_*$ | $0$ |
| Duración directa | $w$ | $0$ |
| Duración desde orden dos | $w+z$ | $-157/1800$ |
| Duración simple | $E-4a_d+u$ | $0$ |
| Duración simple | $E-4a_e+u$ | $-7/300$ |
| Duración simple | $E+z-a_d+u$ | $-7/2250$ |
| Duración simple | $E+2z+u$ | $-178/1125$ |
| Duración simple | $E+z_e-a_e+u$ | $-169/900$ |
| Duración simple | $E+2z_e+u$ | $-119/225$ |
| Duración simple | $\Gamma-1/6+z_e$ | $-23/900$ |
| Duración simple | $\Gamma-1/3+x/3+z_e$ | $-91/1125$ |
| Duración simple | $\Gamma-2/3$ | $-1/9$ |

El archivo [balance_418.py](balance_418.py) reproduce el cálculo con fracciones. Cortamos el dominio $-5/6\le x\le5/3,\ y\le Y\le x$ por las verticales de abscisas
$$
   -2/3,\ -1/2,\ -1/4,\ 0,\ 9/50,\ 19/50,\ 12/25,\ 5/9,\ 4/3,\ 7/5
$$
y por las rectas
$$
 \begin{gathered}
      Y=0,\quad Y=9/50,\quad Y=4x/3-4/9,\qquad
                  x+2Y=0,\quad 2x+Y=0,\\
      \Gamma-x/2+Y/6=0,\qquad\Gamma-x/2-Y/3=0,\\
      1/3-2x/3+Y=0,\qquad 1/3-2x/3=0,\qquad
                              1/3-2x/3+Y/2=0 .
 \end{gathered}
$$
Las dos rectas oblicuas por el origen contienen los cambios de fórmula de $J_+$ en las cortas. La segunda línea da la transición a la cota directa en las altas. La tercera recoge los empates en $4a_d$ como en [412, §5]. Cada dominio se cubre por caras cerradas de esta partición. En las alejadas se usa la gráfica de cada una de las dos reglas para $Y_*$ en su tramo cerrado. En cada cara bastan verificaciones afines, ensayando cada argumento del máximo para $Z_*$ por separado. La comprobación en los vértices incluye todos los límites aplicables a la cara, también si la cara es un segmento y también para las dos reglas de $a_e$. Los lemas para los parámetros efectivos se usan sólo según las clases de §§2–3. Las intersecciones arrojan 74 vértices distintos y 1289 evaluaciones para la tabla.

Como en [412, §5] todas las pérdidas por los cambios de pasos, los redondeos, los factores polilogarítmicos y las sumas sobre etapas y padres son de potencia arbitrariamente pequeña en el precio por fila, tomando $\theta,\xi$ y las pérdidas de cada nota suficientemente pequeñas y usando $n=64$ fijo. Incluso con $a_d=0$ queda el margen de $\theta$ para $d/s_m$. Se obtiene [412, (2)] con el $P_H$ actual.

## 5. Consecuencias

En la suma sobre el árbol se usa [117, (1)] y el recuento de parejas de [400, §3]. Con la calibración de §1 y pérdidas suficientemente pequeñas se obtiene
$$
       v(\ell)=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
                       -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-43/18+\epsilon})
$$
por [265, §2]. Como en [412, §6], por [143, (1)], [160, (1)] y [161, §1] el término $c_{\rm fis}=c_{\rm ind}-J_*>0$ de la pérdida se resta en la forma. La cota sobre $T$ sigue por [265, (2)] y $j(\ell)-J_*=O_\epsilon(\ell^{-1/2+\epsilon})$. Queda probado (1).

En [407, (1)] con $\lambda=\ell=t/k$, $d=k$, el cambio de centro a $k g_3(\ell)$ cuesta a lo sumo $C_\epsilon k^{2/3}\ell^{-26/9+\epsilon}$ en las unidades de la altura y por densidad acotada también en la comparación de Kolmogórov con Tracy–Widom GUE. Es decir, queda la tasa
$$
  C_{\epsilon,\gamma,B}\big(\ell^{-\gamma}+k^{-2/3}
                         + k^{2/3}\ell^{-26/9+\epsilon}\big)
                         \qquad(0<\gamma<1/2)
$$
con las mismas elecciones de perfil entre semilla y plano, visitas, inclusión de extremos y perturbaciones de esa nota. Para el campo en [326, (2)–(4)], $T=K\ell$, por [115, (2)] con $\widehat b_\ell=1+\ell^{-1/2}+\kappa\ell^{-2}$ el costo adicional en [406, (4)] para cada compacto $\mathcal C$ de $s<t$ es
$$
       C_{\epsilon,\mathcal C}
          (K^{2/3}\ell^{-26/9+\epsilon}+K^{1/3}\ell^{-2+\epsilon}).
$$
Se conservan las tres cartas, los índices efectivos en los tiempos físicos, las elecciones simultáneas y el acoplamiento de [406]. Con perturbaciones que se anulan en las unidades de allí, el límite en probabilidad uniforme en compactos es el paisaje en perfiles y visitas y su reflexión espacial en los tiempos físicos. Esto vale con piso y con los crudos por el acceso común de [406, §1], para $K,\ell\to\infty$ y $K\le\ell^\nu$ con $\nu<13/3$ fijo. Para la altura basta lo mismo en $k$. Se obtiene $0<a<13/16$ fijo para $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$ según el caso. El rango es suficiente. No se decide el borde ni el coeficiente total a orden $5/2$. $\square$
