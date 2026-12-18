# Tres correcciones hasta orden 41 sobre 18

**15 de diciembre de 2026. Objetivo A.** La reducción de amplitud en el nodo malo permite ensanchar la malla de [375] en dos tramos positivos. En el balance continuo vuelven a ser críticos los grupos de tamaño comparable con $\ell$. Se alcanza además el límite de dos de los precios de las escalas extremas.

## 1. Resultado, árbol y esquina

Con la forma y el centro de [375, (1)] y el grupo $T$ de [265, (1)], para cada $\epsilon>0$,
$$
 \boxed{\displaystyle
     |g(\ell)-g_3(\ell)|+|T(\ell,U)|
                      \le C_\epsilon\ell^{-41/18+\epsilon}.}        \tag{1}
$$
Con esas tres correcciones basta $0<a<25/31$ fijo para la altura y el campo con la pendiente aproximada de [115]. No se determina el caso de igualdad.

Usamos
$$
  \Gamma=4/9,\qquad q=11/6+\Gamma=41/18,\qquad
  H_0=2^{\lfloor(\log_2\ell)/3\rfloor},\qquad
  R_{\rm alto}=2^{\lfloor7(\log_2\ell)/3\rfloor}.
$$
En la raíz determinista de $M=\lceil\ell^{120}\rceil$ filas de Poisson independientes de tasa uno y duración $M\ell$, centramos el bloque de $R_*=2^{\lfloor5\log_2\ell\rfloor}$ filas dentro de un intervalo de [265]. Los márgenes serán de al menos $M/5$. Por el árbol de [340, §2] la comparación con la suma de medias de los costos a altura $R_{\rm alto}$ dividida por $R_*$ cuesta $O_\alpha(\ell^\alpha/(\ell s_{R_{\rm alto}}))=O_\alpha(\ell^{-q+\alpha})$ por fila para todo $\alpha>0$. Aquí $s_h=\sqrt\ell h^{1/3}$, $q_h=h/\ell$. Las hojas a altura $H_0$ pagan por [370, (4)] el error por fila $C_\alpha\ell^{-5/2+\alpha}H_0^{2/3}\le C_\alpha\ell^{-q+\alpha}$ al aislar el costo de cada visita y sustraer la interacción de cada pareja vecina interior. El precio por fila para completar las parejas en la media es $O(\ell^{-2}/H_0)$ por [265, §2], también admisible.

Para cada padre de altura $2H_0\le H\le R_{\rm alto}$ con hijos $A_1,A_2$ vamos a probar
$$
  |\mathbb E\delta(A_1,A_2)|\le
         C_\alpha\ell^\alpha P_H,\qquad
             P_H=H\ell^{-q}=q_H\ell^{-5/6-\Gamma}.                 \tag{2}
$$
Tomemos
$$
  x=\log_\ell H-1\in(-2/3,4/3],\quad
  y=3(x-\Gamma)/5,\quad l=\lfloor\ell^{1+y}/16\rfloor,
                          \qquad m=\lfloor l/4\rfloor .
$$
En particular $1+y\ge1/3$, $y\le x$ y el ancho $l$ cabe en [129, (3)]. Se conserva su despiece con signos $+,+,-,+$, los tres pares separados con grupos de tamaños en $[7H/16,H/2]$, y una esquina de ancho $l$. Usamos [117, (2)] en la esquina con los intervalos previos exteriores a las dos filas como en [375, §2]. Hasta $x=49/50$ tomamos [252, (2)] con $\zeta=1/50$, $\iota=1/500$. Después tomamos [344, (2)] con
$$
     \rho=101/200,\qquad \gamma=\eta=1/500,\qquad
                 7/3<2+2\rho/3-\eta .
