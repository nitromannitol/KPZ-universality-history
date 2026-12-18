# Segundo momento con dos perfiles y los mismos relojes

**13 de diciembre de 2026.** Descomponemos una covarianza en diferencias a varias escalas. En el nivel más fino se usa un signo de la comparación en los mismos relojes. En los demás niveles se utiliza el error condicional de la media de [108]. La diferencia de las dos alturas centradas se estima antes de calcular su varianza y sin suponer independencia de los óptimos.

## 1. Resultado

Tomemos $R\ge1,\nu\ge2$ fijos, $\ell\to\infty$ y $m\le\ell^\nu$. Sean $s_m=\sqrt\ell\,m^{1/3}$, $w_m=2\ell m^{2/3}$. En las mismas $m$ filas de Poisson consideramos los dos máximos
$$
        X=f\star\widetilde C^L_{0,m}\star g_0,\qquad
        Y=f\star\widetilde C^V_{0,m}\star g_0
$$
en la notación de [108, §1]. Las visitas llevan piso cero en la altura antes de centrar. Se resta la propia tangente en $\ell$ de cada una de las dos leyes. Los dos perfiles de prueba son semicontinuos superiores, de máximos reales, en $[-R w_m,R w_m]$. Los mismos perfiles deterministas se usan en los dos máximos, o bien se condiciona en datos independientes de los relojes que los fijan. Tomamos $m\ge m_R$ de modo que $4R m^{-1/3}\le1/2$, salvo para el par de puntas $(0,0)$ donde basta $m\ge1$.

Para todo $0<\gamma<1/2$ hay una constante uniforme en tales elecciones, con
$$
          \frac{\mathbb E(X-Y)^2}{s_m^2}
              \le C\ell^{-\gamma}\left(1+\frac{m^{1/3}}{\sqrt\ell}\right).
                                                                    \tag{1}
$$
En particular si $m\le\ell^\alpha$ con $\alpha<3$ fijo se tiene convergencia a cero con una potencia de $\ell^{-1}$ para la diferencia en $L^2$ en unidades $s_m$. En el par $(0,0)$, escribiendo $H_G$ para la altura de OSBD con piso cero en esas columnas en $[0,m\ell]$ y $v(\ell)=\ell+2\sqrt\ell-g(\ell)$, se obtiene también
$$
    \mathbb E\sup_{S\le G\le F}
          |L_m(0,m\ell)-H_G-m v(\ell)|^2
            \le C s_m^2\ell^{-\gamma}\left(1+\frac{m^{1/3}}{\sqrt\ell}\right).
                                                                    \tag{2}
$$
En (1) las unidades de los perfiles son físicas. La uniformidad de la cota en esos perfiles es exterior a la esperanza. En (2) el perfil de reinicio puede ser elegido por los relojes. Las fórmulas dan una comparación para $m$ filas en una caja determinista. Más adelante se trata la uniformidad en las puntas.

## 2. Normalizaciones y estimación de un solo signo

Podemos restar a los perfiles sus máximos, obteniendo la convención de [108]. Sea $0<\delta$ tan chico que $\gamma+10\delta<1/2$. Usaremos [108] con exponente $\gamma_1=\gamma+6\delta$ en (1) de allí y $\alpha=\delta$ en (2). Fuera de un evento de probabilidad $O_A(\ell^{-A})$ para todo $A>0$, [74, (1)–(2)] implica
$$
                         |X|+|Y|\le C_R\ell^\delta s_m,           \tag{3}
$$
pues las duraciones son comparables y la pérdida por curvatura es $O_R(s_m)$. Se evalúa en los máximos de los perfiles para la cota inferior. En el punto $(0,0)$ se aplica el mismo argumento sin imponer la restricción sobre $m_R$. En los fallos se usan momentos polinómicos como en [108, §1].

Por [75, (4)–(5)] respecto de una misma referencia para el libre y para las visitas, con $J$ de modo que $\gamma_J>\gamma_1$, tenemos
$$
   \sup_b \left|\mathbb E(X-b)_+-\mathbb E(Y-b)_+\right|
                  +|\mathbb E X-\mathbb E Y|
                                \le C s_m\ell^{-\gamma_1}.         \tag{4}
