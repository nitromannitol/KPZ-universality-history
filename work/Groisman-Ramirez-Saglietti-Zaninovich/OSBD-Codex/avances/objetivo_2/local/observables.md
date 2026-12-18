# Invertir conservando información de la muestra

## 1. Una estimación con peso

Usamos [doble](doble.md) y [bandas](bandas.md), con $B=T^{1/3}$, $\nu$ y $d>1$ fijos en el rango de aquella prueba. Escribimos $A_0$ para la muestra de relojes inicial y $A_1$ para la que tiene todas las renovaciones. Las dos tienen la misma ley marginal. Admitimos información exterior independiente de los relojes de $[0,T]$, incluida la entrada, y la dejamos fija al renovar. Sea $G$ medible de módulo a lo sumo uno en la muestra y el exterior. Escribimos $G_i=G(A_i)$ conservando el exterior en la notación implícita.

Trabajamos a la vez para todos los precios de [valor](valor.md) con $D\le Q^{\alpha_0}$, $\alpha_0$ suficientemente pequeño. Sea $M_i$ el máximo en $A_i$. Para $z$ fijo se pide
$$
 \mathbb P\{|G_1-G_0|>C Q^{-\xi},\ |M_1-z|\le h_*\}
                           \le C Q^{-d_1},
        \qquad d_1>1,\quad \xi>0,
 \tag{CambioTest}
$$
con $h_*=B Q^{3\alpha-\nu}$ de [doble](doble.md), $\alpha_0<\alpha$. Es suficiente esta cota incondicional. Con los mismos multiplicadores de [bandas §§1–2](bandas.md), incluido el último si se cumple (Residuo), se obtiene para algún $\zeta>0$
$$
       \boxed{\displaystyle
        \left|\mathbb E G_0 K_Q((M_0-z)/B)\right|\le C Q^{-\zeta}.}
 \tag{BandaTest}
$$
Las constantes y el exponente admiten uniformidad en una familia si la tienen las hipótesis. El caso $G=1$ de [bandas](bandas.md) se demostró sin usar esta nota.

Para probarlo, en la esperanza en $A_1$ sustituimos primero $G_1$ por $G_0$. Fuera del radio $h_*$ el núcleo es menor que toda potencia inversa. Dentro se paga $C Q^{1-d_1}$ por el fallo de (CambioTest). Para el resto necesitamos
$$
           \mathbb E|K_Q((M_1-z)/B)|\le C Q^{\xi/2}.
 \tag{NormaBanda}
$$
Dado este hecho la sustitución cuesta $O(Q^{-\xi/2})$ en el éxito. Después se sustituye $M_1$ por $Y$ de [doble](doble.md) como en (Banda), a costo $C Q^{1-d}$. En $Y$ el test $G_0$ está fijo al condicionar en el fondo inicial y el exterior. La estimación por el producto de los módulos de las medias condicionales vale sin cambios. Esto prueba (BandaTest).

Para (NormaBanda) basta un control de cualquier potencia pequeña del costo sobre intervalos de longitud $B/Q$. En (IntervaloFino) de [valor](valor.md) tomamos una pérdida $\epsilon'<\min(1/2,\xi/2)$ y usamos
$$
                  \frac{1+B/Q}{B}\le\frac{C_0+1}{Q}.
