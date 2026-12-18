# Comparación cuantitativa de las integrales de dos barreras

## 1. La estimación que se va a iterar

A tiempo físico $S$ grande tomamos $A=D_S$ de [entrada](entrada.md) y $R=R_1$ la referencia de duración uno. Sea
$$
       K(P;f,g)=\int\mathbf1_{\{h\ge f\}}\,
                               \mathbb P(Ph\le g)\,\mu(dh),
$$
con la medida sin restricción vertical de [barreras](barreras.md). Para $C_1$ fijo, $B=(\log S)^{C_1}$ y $C_1\ge1$ suponemos

* $f,-g$ semicontinuas superiores con valores en $[-\infty,B]$, ambas inactivas fuera de $[-B,B]$, y $g$ inactiva fuera de $\Delta_S\mathbb Z$,
* cada una de $f,-g$ es al menos $-B$ en algún punto.

Hay $\kappa>0$ tal que uniformemente en esos datos, en direcciones interiores en compacto y en redondeos acotados como en [entrada §1](entrada.md),
$$
             |K(A;f,g)-K(R;f,g)|\le C S^{-\kappa}.
 \tag{PruebasPotencia}
$$
No se restringe el número de puntos de prueba. La primera barrera se comprueba en todo el continuo incluso en el término de OSBD.

## 2. El telescopio

Fijamos $n=\lceil S^\lambda\rceil$, $\delta=1/n$, $r=\delta^{2/3}$, $s=S\delta$. Se toma $\lambda>0$ tan pequeño que $s\ge r^{-K}$ con todas las elecciones de [barreras](barreras.md). Tras aumentar $K$ si hace falta, basta $0<\lambda<\min(1/10,3/(3+2K))$. En $u=j\delta$, $0\le j\le n$, usamos el origen entero $m(u)=\lfloor cSu\rfloor$ salvo $m(1)=m$ el entero prescrito para $A$. Para $u<w$ en esta partición, $A_{u,w}$ usa los relojes entre $Su$ y $Sw$, posiciones $i$ respecto de $m(u)$ y $k$ respecto de $m(w)$, en la red $\Delta_S\mathbb Z$, con altura centrada como en $D_S$ usando en el centrado el avance total y la duración del tramo, y divisor $\sigma S^{1/3}$. En particular $A_{u,u+\delta}$ tiene la forma de [barreras §1](barreras.md), con $\Delta=r\Delta_s=\Delta_S$. Los desplazamientos centrales de cada tramo tienen errores acotados. La composición es exacta en la red porque los términos del centrado son aditivos. Para la referencia usamos $R_{u,w}$ y composición en $\mathbb R$.

Trasponemos intercambiando los dos argumentos espaciales, con acción por máximo de sumas, e identidad a duración cero. El campo $A$ se entiende independiente de la referencia y del perfil integrado. Definimos, con barrera superior sólo en la red,
$$
    J(u)=\mathbb E\mu\{h\ge R_{1-u,1}^{\top} f,\
                             h\le - A_{u,1}^{\top}(-g)\}.
$$
La elección del tramo de la referencia sólo fija su duración. Por [identificación §3](../paisaje/identificacion.md), (Adj) e (Invertir) para la referencia,
$$
 J(0)=K(A;f,g),\qquad J(1)=K(R;f,g).
$$
Para $F=R_{1-u,1}^{\top} f$ y $G=-A_{u+\delta,1}^{\top}(-g)$ tenemos
$$
  J(u)-J(u+\delta)
    = \mathbb E\big[K(A_{u,u+\delta};F,G)-K(R_\delta;F,G)\big].
 \tag{PasoMalla}
$$
Ambos pasos centrales son independientes de $F,G$ y de la entrada. Para el primer término se usa $A_{u,u+\delta}h\le G$ si y sólo si $h\le-A_{u,u+\delta}^{\top}(-G)$ sobre los nodos. En el segundo (Invertir) transforma la condición en $k\ge R_\delta^\top F$, $k\le G$ para $k$ integrado en $\mu$. Se toma entonces el tramo de referencia inmediatamente anterior a $1-u$. La igualdad se aplica a eventos medibles por semicontinuidad, restricción a compactos y listas numerables. En §3 verificamos la finitud.

