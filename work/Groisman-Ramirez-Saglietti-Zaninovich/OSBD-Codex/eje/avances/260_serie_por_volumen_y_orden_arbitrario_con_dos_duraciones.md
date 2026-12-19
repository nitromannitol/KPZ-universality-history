# Serie por volúmenes y aproximación de orden arbitrario con dos duraciones

**14 de diciembre de 2026. Objetivo A.** Se obtiene una expansión por grupos dependientes de la escala, con resto de cualquier orden fijo, y una segunda receta para la pendiente. Es una representación por medias de palabras finitas. El costo computacional de la enumeración puede ser muy grande. No se requiere conocer $g$ para armar ningún término. Esta solución en el sentido algorítmico de la consigna no determina un cuarto coeficiente constante.

## 1. Dos sumas de grupos

Usamos los procesos, los pisos y $D_T$ de [259] y ponemos
$$
 \begin{split}
      a(\ell)&=\ell+2\sqrt\ell,\qquad b(\ell)=1+\ell^{-1/2},\\
      v(\ell)&=a(\ell)-g(\ell),\qquad b_\ell\in\partial^+g(\ell),\\
      \mathcal D_m(V)&=\mathbb E[D_{[m]}(V)],\qquad
      w_m=2\ell m^{2/3},\qquad s_m=\sqrt\ell\,m^{1/3},\\
      U_m(\ell)&=\frac{\mathcal D_m(m\ell)}m,\qquad
      P_m(\ell)=\frac{\mathcal D_m(m\ell+w_m)-\mathcal D_m(m\ell)}{w_m}.
 \end{split}                                                       \tag{1}
$$
Aquí $v$ es la pérdida por fila como en [114], distinta del flujo de [208]. Cada $\mathcal D_m$ es la suma de las medias individuales menos la suma de **todas** las interacciones de puntas con el interior exigido en la misma raíz. Es [259, (1)] con los términos de una sola fila. No se toma una raíz infinita antes de sumar sobre posiciones o tamaños.

Para cada $q>0$ fijo elegimos
$$
   h(q)=\left\lceil (3q/2)\log_2\ell\right\rceil,\qquad
   m(q)=2^{h(q)},\qquad
   g_{[q]}=a-U_{m(q)},\qquad \widehat b_{[q]}=b-P_{m(q)}.
$$
Para $\ell\to\infty$, uniformemente en la elección del apoyo, para cada $\epsilon>0$,
$$
 \boxed{\displaystyle
     |g-g_{[q]}|=O_{q,\epsilon}(\ell^{-q+\epsilon}),\qquad
     |b_\ell-\widehat b_{[q]}|
                    =O_{q,\epsilon}(\ell^{-1-q/2+\epsilon}).}       \tag{2}
$$
En las dos sumas se puede truncar la media de palabras en el conteo $\lceil4mV\rceil$ de cada duración, sin cambiar las cotas.

**Prueba.** La estimación precisa de la que se parte es [67, (1)] con [72, (1) y §5]. Para cualquier grado fijo $\nu\ge1$, $m\le\ell^\nu$, y $0<\epsilon<1/2$ da
$$
      m|U_m-v|+w_m|P_m-(b-b_\ell)|
                  \le C_{\nu,\epsilon}s_m\ell^{-1/2+\epsilon}
                  = C_{\nu,\epsilon}m^{1/3}\ell^\epsilon .          \tag{3}
$$
En [67, (5)–(6)] se resta la misma media cruda browniana a las dos leyes, primero en $m\ell$ y después en $m\ell+w_m$. Para el término de pendiente se sustraen ambas diferencias. Esa cancelación también elimina el sesgo de volumen de la referencia, de orden $s_m$. En particular la secante de (1) compara **pérdidas** y se aplica el signo menos en la pendiente física. No se ha derivado un resto de la forma. Eligiendo $\nu>1+3q/2$ y dividiendo en (3) por $m$ y por $w_m$, respectivamente, se obtiene (2). La afirmación de truncamiento sigue de [259, (4)] pues $mV\ge m^2\ell$. $\square$

## 2. Convergencia de la expansión y suma absoluta por escalas

