# Tres correcciones hasta orden nueve cuartos

**15 de diciembre de 2026. Objetivo A.** En tamaños próximos a $\ell$ dividimos la interacción en una contribución con las exigencias alejadas del corte y un cambio sobre una malla común. El costo de la primera cae por el margen adicional. En el cambio disminuyen simultáneamente la amplitud y la probabilidad de activación del peso.

## 1. Resultado y árbol

En la notación de [161], [265] y [350], para todo $\epsilon>0$,
$$
 \boxed{\begin{aligned}
    g_3(\ell)&=\ell+2\sqrt\ell-\kappa/\ell
                     +b_P/\ell^{3/2}-c_{\rm fis}/\ell^2,\\
    |g(\ell)-g_3(\ell)|+|T(\ell,U)|
              &\le C_\epsilon\ell^{-9/4+\epsilon}.
 \end{aligned}}                                                    \tag{1}
$$
Para $T$ se usan los intervalos deterministas de [265, §1]. Para la altura con centro $kg_3(\ell)$ y el campo con las sustituciones de §5 se obtiene en particular el rango **$0<a<33/41$ fijo**.

Sea $\alpha>0$ fijo arbitrariamente pequeño, menor que $1/100$. Usamos la raíz de [340, §2], de $M=\lceil\ell^{120}\rceil$ filas independientes de Poisson de tasa uno con $\lambda=\ell$ y los costos de [117] con anulación en inviabilidad. En [340, (3)] tomamos
$$
     \Gamma=5/12,\qquad
     R_* =2^{\lfloor5\log_2\ell\rfloor},\quad
     R_{\rm alto}=2^{\lfloor(9/4-3\alpha)\log_2\ell\rfloor},\quad
     H_0=2^{\lfloor(\log_2\ell)/4\rfloor}.
$$
Se usa $R_{\rm alto}$ como altura de las hojas en esa calibración, con precio por fila $C_\alpha\ell^\alpha/(\ell s_{R_{\rm alto}})\le C_\alpha'\ell^{-9/4+2\alpha}$, $s_h=\sqrt\ell\,h^{1/3}$. En cada una continuamos el árbol por mitades hasta $H_0$. Para un padre de altura $H$ de esta continuación, $H_0<H\le R_{\rm alto}$, con mitades $A_1,A_2$, probaremos
$$
       |\mathbb E\delta(A_1,A_2)|\le C_\alpha\ell^{4\alpha} P_H,
        \qquad P_H=q_H\ell^{-5/6-\Gamma}=H\ell^{-9/4},\quad
                       q_H=H/\ell.                                \tag{2}
$$
Se usa $\delta(A_1,A_2)=D_{A_1}+D_{A_2}-D_{A_1\cup A_2}$, con $\mathbb E$ en la raíz ordinaria entera.

## 2. Esquina y grupos

Sean $x=\log_\ell H-1$, $u=\min(x,0)$, $p=\max(x,0)/2$, $Q_H=\ell^u$. Tenemos $-3/4\le x\le5/4-3\alpha$. Por [129, (3)] separamos la esquina de ancho $l$. Para $x\le1/2$ usamos [252, (2)] con $\iota=\alpha$. Para $x>1/2$ tomamos en [344, (2)] $\rho=3/8$, $\gamma=\alpha$, $\eta=2\alpha$. En efecto $2+2\rho/3=9/4$ y disponemos del margen de $3\alpha$. La esquina cuesta
$$
     C_\alpha\ell^\alpha\left[
       \ell^{-5/2}l^{5/3}+
          \begin{cases}
          \ell^{-2+2\alpha},&x\le1/2,\\
          \ell^{-3/4+2\alpha},&x>1/2.
          \end{cases}\right].
$$
En los dos casos el término independiente de $l$ cabe en (2). Si $x\le-5/8$ basta tomar $l=H/2$ por $2x/3+\Gamma\le0$. Para $x>-5/8$ sea
$$
         y=3(x-\Gamma)/5,\qquad
           l=\lfloor\ell^{1+y}/16\rfloor,\qquad m=\lfloor l/4\rfloor .
