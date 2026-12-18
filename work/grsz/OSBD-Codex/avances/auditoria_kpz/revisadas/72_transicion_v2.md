## Sustitución de las losas

Fijemos $T>0$. Sean $f,-g$ finitas cada una en una lista finita no vacía y $-\infty$ fuera de ella. Para la medida vertical completa escribimos
$$
 \begin{aligned}
 K_t(P;f,g)&=\int\mu(dh)\,\mathbf1_{\{h\ge f\}}\mathbb P(P_t h\le g)\\
 &=\mathbb E\left[\inf_y\{g(y)-P_t\beta(y)\}
             -\sup_x\{f(x)-\beta(x)\}\right]_+ .
 \end{aligned}
 \tag{Intervalo-nivel}
$$
Integrar en el nivel vertical da la longitud indicada. La parte positiva se toma antes de promediar. Los umbrales tienen momentos finitos por (Global) y el crecimiento browniano. Escribimos $K_t^+(P;F,G)=K_t(P;F,G)$ y $K_t^-(P;F,G)$ para las dos orientaciones sin recorte vertical. También se admiten las formas más generales que usaremos a continuación. La inversión de los tests y el orden de la acción dan
$$
 \begin{aligned}
 K_t^-(P;F,G)&=K_t(P;-G,-F)\\
   &=\mathbb E\mu\{k\ge P_t^\top F,\ k\le G\}.
 \end{aligned}
 \tag{Inversión}
$$
En efecto, con $k=-z-\beta$ en la orientación inversa, se imponen $-P_t(-k)\ge F$ y $k\le G$. La primera equivale a $k(x)\ge F(y)+P_t(x;y)$ para todo $x,y$. En la orientación directa $P_t h\le G$ equivale a $h\le -P_t^\top(-G)$. Estas equivalencias no usan (Adj).

Tomando independientes las dos leyes, definimos
$$
 J(s)=\mathbb E\mu\{h\ge R_s^\top f,\ h\le-A_{T-s}^\top(-g)\},
 \qquad 0\le s\le T.
$$
Entonces $J(0)=K_T(A;f,g)$ y $J(T)=K_T(R;-g,-f)$. Para $0\le s\le T-d$ ponemos $F=R_s^\top f$, $G=-A_{T-s-d}^\top(-g)$. En la composición traspuesta actúa primero el tramo final. Separando la losa de duración $d$ adyacente al inicio en $A_{T-s}$ y en $R_{s+d}$, las dos equivalencias dan
$$
 J(s)-J(s+d)=\mathbb E\{K_d^+(A;F,G)-K_d^-(R;F,G)\}.
 \tag{Paso}
$$
Las dos formas son independientes de la entrada y de los núcleos del paso. La finitud se comprueba en el recorte siguiente.

Apliquemos los desplazamientos independientes de (Barreras) a las dos listas iniciales y denotemos por $J_*$ el resultado. Para cada elección de parámetros, la pareja de formas tiene la misma ley que las traslaciones correspondientes de $F,G$, por estacionariedad espacial, equivariancia por constantes e independencia de los dos campos exteriores. Al calcular las esperanzas de (Paso) podemos por tanto partir de las mismas formas sin trasladar y sortear después los desplazamientos. Basta la igualdad en ley para cada parámetro.

Recortamos cada forma **antes** de trasladarla a su parte sobre $[-L/2,L/2]$, con valor inactivo fuera. Restringimos también a $|h(x_0)|\le M$. Veamos que ambos cambios cuestan menos que cualquier potencia de $\ell$, uniformemente en el tiempo de inicio del paso. Por (Global) las barreras trasladadas satisfacen
$$
 F_*(x),\ -G_*(x)\le Z(1+|x|)^{1/4}-T^{-1}(|x|-C)_+^2 .