$$
En la base de [75, (5)] se usa que la prueba es de constante de Lipschitz uno en el núcleo y se pagan los fallos por momentos polinómicos, incluyendo los de la referencia por el máximo de las oscilaciones en las filas. El término de medias se deduce enviando el umbral a $-\infty$ en la diferencia. La misma cota sirve para $(-X-b)_+$ frente a $(-Y-b)_+$ por la identidad entre partes positiva y negativa. Integrando las dos cotas en $b$ desde cero hasta $C_R\ell^\delta s_m$ y usando (3) para las colas, resulta
$$
          |\mathbb E X^2-\mathbb E Y^2|
                             \le C s_m^2\ell^{\delta-\gamma_1}.   \tag{5}
$$

Con $a_0,\beta$ como en [104], por [92, (2)] y [64, (2)] con [72, (1)],
$$
     0\le v(\ell)\le C/\ell,\qquad
     |\beta-b_\ell|\le C_\delta\ell^{-3/2+\delta}.               \tag{6}
$$
En efecto se toma distancia $\sqrt\ell$, $H=2$ y exponente $1/2-\delta$ en el resto de la tangente de $v$, como en [106, §2] cambiando el exponente. No se necesita el primer coeficiente de [103].

Sea $h=\lfloor\ell^{3/2}\rfloor$. Si $m<2h$, comparando en las mismas puntas la altura cruda del libre con la de visitas con piso cero, tenemos
$$
             Y-X\le m v(\ell)+2R w_m|\beta-b_\ell|
                                  \le C_R s_m\ell^{-1/2+\delta}.
$$
Para el segundo paso usamos $m/(\ell s_m)=m^{2/3}\ell^{-3/2}$ y $w_m/s_m=2\sqrt\ell\,m^{1/3}$. De (4) y la identidad $|X-Y|=X-Y+2(Y-X)_+$ se obtiene $\mathbb E|X-Y|\le C s_m\ell^{-\gamma_1}$. Multiplicando en el acierto por (3) y usando los momentos en el fallo queda (1) para este rango.

## 3. Productos intermedios y árbol de intervalos

Supongamos $m\ge2h$. Sea $H_i$ el producto contra $f,g_0$ de las primeras $i$ filas en la ley libre y las $m-i$ restantes en visitas, con los centros correspondientes en $\ell$, usando las dos piezas sin piso y tomando sólo al final el máximo con $-\ell^{3\nu+5}$. Los productos se componen exactamente al dividir cualquier pieza en dos del mismo tipo antes de aplicar el piso. Las alturas $H_m,H_0$ coinciden respectivamente con $X,Y$ fuera de una excepción arbitraria. En particular $H_0$ usa un piso diferente, pero hay viabilidad simultánea y se cumple (3). Esas excepciones tienen costo de potencia arbitraria en todas las esperanzas de productos de orden fijo de estas variables.

Partimos de $I_*=(0,m]$ en los índices de fila. En cada intervalo entero de longitud $d\ge2h$ separamos la primera mitad de longitud $\lfloor d/2\rfloor$ y el resto. Los intervalos terminales tienen longitud en $[h,2h)$. Para un nodo $I=(i,i+d]$ sea
$$
                 D_I=H_{i+d}-H_i,\qquad
                 \mathcal F_I=\sigma(\text{relojes fuera de }I).
$$
La suma de las dos diferencias hijas es la diferencia del padre. Para todo nodo, (1) de [108] da
$$
          \mathbb E|\mathbb E[D_I\mid\mathcal F_I]|
                              \le C s_d\ell^{-\gamma_1}.          \tag{7}
$$
En efecto se usa $n=i$, $r=m-i-d$ y el producto con tres piezas, manteniendo exactamente la dependencia de los centros en los cortes.

Para todo nodo terminal se tiene además
$$
                         \mathbb E|D_I|\le C s_d\ell^{-\gamma_1}. \tag{8}
$$
Para verlo usemos un óptimo de $H_i$, con visitas en la pieza que se cambia. Por [108, (2)], antes y después de esa pieza los desplazamientos $u,u'$ verifican $|u-u'|\le\ell^\delta w_d$ fuera de una excepción arbitraria y se puede tomar el óptimo sin piso. Con esos mismos cortes y las mismas filas, el peso crudo al pasar al libre sólo puede aumentar. Por (6),
$$
    -D_I\le d v(\ell)+\ell^\delta w_d |\beta-b_\ell|
                                   \le C s_d\ell^{-1/2+2\delta}.
$$
Usando los momentos en los fallos y (7) para la media se obtiene (8). Durante esta comparación el perfil de reinicio de OSBD no interviene.

