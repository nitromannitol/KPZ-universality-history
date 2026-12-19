# El precio transportado por la interfaz

## 1. Escala y momentos

En la notación de [transporte de niveles](transportar.md) tenemos
$$
  (\mathcal I_l(at),K_l(at))_{t\ge0}\ \stackrel{\rm ley}=
      (a^{2/3}\mathcal I_{l a^{1/3}}(t),a^{1/3}K_{l a^{1/3}}(t))_{t\ge0}
                                                        \quad(a>0).
 \tag{EscalaPrecio}
$$
Usamos las escalas browniana y del paisaje, conjuntamente en posiciones y valores. Para $l\ge0$, $H=1+l$ y $p\ge1$,
$$
      \left\|\mathcal I_l(1)\right\|_p\le C_p H,\qquad
                  \left\|K_l(1)\right\|_p\le C_p H^2 .
$$
En efecto para $R\ge C_0H$, con costo $C e^{-dR^3}$, la interfaz a tiempo uno está en $[-R/4,R/4]$ y el precio se calcula con orígenes en $[-R,R]$ por [localizar §3](localizar.md). Allí $\sup|U_l|\le C R^2$ por reflexión. Para el precio del paisaje corregido por la parábola sobre la caja de radio $R$ aplicamos el corolario 10.7 de [Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=59) en celdas unitarias, trasladando por traslación y cizalla la ley corregida de cada celda a la de una fija. Con costo $\le C(1+R)^2 e^{-dR^3}$ su supremo en módulo es $\le R^2$. La parábola también se acota por $4R^2$. Así el precio es $\le C'R^2$ en módulo, lo que da los momentos al integrar.

## 2. Localización cuando crece la separación

Si $l\to\infty$,
$$
              \mathcal I_l(1)/l\longrightarrow0,\qquad
                    K_l(1)/l^2\longrightarrow1/4
                                    \quad\text{en toda norma finita}.
$$
En efecto a escala de posiciones $l$ y precios $l^2$, uniformemente en compactos, $U_l(lx)/l^2\to |x|$ por escala browniana y máximo corrido, y $\mathcal L(lx,0;ly,1)/l^2\to-(x-y)^2$ por el argumento de celdas de §1, ambos en probabilidad. Por la prueba de (RecorteInterfaz) con $R=C_1 l$ y $C_1$ suficientemente grande fijo, basta el máximo conjunto en $[-C_1,C_1]$ en las unidades reescaladas para todo $|y|\le1/4$ salvo costo que tiende a cero. Para $0<|y|\le1/4$ el máximo de $|x|-(x-y)^2$ se logra en $y+\operatorname{sgn}(y)/2$ y el lado opuesto pierde estrictamente. Así se localiza la interfaz entre $-\epsilon l$ y $\epsilon l$ con probabilidad tendiente a uno para cualquier $\epsilon\in(0,1/4)$. En $y=0$ el valor del máximo es $1/4$. La convergencia uniforme y los momentos de §1 concluyen.

## 3. Media exacta y covarianzas

Por estacionariedad de incrementos, continuidad y los momentos de §1 con (EscalaPrecio), la media de $K_l(t)$ es aditiva y continua en $t$, luego lineal. Para $l=0$ la escala obliga a que sea cero. Para $l>0$, tomando $t\to\infty$ en (EscalaPrecio) y usando §2 se obtiene
$$
                 \mathbb E K_l(t)=l^2t/4 .
 \tag{MediaPrecio}
$$
La ley conjunta se conserva al cambiar $\mathcal I_l$ por su opuesta dejando $K_l$ fijo, por reflexión espacial. Todas las covarianzas cruzadas de los dos procesos se anulan. En particular para la única pendiente
$$
   \mathbb E K_0(s)K_0(t)=
         \tfrac12\mathbb E K_0(1)^2
                         (s^{2/3}+t^{2/3}-|t-s|^{2/3}).
$$
La varianza es positiva, como consecuencia del siguiente resultado.

## 4. Continuidad absoluta del par

Para cada $l\ge0$ y cada $t>0$ la ley de la pareja de posición y precio tiene densidad respecto de Lebesgue en el plano. Por escala basta el tiempo uno. En el destino aleatorio $y=\mathcal I_l(1)$ hay ganadores estrictamente a ambos lados del origen, casi seguramente. Basta excluir que el origen mismo gane. Para cada entero $m$ y todos los $|v|\le m$, el origen cero no puede maximizar
$$
                    U_l(x)+\mathcal L(x,0;v,1).
$$
Para $v=-m$ hay casi seguramente un $x>0$ estrictamente mejor que cero. Basta minorar $U_l(x)$ por $B_+(x)-W_+(x)-lx$ y usar que los incrementos de la sección del paisaje cerca de cero son localmente absolutamente continuos respecto del browniano de varianza dos. Esto se usa por ejemplo en [Rahman y Virág, prueba de la proposición 4.9](https://arxiv.org/pdf/2112.06849#page=46). Se obtiene también liberando una línea en una ventana ampliada como en [aire §2](../cuantitativo/aire.md) y restringiendo los incrementos del puente libre a un intervalo interior. En cada deriva de la cuerda se usa equivalencia por la inclinación gaussiana. El browniano suma toma valores positivos arbitrariamente cerca de cero. Monge conserva la mejora estricta de ese $x$ para todo $v\ge-m$. Se agota en $m$.

Sea $E_n$ el suceso de que los dos supremos semilaterales en ese destino tienen ganadores fuera de $[-1/n,1/n]$. Los $E_n$ cubren salvo nulidad. Para $0\le q\le1$ levantamos los dos brownianos $B_\pm(u)$ por $q\min(nu,1)$. En $E_n$ ambos supremos suben exactamente $q$ en ese destino. La interfaz no cambia de posición en tiempo uno por unicidad y el precio sube $q$. La ley levantada es equivalente a la original, con densidad acotada por
$$
            L_n^*=\exp(n|B_+(1/n)+B_-(1/n)|)
$$
por desplazamiento de las dos gaussianas, conservando puentes e incrementos posteriores. Para cada boreliano $D$ del plano tenemos, llamando $Y=\mathcal I_l(1)$ y $V=K_l(1)$,
$$
     \mathbb P\{E_n,(Y,V)\in D\}
          \le\mathbb E[L_n^*\mathbf1_{\{(Y,V-q)\in D\}}].
$$
Si $D$ es nulo respecto del producto de la ley de $Y$ por Lebesgue, para casi todo $Y$ el corte vertical es nulo. Promediando en $q$ por Tonelli resulta cero. Agotamos en $n$ y usamos que $Y$ tiene densidad por [DensidadInterfaz](simetria.md).
