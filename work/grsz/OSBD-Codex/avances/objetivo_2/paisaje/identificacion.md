# Un criterio de identificación por la transición estacionaria

Separamos la entrada para la referencia, la entrada para el modelo y el argumento abstracto. Usamos los lemas [interfaces](interfaces.md) y [barreras](barreras.md).

## 1. Campos admisibles

Consideremos dos leyes de campos reales continuos $P(x,s;y,t)$, $x,y\in\mathbb R$, $s<t$, que llamaremos $A$ y $R$. En fórmulas conjuntas se toman independientes. Suponemos para cada una lo siguiente.

1. Invariancia por traslaciones de espacio y tiempo, independencia conjunta en intervalos de tiempo de interiores disjuntos y composición por el máximo de la suma sobre el punto intermedio, simultánea para todos los puntos y tiempos.
2. Para toda duración $t>0$ escribir $P_t(x;y)=P(x,0;y,t)$ y
$$
      D_t(x;y)=t^{-1/3}P_t(t^{2/3}x;t^{2/3}y).
$$
   Para todos $t>0$, $a,b\in\mathbb R$ y $p\ge1$,
$$
 \left\|\sup_{x\in[a,a+1],\,y\in[b,b+1]}
            |D_t(x;y)+(x-y)^2|\right\|_p\le C_p .
 \tag{Par}
$$
3. Los $D_t$ cumplen (Est) y (Tubos) de [interfaces §1](interfaces.md) uniformemente para $0<t\le1$. En las acciones sobre funciones se toman versiones dadas por el supremo espacial.

Sea $P_t h(y)=\sup_x(h(x)+P_t(x;y))$, y $P_t^\top f(y)=\sup_x(f(x)+P_t(y;x))$ la acción del núcleo traspuesto. A tiempo cero ambas significan identidad. Para $\mu$, browniano bilateral de varianza 2 más Lebesgue vertical, pedimos a la **referencia** $R$ una propiedad adicional. Como medidas sobre pares de perfiles,
$$
 \int\mu(dh)\,\mathbb E\Psi(h,R_t h)
   =\int\mu(dk)\,\mathbb E\Psi(-R_t(-k),k)
       \quad(t>0,\ \Psi\ge0\text{ boreliana}).
 \tag{Adj}
$$
Se usa un núcleo independiente del perfil integrado en cada miembro. Esta identidad concierne a una pareja con primera marginal invariante. Se verificará por inversión del proceso estacionario. La sola simetría de trasponer un núcleo no la establece.

**Conclusión.** Para cada tiempo fijo $T>0$ y toda entrada determinista $f$ finita en un conjunto finito no vacío y $-\infty$ fuera de él,
$$
                    A_T f\ \overset{\rm ley}= R_T f
                            \qquad\text{en }C_{\rm loc}(\mathbb R).
 \tag{Transicion}