$$
Además $F_*$ y $-G_*$ tienen cada una valor al menos $-Z$ en un punto de su lista inicial trasladada, conservado por el recorte, usando el competidor diagonal. A duración cero se usan las propias espigas. Las constantes pueden depender de $T$, de cotas para posiciones y alturas y de los intervalos fijos. En las parejas $(z+\beta,z+A_d\beta)$ y $(-z-R_d\beta,-z-\beta)$, estos dos puntos y (Salida) obligan a $|z|\le Z$ si se cumplen las restricciones, incluso las recortadas espacialmente. El control no depende de $z$. El mismo argumento sin losa central prueba finitud de $J(s)$.

Si la suma de los controles $Z$ es a lo sumo $L^{1/2}$, en $|x|\ge L/2-C$ la parábola domina $C L^{1/2}(1+|x|)^{3/4}$ para $L$ grande. En todo el intervalo vertical posible se cumplen las restricciones omitidas y $|h(x_0)|\le C L^{5/4}<M$. Fuera de este evento la pérdida media de cada término es a lo sumo
$$
 2\mathbb E[Z\mathbf1_{\{Z>L^{1/2}\}}]
 \le 2\mathbb E[Z^m]\,\ell^{(m-1)/200}\qquad(m>1).
$$
Esto se aplica incluso al primer y último paso. Por Jensen en las formas exteriores, el recorte y (Barreras) condicionalmente en las formas recortadas, llegamos a
$$
 \sup_{0\le s\le T-d}\mathbb E_*|J_*(s)-J_*(s+d)|\le C_{T,f,g,*}d^{6/5}.
 \tag{Losa}
$$
El supremo es exterior. Para $d=T/n$ sumamos sobre los $n$ pasos,
$$
 \mathbb E_* |K_T(A;f_*,g_*)-K_T(R;-g_*,-f_*)|
 \le C_{T,f,g,*}T d^{1/5}\longrightarrow0.
$$
El miembro izquierdo es independiente de $n$. Por (Intervalo-nivel), los extremos son continuos en los cuatro parámetros, pues se evalúan perfiles continuos en listas finitas y hay dominación integrable de los supremos en compactos. Escogiendo intervalos que contengan cero en su interior se obtiene $K_T(A;f,g)=K_T(R;-g,-f)$. Sólo en esta etapa se eliminan los promedios.

## Identidad de pares e inversión

Denotemos por $\nu_{P,T}$ la medida de $(h,P_T h)$ para $h$ de medida $\mu$ independiente del campo, y pongamos $\iota(h,k)=(-k,-h)$. La igualdad obtenida dice que $\nu_{A,T}$ y la imagen de $\nu_{R,T}$ por $\iota$ coinciden en los rectángulos $\{h\ge f,\ k\le g\}$. Son finitas en $D_n=\{h(0)\ge-n,\ k(0)\le n\}$ por (Intervalo-nivel), pues $D_n$ es invariante por $\iota$. Las intersecciones con $D_n$ de esos rectángulos con puntos y niveles racionales incluyen $D_n$, son estables por intersecciones y generan la traza boreliana sobre ese conjunto de pares continuos. Por unicidad de medidas finitas y unión creciente en $n$,
$$
                       \nu_{A,T}=\iota_\#\nu_{R,T}.
 \tag{Pares}
$$
Comparando dos copias independientes de una misma ley se deduce la invariancia de su medida de pares por $\iota$. El cambio $k=-h$ en la medida imagen da exactamente (Adj). Por tanto también $\nu_{A,T}=\nu_{R,T}$.

## Entradas singulares

Consideremos el espacio
$$
 \mathcal C_*=\{h\in C(\mathbb R):h(x)/(1+|x|)\to0\text{ en ambos infinitos}\},
 \quad \|h\|_*=\sup_x\frac{|h(x)|}{1+|x|}.