Fijando como sumas parciales $a-U_{2^h}$ obtenemos por diferencias una sola serie que usa los mismos términos a todos los órdenes. Con $U_m$ de (1), para cada $\ell>1$,
$$
        g(\ell)=a(\ell)-U_1(\ell)
          -\sum_{j\ge0}\big(U_{2^{j+1}}(\ell)-U_{2^j}(\ell)\big).
                                                                    \tag{4}
$$
Se tiene $U_1=0$. La serie converge absolutamente en el índice de escala **después** de sumar con signos en cada raíz. Además para cada $q,\epsilon>0$ fijos y $\ell$ suficientemente grande,
$$
      \sum_{j\ge h(q)}
                 |U_{2^{j+1}}(\ell)-U_{2^j}(\ell)|
                          \le C_{q,\epsilon}\ell^{-q+\epsilon}.     \tag{5}
$$
Aquí se suman incluso los tamaños mayores que cualquier potencia de $\ell$. No se usa (3) con grado creciente.

En efecto escribamos $A_m=\mathbb E L_m(0,m\ell)/m$, $B_m=\mathbb E K_m^0(0,m\ell)/m$. Por [67, (2)] y [56, (2)] sus límites a $\ell$ fija son $a,g$. En particular $U_m=A_m-B_m\to v$. Concatenando dos mitades de $m$ filas y $m\ell$ unidades de tiempo cada una se tiene $A_{2m}\ge A_m$ y
$$
               B_{2m}\ge B_m-B_m p_m,\qquad
     p_m=\Pr\{K_m(0,m\ell)=-\infty\}\le e^{-m(\ell-1-\log\ell)} .
$$
Para la segunda desigualdad se mantienen ambos sumandos en el acierto común y cero en el resto. La otra mitad es independiente de la contribución que se cuenta. La cota de cola usa el momento de la suma de exponenciales de [56, §2] a parámetro $1-1/\ell$. Como $B_m\le A_m\le a$, telescopando la variación positiva y negativa de $B_m$ y usando la monotonía de $A_m$ resulta para todo $m$ entero
$$
 \sum_{j\ge0}|U_{2^{j+1}m}-U_{2^jm}|
       \le (a-A_m)+|g-B_m|+2a\sum_{j\ge0}p_{2^jm}.                 \tag{6}
$$
El miembro derecho es finito. Esto demuestra la afirmación sobre (4).

Para (5) tomamos $m_*=2^{h(q+1/2)}$. En los tamaños diádicos entre $m(q)$ y $m_*$ usamos (3) con un solo grado fijo mayor que $1+3(q+1/2)/2$. Sumando los costos $C\ell^\epsilon m^{-2/3}$ para diferencias consecutivas se obtiene $\le C'\ell^{-q+\epsilon}$. En $m_*$ usamos (6). En efecto [67, (5)–(6)] en la primera duración y [65, (1)] para la media de la referencia centrada en unidades $s_{m_*}$ dan
$$
               (a-A_{m_*})+|g-B_{m_*}|
                        \le C\sqrt\ell\,m_*^{-2/3}
                        \le C\ell^{-q}.
$$
La suma de las faltas de viabilidad multiplicada por $2a$ es de potencia arbitraria para $\ell$ grande. Esto justifica (5). La estimación se refiere a la variación de las **medias agrupadas**. No se deduce una serie absoluta de las diferencias de inclusión y exclusión antes de agrupar ni se apela a independencia de una geodésica y los relojes que ésta selecciona.

Se puede preservar la expansión explícita inicial. Para $Q=13/6$ y $Q<q_1<\cdots<q_p$ fijos, usar
$$
  g_3+(g_{[q_1]}-g_3)
             +\sum_{i=1}^{p-1}(g_{[q_{i+1}]}-g_{[q_i]}).
$$
El primer paréntesis es $O_\epsilon(\ell^{-Q+\epsilon})$ por [253] y (2), y cada sumando posterior es $O_\epsilon(\ell^{-q_i+\epsilon})$ con resto final de orden $q_p$ con la misma clase de pérdidas. Los paréntesis admiten dependencia en $\ell$, sin un supuesto de regularidad de los coeficientes. Por ejemplo, para investigar $\ell^{5/2}(g-g_3)$ se puede tomar $q_1>5/2$ con error $o(1)$ después de reescalar. La existencia de un límite de esa expresión no se sigue de la aproximación.

## 3. Altura y campos