## 4. Descomposición de la covarianza

Añadamos para cada nodo $I$ una copia independiente de sus relojes, independiente de todo el ambiente y de las otras copias. Sea $X_I$ el mismo $X$ calculado tras reemplazar en el libre sólo esas filas por las de su copia. Tiene ley de $X$. Por la última afirmación de [108, §1] con leyes libres en las tres bandas,
$$
                     |X-X_I|\le C\ell^\delta s_d                 \tag{9}
$$
fuera de excepción arbitraria. Se intercambia el piso final por la viabilidad y (3). La unión de todas las excepciones conserva el mismo alcance. También se puede imponer (3) en cada copia.

Denotemos por $\widehat I$ el padre de $I\ne I_*$. Se tiene la identidad
$$
 \begin{split}
      X(H_m-H_0)
        &=X_{I_*}D_{I_*}
          +\sum_{I\ne I_*}(X_I-X_{\widehat I})D_I\\
        &\quad+\sum_{I\ {\rm terminal}}(X-X_I)D_I .
 \end{split}                                                      \tag{10}
$$
En efecto se puede distribuir cada diferencia de un intervalo sobre las diferencias terminales que contiene y sumar los coeficientes a lo largo de cada rama.

En el primer término $X_{I_*}$ es independiente de $D_{I_*}$. Por (3) y (7) el módulo de su esperanza es a lo sumo $C s_m^2\ell^{\delta-\gamma_1}$. En los términos intermedios ambos coeficientes $X_I,X_{\widehat I}$ se conocen al fijar $\mathcal F_I$ y todas las copias. La media condicional de $D_I$ respecto de estos datos adicionales sigue siendo $\mathbb E[D_I\mid\mathcal F_I]$. Por (9), $|X_I-X_{\widehat I}|\le C'\ell^\delta s_d$ salvo excepción arbitraria, ya que el padre tiene a lo sumo $3d$ filas. Por tanto
$$
         |\mathbb E[(X_I-X_{\widehat I})D_I]|
                              \le C s_d^2\ell^{\delta-\gamma_1}.
$$
Primero se sustituye $D_I$ por su media condicional dentro de la esperanza. Sólo después se aplica (9), pagando el fallo por Cauchy–Schwarz y los momentos polinómicos, válidos también para las medias condicionadas por Jensen. Esto impide que un indicador de acierto dependiente de las filas de $I$ altere (7). En el último sumando de (10) ya no se condiciona. Por (8)–(9) se obtiene la misma cota por término.

El costo de sumar los $s_d^2$ sobre el árbol es
$$
       \sum_I s_{|I|}^2
        =\ell\sum_{j=1}^m\sum_{I\ni j}|I|^{-1/3}
        \le C\ell m h^{-1/3}=C s_m^2(m/h)^{1/3}.
$$
Para cada fila se usa una serie geométrica recorriendo su rama desde abajo. Con (10), el costo despreciable de los pisos y (5) obtenemos (1) de
$$
             \mathbb E(X-Y)^2
                   =2\mathbb E[X(X-Y)]+\mathbb E(Y^2-X^2).
$$
Finalmente, para el par $(0,0)$, $X-Y$ es el defecto de visitas menos $m v(\ell)$. Por [61, (1)] la diferencia con el defecto de OSBD con piso cero vale $O_A(\log(2+\ell))$ simultáneamente en los perfiles salvo excepción arbitraria. Las cuentas permiten pagar el fallo. Como $\log^2(2+\ell)=o(s_m^2\ell^{-\gamma})$, se obtiene (2).

## 5. Alcance de la suma

La cota para una única sustitución no se suma con un factor $s_m$. En (10) se la multiplica por $s_d$ a la escala de la propia sustitución. Así el costo normalizado crece como $(m/h)^{1/3}$ en vez de $(m/h)^{2/3}$. El equilibrio en $h\asymp\ell^{3/2}$ viene de igualar $h/(\ell s_h)$ con $\ell^{-1/2}$. Si se cambia sólo $h$, con las mismas entradas, la suma incluye los dos términos
$$
              (m/h)^{1/3}\big(\ell^{-1/2}+h^{2/3}\ell^{-3/2}\big)
$$
hasta pérdidas arbitrariamente pequeñas en los exponentes. El mínimo es de orden $m^{1/3}/\ell$. Este cálculo no demuestra una barrera para la diferencia real en los mismos relojes.