$$
Así podemos reducir $\alpha_0$ para entrar en la ventana de aquella cota, independientemente del tamaño de $\alpha$ en las renovaciones. La unión ponderada sobre los intervalos a distancia $j B/Q$ de $z$ cuesta
$$
             C Q\sum_{j\ge0}(1+j)^{-2} Q^{-1+\epsilon'}.
$$
Está permitido el último núcleo, porque sólo se lo evalúa sobre la red común. Esto prueba (NormaBanda). En ventana fija también se puede aplicar (IntervaloLineal).

## 2. La trayectoria completa del ganador

En cada muestra sea $\pi$ cualquier ganador medible y
$$
                  Z_\pi(u)=\frac{\pi(Tu)-x_0-cTu}{\tau B^2},
                       \qquad 0\le u\le1.
$$
Se puede usar la trayectoria escalonada, o la continua que une linealmente los valores posteriores a los saltos entre esos instantes y los extremos. La diferencia uniforme es a lo sumo $1/(\tau B^2)$. Damos valor arbitrario si no hay acceso. Todo test acotado por uno de constante Lipschitz a lo sumo uno en la distancia uniforme de las trayectorias continuas cumple (CambioTest). También se puede permitir dependencia arbitraria en el exterior compartido, si el test para cada exterior cumple esas cotas.

Usamos los parámetros de [doble](doble.md), $u_*=Q^r$ y el éxito de las pruebas sobre parejas geométricas de su §3. El ganador en $A_0$ se transporta a $A_1$ sustituyendo en las $K$ losas sus tramos por puentes óptimos entre las mismas puntas. El camino transportado es candidato de tolerancia $2 h_*$ frente al máximo de $A_1$, y coincide con el anterior fuera de esas losas. Por (Cuerdas), con $\gamma=4\alpha$ y escala mínima $s$ en ambas muestras, sus posiciones dentro de ellas y las del camino original difieren a lo sumo en
$$
              C Q^{4\alpha} b^2=o(B^2/u_*),\qquad b=B Q^{-\nu},
$$
salvo costo rápido. En efecto la tolerancia $2h_*=2Q^{3\alpha} b$ es admisible y $4\alpha+r<2\nu$. La cota se aplica al camino transportado como a cualquier candidato de la segunda muestra sin fijarlo por adelantado.

En la muestra $A_1$, la probabilidad de dos candidatos de esa tolerancia con alguna separación $\ge B^2/u_*$ y además $|M_1-z|\le h_*$ es $\le C Q^{-d}$. Por el módulo del §1 de [franjas](franjas.md) se puede reducir a la mitad el umbral y unir sobre $C u_*^6$ cortes. Se usa (FranjasValor) de [doble](doble.md) con dos testigos y $h=2h_*$. Las hipótesis y las potencias son las de (RivalValor), sin requerir aquí una separación persistente. Se concluye (CambioTest) con $\xi=r$ y $d_1=d$, ajustando la constante del umbral por $\tau$. La prueba también controla el diámetro de la familia de los óptimos. No se fuerza un desempate común entre las dos muestras.

## 3. Inversión ponderada

Si (CambioTest) es válido en cada banda a los niveles $z$ consultados, con constantes y exponentes comunes, la misma suma diádica da
$$
 \left|B\,\mathbb E[G\,\mathbf1_{\{M=z\}}]
       -\mathbb E[G\,\phi_L((M-z)/B)]\right|\le C L^{-\zeta}
 \tag{InversionTest}
$$
para $D\le L^{\alpha_0}$, $L$ grande, $L\le\pi B/8$ y (Residuo). Vale igualmente en escala $\sigma B$ ajustando los parámetros como en [bandas §2](bandas.md). Se toma $0<\zeta<1$ reduciéndolo si hace falta.

Para la semilla, el plano y las entradas extensas de [leyes](leyes.md), el §2 da además el detalle ponderado
$$
        \left|\mathbb E G\,(\phi_{2L}-\phi_L)(X_T-x)\right|
                           \le C L^{-\zeta}
 \tag{DetalleTest}
$$
a todo $x\in\mathbb R$, $L$ suficientemente grande y $T$ suficientemente grande según $L$. Se recorta en $D=L^{\alpha_0/2}$, perdiendo a lo sumo $C L e^{-cD^3}$ como en esa nota. Se puede usar el mismo desempate en ambas muestras antes y después del recorte eligiendo el original siempre que quede en la ventana y siga siendo óptimo, lo que ocurre en el éxito. Si el desempate de la muestra completa utiliza más información, se conservan todos los relojes y se permite al test del problema recortado seleccionar cualquier ganador medible en ellos. El argumento de §2 no exige que ese test sólo vea el problema recortado. El mismo recorte en (InversionTest) para la variable completa agrega $C B e^{-cD^3}$, admisible por ejemplo si $L$ es una potencia positiva fija de $T$. En semilla se repone el costo exponencial de falta de acceso multiplicado por $C B$.

