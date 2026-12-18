# Presiones y su orden antes de identificar la ley límite

Esta nota reconstruye las partes de [A, §11](../../../notas/A/OSBD_integrabilidad_bulk.md) y [III.91, §4](../../objetivo_2/forma/derecha.md) relativas a las presiones no truncadas. Es independiente de las aproximaciones matriciales de [A]. La identificación del paisaje no requiere como entrada ninguna de las dos presiones.

## 1. El desplazamiento exacto y el precio conjugado

Para $\lambda\ge0$, $z\in\mathbb R$, $m\ge0$ entero, sean
$$
 F(t,m)=\mathbb E[e^{\lambda H_{0,t}(0,m)}\mathbf1_{\{\text{acceso}\}}],
       \qquad A_z(t)=\mathbb E e^{\lambda W_t(z)} .
$$
Se asigna valor cero al primer peso en fallo incluso si $\lambda=0$. Los parámetros se omiten en la notación. La ley es la de los relojes ordinarios. De (Palabras) los premios cobrables tienen todos los momentos exponenciales para $t$ fijo. En particular, si $V$ es el máximo número de cobros hacia la fila cero y $a>0$, se tiene
$$
     \mathbb E e^{aV}
      \le \sum_{l\ge0}e^{al}\mathbb P\{V\ge l\}
      \le \exp(2e^a t).
$$
Todo avance requiere un cobro. Así $A_z(t)$ está entre uno y una exponencial en $t$ con constante local en los dos parámetros.

Por supermultiplicatividad en losas independientes existen
$$
 \begin{aligned}
 P(\lambda,z)&=\lim_{t\to\infty}t^{-1}\log A_z(t)
                 =\sup_{t>0}t^{-1}\log A_z(t),\\
 L_x(\lambda)&=\lim_{k\to\infty}(x/k)\log F(k/x,k)
                 =\sup_{k\ge1}(x/k)\log F(k/x,k),\qquad x>0 .
 \end{aligned}
 \tag{Presiones}
$$
Para el primero se continúa hacia atrás desde un óptimo elegido en la losa superior. Tras condicionar en ésta, por traslación la nueva ganancia tiene la ley de $W$ del plazo agregado. El resto de duración tras la división en partes iguales no resta peso porque $A_z\ge1$. Para el segundo se exige pasar por el punto prescrito en cada corte de la recta exacta y se usa superaditividad en enteros. El costo inferior es finito, localmente en $x>0$, pues el acceso tiene probabilidad al menos $e^{-t}t^k/k!$ con $t=k/x$.

Si $m/t\to x>0$, $t\to\infty$, entonces $t^{-1}\log F(t,m)\to L_x(\lambda)$. Para $\epsilon>0$ fijo pequeño, empezamos con $k_-=\lfloor (1-\epsilon)xt\rfloor$ avances en $k_-/x$ y completamos con $m-k_-$ en el plazo restante, o extendemos de $(m,t)$ hasta $(k_+,k_+/x)$, $k_+=\lceil(1+\epsilon)xt\rceil$. Los complementos tienen largo asintótico a $\epsilon t$ y velocidad tendiente a $x$. Cada probabilidad de conexión cuesta en logaritmo a lo sumo $C_x\epsilon t$ por la masa de Poisson, con $C_x$ fijo para un entorno de $x$. Por supermultiplicatividad las cotas normalizadas son $(1-\epsilon)L_x-C_x\epsilon$ y $(1+\epsilon)L_x+C_x\epsilon$ en límite inferior y superior. Enviamos $\epsilon$ a cero. La cuenta es válida también a velocidad mayor o igual a uno.

Concatenando en dos velocidades cualesquiera en proporciones de tiempo fijas, redondeando los avances y tomando el límite, resulta que $L_x(\lambda)$ es cóncava en $x>0$. Puede incluirse $L_0(\lambda)=e^\lambda-1$ usando la vertical sin redondeos. Es continua en el interior por finitud. No se necesita pasar $x\downarrow0$.

## 2. La dualidad sin usar un truncamiento

Para $\lambda>0$ se tiene
$$
 \begin{aligned}
 P(\lambda,z)&=\sup_{x\ge0}\{L_x(\lambda)+\lambda z x\},\\
 L_c(\lambda)&=\min_{z\in\mathbb R}\{P(\lambda,z)-\lambda zc\}
                              \qquad(c>0).
 \end{aligned}
 \tag{Dual-presión}