$$
Es admisible $\rho>1/2$ por [344, §1]. El precio en primera media salvo pérdidas libres es $\ell^{-5/2}l^{5/3}$ más $\ell^{-2+2\gamma}$ en el primer caso o $\ell^{-2+2\gamma+10\rho/3}$ en el segundo. La primera potencia relativa a $P_H$ es $5y/3-x+\Gamma=0$, y las otras dos quedan cubiertas por
$$
       -2+2\gamma+5/6+\Gamma+\max(2/3,10\rho/3-49/50)<0 .
$$

## 2. Los pares separados

Para cada uno de esos tres pares $A,J$ escribimos
$$
     u=\min(0,x),\qquad p=\max(0,x)/2,\qquad Q_H=\ell^u.
$$
El símbolo $Y$ indica que se usan $m_1\asymp\ell^{1+Y}$ filas libres a cada lado de una frontera. Las distancias a los extremos lejanos son siempre $\le2H$. En ausencia de otra indicación se usa $Y=y$ con $m_1=m$ en el centro del hueco inicial de $l$ o $2l$ filas. Los cambios son los siguientes.

* **Etapas en $[-1/5,1/3]$.** Ponemos $Y_*=y+3/25-3p/5$. En [374, (2)] retiramos sucesivamente las $R_j=2^j l$ filas izquierdas más próximas al hueco, hasta la última longitud $\le\ell^{1+Y_*}/16$. Se tiene $-2/5<y<Y_*<\min(0,x)$ y para $x\ge0$ también $y>-7/25$, con márgenes fijos. Los tamaños se mantienen en $[H/4,H]$ y en cada resta se conserva la frontera anterior a retirar $R_j$, con margen $\lfloor R_j/4\rfloor$, $Y=y+j\log_\ell 2$. Al acabar se usa la interacción alejada con nueva frontera y $Y=Y_*$. La construcción del hueco en [374, §2] vale hasta $x=1/3$ pues sólo requiere esos márgenes. Para $x\le0$ se usa la cota de [374, §1] y para $x>0$ en cada resta se usa **[379, (1)]**, con $R_j\le\ell$, $R_j,m_1\ge\ell^{18/25}$ para $\ell$ grande. Se gana $p$ en la potencia del error de malla.
* **Retirada intermedia en $[3/5,2/3]$.** Se retira una sola vez $R=\lfloor\ell^{1+y+1/32}/16\rfloor$. La interacción alejada usa $Y=y+1/32$ y la resta usa [379, (1)] con $Y=y$. Aquí $0<y<y+1/32<x$ con márgenes. El ahorro de potencia en el error de malla es $(x-y-1/32)/2$. Se conserva la estimación de la duración por las dos mallas.
* **Retirada alta en $[1,4/3]$.** Se usa como en [375, §2] una sola retirada con $R=\lfloor\ell^{1+y+1/8}/16\rfloor$, $0<y<y+1/8<x$. La interacción alejada usa $Y=y+1/8$ y la resta usa [373, (1)] con $Y=y$. El ahorro es $(x-y-1/8)/2$, en esta ocasión también en el producto con el residuo sin pedir la mejora de la suma simple.

En las dos retiradas de una sola vez, $R=o(H)$, las longitudes restantes son $\ge H/4$ y en la interacción alejada se toma $m_1=\lfloor R/4\rfloor$ a ambos lados de la mitad del nuevo hueco. Los cortes de filas y los parámetros de las mallas son deterministas. Los selectores se calculan en los relojes como en [156, §2], con las variantes de [348, §5], [368, §2] y [379, §§3–4] que retiran $p_0=\max J-f+m_1$ filas para conservar el margen derecho cuando lo requiere el precio del residuo.

## 3. Precios y márgenes

Sean
$$
 \begin{gathered}
 \sigma=5/6+Y/3,\qquad \Delta=\Gamma+u-Y/3,\qquad
                    a_d=\Delta/4+\beta,\\
 \beta=
 \begin{cases}
    -1/12-x/3,&-1/3\le x\le-1/4,\\
    -p/4,&\text{restas de las etapas},\\
    -1/80,&\text{resta intermedia},\\
    -1/32,&\text{resta alta},\\
    0,&\text{demás casos},
 \end{cases}\\
 D=\sigma-a_d,\qquad z=p+5/6+x/3-2D .
 \end{gathered}