En (PasoMalla) trasladamos $f,g$ como en (BarrerasMalla) con parámetros $a,b,u_*,v_*$, reservando $u$ para el tiempo. Por estacionariedad espacial de los campos, equivarianza vertical e independencia de los tramos exteriores, se pueden trasladar directamente $F,G$ con esos mismos parámetros para cada esperanza. Es aquí donde se necesita que $b$ sea múltiplo de $\Delta_S$.


## 3. Restricciones a una ventana y a un intervalo vertical

Recortamos $F,G$ antes de trasladarlas a $[-L/2,L/2]$ con $L=r^{-.01}$, extendemos por los valores inactivos y usamos $\mu_M$ de [barreras](barreras.md). El error integrado en cada término del paso es menor que toda potencia de $r$. Damos los detalles para poder aplicarlo con muchas observaciones.

Sea $Y=L^{1/20}$. Entonces $B=o(Y)$ y una pérdida polinómica fija en $S$ se absorbe en la elección de una potencia de $Y^{-1}$ suficientemente alta. En lo que sigue una excepción despreciable significa de probabilidad $\le C_p Y^{-p}$ para todo $p>0$. Los sucesos buenos no dependen de la variable vertical $z$ en $h=z+\beta$.

**Barreras exteriores.** Por (Global) de [identificación §2](../paisaje/identificacion.md), salvo excepción despreciable la referencia da
$$
         F(x)\le B+Y(1+B+|x|)^{1/4}-(|x|-B)_+^2 .
$$
En un punto original $x_f$ con $f(x_f)\ge-B$ tenemos $F(x_f)\ge-B-Y(1+2B)^{1/4}$ usando el tránsito de $x_f$ al mismo lugar. Esto incluye duración cero.

Para $G$ sea $w=1-u-\delta$. Si $w>0$, en las unidades propias de $Sw\ge s$ aplicamos (TechoLosa) de [losa §1](../tasas/losa.md) con $y=Y$. Para cada $y_0$ en la red original de soporte de $g$ y simultáneamente en todos los orígenes $x$,
$$
        A_{u+\delta,1}(x;y_0)
            \le C w^{1/3}Y-d\sqrt Y\,w^{-1/3}|x-y_0|.
 \tag{ExteriorMalla}
$$
En efecto, la oscilación de la fila menos el desplazamiento característico domina la distancia neta salvo el redondeo, y la conversión usa las escalas $w^{2/3},w^{1/3}$. La potencia de $S$ en $Y$ es pequeña, de modo que $Y\le (Sw)^{2/3}$, el error de redondeo se absorbe en el primer término y la probabilidad de fallo es $\le C e^{-dY^{3/2}}$ por punto. Se unen a lo sumo $C(1+B)S^{2/3}$ puntos. Además, hacia un punto $y_g$ con $-g(y_g)\ge-B$, el máximo sobre los orígenes es al menos $-C w^{1/3}Y$ por (ColaLosa) para entrada cero con el mismo tipo de excepción. Se alcanza en un origen $x_g$ con $|x_g-y_g|\le C\sqrt Y$ por (ExteriorMalla). Por consiguiente, también para $w=0$ con $x_g=y_g$, salvo excepción despreciable
$$
 \begin{aligned}
       -G(x)&\le B+CY-d\sqrt Y (|x|-B)_+,\\
       -G(x_g)&\ge-B-CY,\qquad |x_g|\le B+C\sqrt Y .
 \end{aligned}
$$
Aquí se extiende $G$ por $+\infty$ fuera de la red.

**Paso central.** Para cada uno de los dos núcleos $P$ del paso, salvo excepción despreciable,
$$
         |\beta(x)|+|(P\beta)(x)|\le C Y(1+|x|)^{3/4}