$$
Si $R$ es el paisaje dirigido, $A$ es también un paisaje dirigido en ley. En esta última inferencia se usa el [teorema 1.3 de Dauvergne y Zhang](https://arxiv.org/pdf/2412.13032).

## 2. Control en el infinito y recorte

Usaremos $Z$ para variables no negativas con momentos de todo orden uniformes, cuyo valor puede aumentar en cada aparición. Para cualquier duración individual $0<t\le T$, (Par) implica
$$
 \left|P_t(x;y)+\frac{(x-y)^2}t\right|
      \le Z t^{1/3}\left(1+\frac{|x|+|y|}{t^{2/3}}\right)^{1/4}
      \le C_T Z(1+|x|+|y|)^{1/4}
 \tag{Global}
$$
simultáneamente en $x,y$. Se toman los supremos en cuadrados unitarios de la escala de $D_t$, divididos por $(1+|i|+|j|)^{1/4}$ para índices $i,j$ enteros. El momento $p>8$ del máximo se acota por la suma de los momentos usando (Par). Esto basta para todo orden. No se toma un supremo sobre $t$. Análogamente, $|\beta(x)|\le Z(1+|x|)^{3/4}$ por el máximo browniano en intervalos diádicos. Estos controles dan la continuidad de las salidas por maximización en compactos locales para los perfiles continuos de crecimiento a lo sumo lineal y las entradas finitas de la conclusión.

(Par) da automáticamente (Recorte) para $D_t$. Por traslación se trabaja en el destino cero. En el supremo de la corriente con deriva Lipschitz de constante 2 la función está acotada superiormente por
$$
         -x^2+2|x|+Z(1+|x|)^{3/4},
$$
y en cero es al menos $-Z$. Tanto su máximo absoluto en valor de corriente como la distancia de todo maximizador a cero se dominan por un polinomio fijo en $1+Z$. Esto da los momentos y la probabilidad de excepción para la igualdad requerida. Además para $0<\delta\le1$,
$$
               |(P_\delta\beta)(y)|\le Z(1+|y|)^{3/4}
 \tag{Salida}
$$
simultáneamente en $y$, por (Est) para los incrementos y por (Recorte) a escala $\delta^{1/3}$ en cero. Para duraciones superiores a uno basta (Global) y la cota browniana para dar momentos de todos los órdenes en cada compacto.

## 3. Interpolación

Tomemos $f$ como en la conclusión y $g$ finita en otro conjunto finito no vacío y $+\infty$ fuera. Escribamos
$$
  K_t(P;f,g)=
       \int\mu(dh)\,\mathbf1_{\{h\ge f\}}\,\mathbb P(P_t h\le g).
$$
Es finita. Después de escribir $h=z+\beta$ e integrar en $z$, es
$$
              \mathbb E\left[
              \inf_y(g(y)-(P_t\beta)(y))
                  -\sup_x(f(x)-\beta(x))\right]_+ .
 \tag{Longitud}
$$
Los dos extremos tienen momentos finitos. El símbolo $[\cdot]_+$ significa la parte positiva **antes** de promediar. Para cualesquiera barreras semicontinuas apropiadas $F,G$, (Adj) y el orden puntual dan, también si la integral vale infinito,
$$
 K_t(R;F,G)=\mathbb E\mu\{k\ge R_t^\top F,\ k\le G\}.
 \tag{Invertir}
$$
En efecto, $-R_t(-k)\ge F$ equivale a $k(y)\ge F(x)+R_t(y;x)$ para todo $x,y$. Para toda ley $P$ se tiene también $P_t h\le G$ si y sólo si $h\le-P_t^\top(-G)$. Para las barreras de abajo, la medibilidad se sigue de la continuidad o de tratar una lista finita de puntos.

Definimos
$$
  J(s)=\mathbb E\mu\{h\ge R_s^\top f,\ h\le -A_{T-s}^\top(-g)\},
               \qquad 0\le s\le T.
$$
En particular $J(0)=K_T(A;f,g)$ y $J(T)=K_T(R;f,g)$. El uso de la **traspuesta** también para la primera barrera evita cualquier requisito de simetría espacial por reflexión. Dado $0\le s<s+\delta\le T$, sean
$$
              F=R_s^\top f,\qquad G=-A_{T-s-\delta}^\top(-g).
$$
La composición traspuesta en una losa de longitud $a+b$ equivale en ley a aplicar primero $P_b^\top$ y luego $P_a^\top$ independientes. Por composición, independencia y (Invertir),
$$
  J(s)-J(s+\delta)=
             \mathbb E\{K_\delta(A;F,G)-K_\delta(R;F,G)\}.
 \tag{Paso}
$$
En el primer término se ha sacado la losa de longitud $\delta$ contigua a la entrada de $A_{T-s}$, y en el segundo la de longitud $\delta$ contigua a la entrada de $R_{s+\delta}$. Los núcleos del paso son independientes de ambas barreras y del perfil integrado.

## 4. Del costo en una losa a la identidad exacta

Trasladamos horizontal y verticalmente los datos de partida $f,g$ por $a,u$ y $b,v$ como en (Barreras), y promediamos. Por estacionariedad espacial, equivarianza por constantes e independencia de los campos exteriores, para cada elección de parámetros las leyes de las barreras se obtienen trasladando $F,G$ de (Paso) por esos mismos parámetros. Podemos usar las mismas formas aleatorias sin trasladar al hacer el promedio. Esto es una igualdad para las esperanzas, sin exigencia de un acoplamiento de todas las traslaciones del campo original.

Con $L,M,x_0$ de [barreras §1](barreras.md), en cada término del paso recortamos las barreras **antes de trasladar** a $[-L/2,L/2]$, extendiendo por los valores inactivos, y restringimos a $|h(x_0)|\le M$. El error medio es menor que toda potencia de $r=\delta^{2/3}$, uniformemente en $s$, incluidos los pasos extremos. Para comprobarlo, (Global) da para cada una de las barreras trasladadas $F_*,G_*$, incluso a duración cero,
$$
 F_*(x),\ -G_*(x)\le Z(1+|x|)^{1/4}-T^{-1}(|x|-C)_+^2.
$$
Asimismo, en al menos un punto de cada soporte original trasladado, que se conserva al recortar, $F_*$ o $-G_*$, respectivamente, es al menos $-Z$. Aquí $C$ depende del tamaño de los dos soportes originales y de los intervalos de traslación. Las constantes de momentos pueden depender también de las alturas originales y de $T$. Usamos $h=z+\beta$ y $P_\delta h=z+P_\delta\beta$. Por esos dos puntos y (Salida), para que se cumplan las restricciones, aun recortadas espacialmente, se necesita $|z|\le Z$ con $Z$ independiente de $z$. En tal intervalo las restricciones omitidas se cumplen y $|h(x_0)|\le M$ si la suma de los controles $Z$ es $\le L^{1/2}$ y $L$ suficientemente grande, por la parábola, la cota browniana y (Salida). El error integrado se acota por la esperanza de $2Z$ en la excepción, del orden afirmado por momentos arbitrarios. El mismo razonamiento sin la losa central asegura la finitud de $J(s)$.

Aplicando (Barreras) condicionalmente en las barreras recortadas se obtiene
$$
  \mathbb E_* |J(s)-J(s+\delta)|\le C_{T,f,g,*}\delta^{6/5},
$$
donde $J$ usa ahora los datos trasladados. Al partir $[0,T]$ en $m$ intervalos iguales y hacer $m\to\infty$ se obtiene igualdad de los términos extremos para casi todas las traslaciones. Por (Longitud) y continuidad espacial de las dos salidas e integrabilidad de sus supremos en compactos, ambos extremos son continuos en los cuatro parámetros. Con intervalos que contengan el cero en su interior se obtiene
$$
                       K_T(A;f,g)=K_T(R;f,g).
 \tag{Pruebas}
$$
La cota en un paso no se ha afirmado a traslaciones fijas. Se las quita sólo después del telescopio.

## 5. Recuperar las transiciones desde datos dados

Fijemos $T$ y una barrera final $g$ en una lista finita de puntos racionales y de niveles racionales. Por (Pruebas) las dos medidas de densidad $\mathbb P(P_T h\le g)$ frente a $\mu$ coinciden en la clase de intersecciones finitas de $\{h(x)\ge u\}$ para $x,u$ racionales. En $\{h(0)\ge-n\}$ tienen masa finita, por (Longitud). La clase es estable por intersección y genera los borelianos de los perfiles continuos. Se puede por tanto identificar las medidas primero con esa restricción y luego en su unión. Haciendo variar $g$ en la familia numerable se deduce para $\mu$-casi todo $h$ la igualdad en ley de $A_T h$ y $R_T h$ en $C_{\rm loc}$, por continuidad de las salidas y la clase determinante de distribuciones finitas.

La medida $\mu$ está concentrada en el espacio
$$
 \mathcal C_*=\{h\in C(\mathbb R):h(x)/(1+|x|)\to0\text{ en los dos infinitos}\},
 \qquad \|h\|_*=\sup_x |h(x)|/(1+|x|).
$$
Tiene soporte pleno allí. En efecto, dado un centro $h_*$ y radio $\eta>0$ se toma $D$ grande con $|h_*(x)|\le(\eta/8)(1+|x|)$ para $|x|\ge D$. Dentro de $[-D,D]$ la aproximación uniforme con error $<\eta/8$ tiene medida positiva por el soporte del browniano en el compacto y la traslación vertical. Hacia afuera desde cada extremo, la probabilidad de mantener los incrementos en módulo por debajo de $(\eta/4)(1+|x|)$ simultáneamente tiende a uno al crecer $D$, por el máximo browniano en intervalos diádicos. Es independiente de la información interior. Estas condiciones bastan para la bola. El espacio es separable por su identificación con las funciones continuas que se anulan en el infinito, y sus borelianos son los generados por las evaluaciones racionales.

Para cada realización con (Global), $h\mapsto P_T h$ es continua de $\mathcal C_*$ a $C_{\rm loc}$, pues en una bola de $\|\cdot\|_*$ la misma cota cuadrática permite maximizar en un compacto común para destinos en cada compacto fijo. La ley de salida depende por ello continuamente de $h$. Se deduce igualdad para todo $h\in\mathcal C_*$. Para $f$ finita sólo en $x_1,\ldots,x_k$ se toma
$$
 h_m(x)=\max\big\{-m,\ \max_i(f(x_i)-m|x-x_i|)\big\}.
$$
Son funciones acotadas y continuas que decrecen a $f$. Para cada destino las maximizaciones se pueden restringir a un compacto fijo por comparación con $h_1$ y con un valor en la lista. El máximo decrece al máximo para $f$, por continuidad del núcleo y compacidad (tomar una subsucesión convergente de maximizadores y comparar primero con $h_j$ fijo). Así se recupera (Transicion) en todas las distribuciones finitas y como ley continua.

## 6. El campo entero

Si $R$ es el paisaje dirigido, $R_T f$ es el punto fijo KPZ en $T$ con entrada $f$ por la representación variacional, por ejemplo [Dauvergne y Zhang, ecuación (6)](https://arxiv.org/pdf/2412.13032). Aplicamos su teorema 1.3, que requiere marginales a **un tiempo** para todas las entradas que tienen soporte racional finito no vacío y valores racionales en él. Para $s<t$ racionales tomamos los operadores $K_{s,t}$ de $A$ sobre esa clase y $K_{s,s}$ es la identidad. Para $s<t$ las salidas de soporte inicial no vacío son continuas, con cota parabólica superior en el infinito por (Global), y están en el espacio de estados del teorema. En $s=t$ la salida es la entrada semicontinua superior de la clase de su ecuación (2). La primera hipótesis es (Transicion) y estacionariedad temporal. La segunda, independencia en intervalos disjuntos, está en §1. Para la tercera, si $g\le K_{s,r} f$ se tiene $K_{r,t}g\le K_{s,t}f$ por comparación y composición. La cuarta es la conmutación con constantes. El teorema da una realización por un paisaje dirigido simultáneamente en esta familia numerable. Las entradas con un solo punto de altura cero recuperan el núcleo sobre las cuádruplas racionales. Por continuidad se sigue la igualdad de leyes de los campos completos.