$$
Tomamos $n=64$ y $d=s_{m_1}\ell^{-a_d-\theta}$, con $\theta>0$ pequeño. En $[-1/3,2/3]$ se usa además $e=s_{m_1}\ell^{-1/10}$. Los topes $b,B$ se toman como en [375, §3], con exponente libre $\xi>0$. Para $x\le0$ se usan cargos nulos. Para $0<x\le2/3$ se aplican los de [126, §4] con [138, §1], siguiendo la convención de [379, §2] en las restas. Después se toman los de [340, §4]. Sea $g_*$ la ganancia en la potencia del error de malla indicada en §2, igual a cero en todos los casos sin resta.

Sin las pérdidas, las potencias de $b,d,T_d=b s_H/d^2$ son $p,D,z$. Sustituyendo los extremos indicados en §4 se cumple
$$
 \begin{gathered}
  \Delta\ge0,\qquad a_d\ge0,\qquad
  D>\max(1/2,p),\qquad z\le-1/144,\\
  D>2p,\quad 1+Y<6/5\quad(x\le 2/3),\qquad
     \sigma-1/10>\max(1/2,2p)\quad(-1/3\le x\le2/3),\\
                  3(1+Y)>1+x+1/2\quad (x\le0).
 \end{gathered}
$$
Las desigualdades estrictas tienen márgenes uniformes. En las etapas se usa además que $D$ crece con $Y$, $z$ decrece, $\Delta,a_d$ son no negativos hasta $Y_*$ y $1+Y_*<1$. Se puede usar $c_1=3/10$ para el margen inferior de $m_1$, contando los pisos. Esto da los márgenes de [375, §3] para sus correspondientes precios, con $B\ll\min(d,e)$ en el rango de dos pasos y $2b\ll d$ en toda altura, por potencias. El crecimiento de $B$ por encima de $d$ en las últimas alturas está autorizado por la inversión a tope $2b$ de [340, §4]. En ese caso $B=o(s_M)$. Se satisfacen los requisitos de ambos pasos en [379, §1] en sus usos.

Como en [375, (3)] se toman
$$
 \begin{gathered}
    L_H=b^2 Q_H^2/s_{m_1},\qquad
    \mathcal M=L_H((d/s_{m_1})^4+b/d+T_d^n),\qquad
    W_H=q_H Q_H H^{-1/3} b/s_H,\\
    T_d(d/s_{m_1}+T_d)q_H(Q_H H^{-2/3}+1/s_H)
                   +\ell^{-g_*}\mathcal M+W_H .                    \tag{3}
 \end{gathered}
$$
Se trata de cotas del módulo de la media con pérdidas arbitrarias. Fuera de las restas se llega a (3) por [348, (7)] para $x\le0$, [156, (1)] hasta $x=2/3$ y [340, (4)] a continuación, con [346, (6)] en el primer orden de los dos últimos. Usamos las sustituciones siguientes.

1. Para $x\le-1/4$ el sumando con $T_d(d/s_{m_1})q_H/s_H$ lleva el factor $Z_H(q_H)$ de [372, (3)] por [372, (4)]. Para $-1/3\le x\le2/3$, $W_H$ se sustituye por [350, (4)] con $m_1$ en lugar de $m$. Son usos del mismo cálculo de [375, §3] pues se estima por separado la duración antes de aplicar el precio al residuo.
2. En las restas de las etapas se usa la potencia $-p+\min(0,(2x+Y)/3)$ en lugar de $u$ en el término $T_d(d/s_{m_1})q_H Q_H H^{-2/3}$. Es [368, (1)] con [374, §1] para $x\le0$ y [379, (1)] para $x>0$. En la resta intermedia basta [379, (1)] sin usar su reducción adicional en la suma simple. En todas estas restas se hace la sustitución de duración del punto 1.
3. En la resta alta se sustituye **sólo** el primer producto completo de (3) por $\ell^{-g_*}T_d q_H(H^{-2/3}+1/s_H)$ por [373, (1)]. El precio de duración es $W_H$.

