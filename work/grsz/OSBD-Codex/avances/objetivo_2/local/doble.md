# Localizar el fallo de una renovación en altura

## 1. Un valor además del empate

La cota (Fourier) de [renovar](renovar.md) por sí sola no tiene exponente suficiente para invertir en una sola altura sin restar un ancla que aporte otra fase. Vamos a estimar el error en la inversión por bandas de frecuencias. La ventaja es que si falla (Cuadrado) también podemos exigir que el valor esté cerca del nivel consultado.

Con las hipótesis de [franjas](franjas.md), sea $z$ real determinista. La probabilidad de que en el evento de (Franjas) se cumpla además $|M-z|\le h$ se acota por
$$
             C_{k,p}u^{-p}+C_k u^{2k}(u^2 q)^{k(1-\epsilon)} .
 \tag{FranjasValor}
$$
En efecto, con las mismas copias y el mismo exterior que en aquella prueba, todos los valores independientes han de estar en $[z-2h,z+h]$. Se paga (IntervaloFino) en cada una, sin fijar ningún primer valor. Se puede aumentar $A(\epsilon)$ en [franjas](franjas.md) para el margen constante. En el evento de (Rival) con $|M-z|\le h$ resulta por tanto la cota
$$
                    C_p u^{-p}+C u^{14} q^{2(1-\epsilon)}.
 \tag{RivalValor}
$$
En efecto el costo de dos disjuntos demasiado próximos sigue siendo rápido y se unen $C u^6$ cortes con $k=2$. En ambas fórmulas los candidatos tienen tolerancia $h$.

## 2. Un solo fondo para toda la banda

Fijamos $1<d<2$. Sea $Q$ un parámetro grande con $Q\le C_0 B$, $B=T^{1/3}$. Trabajamos en una banda de frecuencias físicas
$$
        0<|\theta|\le\pi,\qquad c_1 Q\le B|\theta|\le c_2 Q
$$
con $c_1,c_2>0$ fijos. En el problema de [valor](valor.md) pedimos $D\le Q^\alpha$ para $\alpha>0$ suficientemente pequeño. Todos los controles que siguen son uniformes en los precios y en compactos interiores de pendientes.

Fijamos $0<\nu<1$ cercano a uno, $\epsilon$ pequeño, $r$ y después $\alpha$ como en [grupos](grupos.md), con
$$
                    2(\nu-3\alpha)(1-\epsilon)-14r>d.
$$
Usamos para toda la banda los mismos $K=\lceil C_*\log Q\rceil$, $s=T Q^{-3\nu}$, $b=B Q^{-\nu}$ y las mismas $K$ renovaciones de [renovar](renovar.md). Ponemos
$$
                 M'=M_{P_K},\qquad
            Y=\sum_{j=1}^K M_{\{j\}}-(K-1)M_\varnothing ,
$$
con $Y=-\infty$ si hay algún término no real. Para cada $p$ se puede elegir $C_*$ de modo que
$$
              \sup_{\theta\text{ en la banda}}
                       |\mathbb E e^{i\theta Y}|\le C_p Q^{-p}.
 \tag{ProductoBanda}
$$
En efecto aplicamos directamente el producto condicional de [renovar §3](renovar.md) **para $Y$**. La prueba de (Renovacion) de [grupos](grupos.md) vale con $c_1 Q\le B|\theta|\le c_2 Q$, pues sólo se usó una cota $B\ge c Q$ y $Q^{4\eta}\le (|\theta|b)^{1/8}$ para $Q$ grande. Se usa además el indicador de $M_\varnothing$ real. Tomamos el orden del fallo en (Renovacion) mayor que $p+1$ y luego $C_*$ grande. No se pide un evento simultáneo sobre las frecuencias.

## 3. Comparación localizada

Para todo $z\in\mathbb R$, con $h_*=B Q^{3\alpha-\nu}$,
$$
 \boxed{\displaystyle
   \mathbb P\{M'\ne Y,\quad \min(|M'-z|,|Y-z|)\le h_*\}
                                   \le C Q^{-d}.}
 \tag{ErrorLocal}
$$
En efecto se usa la familia de $O(K^2)$ muestras de los cuadrados del telescopio, junto con las de los prefijos, las individuales y la inicial. Salvo costo rápido en $Q$ toda muestra de la familia tiene ganador real y en **cada** losa de renovación satisface las condiciones comunes de [renovar §2](renovar.md), con puentes acotados por $C_1 Q^{2\alpha}b$ en todas las parejas geométricas. Es una unión sobre $O(K^3)$ pruebas, cada una en una muestra ordinaria. Dos máximos cualesquiera de la familia difieren a lo sumo en $2 C_1 K Q^{2\alpha}b$, sustituyendo en el ganador los puentes necesarios y comparando en ambos sentidos. Cada renovación individual cuesta a lo sumo $2 C_1 Q^{2\alpha}b$ respecto de la original. Por la fórmula de $Y$, en el éxito todos los máximos y $Y$ están a distancia mutua $< h_*$ para $Q$ grande.

Si $M'\ne Y$ debe fallar uno de los cuadrados y por tanto existir una diagonal de ganadores disjuntos en el segmento intermedio. En la primera muestra de esa diagonal se tiene el evento de (Rival) por la reconexión de [renovar §2](renovar.md), ahora con tolerancia $h=2 h_*$. Si alguno de los dos valores consultados está a distancia $\le h_*$ de $z$, se cumple además $|M-z|\le h$ para el máximo de esa muestra. Se aplica (RivalValor) en su ley ordinaria con $u=Q^r$ y $(1+h)/B\le C Q^{3\alpha-\nu}$. El segmento es suficientemente largo, como en aquella prueba. El margen estricto en la elección de parámetros absorbe la unión sobre $O(K^2)$ cuadrados y ambas diagonales. Esto prueba (ErrorLocal).

