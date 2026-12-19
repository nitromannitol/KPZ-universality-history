# Los dos máximos de la interfaz de competencia

## 1. La interfaz

Usamos el perfil $U_l$ de [entrada](perfil.md) independiente de un paisaje dirigido $\mathcal L$, para $l\ge0$. Sea
$$
  F(x;y,t)=U_l(x)+\mathcal L(x,0;y,t),\qquad
  G_l(y,t)=\sup_{x\ge0}F(x;y,t)-\sup_{x\le0}F(x;y,t),\qquad t>0.
$$
Los dos supremos se alcanzan y son finitos. Casi seguramente para todo $t>0$ hay un único cero $\mathcal I_l(t)$ de $G_l(\cdot,t)$, con signos estrictamente negativo a su izquierda y estrictamente positivo a su derecha. La trayectoria de la interfaz $\mathcal I_l$ es continua, arranca de $\mathcal I_l(0)=0$ y, en todo intervalo compacto contenido en $(0,\infty)$, su ley es absolutamente continua respecto de la de una geodésica infinita vertical desde el origen.

En efecto $U_l$ es continuo y tiene crecimiento a lo sumo lineal por la ley fuerte de los brownianos. En particular es una condición inicial de [Rahman y Virág, §4 y proposición 4.9](https://arxiv.org/pdf/2112.06849#page=45), con punto interior cero. Este punto es casi seguramente no polar. Sumando a $U_l$ un browniano independiente de varianza dos, en el semieje positivo se domina la suma de ese browniano con $B_+-W_+-l\,\mathrm{id}$, que arranca de cero y toma valores positivos arbitrariamente cerca de cero casi seguramente. Lo mismo vale en el semieje negativo con las otras copias. Fubini da el criterio de la definición 4.8 para casi toda entrada, a la vez en las ventanas racionales y por restricción local en cualquier intervalo no trivial que contenga cero. Se aplican entonces los resultados de continuidad y unicidad de esa sección por condicionamiento en $U_l$, y el [teorema 4.19](https://arxiv.org/pdf/2112.06849#page=55) para la continuidad absoluta. El signo corresponde al máximo derecho menos el izquierdo y la monotonía en $y$ es la desigualdad de Monge.

Por escala del paisaje y de los cuatro brownianos, para todo $a>0$,
$$
         (\mathcal I_l(at))_{t\ge0}\ \stackrel{\rm ley}=
                 (a^{2/3}\mathcal I_{l a^{1/3}}(t))_{t\ge0}.
 \tag{EscalaInterfaz}
$$
En particular $l=0$ da autosimilitud de índice $2/3$. La reflexión de la recta intercambia las dos copias independientes y preserva la ley del paisaje por [Dauvergne y Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210#page=108). Así la trayectoria es simétrica en ley.

## 2. Densidad acotada de la diferencia de valores

Para todo $A<\infty$, $t>0$, $l\ge0$ con $l t^{1/3}\le A$, y cualesquiera $y,a\in\mathbb R$, $h>0$, se tiene
$$
                  \mathbb P\{G_l(y,t)\in[a,a+h]\}
                             \le C_A h t^{-1/3}.
 \tag{Empate}
$$
La uniformidad incluye las posiciones $y$ arbitrarias. Reducimos por escala a $t=1$.

Retiramos de $F$ el término $2M_\pm(|x|)$ en cada semieje. Se obtiene
$$
        F_0(x)=B(x)-W(x)-l|x|+\mathcal L(x,0;y,1),
$$
con $B,W$ bilaterales estándar independientes, independientes también de la última sección, de ley Airy parabólica trasladada. Si $F$ tiene en ambos semiejes sendos máximos a distancia $\le 2r$ de cero, $F_0$ tiene un máximo global en $[-2r,2r]$. En efecto en cada semieje, al alejarse más allá de uno de esos máximos se resta al menos lo restado en él. Por (LugarAiry) de [máximo de sumas](../cuantitativo/maximizador.md) la probabilidad de este evento $E_r$ de dos máximos es por tanto $\le C_A r$ para $0<r\le1$. Allí los desplazamientos de las curvas se suponían acotados, pero aquí hay una sola curva. Trasladamos $x$ por $y$, reanclamos los incrementos brownianos y usamos el control uniforme en la posición del intervalo, con término determinista de constante Lipschitz $l$. Esto prueba la cota sin restricción sobre $y$.

Salvo un evento nulo por este argumento, al menos uno de los dos semiejes tiene un máximo a distancia positiva. Cubrimos los casos con los dos lados como lado elegido y los radios $r=2^{-k}$, $k\ge1$, donde en el lado elegido hay un máximo a distancia en $[r,2r]$ y en el otro a distancia $\le2r$. Agregamos el caso $r=1$ en que en el lado elegido hay un máximo a distancia $\ge1$, sin condición sobre el otro. Para este último caso reemplazamos $E_1$ por el espacio entero en lo que sigue.

En un caso dado levantamos el browniano $B_\pm(u)$ del lado elegido por $q\min(u/r,1)$ para $0\le q\le\sqrt r$. El máximo de ese lado sube exactamente $q$ y el máximo señalado sigue siendo máximo. El otro lado no cambia. La densidad de la ley levantada respecto de la original es
$$
                      \exp(q B_\pm(r)/r-q^2/(2r))
                      \le \exp(|B_\pm(r)|/\sqrt r).
$$
Esto se lee desplazando el valor gaussiano en $r$ y conservando el puente centrado anterior y los incrementos posteriores. Así la probabilidad del caso dado con la condición en (Empate) es a lo sumo
$$
  \mathbb E\left[e^{|B_\pm(r)|/\sqrt r}\mathbf1_{E_r}
          \mathbf1_{\{G_l(y,1)\in [a,a+h]\pm q\}}\right].
$$
El signo es el del lado elegido. Promediando en $q$ el último indicador contribuye a lo sumo $h/\sqrt r$. Hölder con exponente cuatro para la exponencial da una cota $C_A h r^{1/4}$. La suma sobre lados y radios prueba (Empate). Se conserva así el orden lineal en $h$ incluso cuando ambos máximos se aproximan a la frontera.