## 4. Balance y verificación

En unidades de $P_H$ escribimos
$$
 \begin{gathered}
  J=z+5/6+\Gamma-a_d,\quad I=J-2(1+x)/3+u,\quad
  K_2=2z+5/6+\Gamma,\\
  w=\Gamma-1/3+(u-p)/3,\quad E=\Gamma-1/3+p-(x+Y)/3,\quad
  z_e=5/6+x/3-2\sigma+1/5 .
 \end{gathered}
$$
En la tabla $J$ es una potencia. La potencia de $L_H/P_H$ es $\Delta$ y las del factor $Z_H(q_H)$ son las de [375, §4], pues $H>\ell^{1/3}$. En las sumas simples la fila directa incluye la retirada intermedia en sus dos términos y el alejado de la retirada alta. Las dos filas de la resta alta reemplazan en ella a las de las sumas simples y las de orden dos en adelante del residuo.

| Uso | Potencia relativa | Máximo |
|---|---|---|
| Nodo malo | $\Delta-4a_d-g_*$ | $0$ |
| Vecino | $\Delta+p-D-g_*$ | $-1/36$ |
| Resto | $\Delta+64z-g_*$ | $-371/720$ |
| Simple directa | $I$ | $-1/225$ |
| Alejada de las etapas | $I(Y_*)$ | $-1/900$ |
| Etapas | $I(y)-p-u+\min(0,(2x+y)/3)$ | $0$ |
| Simple con $Z_H$ | $J-5/6-x/3$ más su potencia | $0$ |
| Simple sin $Z_H$ | $J-5/6-x/3$ | $-1/36$ |
| Desde orden dos | $K_2-2(1+x)/3+u$ | $-1/6$ |
| Desde orden dos | $K_2-5/6-x/3$ | $0$ |
| Resta alta | $J+a_d-2(1+x)/3-g_*$ | $-4/9$ |
| Resta alta | $J+a_d-5/6-x/3-g_*$ | $-5/18$ |
| Duración directa | $w$ | $0$ |
| Desde orden dos | $w+z$ | $-8/45$ |
| Duración simple | $E-4a_d$ | $0$ |
| Duración simple | $E-2/5$ | $-1/45$ |
| Duración simple | $E+z$ | $-2/225$ |
| Duración simple | $E+z_e$ | $-1/18$ |
| Duración simple | $\Gamma-1/6+z_e$ | $-7/45$ |
| Duración simple | $\Gamma-1/3+x/3+z_e$ | $-1/6$ |
| Duración simple | $\Gamma-2/3$ | $-2/9$ |

Para verificar los máximos de las etapas basta tomar $Y=y$ en sus restas. En efecto $\beta$ y $g_*$ no varían con $Y$. Las pendientes de $D,z,J,z_e$ son $5/12,-5/6,-3/4,-2/3$. La potencia del soporte aumenta con pendiente $\le1/3$, y las filas con $-4a_d$ son constantes en $Y$. Las demás potencias de las restas no crecen. En particular las partes de duración que usan la segunda malla no pueden empeorar. En el extremo $Y=y$ la potencia de la fila de etapas es
$$
   \frac{17}{10}\Gamma-\frac23+
      \begin{cases}
             7x/15,&x\le0,\\
             -17x/60,&x\ge0
      \end{cases}
            -p/4-p-u+\min(0,13x/15-\Gamma/5).
