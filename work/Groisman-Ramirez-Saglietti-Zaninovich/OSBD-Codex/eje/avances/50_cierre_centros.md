# Cierre de la comparación de centros a partir de dos medias

**13 de diciembre de 2026.** Verificación de las entradas probabilísticas de [43, §4]. El punto es la dependencia lineal respecto de la constante de las pruebas fuertes. Se conserva el factor de error de la pieza al estimar una esperanza, y se aprovecha sólo la ley límite para controlar la derivada de una función convexa.

## 1. Enunciado

Se mantienen los exponentes y las hipótesis de [49, §1] a alturas **estrictamente menores** que $m>m_b$. En cada altura menor $d$ se exige el dominio completo $J_d$ y las comparaciones se toman en las intersecciones. Fijamos las convenciones de [44, §§1–2] y sus centros de la base. Sea $\lambda\in J_m$. Para los dos coeficientes candidatos $A_m,B_m$ a altura $m$ sólo se supone
$$
     |\mathbb E Q_{m,\lambda}(0,z)-\mathbb E P_{m,\lambda}(0,z)|
                   \le e_m\qquad(z=0,1).                       \tag{1}
$$
No se exige por ahora ni la proximidad a los centros anteriores ni la validez de (B) con otros argumentos en esta altura.

**Proposición.** Se puede fijar $A_0$ según los exponentes sin dependencia de $C_*\ge2$ tal que, si [43, (11)–(12)] valen a alturas menores con constante $A_0C_*$ y se cumplen las demás hipótesis, se recuperan esas dos cotas incluyendo la altura $m$ a esta pendiente, con la misma constante para $\ell$ suficientemente grande. El umbral puede depender de los parámetros fijos. La afirmación es uniforme en la pendiente y la altura. Si además se dispone de (B) para los perfiles puntuales a distancia $\le1$ a altura $m$ en $J_m$, valen [43, (3)–(4)] allí por [43, §2].

## 2. Las dos piezas en sus centros respectivos

Tomemos $t=i+j\le m$ con $t>m_b$, $i,j\ge m_0$ e $i/j\in[1/4,4]$. Fijemos la pendiente anterior y $z=0,1$. Trabajamos en unidades de $t$, con $\tau=i/t$. Como en [43, §4] escribamos $F_t(x)$ para la suma del núcleo de $i$ entre $0,x$ y del de $j$ entre $x,z$, cada uno en su propio centro y con piso en el caso real, transformados por [48, (2)]. Sea $G_t$ la versión de referencia. Para $|q|\le1$ pongamos
$$
  \Psi_t(q)=\mathbb E\max_{|x|\le W}\{F_t(x)+q(x-\tau z)\},
    \qquad
  \Psi_t^B(q)=\mathbb E\max_{|x|\le W}\{G_t(x)+q(x-\tau z)\},
$$
con $W$ de [48, (1)]. Entonces
$$
                 |\Psi_t(q)-\Psi_t^B(q)|\le C C_* e_t .          \tag{2}
$$
La constante $C$ es independiente de $A_0,C_*$. En efecto, restringiendo primero a $|x|\le32$, se telescopan las dos leyes por separado. Se condiciona en la otra pieza e incorpora la inclinación en el perfil de la punta variable. Por (B) de [39, §1] en la posición variada, con umbral $-\infty$, el costo es $\le C e_t$ ya que las dos fracciones están en $[1/5,4/5]$. Al ampliar hasta $W$, se aplica [48, (7)–(8)] a cada variación, en la variante con inclinación de [48, §3]. Los parámetros de [48, (6)] son $e=e_t$, $B_1=1$, $B_2=C_*$ por (B) y (U) a las dos alturas menores. Se suman las series geométricas con orden del momento suficientemente alto. Las constantes de los momentos en [48, (4)] usados para los fallos son uniformes por [44, §4] y [45, §1]. Esto demuestra (2) sin haber tenido que trasladar ningún centro.

Al maximizar **los pesos crudos** de las dos piezas en esa misma ventana se recuperan las medias crudas de altura $t$ salvo $O_L(\ell^{-L})$ para todo $L$ en ambos modelos. En el caso real se entiende aquí la versión finita con piso después de la maximización en cada núcleo. Se puede usar [48, §2] con centro aditivo común en las dos piezas igual al de $\lfloor t/2\rfloor$, también en la altura reunida. Para ello [43, (11)–(12)] a alturas menores y la razón acotada entre las alturas de las piezas y la semialtura permiten [48, (3)] con constante fija. Se tienen [45] y [46] con ese centro provisional. Equivalentemente, [46, §1] en el par fijo de puntas da directamente un corte admisible en la ventana con fallo arbitrario, y [44, §§2 y 4] da la viabilidad y el análogo browniano. Los momentos crudos que se pierden en los fallos son a lo sumo polinómicos por las cuentas de marcas, el piso y las oscilaciones brownianas. Esta justificación es anterior a cualquier uso de los centros candidatos de $t=m$.
## 3. La inclinación