Para $\ell=t/k\to\infty$, $1\le k\le\ell^\nu$, $\nu\ge1$ fijo y $0<\gamma<1/2$, en el modelo de [75, (1)] con cualquier perfil medible entre semilla y plano,
$$
 \sup_z\left|\Pr\left\{\frac{h_G(t,k)-k g_{[q]}(\ell)}
                                      {\sqrt\ell\,k^{1/3}}\le z\right\}
                   -F_{\rm GUE}(z)\right|
       \le C\big(\ell^{-\gamma}+k^{-2/3}
                        +k^{2/3}\ell^{-q-1/2+\epsilon}\big).        \tag{7}
$$
Es traslado de umbral por (2), [75] y la densidad acotada de [63, (1)], como en [161, (2)]. En particular para $k,\ell\to\infty$ hay convergencia con
$$
          \nu<\tfrac32 q+\tfrac34,\qquad
            a_*<\frac{6q+3}{6q+7}\quad\text{si } k=t^{a_*+o(1)}.
                                                                    \tag{8}
$$
Si el grado de interés es menor que uno, se usa en [75] el grado uno y en el último término el grado efectivo. Para $q=5/2$ los umbrales suficientes son $9/2$ y $9/11$. Para $q$ fijo no se afirma que estos umbrales sean óptimos.

En la carta de [59] usamos $K,\ell\to\infty$, $K\le\ell^\nu$ con (8), $T=K\ell$, $\tau\sim 2\ell K^{2/3}$, $\sigma\sim\sqrt\ell K^{1/3}$. Sustituimos el centro por
$$
        K g_{[q]}(\ell)(t-s)+\widehat b_{[q]}(\ell)\tau(y-x).
$$
En $\mathcal D_R$ de [87, §1] la diferencia normalizada de centros es a lo sumo
$$
          C R\left(K^{2/3}\ell^{-q-1/2+\epsilon}
                  +K^{1/3}\ell^{-1/2-q/2+\epsilon}\right).         \tag{9}
$$
La segunda potencia permite por sí sola $\nu<3q/2+3/2$. Tomando $\epsilon$ pequeño, ambos costos tienen margen estricto en (8). Se conserva el mismo acoplamiento al directed landscape en compactos de $s<t$, uniformemente en las elecciones de perfiles entre semilla y plano y con los lados y redondeos de [59]. Las interpolaciones multilineales de malla determinista decreciente de esa nota conservan el límite en ley en la topología uniforme en compactos. Para las perturbaciones y escalas de [87] se reduce, si hace falta, el exponente de crecimiento de $R=K^\xi$ para que (9) sea $o(R^{-4})$. Se conserva así una cota $O(R^{-4})$ con fallo $O(R^{-100})$ en el dominio reducido. No se afirma una comparación en los mismos relojes con el campo libre fuera del rango independiente de [116].

En los cortes físicos de [209, (1)] usamos en lugar de $T(t-s)v(r)-r(j-i)$ el centro
$$
        T(t-s)\widehat b_{[q]}+
                          (g_{[q]}-\ell\widehat b_{[q]})(j-i).
$$
Los dos valores se reagrupan con los coeficientes $j-i$ y $T(t-s)-\ell(j-i)$ de la forma y del apoyo. Sus módulos son $O(RK)$ y $O(R\ell K^{2/3})$ en el dominio de [209], incluidos los errores permitidos de hasta $R$ columnas con los índices elegidos. Por (2) el costo normalizado cumple de nuevo (9). El límite es la reflexión espacial del mismo paisaje como allí. La reagrupación evita un costo espurio de pendiente a escala $T$. Las alturas puntuales usan $k$ columnas y los cortes físicos $j-i$ avances, cada comparación con su propio centro exacto antes de sustituirlo.

Si $K^{2/3}(g-g_{[q]})/\sqrt\ell\to C$ y $2K^{1/3}\sqrt\ell(b_\ell-\widehat b_{[q]})\to D$ finitos, se añaden las derivas $C(t-s)+D(y-x)$ y $C(t-s)-D(y-x)$ en las cartas de [59] y [209], respectivamente, por las mismas identidades. En la frontera $K=\ell^{3q/2+3/4+o(1)}$ el segundo desplazamiento es $O_\epsilon(\ell^{-1/4+\epsilon+o(1)})$ y tiende a cero. La fórmula (2) deja indeterminado el primero. Se puede aumentar el orden para preservar la ley sin corrimiento en cualquier grado fijo.