$$
Entonces $5y/3-x+\Gamma=0$, de modo que el primer costo también cabe. En cada uno de los otros tres términos de [129, (3)] quedan grupos $A,J$ con longitudes en $[7H/16,H/2]$, separados por al menos $l$ filas libres, sin visitas previas. Elegimos $f$ en la mitad del espacio intermedio. Hay al menos $m$ filas libres a cada lado y los extremos distan de $f$ a lo sumo $2H$.

En el tramo
$$
                             -1/10\le x\le3/20                     \tag{3}
$$
dividimos cada interacción como
$$
       \delta(A,J)=\delta(A^-,J)+\{\delta(A,J)-\delta(A^-,J)\},
       \qquad R=\lfloor\ell^{1+y+1/16}/16\rfloor ,
$$
donde $A^-$ se obtiene de $A$ al retirar sus últimas $R$ filas. Aquí $1+y>3/5$ y $18/25<1+y+1/16<1+\min(0,x)$ con márgenes fijos. Luego $R=o(H)$ y las longitudes siguen en $[H/4,H]$. Para el primer término elegimos una nueva frontera en la mitad de su hueco y usamos margen $m'=\lfloor R/4\rfloor$. Para la diferencia conservamos $f,m$ originales.

## 3. Parámetros de las expansiones

Escribimos $Y=y$, salvo para $\delta(A^-,J)$ en (3), donde $Y=y+1/16$. En ambos casos designamos por $m_1$ el margen correspondiente, de orden $\ell^{1+Y}$. Los grupos satisfacen las hipótesis geométricas de [350, §§2–3], usando los márgenes de [340, §4] para alturas grandes. Tomamos
$$
 \begin{aligned}
       \sigma&=5/6+Y/3,\qquad \Delta=\Gamma+u-Y/3,\qquad a_d=\Delta/4,\\
       d&=s_{m_1}\ell^{-a_d-\theta},\qquad
              D=\sigma-a_d,\qquad z=p+5/6+x/3-2D .
 \end{aligned}
$$
Usamos las potencias sin pérdidas, tomando después $\theta,\xi>0$ suficientemente pequeños. Para $-1/4\le x\le1/2$ usamos además $e=s_{m_1}\ell^{-1/10}$. Para $x\le0$ se toman $b=B=\lceil\ell^\xi\rceil$ y cargos nulos. Para $x>0$ se usan
$$
         b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil,\qquad
                        B=b+\lceil C(1+q_H)\rceil
$$
y los cargos de [126, §4] con [138, §1] hasta $x=1/2$, con cargo común de [368, §2] en la diferencia de (3). En $x>1/2$ se aplican los de [340, §4]. La primera interacción de (3) tiene su propia malla y cargos. No se exige que el perfil de una malla determine el de la otra.

En todo el rango $\Delta\in[0,1/2]$, $D>1/2$, $D>p$ con márgenes fijos. Para $Y=y$,
$$
            D=5/6+p/2-\Gamma/2,\qquad z=(x-5/4)/3 .
$$
Al aumentar $Y$ en $1/16$, $D$ aumenta en $5/192$ y $z$ baja en $5/96$. Luego $z\le-\alpha$. Así $T_d=b s_H/d^2\le1$ y $2b\ll d\ll s_{m_1}$, con márgenes de potencia al elegir $\theta,\xi$ pequeños y positivos. Para $x\le1/2$ se tiene $B\ll d$ y $m_1\le\ell^{6/5}$ por $D>2p$, $1+Y<6/5$. En el tramo de uso de $e$ se cumple $\sigma-1/10>\max(1/2,2p)$. Para $x\le0$, $3(1+Y)>1+x$. Estas desigualdades estrictas son uniformes, por sustitución en los extremos de los tramos afines. Se cumplen todos los márgenes de [346, (6)], los de [348, §5] en $x\le0$, y los de [349, (1)] donde se aplica. Para [340] basta también $B=o(s_M)$ y $H\le\ell^3$. En la diferencia de (3) los márgenes de [367]–[368] se siguen de §2 y de las mismas cuentas.