$$
Dividir por el peso identifica este espacio con $C_0(\mathbb R)$, separable, y sus borelianos están generados por evaluaciones racionales. La medida $\mu$ está concentrada allí y tiene soporte pleno. En efecto, dados $h_*$ y $\eta>0$, elijamos $D$ grande con $|h_*(x)|\le(\eta/8)(1+|x|)$ para $|x|\ge D$. Hay masa positiva de aproximación uniforme en $[-D,D]$ con error menor que $\eta/8$. Basta aproximar por una poligonal, situar el nivel inicial y los incrementos de una malla suficientemente fina en intervalos abiertos y exigir puentes pequeños. Estos últimos tienen probabilidad positiva por escala y continuidad del puente unitario. Los incrementos exteriores desde los extremos son independientes del interior y se mantienen acotados en módulo por $(\eta/4)(1+|x|)$ con probabilidad tendiente a uno con $D$, por el máximo browniano diádico. Estas cotas bastan para la bola de radio $\eta$.

En cada realización con (Global), para entradas en una bola de $\mathcal C_*$ y destinos en un compacto la cola cuadrática y el competidor en el origen restringen la maximización a un compacto común. Por ello la acción es continua hacia $C_{\rm loc}$, y la ley de salida es débilmente continua en la entrada. Para un test de salida continuo acotado, integramos en una bola alrededor de la entrada y dividimos por su masa, positiva y finita por la evaluación en cero y el soporte pleno. Las medias coinciden por la igualdad de pares. Al bajar el radio a cero obtenemos por continuidad la igualdad de las leyes de salida desde cada entrada de $\mathcal C_*$. Para la lista $x_i$ de alturas $f_i$ tomemos
$$
 h_m(x)=\max\{-m,\ \max_i(f_i-m|x-x_i|)\}.
$$
Son entradas acotadas continuas decrecientes a $f$. Por comparación con $h_1$ y con un punto activo, los ganadores para cada destino quedan en un compacto fijo. Una subsucesión convergente de éstos, comparada primero con cada $h_j$ fijo y luego con su límite, muestra que la salida decrece a $P_T f$. El límite es continuo, así que la convergencia es uniforme sobre compactos. Se concluye
$$
                 A_T f\ \stackrel{\rm ley}= R_T f
                 \quad\text{en } C_{\rm loc}(\mathbb R).
 \tag{Transición}
$$

## La ley del campo

Si $R$ es el paisaje dirigido, aplicamos [Dauvergne y Zhang, versión 3, teorema 1.3](https://arxiv.org/pdf/2412.13032v3#page=5). Para $s\le t$ racionales definamos $K_{s,t}$ por la acción de $A$ entre esos tiempos, con la identidad si coinciden. Su dominio es la clase numerable de entradas con soporte activo racional finito no vacío y alturas racionales allí. Las imágenes pertenecen al espacio de la ecuación (2) de ese trabajo. Son semicontinuas superiores, distintas del perfil inactivo y con límite superior del cociente por $x^2$ a lo sumo cero en los infinitos, por (Global) para $s<t$ y por el dominio para $s=t$.

1. Por (Transición), estacionariedad temporal y la [representación variacional, ecuación (6)](https://arxiv.org/pdf/2412.13032v3#page=4), la ley para cada entrada y cada par de tiempos es la del punto fijo KPZ desde esa entrada al tiempo $t-s$.
2. Los operadores sobre intervalos disjuntos son conjuntamente independientes por la hipótesis temporal.
3. Para $s\le u<t$, si $g\le K_{s,u}f$, la comparación en cada punto y la composición dan $K_{u,t}g\le K_{s,t}f$. El argumento incluye $u=s$.
4. La acción conmuta con la suma de cualquier constante racional.

El teorema realiza simultáneamente esos operadores mediante un mismo paisaje dirigido. Aplicándolos a una sola espiga de altura cero se recuperan los valores de $A$ sobre todas las cuádruplas racionales ordenadas en tiempo. La continuidad de ambos campos da la igualdad de leyes en la topología uniforme sobre compactos. El paso utiliza la familia entera de transiciones individuales y la compatibilidad de los operadores.