$$
En comparación con [375, §4] el cambio de paso resta $p/4$. La función tiene pendientes $1/3,-1/24,-109/120$ en los tramos determinados por $0,3\Gamma/13$, respectivamente. Su máximo se alcanza en cero y vale $3\Gamma/2-2/3$. En la rama de altura pequeña se agota también la fila con $Z_H$ por su potencia $-1/2-2x/3$ en el extremo $x=-2/3$. A altura mayor la fila $K_2-5/6-x/3$ se agota al aproximar $x=1$ por abajo.

El programa `balance_380.py` verifica las potencias por aritmética racional sustituyendo los puntos admisibles de
$$
      -2/3,\quad -1/3,\quad-1/4,\quad -1/5,\quad 0,\quad
        4/39,\quad 1/3,\quad3/5,\quad 2/3,\quad 1,\quad 4/3 .
$$
Se ensayan ambas reglas en los extremos de cambio, incluida la elección sin malla recíproca en $x=-1/3$. Cada uso y cada sumando del factor de soporte es afín en los tramos correspondientes. Por tanto basta la lista finita. Se absorben las desviaciones de exponentes de los pisos como en [374, §2], de orden $1/\log\ell$. Se elige primero $\theta>0$ pequeño frente a la pérdida requerida y luego $\xi$ y las pérdidas de las cotas auxiliares, conservando $z+\xi+2\theta<0$ y todos los márgenes estrictos. El orden es fijo y dentro del padre hay a lo sumo $O(\log\ell)$ etapas, de modo que las pérdidas se absorben en $\ell^\alpha$ para todo $\alpha>0$ prefijado. Esto da (2).

## 5. Consecuencias

Por [117, (1)] la interacción en cada división se resta de la suma de los dos costos. Al sumar las medias de (2) hay $R_*/H$ padres en cada nivel. Con $\alpha<\epsilon/2$ se absorbe el número de niveles, y se obtiene como en [375, §5]
$$
      v(\ell)=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
                 -\ell^{-2} j(\ell)+O_\epsilon(\ell^{-41/18+\epsilon}).
$$
Las medias de [265, §2] son las de la misma raíz. Por [143, (1)] y [160, (1)], el coeficiente de $\ell^{-2}$ es $+c_{\rm fis}$ en $v$ y $-c_{\rm fis}$ en $g$. La positividad estricta de $c_{\rm fis}=c_{\rm ind}-J_*$ se verificó en [163, (1)]. Con [265, (2)] se obtiene (1) uniformemente en sus intervalos deterministas. Sigue sin estimarse el término total a cinco medios.

Los dos errores de centro del campo al usar $g_3,\widehat b_\ell=1+\ell^{-1/2}+\kappa\ell^{-2}$ en lugar de los centros exactos se acotan como en [375, §5] por
$$
              C_{\epsilon,\mathcal C}
                  (K^{2/3}\ell^{-25/9+\epsilon}
                         +K^{1/3}\ell^{-2+\epsilon}).
$$
El segundo usa [115, (2)], independientemente del desarrollo del valor. Para $K,\ell\to\infty$ con $K\le\ell^\nu$ y $\nu<25/6$ fijo, queda la convergencia uniforme en probabilidad en compactos a $\mathcal L$ en perfiles y visitas y a su reflexión espacial conjunta en los tiempos físicos, bajo el acoplamiento y las libertades de [326, (2)–(5)]. En la última carta se emplean los índices efectivos para los dos centros. Se puede usar directamente [87, (1)] por la transferencia del final de [375]. Para la altura entre semilla y plano de [75] con centro $kg_3$ y escala $\sqrt\ell\,k^{1/3}$ el precio adicional en distancia de Kolmogórov es $\le C_\epsilon k^{2/3}\ell^{-25/9+\epsilon}$, por [63, (1)]. Así basta el mismo grado, y para $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$ basta $0<a<25/31$ fijo en todas las formulaciones. $\square$