Elegimos un orden entero fijo $n\ge 2/\alpha$ en [156]. Para todos los términos salvo la diferencia entre llaves en (3), aplicamos [350, (3)] y el reemplazo de duración [350, (4)] en $[-1/4,1/2]$, con $m,d,n$ de esta sección. Para justificar el cambio de rangos, en $x\le0$ se usa directamente [348, (7)]. En $0<x\le1/2$ se parte de [156, (1)] con [346, (6)] para la suma simple seleccionada. En $x>1/2$ se usa [340, (4)] con la misma mejora como en [350, §3]. En el tramo donde se mejora la duración basta [349] en el primer orden y [156, (7)] desde el segundo. Ninguna de estas entradas requiere los puntos de división ni el valor de $n$ específicos de [350]. Para la diferencia entre llaves aplicamos [368, (1)].

## 4. Balance racional

Dividimos cada término por $P_H$. Con $L_H=b^2 Q_H^2/s_{m_1}$ el cociente $L_H/P_H$ tiene potencia $\Delta$. El costo con $(d/s_{m_1})^4$ da cero en potencias, y $\Delta+n z\le 1/2-n\alpha<0$. Para las demás usamos
$$
 \begin{aligned}
 J_0&=z+5/6+\Gamma-a_d,\qquad J_2=2z+5/6+\Gamma,\\
 w&=\Gamma-1/3+(u-p)/3,\qquad E=\Gamma-1/3+p-(x+Y)/3,\\
 z_e&=5/6+x/3-2\sigma+1/5,\qquad
                  I=J_0-2(1+x)/3+u .
 \end{aligned}
$$
El término $I$ corresponde a $T_d(d/s_{m_1})q_H Q_H H^{-2/3}/P_H$. En la diferencia de (3) [368] permite reemplazarlo por
$$
            I-p-u+\min(0,13x/15-1/16).
$$
En efecto $b_0/b$ tiene exponente $-p$ y $q_H(R/H)^{1/3}$ tiene exponente $x+(y+1/16-x)/3=13x/15-1/16$. Para el costo con $1/s_H$ basta soltar la mejora de amplitud.

| Término | Costo | Máximo relativo |
|---|---|---|
| Vecino | $\Delta+p-D$ | $-1/16$ |
| Suma simple | $I$ fuera de (3) | $-1/1200$ |
| Suma simple | $I$ para el grupo alejado en (3) | $-1/192$ |
| Suma simple | $I$ corregido para la diferencia en (3) | $-37/2496$ |
| Suma simple | $J_0-5/6-x/3$ | $0$ |
| Órdenes mayores | $J_2-2(1+x)/3+u$ | $-1/4$ |
| Órdenes mayores | $J_2-5/6-x/3$ | $0$ |
| Duración | $w$ fuera del tramo de duración mejorada | $0$ |
| Desde orden dos | $w+z$ | $-1/4$ |
| Primer orden | $E-4a_d$ | $0$ |
| Primer orden | $E-2/5$ | $-1/10$ |
| Primer orden | $E+z$ | $-1/10$ |
| Primer orden | $E+z_e$ | $-3/20$ |
| Primer orden | $\Gamma-1/6+z_e$ | $-1/5$ |
| Primer orden | $\Gamma-1/3+x/3+z_e$ | $-1/4$ |
| Primer orden | $\Gamma-2/3$ | $-1/4$ |

Las últimas ocho líneas corresponden al reemplazo de duración de [350, (4)]. Los máximos se toman incluyendo extremos hasta $5/4$ para las potencias de la tabla. Basta sustituir en cada uso los puntos admisibles de
$$
                 -5/8,\quad -1/4,\quad -1/10,\quad 0,\quad
                       15/208,\quad 3/20,\quad 1/2,\quad 5/4
