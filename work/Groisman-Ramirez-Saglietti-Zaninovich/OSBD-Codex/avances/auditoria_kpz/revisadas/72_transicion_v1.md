## Sustitución de las losas

Fijemos $T>0$. Sean $f,-g$ finitas cada una en una lista finita no vacía y $-\infty$ fuera de ella. Para la medida vertical completa escribimos
$$
 \begin{aligned}
 K_t(P;f,g)&=\int\mu(dh)\,\mathbf1_{\{h\ge f\}}\mathbb P(P_t h\le g)\\
 &=\mathbb E\left[\inf_y\{g(y)-P_t\beta(y)\}
             -\sup_x\{f(x)-\beta(x)\}\right]_+ .
 \end{aligned}
 \tag{Longitud}
$$
Integrar en el nivel vertical da la longitud indicada. La parte positiva se toma antes de promediar. Los umbrales tienen momentos finitos por (Global) y el crecimiento browniano. Para barreras generales de las clases usadas abajo también escribimos $K_t$ para la primera integral. El orden da $P_t h\le G$ si y sólo si $h\le -P_t^\top(-G)$. En la referencia, por (Adj),
$$
 K_t(R;F,G)=\mathbb E\mu\{k\ge R_t^\top F,\ k\le G\}.
 \tag{Inversión}
$$
En efecto, $-R_t(-k)\ge F$ equivale a $k(y)\ge F(x)+R_t(y;x)$ para todo $x,y$. Las restricciones son medibles por continuidad o comparación en los soportes finitos.

Tomando independientes las dos leyes, definimos
$$
 J(s)=\mathbb E\mu\{h\ge R_s^\top f,\ h\le-A_{T-s}^\top(-g)\},
 \qquad 0\le s\le T.
$$
Entonces $J(0)=K_T(A;f,g)$, $J(T)=K_T(R;f,g)$. Para $0\le s\le T-d$, ponemos $F=R_s^\top f$, $G=-A_{T-s-d}^\top(-g)$. En la composición traspuesta actúa primero el tramo final. Separando el intervalo de duración $d$ adyacente a la entrada, primero en $A_{T-s}$ y luego en $R_{s+d}$, y usando (Inversión) en el segundo caso, obtenemos
$$
 J(s)-J(s+d)=\mathbb E\{K_d(A;F,G)-K_d(R;F,G)\}.
 \tag{Paso}
$$
Las dos formas son independientes de la entrada y de los núcleos del paso. El argumento siguiente prueba también finitud.

Apliquemos los desplazamientos independientes de (Barreras) a las dos listas iniciales y denotemos por $J_*$ el resultado. Para cada elección de parámetros, la pareja de formas tiene la misma ley que las traslaciones correspondientes de $F,G$, por estacionariedad espacial, equivariancia por constantes e independencia de los dos campos exteriores. Al calcular las esperanzas de (Paso) podemos por tanto partir de las mismas formas sin trasladar y sortear después los desplazamientos. Basta la igualdad en ley para cada parámetro.

Recortamos cada forma **antes** de trasladarla a su parte sobre $[-L/2,L/2]$, con valor inactivo fuera. Restringimos también a $|h(x_0)|\le M$. Veamos que ambos cambios cuestan menos que cualquier potencia de $\ell$, uniformemente en el tiempo de inicio del paso. Por (Global) las barreras trasladadas satisfacen
$$
 F_*(x),\ -G_*(x)\le Z(1+|x|)^{1/4}-T^{-1}(|x|-C)_+^2 .
$$
Además $F_*$ y $-G_*$ tienen cada una valor al menos $-Z$ en un punto de su lista inicial trasladada, conservado por el recorte, usando el competidor diagonal. A duración cero se usan las propias espigas. Las constantes pueden depender de $T$, de cotas para posiciones y alturas y de los intervalos fijos. Con $h=z+\beta$, estos dos puntos y (Salida) obligan a $|z|\le Z$ si se cumplen las restricciones, incluso las recortadas espacialmente. El control no depende de $z$. El mismo argumento sin losa central prueba finitud de $J(s)$.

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
 \mathbb E_* |K_T(A;f_*,g_*)-K_T(R;f_*,g_*)|
 \le C_{T,f,g,*}T d^{1/5}\longrightarrow0.
$$
El miembro izquierdo es independiente de $n$. Por (Longitud), los extremos son continuos en los cuatro parámetros, pues se evalúan perfiles continuos en listas finitas y hay dominación integrable de los supremos en compactos. Escogiendo intervalos que contengan cero en su interior se obtiene $K_T(A;f,g)=K_T(R;f,g)$. Sólo en esta etapa se eliminan los promedios.

## Desintegración y entradas singulares

Para $T$ fijo y $g$ de puntos activos y niveles racionales, las medidas de densidad $\mathbb P(P_T h\le g)$ frente a $\mu$ coinciden en las intersecciones finitas de condiciones $h(x)\ge u$ con $x,u$ racionales. En $\{h(0)\ge-n\}$ ambas son finitas por (Longitud). Esas intersecciones restringidas forman una clase estable por intersección que incluye el conjunto de restricción y genera su traza boreliana. Por unicidad de medidas finitas y unión creciente hay igualdad de densidades $\mu$-casi por doquier. La familia de $g$ es numerable y determina las leyes de perfiles continuos. Por tanto para $\mu$-casi todo $h$ coinciden las leyes de salida.

Consideremos el espacio
$$
 \mathcal C_*=\{h\in C(\mathbb R):h(x)/(1+|x|)\to0\text{ en ambos infinitos}\},
 \quad \|h\|_*=\sup_x\frac{|h(x)|}{1+|x|}.
$$
Dividir por el peso identifica este espacio con $C_0(\mathbb R)$, separable, y sus borelianos están generados por evaluaciones racionales. La medida $\mu$ está concentrada allí y tiene soporte pleno. En efecto, dados $h_*$ y $\eta>0$, elijamos $D$ grande con $|h_*(x)|\le(\eta/8)(1+|x|)$ para $|x|\ge D$. Hay masa positiva de aproximación uniforme en $[-D,D]$ con error menor que $\eta/8$. Basta aproximar por una poligonal, situar el nivel inicial y los incrementos de una malla suficientemente fina en intervalos abiertos y exigir puentes pequeños. Estos últimos tienen probabilidad positiva por escala y continuidad del puente unitario. Los incrementos exteriores desde los extremos son independientes del interior y se mantienen acotados en módulo por $(\eta/4)(1+|x|)$ con probabilidad tendiente a uno con $D$, por el máximo browniano diádico. Estas cotas bastan para la bola de radio $\eta$.

En cada realización con (Global), para entradas en una bola de $\mathcal C_*$ y destinos en un compacto la cola cuadrática y el competidor en el origen restringen la maximización a un compacto común. Por ello la acción es continua hacia $C_{\rm loc}$, y la ley de salida es débilmente continua en la entrada. La igualdad se extiende por densidad a toda entrada de $\mathcal C_*$. Para la lista $x_i$ de alturas $f_i$ tomemos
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