$$
en la red, y vale la parte de entrada en toda la recta. Para la referencia se aplica (Salida) de [identificación](../paisaje/identificacion.md). Para la salida de OSBD basta usar la cota browniana de la entrada y los momentos arbitrarios de la corriente en un nodo, uniformemente acotados por (ColaLosa) y el factor $\sqrt r$. Se suman las probabilidades sobre la red con pesos $(1+|x|)^{-3p/4}$ y $p$ arbitrariamente grande, pagando $O(S^{2/3})$ por unidad de longitud.

**Integración.** Tras las traslaciones de módulo a lo sumo uno, los dos puntos de control pertenecen a la ventana recortada y en ellos se requiere $|z|\le C Y^2$ para satisfacer las dos pruebas, incluso con las barreras recortadas. En este intervalo vertical, $|h(x_0)|\le M=L^2$ para $L$ grande. Además todas las restricciones omitidas se cumplen. Para $|x|\ge L/2-1$ los términos de caída cuadrática y lineal dominan los términos de orden $Y(1+|x|)^{3/4}+Y^2$, pues $\sqrt Y L^{-1/4}\to0$. Por tanto ambos recortes son inocuos en el suceso bueno.

En la excepción, la integral recortada es a lo sumo $2M$, aun si desaparece una barrera. La longitud vertical admisible original tiene segunda norma acotada por un polinomio en $S$. En efecto para $F$ usamos el punto $x_f$ como arriba con el control aleatorio de (Global) en vez de $Y$. Para $-G$ podemos tomar el origen de la vertical hacia $y_g$ en el tramo de OSBD. Es determinista, está a distancia $O(1+S^{1/3})$ de $y_g$ y su precio centrado es al menos $-C S^{2/3}$, pues cobra una cantidad no negativa. Aún trasladando los puntos, la entrada y la salida correspondientes tienen segundas normas polinómicas por el browniano y los momentos de las corrientes. Esto prueba la afirmación de finitud, también para $J$ sin paso central, y por Cauchy–Schwarz el error de los recortes. Si alguna barrera recortada resulta vacía tratamos el caso por la misma cota de excepción.


## 4. Retirar las traslaciones

En cada (PasoMalla) aplicamos (BarrerasMalla) condicionalmente en las barreras recortadas y usamos §3. La suma da
$$
        \mathbb E_*|K(A;f_*,g_*)-K(R;f_*,g_*)|
                    \le C n r^{9/5}=C r^{3/10}.
$$
Aquí $f_*,g_*$ denotan los datos originales trasladados. En cada extremo del telescopio usamos (Longitud)
$$
       K(P;f,g)=
        \mathbb E\left[\inf_y(g(y)-(P\beta)(y))
                           -\sup_x(f(x)-\beta(x))\right]_+ ,
$$
con la parte positiva dentro de la esperanza. Por la biyección de los nodos al trasladar $g$, la diferencia respecto del valor sin traslaciones se domina por $2\ell$ más las medias de los módulos de continuidad a distancia $\ell=r^{.01}$ en $[-B-1,B+1]$ de la entrada y de la salida, esta última sólo en nodos. Para un browniano esas medias son $\le C\sqrt{\ell\log(2+B/\ell)}$ por las colas del máximo y unión sobre intervalos de largo $2\ell$. Esto cubre la salida de referencia por (Est).

Para la salida de OSBD en esta ventana se puede restar su valor en cero y aplicar (SalidaAmplia) de [entrada](entrada.md). El error en media de la distancia uniforme sin truncar es $\le C(\sqrt{B+1}+\log(2+S)) S^{-a_*/2}$ por Cauchy–Schwarz con la segunda norma de aquella nota y la del browniano. Se usa $d\le\min(1,d)(1+d)$ para la distancia $d$. Ambos costos son $O(S^{-\kappa})$ para cualquier $0<\kappa<\min(\lambda/300,a_*/2)$ porque $\lambda$ es ahora fijo positivo. Resulta (PruebasPotencia). No se ha pedido continuidad de las barreras ni aproximación de sus valores con una malla menos fina.

