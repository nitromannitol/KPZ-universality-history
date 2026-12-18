# Promedio local y coeficiente cúbico de las dos presiones

Se aplica y se verifica [E, §§10.1–10.6](../../notas/E/OSBD_limite_singular.md) con las hipótesis del Objetivo 2. La versión que sigue permite pendientes móviles. El insumo espacial es [browniano](browniano.md). Para la uniformidad del coeficiente final se aplica además [curvatura](curvatura.md), sólo en el último paso.

## 1. Presiones, hipótesis y conclusiones

Se mantiene (CU) en un intervalo abierto $I$. Sea $\rho\in K\Subset I$, $c=v'(\rho)$, $\chi=\chi(\rho)$, y escribamos $A_{s,t}(i,j)$ para el máximo entre los puntos, con valor $-\infty$ cuando no hay acceso. Para la semilla $H(t,n)=A_{0,t}(0,n)$, se usa $e^{bH}=0$ en falta de acceso, $b>0$. Mantenemos
$$
\begin{aligned}
 W_t^x(r)&=\max_i\{A_{0,t}(i,x)+r(x-i)\},\\
 P(b,r)&=\Phi(b,br)=\lim_{t\to\infty}t^{-1}\log\mathbb E e^{b W_t^x(r)},\\
 L_c(b)&=\lim_{n/t\to c,\,t\to\infty}t^{-1}\log\mathbb E e^{b H(t,n)},\\
 \Delta_b(r)&=P(b,r)-bv(r).
\end{aligned}
$$
La ley de las alturas de equilibrio es $\mu_r$ ordinaria en un instante fijo, salvo las inclinaciones finitas que se especifican abajo. Los relojes del futuro son independientes de la entrada.

Recordamos las dualidades de [A, §§2 y 11.3](../../notas/A/OSBD_integrabilidad_bulk.md),
$$
 g(c)=\min_r\{v(r)-cr\}=v(\rho)-c\rho,\qquad
 L_c(b)=\inf_r\{P(b,r)-bcr\}.
 \tag{Dual}
$$
Para la segunda, concatenar en rectas de velocidad $x>0$ da el supremo de las tasas puntuales a tiempo $k/x$ con $k$ avances. Los extremos redondeados se completan con fracción de tiempo $\epsilon$ y costo logarítmico por tiempo $O_x(\epsilon)$ por la cota inferior de una masa de Poisson. De ahí la extensión del límite y su concavidad en $x$ por concatenación, incluyendo el tramo vertical en cero. El máximo de los pesos con extremo común domina cada sumando y está dominado por su suma. A $b,r$ fijos se recorta en $n\le Dt$ con error exponencial arbitrariamente pequeño en tasa al crecer $D$, por la cota factorial $(2t)^l/l!$ para cobrar $l\ge n$ marcas. Para esos $O(t)$ sumandos basta el supremo sobre rectas exactas. Se obtiene $P(b,r)=\sup_{x\ge0}\{L_x(b)+brx\}$, y una recta de soporte en $c$ da (Dual).

Verificamos las cuatro hipótesis de [E] en una ampliación compacta fija de $K$.

* **(CS).** Se cumple $\kappa h^2/2\le v(r+h)-v(r)-v'(r)h\le\Gamma h^2/2$ por integración de las cotas de secantes de (CU). Además $v'(r)$ está separado de cero y uno.
* **(BE).** Por [Objetivo 1, §84](../prueba_objetivo.md), (PresionFinal), y [F, §5](../../notas/F/OSBD_Bernstein_apertura.md), (EspP) a potencia tres, $\log\mathbb E_{\mu_r} e^{a(h_i-h_j+r(i-j))}\le C_K a^2|i-j|$ para $|a|\le a_K$. Es un enunciado en tiempo ordinario.
* **(UC).** Para $0<a<a_K$,
$$
 0\le\Delta_a(r)\le C_K a^3,\qquad
 \log\mathbb E e^{a(W_t^x(r)-t v(r))}\le t\Delta_a(r).