$$
por afinidad en cada tramo. El cálculo está en `balance_369.py`. En particular con $Y=y$ la expresión sin mejorar
$$
               I=1/24+
                 \begin{cases}7x/15,&x\le0,\\-17x/60,&x\ge0\end{cases}
$$
sería positiva en cero. Al alejar el primer grupo baja en $3/64$. Para la diferencia el mayor valor se produce en $15/208$, donde se satura el control mejorado de soporte.

Con $n$ ya fijo en función de $\alpha$, se eligen $\theta$ pequeño, luego $\xi$ pequeño y finalmente las pérdidas en las estimaciones de media de modo que su costo conjunto sea menor que $3\alpha$ en cada fila del balance. Es posible porque las expresiones tienen grado fijo en los parámetros, y las excepciones y momentos se pueden tomar al orden necesario tras fijar $n$. Para $T_d^n$ se retiene $x\le5/4-3\alpha$ y se exige además $2\theta+\xi<\alpha/4$. Así se obtiene (2).

## 5. De la interacción a los centros

Como en [345, §5], al dividir los costos por $R_*$ cada nivel tiene $R_*/H$ padres y se absorbe el número logarítmico de niveles. En las hojas de altura $H_0$ sustituimos el costo por la suma de los individuales menos la de las parejas vecinas interiores por [142, (1)]. El costo por fila es $C_\alpha\ell^\alpha H_0\ell^{-5/2}$. En la misma raíz se usan las medias de [265, §2] y se completa el borde de parejas a costo $O(\ell^{-2}/H_0)$ por [160, (1)]. Ambos precios son admisibles. Con $v(\ell)=\ell+2\sqrt\ell-g(\ell)$, tomando $5\alpha<\epsilon$, obtenemos
$$
            v(\ell)=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
                      -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-9/4+\epsilon}).
$$
[143, (1)], [160, (1)] y [265, (2)] dan (1) con $c_{\rm fis}=c_{\rm ind}-J_*$. Queda abierta la contribución total en cinco medios.

Para $k,\ell=t/k\to\infty$ y $k\le\ell^\nu$, $\nu\ge1$ fijo, los perfiles de [75] entre semilla y plano tienen con centro $kg_3$ y divisor $\sqrt\ell k^{1/3}$ distancia de Kolmogórov a TW GUE a lo sumo
$$
       C_{\nu,\gamma',\epsilon}
         \big(\ell^{-\gamma'}+k^{-2/3}+k^{2/3}\ell^{-11/4+\epsilon}\big),
                    \qquad 0<\gamma'<1/2
$$
por [75, (1)] y [63, (1)]. Se usa por separado [115, (2)] para la pendiente $\widehat b_\ell=1+\ell^{-1/2}+\kappa\ell^{-2}$ con error $O_\epsilon(\ell^{-5/2+\epsilon})$. Por [260, §3] el cambio de los centros de las dos cartas de [326] cuesta en el compacto $\mathcal C$ a lo sumo
$$
      C_{\epsilon,\mathcal C}\big(K^{2/3}\ell^{-11/4+\epsilon}
                                   +K^{1/3}\ell^{-2+\epsilon}\big).
$$
En la carta física se conserva el número efectivo de avances. Para $K,\ell\to\infty$, $K\le\ell^\nu$ con $\nu<33/8$ fijo queda en el acoplamiento de [326] la convergencia uniforme en probabilidad en compactos de $s<t$ a $\mathcal L(x,s;y,t)$ para perfiles y visitas y a $\mathcal L(-x,s;-y,t)$ en la carta física. El mismo grado sirve para la ley de la altura. En particular se admite $k=t^{a+o(1)}$ y el régimen análogo del campo para $0<a<33/41$ fijo. La igualdad queda abierta para estos centros. No se afecta el resultado de centro exacto para todas las sucesiones. $\square$