Para $|q|\le1$ fijo se tiene
$$
          \Psi_t^B(q)-\Psi_t^B(0)
                   =\tfrac14\tau(1-\tau)q^2+o(1).              \tag{3}
$$
En efecto en cualquier sucesión con $\tau\to\tau_0$ las dos piezas independientes convergen en los compactos fijos de sus argumentos a las hojas de Airy independientes por [DOV, Teo. 1.3], en las unidades de [28, (1)]. Los factores de cambio de escala convergen con $\tau$, acotados en ambos sentidos. Las esperanzas de los máximos en un compacto convergen por [48, (4)] y continuidad del máximo en norma uniforme.

Para pasar del compacto a la ventana entera, en $T\le |x|\le\min(2T,W)$, $T\ge32$, la diferencia de la suma de las parábolas con inclinación respecto del valor en $x=\tau z$ es
$$
            -\frac{(x-\tau z)^2}{\tau(1-\tau)}+q(x-\tau z)
                     \le -c T^2 .
$$
La parte positiva del exceso del máximo del anillo sobre ese testigo aleatorio tiene media a lo sumo $C_k T^{k\rho_0-2(k-1)}$ usando el momento de orden $k$ de los errores sobre las parábolas en [48, (4)]. Se suma en anillos diádicos con $k$ grande. La misma aproximación vale para las hojas por [43, §5]. Así se puede aplicar la cuenta de estacionariedad y completación del cuadrado de esa sección en la recta, lo que da (3) por subsucesiones.

Por (2) y (3) se obtiene [43, (8)] para $\Psi_t$, pues $C_*$ es fijo y $e_t\to0$ uniformemente. La convexidad de $\Psi_t$ da por [43, (10)]
$$
           \Psi_t(q)-\Psi_t(0)=o(e_t)
                    \qquad(|q|\le C_0 e_t)                     \tag{4}
$$
para cualquier $C_0$ fijo. Esta ganancia permite trabajar con $C_0$ proporcional a la constante inductiva sin trasladarla al siguiente paso.
## 4. Elección de la constante

En las notaciones de [43, (1)] tenemos
$$
        |w_t(V_i-V_j)/s_t|\le C A_0 C_* e_t
$$
por [43, (12)] entre las alturas menores, intercambiando $i,j$ si hace falta. El cociente de escalas es acotado. Las medias pedidas en [43, §4] para $t$ son (1) o las de (B) si $t<m$. La condición de suma cruda se verificó en §2. Con (2) en cero y (4) se sigue de [43, (9)]
$$
 \begin{split}
 |tU_t-iU_i-jU_j|&\le C_1 C_* e_t s_t,\\
 |tV_t-iV_i-jV_j|&\le C_1 C_* e_t\,t s_t/w_t.                    \tag{5}
 \end{split}
$$
En efecto se puede exigir que el módulo del error de (4) sea $\le e_t$ para $C_0=C A_0 C_*$, eligiendo $\ell$ después de las constantes. Así $C_1$ es independiente de $A_0,C_*$. Si $t\le m_b$ el lado izquierdo de ambas desigualdades es cero.

Aplicamos ahora [43, §3] a $tU_t$ y $tV_t$ por separado. Se cumple $m>m_b\ge12m_0$ para $\ell$ grande. Resulta [43, (11)] con constante $C_2 C_*$ a la altura actual. El mismo argumento a cada altura menor da esa cota con el mismo $C_2$ para todas ellas, por (5) en todo el rango y el caso exacto de la base. Es importante repetir esa conclusión antes de sumar en [43, (12)], pues sumar directamente las cotas de partida podría aumentar $A_0$. Finalmente la progresión de [43, §4] da (12) con constante $C_3 C_*$ ya que $\xi<1/3$. Se elige $A_0\ge\max(1,C_2,C_3)$, independiente de $C_*$. Las pendientes se conservan por el anidamiento de $J_t$. La prueba no requiere continuidad en $\lambda$ de los centros elegidos.