$$
La primera cota inferior se obtiene por Jensen y la definición de $v$. La superior es (PresionFinal). La última desigualdad vale por supermultiplicatividad, prolongando desde el ganador de la losa posterior por una losa independiente. Esto evita el término mixto de [E].
* **(IB).** Por [browniano §§2–4](browniano.md) vale en la malla $i b^2$ para $b(h_i-h_0+ri)$ con interpolación. El coeficiente $\chi(r)$ es continuo, finito y separado de cero. Se permite $r\to r_*$ dentro de la ampliación.

Probaremos, uniformemente en $\rho\in K$ y $|\theta|\le U$ fijo, que
$$
 \boxed{\displaystyle
 P(b,\rho+b\theta)=
       b\int_{-1/2}^{1/2}v(\rho+b\theta+\chi b y)\,dy+o_{K,U}(b^3).}
 \tag{Prom}
$$
El promedio no requiere usar una derivada segunda. El último paso dará
$$
 \boxed{\displaystyle
 \frac{\Delta_b(\rho)}{b^3},\quad
 \frac{L_c(b)-bg(c)}{b^3}
     \ \longrightarrow\ \frac{\chi(\rho)^2 v''(\rho)}{24}}
 \tag{CLP}
$$
localmente uniformemente en $\rho$.

## 2. Separar los tres tubos antes de inclinar