$$
El máximo a extremo final fijo domina cada término $e^{\lambda z m}F(t,m)$ tras tomar esperanza, usando invariancia por traslación. El límite sobre cada recta exacta da una desigualdad. Para la otra se acota el máximo por la suma sobre avances. Hasta $Dt$, cada término es a lo sumo la exponencial del plazo multiplicado por el supremo de la fórmula, por (Presiones) a velocidad $m/t$ o por la vertical. Desde $m>Dt$, por $V\ge m$ cuando hay acceso, cada término se acota por
$$
          e^{-m}\mathbb E\exp\{(1+\lambda(1+|z|))V\}.
$$
Tomamos $D$ suficientemente grande a parámetros fijos. La suma de la cola tiene tasa exponencial negativa y los $O(t)$ términos anteriores bastan. Una recta de soporte a la función cóncava en $c>0$ de pendiente $-\lambda z$ da la segunda fórmula, incluido el mínimo.

Para $0<c<1$ pongamos $r=-G'(c)$ de (Inversas), $j=v(r)$. Por Jensen, $P(\lambda,z)\ge\lambda v(z)$ para todo $z$. De aquí
$$
     0\le L_c(\lambda)-\lambda G(c)
        \le P(\lambda,r)-\lambda v(r)=:\Delta_\lambda(r).
$$
Por (Recta) con $\theta=\lambda(1+|z|)\le1$, $\Delta_\lambda(z)\le C\lambda^2(1+|z|)^2$. Además $L_c(0)=P(0,z)=0$ porque la conexión en dirección interior tiene probabilidad tendiente a uno. Se recuperan así las derivadas derechas $G(c)$ y $v(z)$ en el parámetro cero, con control local. No se empleó una precisión de orden cúbico.

## 3. Equivalencia de orden sin (CU)

Con constantes locales y $\lambda>0$ pequeño,
$$
    d\lambda^2 w_\lambda(r)
      \le L_c(\lambda)-\lambda G(c)
      \le\Delta_\lambda(r)
      \le C\lambda^2 w_\lambda(r).
 \tag{Orden-presión}
$$
Para el techo, en (Multiescala) de [N078](../prueba/25_excesos.md) se usa $b=d_*/\lambda$ con $0<d_*<d_0$, siendo $d_0$ la constante de la cola, y $T\ge t_r(b)$. Todas las trayectorias hacia la fila cero tocan su celda de salida. Poniendo $m=T/t_r(b)$, la probabilidad de $W_T(r)-jT\ge b(C_0 m+u)$ se acota por $C e^{-d_0(m+u)}$ para $u\ge0$. Integrar en $u$ da
$$
       \mathbb E e^{\lambda(W_T(r)-jT)}
         \le e^{d_* C_0 m}
           \left(1+\frac{Cd_*}{d_0-d_*}e^{-d_0 m}\right).
$$
Tomando $T\to\infty$ y comparando radios $\lambda/d_*$ y $\lambda$ por (Radios) resulta el mayorante. Una segunda aplicación de (Presiones) lo extiende a la tasa de **cada** tiempo positivo, incluido $T<t_r(b)$.

Para el piso tomamos $k=\lceil c\,t_r(M/\lambda)\rceil$ y $T=k/c$. Entonces $B_T\ge M/\lambda$ y por [N092](../prueba/32_derecha.md) a umbral $B_T$ se gana al menos esa cantidad con probabilidad $\ge e^{-C_1}$, pues $N_T(B_T)=1$. El umbral es admisible uniformemente a $\lambda$ pequeño porque $B_T/T\to0$. La comparación con el término de la recta exacta de (Presiones) da como piso para la tasa puntual centrada
$$
        \frac{\lambda B_T-C_1}{T}\ \ge\ \frac{M-C_1}{T}.
$$
Se fija $M>C_1+1$ y de (Radios), $T\asymp_M t_r(1/\lambda)$. Esto termina la demostración.

## 4. Posición del mínimo y relación con el campo

Cualquier minimizador de (Dual-presión) en $c=v'(r)$ cumple $|z-r|\le C\lambda$ en cada compacto interior. En efecto en $z=r\pm A\lambda$ se paga
$$
  P(\lambda,z)-\lambda cz-\lambda G(c)
     \ge \lambda(v(z)-j-c(z-r))
     \ge d A\lambda^2 w_{A\lambda}(r)
$$
por (Cambiar-precio). Para $A$ grande fijo es mayor que el costo en $r$ por el techo anterior. Se toma $\lambda$ pequeño según $A$ y se aplica convexidad de $P$ en el precio, heredada del máximo, Hölder y el límite. Tampoco hace falta aquí el menor de (Orden-presión).

Si vale (CU), $w_\lambda(r)\asymp\lambda$ y se deduce el **orden** cúbico. Esta deducción no da el límite de los cocientes. Las pruebas de estabilidad y de relleno necesitan la ganancia a tiempo finito, la razón de tasas y el control con un toque de celda, no la extracción de una presión en tiempo infinito.