Damos las estimaciones de [E, §§10.1–10.2] en la versión usada aquí. Escribimos $Z_i=h_i-h_0+ri$ para el ruido espacial en $\mu_r$ y
$Y_s^x=h_x(s)-h_{x-\lfloor s v'(r)\rfloor}(0)+r\lfloor s v'(r)\rfloor-sv(r)$.
Este último tiene media cero. Para $m\ge1$, $0<\alpha\le1$, $s>0$, $y\ge1$ e intervalo $J$ con a lo sumo $m$ sitios,
$$
\begin{aligned}
 \mathbb P\{\max_{|i|\le m}|Z_i|>y\}
    &\le C e^{-k\min(y^2/m,y)},\\
 \mathbb P\{\sup_i(|Z_i|-\alpha |i|)>y\}
    &\le C e^{-k\alpha y},\\
 \mathbb P\{Y_s^x>y\}
    &\le C e^{-k\min(y^{3/2}/\sqrt s,y)},\\
 \mathbb P\{\max_{x\in J}(W_s^x(r)-sv(r))>y\}
    &\le C e^{-k\min(y^{3/2}/\sqrt s,y^2/m,y)} .
\end{aligned}
 \tag{Ventanas}
$$
Para la primera se encadena (BE) en una malla diádica con umbrales $C(\sqrt{m2^{-j}(u+j)}+u+j)$ a nivel $j$, con fallo total $\le C e^{-ku}$ para $1\le u\le\log(e+m)$. La suma es $O(\sqrt{mu})$, pues $\log^2(e+m)\le C\sqrt m$. Para $u$ mayor basta unir directamente sobre sitios con umbral $C(\sqrt{mu}+u)$. La segunda sale por coronas desde radio $\lceil y/\alpha\rceil$ para $\alpha y\ge1$, y aumentando $C$ en el resto. Para la tercera se comparan los premios con las dos pendientes $r\pm\alpha$ desde el ancla característica. El error de centrado es a lo sumo $C s\alpha^2+\alpha$, la entrada se paga con la segunda cota y los dos máximos con (UC) a parámetro $\alpha$, eligiendo $\alpha=\gamma\min(1,\sqrt{y/s})$ con $\gamma$ pequeño. La última línea se obtiene para el máximo de los $Y$ usando diferencias espaciales a ambos tiempos. Para los $W$ se usa Jensen en el perfil inicial, pues el máximo de las medias es menor o igual a la media del máximo. La cola se transfiere integrándola desde $y/2$ y dividiendo por $y/2$ cuando el exponente es al menos uno. Usaremos la última cota directamente en cada pendiente vecina con su propio equilibrio auxiliar, permitido por la uniformidad de las hipótesis.

Fijamos $T\ge1$ y $A$ suficientemente grande. Sean
$$
 t=T b^{-3},\quad n=\lfloor ct\rfloor,\quad N=\lceil b^{-2}\rceil,\quad
 D=\lceil ATN\rceil,\quad H_*=\epsilon_0 A^2 T,\quad M=8D .
$$
En $\mu_\rho$, $X_j=bY_t^{j+n}$. Para $\widehat X_j$ se restringen las trayectorias a $|x-j-cs|\le D$ y se recorta el resultado entre $\pm H_*$, asignando $-H_*$ si no hay acceso. Con $\epsilon_0$ pequeño fijo,
$$
    \limsup_{b\downarrow0}\sup_{\rho\in K}
            \mathbb P\{\widehat X_j\ne X_j\}\le C e^{-k A^3T}.
 \tag{Rec}
$$

**Trayectorias altas.** Basta $j=0$. Para el nivel diádico $l$ de $[0,t]$ ponemos $u=t2^{-l}$, $d=\alpha_0 D2^{-l/4}$, eligiendo $\sum_l d<D/8$. Se detiene en el primer $d/u\ge8$, con $d/u\le16$ y duración final comparable con $A^{4/3}T b^{-5/3}$. Si los incrementos centrados no exceden $d$ en módulo en cada nivel, todos los nodos quedan en el tubo por suma desde el extremo final, y entre los últimos nodos por monotonía. En el primer nivel que falla se puede tomar una celda $[s,s+u]$ con posiciones $i,y$ en los extremos, $|\Delta|=|y-i-cu|>d$ y $|y-c(s+u)|\le D/2$. En efecto se prefiere la mitad derecha si falla, y si sólo falla la izquierda la derecha da la cota del extremo. En nivel cero se usa el destino.

Para esa celda se acota la altura centrada sin factor $b$ por la suma de
$$
 h_i(s)-h_0(0)+\rho i-sv(\rho),\quad
 A_{s,s+u}(i,y)+\rho(y-i)-uv(\rho),\quad
 W_{t-s-u}^n(\rho)-(t-s-u)v(\rho)
$$
con los relojes de cada tramo. Sea $a=\gamma d/u$ con $\gamma$ pequeño. En el segundo término se cambia a $\rho\pm a$ con el signo de $\Delta$, a costo $ad/16-a|\Delta|$ además del máximo lineal centrado en esa pendiente. El primer término es una corriente característica y un incremento espacial a tiempo $s$ desde $\lfloor cs\rfloor$. Las dos primeras cotas de (Ventanas) dan para todos los $i$ el mayorante del ruido
$ad/16+(a/4)(|i-\lfloor cs\rfloor|-D)^+\le ad/16+a|\Delta|/4$, usando el radio $D$ y la penalización desde sus extremos. Para la corriente inicial, los máximos centrales en toda la ventana de $y$ y el último término se usa umbral $ad/16$. Omitimos tramos vacíos. Todas las excepciones juntas cuestan $\le C e^{-kA^3T2^{l/2}}$ por (Ventanas), pues $ad\asymp A^2 T b^{-1}2^{l/2}$ y cada uno de $(ad)^2/D,(ad)^{3/2}/\sqrt t,a^2d,ad$ domina $A^3T2^{l/2}$ salvo constantes. La suma buena es $\le 5ad/16-3a|\Delta|/4<-ad/4$, incompatible con $X_0\ge-H_*$ para $\epsilon_0$ pequeño. La unión sobre $2^l$ celdas y los niveles es sumable.

**Recorte inferior.** Para el segundo tubo en $M$ usamos otro perfil inicial independiente con ley $\mu_\rho$. Su máximo restringido sin recorte es independiente del primero y vale al menos $-H_*/8$ con probabilidad $\ge1/2$ para $A$ grande, por la estimación anterior y $\mathbb E X_M^-\le CT^{1/3}$ por media cero y (Ventanas). Al restituir el perfil original en ese tubo se conserva $X_M\ge-H_*/4$ salvo errores de ruido inicial $>H_*/16$ en uno de los dos perfiles en unidades de $b$. Si simultáneamente el primer máximo restringido es menor que $-H_*$, o falló la estimación de trayectorias altas, o $X_M-X_0>H_*/2$. Esta última diferencia se calcula con el mismo perfil y los mismos relojes y se controla por (BE) a ambos tiempos. Los errores tienen límite superior $\le C e^{-kA^3T}$ por $H_*^2/(b^2D)\asymp A^3T$. La independencia inicial de los dos cálculos restringidos da el mismo costo para la cola inferior del primero. Para la superior basta (Ventanas). Esto prueba (Rec).

## 3. Balance de tres fronteras

Sean $|u|,|w|\le U$ y $A$ suficientemente grande según $U$. En el perfil de entrada ponemos $B_b(i b^2)=b(h_i-h_0+\rho i)$, e inclinamos la ley de entrada con la densidad normalizada
$$
      D_{u,w}\ \propto\ \exp\{-u B_b(-Mb^2)+w B_b(Mb^2)\}.
$$
La norma de cada orden fijo $p\ge1$ de esta densidad es $\le e^{C_{U,p}AT}$ por (BE), Hölder y Jensen. Escribimos $\mathbb E_{u,w}$ para la esperanza inclinada. El perfil reanclado en $n$ al tiempo $t$ cumple
$B_{b,t}(jb^2)=B_b(jb^2)+X_j-X_0$. Por estacionariedad de la ley ordinaria, la densidad análoga en el perfil final tiene la misma normalización. Por tanto
$$
        \mathbb E_{u,w} e^{-uX_{-M}+(u-w)X_0+wX_M}=1 .
 \tag{Mov}
$$
En el fallo de cualquiera de los tres recortes se controla **todo el integrando con la densidad inicial** por la densidad final en segunda norma. Para los términos recortados basta la densidad inicial y el factor $e^{4U H_*}$. Por (Rec) el costo de hacer los tres recortes en (Mov) tiene límite superior $C e^{-k A^3T}$, aumentando $A$ si hace falta.

Con entrada browniana en la malla $ib^2$, de varianza $\chi$ y derivas $\chi u$ en la rama izquierda y $\chi w$ en la derecha, escribimos
$$
       M_b(u,w)=\mathbb E_{\rm Br}^{u,w} e^{(u-w)\widehat X_0},
         \qquad F_b(u,w)=\log M_b(u,w).
$$
La entrada es el ruido sobre $-\rho i$, en unidades de $b$, y se conservan los relojes. En (Mov) recortada podemos reemplazar la entrada inclinada por la browniana con esas derivas en $[-Mb^2,0]$, $[0,Mb^2]$ y deriva cero fuera de ambos tramos. El error es $o_b(1)$ para $T,A$ fijos. En efecto, en cualquier sucesión de pendientes y parámetros podemos extraer límites. Por (IB) se acopla la entrada ordinaria en un compacto fijo que contiene las tres ventanas con $\sqrt{\chi(\rho)}B$, usando la continuidad de $\chi$ si la pendiente se mueve. Las densidades convergen en primera norma por (BE) y la continuidad en los valores de los dos extremos. Bajo la densidad gaussiana se obtienen las derivas indicadas por traslación de los incrementos. Los máximos recortados son 2-Lipschitz en las alturas reescaladas al incluir el ancla, o constantes sin acceso. Sólo se integran funciones acotadas con constantes uniformes para $A,T,U$ fijos.

En los tubos disjuntos los relojes y los incrementos brownianos son independientes. En las fronteras de izquierda a derecha las parejas de derivas divididas por $\chi$ son $(0,u),(u,w),(w,0)$. Resulta
$$
 \limsup_{b\downarrow0}|M_b(0,u)M_b(u,w)M_b(w,0)-1|
     \le C e^{-k A^3T}.
$$
Tomando logaritmos y restando el caso $w=0$,
$$
 \limsup_{b\downarrow0}|F_b(u,w)-F_b(u,0)+F_b(w,0)|
     \le C e^{-k A^3T}.
 \tag{Adit}
$$
Aquí y en adelante el límite superior incluye el supremo en $\rho\in K$ y en los parámetros acotados indicados, manteniendo fijas las longitudes positivas de los intervalos cuando se especifique.

## 4. Comparar momentos positivos y presión

Sean $d=u-w>0$ fijo, $m=(u+w)/2$, $r=\rho-\chi m b$, y
$$
 Q_b(s)=\frac{v(\rho-\chi b s)-v(\rho)+c\chi b s}{b^2}.
$$
Por (CU) estas funciones son no negativas y equi-Lipschitz en compactos. Para el ruido browniano con derivas de §3 se tiene, en $|y|\le M b^2$,
$$
         \mathbb E_{\rm Br}^{u,w}e^{dZ(y)}=e^{d\chi m y}.
 \tag{Med}
$$
Para $y<0$ el logaritmo es $d\chi u y+d^2\chi|y|/2$, y para $y>0$ se cambia $u$ por $w$. En la entrada real bajo $\mathbb E_{u,w}$ vale la misma identidad con error relativo $o_b(1)$ uniforme a $T,A$ fijos, por (IB) y (BE) a lo largo de cualquier sucesión de posiciones con límite reescalado, pues la referencia es uniformemente positiva en esa ventana.

**Cota por arriba.** En el tubo central se divide el conjunto de orígenes en $O(1+AT)$ bloques de $N$ sitios, separando en cero. En cada uno el máximo de $e^{d(Z(y)-\chi m y)}$ tiene media $\le C_U$, por (Med) en el extremo más próximo a cero, independencia hacia fuera y la cota del supremo browniano en longitud $\le2$. Para el resto del premio se usa
$$
\begin{aligned}
 &b[A_{0,t}(i,n+x)+\rho(n+x-i)-tv(\rho)]+\chi m b^2 i\\
 &=b[A_{0,t}(i,n+x)+r(n+x-i)-tv(r)]
             +TQ_b(m)+\chi m b^2(n+x-ct).
\end{aligned}
 \tag{Pendiente}
$$
Tomando $x=0$, maximizando sin restricción e integrando en los relojes con (UC),
$$
 M_b(u,w)\le e^{-dH_*}+C_U(1+AT)
           \exp\{dTQ_b(m)+O_U(b^2)+t\Delta_{db}(r)\}.
 \tag{Arr}
$$
Por otra parte (Ventanas) da $\mathbb E e^{q X_0}\le C_q e^{C_q T}$ para cada $q>0$ fijo y $b$ chico, integrando la cola con exponente $\min(y^{3/2}/\sqrt T,y/b)$ en unidades de $b$. Usando Hölder, (Rec), la densidad y el paso browniano del §3 se tiene
$$
     \limsup_{b\downarrow0}|M_b(u,w)-\mathbb E_{u,w}e^{dX_0}|
        \le C e^{-k A^3T}.
 \tag{Pos}
$$

**Cota por abajo.** Sean $I_j=[jN,(j+1)N)\cap\mathbb Z$ y
$$
 Z_j^*=\max_{i\in I_j,\,x\in I_0}
       \exp\{db[A_{0,t}(i,n+x)+r(n+x-i)-tv(r)]\}.
$$
Al componer $l$ losas, usamos en tiempo $jt$ los bloques trasladados por $jn$. Para un extremo final fijo se suma sobre las secuencias de bloques anteriores y se domina cada tramo por su máximo de bloque. Por Tonelli, traslación e independencia temporal, el momento lineal centrado a tiempo $lt$ es a lo sumo $(\sum_j\mathbb E Z_j^*)^l$. Dejando $l\to\infty$ se obtiene
$$
             e^{t\Delta_{db}(r)}\le\sum_j\mathbb E Z_j^* .
 \tag{Blo}
$$
Importa pagar por bloques y evitar una pérdida $\log N$ al bajar $b$.

Para $|j|>2AT$ usamos $r'=r-b\,\operatorname{sgn}(j)$. El costo de volver a $r$ en el exponente dividido por $d$ es
$$
 b^2\operatorname{sgn}(j)(n+x-i)+bt[v(r')-v(r)]
              \le -|j|+C_U(T+1)
$$
por $b^2 N\ge1$ y (CS) alrededor de $\rho$. Por (Ventanas) en $r'$, el máximo sobre $x\in I_0$ de $b(W_t^{n+x}(r')-tv(r'))$ tiene momento exponencial a parámetro $d$ a lo sumo $C_U e^{C_U dT}$. Basta integrar por encima de $C_U T$, donde la tasa lineal en el umbral supera $2U+1$ para $b$ pequeño. Así los lejanos suman a lo sumo $C_{d,U}e^{(C_U-2A)dT}$. Se fija $A$ según $U$, independientemente de $d$, y se toma $T$ grande para $d$ fijo.

Para $|j|\le2AT$ todos los orígenes están en $[-M,M]$. Elegimos los ganadores $i,x$ por los relojes antes de integrar la entrada. Sin acceso el peso vale cero. Por (Med) real y (Pendiente), evaluando desde ese origen hacia el sitio $n+x$ y comparando con la altura en $n$,
$$
\begin{aligned}
 \mathbb E Z_j^*
   &\le(1+o_b(1)) e^{-dTQ_b(m)+C_U}\,
                \mathbb E_{u,w} e^{dX_0+dV_b},\\
 V_b&=b\max_{x\in I_0}|h_{n+x}(t)-h_n(t)+\rho x|.
\end{aligned}
$$
Aquí $b^2|n+x-ct|=O(1)$. Para $0<\delta<1/2$, Hölder con pesos $1-\delta,\delta/2,\delta/2$ sobre $e^{dX_0},e^{2dX_0},e^{2dV_b/\delta}$ da
$$
 \log\mathbb E_{u,w}e^{dX_0+dV_b}
 \le (1-\delta)\log\mathbb E_{u,w}e^{dX_0}
                        +C_U\delta AT+C_{\delta,U}.
$$
En los dos últimos momentos se paga la densidad en segunda norma y se usa (Ventanas) en la ley original, para $V_b$ a tiempo final por estacionariedad. El logaritmo de la derecha se sustituye por $F_b$ con error en límite superior $O(e^{-k'A^3T})$ por (Pos) y $M_b\ge e^{-dH_*}$, aumentando $A$.

Los lejanos aportan a lo sumo la mitad de (Blo) para $T$ grande pues su miembro izquierdo es al menos uno. Los cercanos son $O(1+AT)$. Tomando logaritmos, dividiendo por $T$, usando $|F_b|\le d H_*$ y (Arr) para la otra dirección, el límite superior del error absoluto en la fórmula siguiente es a lo sumo
$C_U\delta(A+A^2)+C_U(\log(2+AT)+C_{\delta,U})/T+C_Ue^{-k'A^3T}$.
Se deja primero $T\to\infty$ y luego $\delta\downarrow0$, a $A$ fijo. Resulta
$$
 \lim_{T\to\infty}\limsup_{b\downarrow0}
 \left|\frac{F_b(u,w)}T-dQ_b(m)-\frac{\Delta_{db}(r)}{b^3}\right|=0 .
 \tag{TransB}
$$

## 5. Subdivisión y minimización

Por (Adit) el error al reemplazar $F_b(u,w)$ por la suma sobre $p$ subintervalos iguales es $O((p+1)e^{-kA^3T})$ en límite superior. Para cada $p$ fijo aplicamos (TransB) al intervalo entero y a sus partes, manteniendo $A$ fijo. La suma de las presiones residuales de las partes dividida por $b^3$ es $\le C_K d^3/p^2$ por (UC). La suma de puntos medios para $Q_b$ tiene error $O_U(d^2/p)$. Los términos restantes ya son independientes de $T$. Tomando finalmente $p\to\infty$,
$$
     dQ_b(m)+\frac{\Delta_{db}(\rho-\chi m b)}{b^3}
                   =\int_w^u Q_b(s)\,ds+o_{K,U,d}(1).
 \tag{Int}
$$
Con $d=1$, $m=-\theta/\chi$ (para $|\theta|\le U$ tomamos en §§3–4 la cota auxiliar $U/\inf_K\chi+1/2$ sobre $|u|,|w|$), se cancelan las partes afines y se obtiene (Prom). La uniformidad también se deduce por convexidad en $\theta$ de ambas expresiones centradas y divididas por $b^3$, acotadas en compactos y por ello equi-Lipschitz localmente. En la prueba, (IB) se usó siempre con $T,A,p$ fijos al hacer $b\downarrow0$.

Para separar lo que da el promedio por sí solo definimos
$$
 q_{\rho,b}(z)=\frac{v(\rho+bz)-v(\rho)-bc z}{b^2},
 \qquad G_{\rho,b}(\theta)=\int_{-1/2}^{1/2}q_{\rho,b}(\theta+\chi y)\,dy .
$$
Aun sin desarrollo de segundo orden, (Prom) implica
$$
\begin{aligned}
 \frac{\Delta_b(\rho+b\theta)}{b^3}
    &=G_{\rho,b}(\theta)-q_{\rho,b}(\theta)+o_{K,U}(1),\\
 \frac{L_c(b)-b g(c)}{b^3}
    &=\min_{|\theta|\le R_K}G_{\rho,b}(\theta)+o_K(1).
\end{aligned}
 \tag{SinTaylor}
$$
En efecto, por (Dual) se minimiza en toda la recta la función convexa
$[P(b,\rho+b\theta)-bv(\rho)-b^2 c\theta]/b^3$.
En cero está acotada por (UC). En $\pm R_K$ está por encima de $\kappa R_K^2/2$ por $P\ge bv$ y (CU), tomando $b$ suficientemente pequeño. Fijar $R_K$ grande confina el mínimo a ese compacto. El error uniforme de (Prom) se conserva al minimizar. En ambas fórmulas de (SinTaylor) la parte principal está entre $\kappa\chi^2/24$ y $\Gamma\chi^2/24$ por las cotas cuadráticas, usando centrado en $\theta$ en la primera y evaluando en cero para el mayorante de la segunda.

En un punto con desarrollo cuadrático, $q_{\rho,b}(z)\to v''(\rho)z^2/2$ uniformemente en $z$ acotado. Así $G_{\rho,b}(\theta)\to v''(\rho)(\theta^2+\chi^2/12)/2$. La diferencia de la primera línea y el mínimo de la segunda dan la misma constante $\chi^2v''(\rho)/24$. Esta deducción puntual ya valdría casi en todas partes por (CU). Por [curvatura, (Curvatura)](curvatura.md) vale en **cada** pendiente interior, uniformemente en compactos, pues el módulo de continuidad de $v''$ hace uniforme el resto de Taylor. Concluimos (CLP), incluso con el desplazamiento $\rho+b\theta$ en $\Delta_b$ para $\theta$ en compactos.

La ley puntual de la semilla no se identifica mediante esta dualidad de presiones. La diferenciabilidad de $v$ de segundo orden se demostró a partir de (IBcuantitativo), antes de utilizar (Prom).
