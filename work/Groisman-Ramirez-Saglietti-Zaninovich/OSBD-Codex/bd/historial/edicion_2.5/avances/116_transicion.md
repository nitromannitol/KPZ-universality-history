# 116 · De las barreras a las transiciones y al campo

15 de diciembre de 2026, versión 1. Se completa la comparación abstracta de 113–115 v1. Se desarrolla revisiones/comparacion_paisaje.md v1 §§6–7 y 9 con la información de control_comparacion_paisaje.md del 15 de diciembre. Antecedente en ../avances/auditoria_kpz/prueba/72_transicion.md. La conclusión utilizada en la vía principal es (853). Tras la objeción O91 se conserva §5 como aplicación condicional, con la nota editorial del 15 de diciembre de 2026. La prueba que prescinde de esa dependencia está en 117 y 118.

## 1. Medida del nivel absoluto

Sean $A,R$ dos campos que satisfacen las hipótesis de 113 §1, en particular (827)–(830). Para cualquier núcleo $P_t$ escribimos
$$
       P_t h(y)=\sup_x\{h(x)+P_t(x;y)\},\qquad
       P_t^\top h(x)=\sup_y\{h(y)+P_t(x;y)\}.
$$
A tiempo cero las dos operaciones son la identidad. Sea $\mu$ la medida de $z+\beta$, con $z$ de Lebesgue en toda la recta y $\beta$ browniano de varianza dos por unidad iniciado en cero, independiente del nivel. Denotemos por $\nu_{P,t}$ la medida de la pareja $(h,P_t h)$ con entrada de medida $\mu$ independiente de $P$, y sea $\iota(h,k)=(-k,-h)$.

Demostraremos para todo $T>0$
$$
                     \nu_{A,T}=\nu_{R,T}=\iota_\#\nu_{R,T}.
 \tag{847}
$$
Por $f,-g$ entenderemos de momento dos listas de valores reales en sendos conjuntos finitos no vacíos de sitios reales, con $-\infty$ fuera de ellos. Consideramos las masas de los rectángulos $\{h\ge f,k\le g\}$ para $\nu_{P,T}$ y para $\iota_\#\nu_{P,T}$, respectivamente $K_T^+(P;f,g)$ y $K_T^-(P;f,g)$. Se tiene
$$
 \begin{aligned}
 K_T^+(P;f,g)
   &=\mathbb E\left[\inf_y\{g(y)-P_T\beta(y)\}
                              -\sup_x\{f(x)-\beta(x)\}\right]_+,\\
 K_T^-(P;f,g)&=K_T^+(P;-g,-f).
 \end{aligned}
 \tag{848}
$$
En la primera línea se promedia la longitud del intervalo de niveles admisibles, tomando la parte positiva antes del promedio. Es integrable por 113 §2. Para barreras $F,-G$ más generales de las que aparecerán abajo usamos asimismo
$$
 \begin{aligned}
  K_T^+(P;F,G)&=\mathbb E\mu\{h\ge F,\ h\le-P_T^\top(-G)\},\\
  K_T^-(P;F,G)&=\mathbb E\mu\{h\ge P_T^\top F,\ h\le G\}.
 \end{aligned}
 \tag{849}
$$
La primera línea es la condición $P_T h\le G$ escrita sobre cada oferta. Para la segunda se toma $h=-z-\beta$ en la presentación inversa. La medida $\mu$ se conserva por esta negación y $-P_T(-h)\ge F$ equivale a $h(x)\ge P_T(x;y)+F(y)$ para todo par. No se usó la igualdad por inversión que queremos probar.

## 2. Sustituir una losa

Realicemos $A,R$ independientes entre sí. Para $0\le s\le T$ sea
$$
           J(s)=\mathbb E\mu\{h\ge R_s^\top f,\ 
                                       h\le -A_{T-s}^\top(-g)\}.
$$
Las fórmulas (849) dan $J(0)=K_T^+(A;f,g)$ y $J(T)=K_T^-(R;f,g)$. Si $0<d<T$ y $0\le s\le T-d$, ponemos
$$
            F=R_s^\top f,\qquad G=-A_{T-s-d}^\top(-g).
$$
En un núcleo compuesto y traspuesto actúa primero el tramo final, por (827). Separamos el tramo inicial de longitud $d$ en $A_{T-s}$ para $J(s)$ y en $R_{s+d}$ para $J(s+d)$. Por la independencia de las losas sucesivas y la estacionariedad temporal, (849) da
$$
        J(s)-J(s+d)=
           \mathbb E\big[K_d^+(A;F,G)-K_d^-(R;F,G)\big].
 \tag{850}
$$
En el lado derecho se sortean primero las dos formas independientes, y ambas son independientes de los campos y entradas usados para sus $K_d^\pm$. La igualdad requiere sólo las leyes de cada suma. La finitud se verifica a continuación.

Trasladamos $f$ en espacio y altura por $a,u$ y $g$ por $b,v$ con las cuatro variables uniformes de 115 §3. Indicaremos las expresiones resultantes por un asterisco. A desplazamientos fijos la ley conjunta de las formas nuevas en (850) es la de $F_*(x)=F(x-a)+u$, $G_*(x)=G(x-b)+v$, por estacionariedad espacial, adición de constantes e independencia de las dos formas. Por tanto antes de promediar en los desplazamientos podemos usar en (850) las formas sin trasladar y luego aplicarles las traslaciones.

Usamos $L,M,x_0,\ell$ de (842). Recortamos $F,-G$ a $[-L/2,L/2]$ **antes de trasladar**, dándoles valor $-\infty$ fuera. En cada $K_d^\pm$ recortamos además la primera columna presentada por $|h(x_0)|\le M$ como en (843). Ambos costes en masa media son rápidos en $1/\ell$, con constantes uniformes en cada $s$ determinista.

En efecto por (831) en unidades originales, las listas fijas y los desplazamientos acotados, para un control $V$ de momentos de todo orden,
$$
   F_*(x),\ -G_*(x)\le
                V(1+|x|)^{1/4}-T^{-1}(|x|-C)_+^2 .
 \tag{851}
$$
Cada una tiene además valor al menos $-V$ en un punto activo de su lista inicial trasladada por la oferta diagonal. En duración cero sirven los mismos puntos de la lista. Ambos se conservan en el recorte para $\ell$ pequeño. Por otra parte,
$$
              |\beta(x)|+|P_d\beta(x)|\le V'(1+|x|)^{3/4},
$$
con control de las mismas normas uniforme en $0<d\le1$. Para la salida se usa (829) reescalada en incrementos y el recorte en cero de 113 §2 para el nivel. Se puede aumentar $V$ para incluir $V'$ y las constantes.

En ambas orientaciones el evento de las dos barreras aun recortadas en el espacio exige $|z|\le C V$ por los dos puntos, con $V$ independiente de $z$. Lo mismo sin losa central asegura la finitud de $J(s)$. Para $V\le L^{1/2}$ y $|x|\ge L/2-C$, el término cuadrático de (851) domina $C' L^{1/2}(1+|x|)^{3/4}$ para $L$ grande. Todas las condiciones omitidas se verifican en los niveles admisibles. Además $|h(x_0)|\le C' L^{5/4}<M$ en la columna correspondiente de cada presentación. En el complemento el error medio de masa es a lo sumo $2C\mathbb E[V\mathbf1_{\{V>L^{1/2}\}}]$, rápido por los momentos de todo orden. Esto incluye $s=0,T-d$.

## 3. De la suma a la inversión

Por (850), Jensen en las formas y (845) condicionalmente en las formas recortadas, con los errores anteriores,
$$
        \sup_{0\le s\le T-d}\mathbb E_*|J_*(s)-J_*(s+d)|
                         \le C d^{6/5}.
$$
Fijamos $d=T/n$ y sumamos las diferencias con los mismos cuatro desplazamientos. Para $n$ grande,
$$
       \mathbb E_*|K_T^+(A;f_*,g_*)-K_T^-(R;f_*,g_*)|
                                \le C T d^{1/5}.
$$
El lado izquierdo es independiente de $n$ y por tanto nulo. En (848) se usan listas finitas, perfiles continuos y mayorantes integrables en compactos de los cuatro desplazamientos por 113 §2. La diferencia dentro del módulo es pues continua en esos parámetros. Eligiendo intervalos que contengan cero en su interior se obtiene
$$
                      K_T^+(A;f,g)=K_T^-(R;f,g).
 \tag{852}
$$

Las dos medidas de parejas son finitas sobre
$$
                 D_n=\{(h,k):h(0)\ge-n,\ k(0)\le n\},
$$
por (848). Estos conjuntos son invariantes por $\iota$ y agotan las parejas de funciones continuas. En $D_n$ los rectángulos de (852) con listas de lugares y niveles racionales, intersectados con $D_n$, son estables por intersección, incluyen $D_n$ y generan la traza boreliana, pues se puede dejar en una columna sólo la restricción que ya imponía $D_n$. Por unicidad de medidas finitas y unión creciente se deduce $\nu_{A,T}=\iota_\#\nu_{R,T}$. Repitiendo con dos copias independientes de $R$ resulta $\nu_{R,T}=\iota_\#\nu_{R,T}$ y por ello (847).

## 4. Cada entrada determinista

Sea $\mathcal C_*$ el espacio de funciones continuas tales que $h(x)/(1+|x|)$ tiende a cero en los dos infinitos, con la norma supremo de ese cociente. La división lo identifica con $C_0(\mathbb R)$, separable y con borelianos generados por las evaluaciones racionales. La medida $\mu$ está concentrada ahí y toda bola abierta tiene masa positiva finita. La finitud se obtiene evaluando en cero. Para la positividad, dados centro $h_*$ y radio $\epsilon$, fijemos $D$ grande con $|h_*(x)|\le(\epsilon/8)(1+|x|)$ en $|x|\ge D$. Aproximar en $[-D,D]$ con error uniforme $\epsilon/8$ tiene masa positiva. Se aproxima primero por una poligonal en una malla fina que incluya cero, se prescriben intervalos abiertos para nivel e incrementos por sus densidades positivas y se exige que los puentes queden cerca de sus cuerdas. Esta última condición tiene probabilidad positiva para cada intervalo por la representación del puente como browniano menos su cuerda y la desigualdad maximal en tiempo pequeño. Las dos prolongaciones desde los bordes usan incrementos independientes de lo anterior y tienen módulo $\le(\epsilon/4)(1+|x|)$ con probabilidad tendiente a uno al aumentar $D$, por suma sobre anillos diádicos. Las tres cotas implican pertenencia a la bola.

Por (831) y la oferta en cero, una bola de entradas de $\mathcal C_*$ y un compacto de destinos admiten para cada realización un compacto de orígenes común en el máximo. Así la aplicación $h\mapsto P_T h$ es continua de $\mathcal C_*$ en $C_{\rm loc}(\mathbb R)$ casi seguramente. Para una prueba acotada continua de la salida promediamos sobre entradas en una bola y dividimos por su masa. Por (847) las medias para $A$ y $R$ coinciden. Al reducir el radio a cero la continuidad y convergencia dominada dan igualdad de leyes de salida en cada centro.

Para una lista finita de valores $f_i$ en $x_i$ aproximamos la entrada singular por
$$
                  h_m(x)=\max\{-m,\max_i(f_i-m|x-x_i|)\}.
$$
Éstas son continuas acotadas y decrecen a $f$. Para cada destino los maximizadores quedan en un compacto común por el techo de $h_1$, la parábola y el piso desde un punto activo. En una subsucesión convergente de maximizadores se compara primero con $h_j$ fijo para $m\ge j$ y se manda después $j\to\infty$. Así las salidas decrecen a $P_T f$, una función continua por la finitud de la lista. La convergencia es pues uniforme en compactos por monotonía. Se concluye
$$
                A_T f\ \stackrel{\rm ley}=\ R_T f
                              \quad\text{en } C_{\rm loc}(\mathbb R).
 \tag{853}
$$
La afirmación en (853) compara una entrada por vez. La identificación del acoplamiento de varias entradas es un paso adicional.

## 5. Identificación condicional por un teorema externo

**Reserva editorial.** Esta sección comprueba las hipótesis y supone el enunciado de caracterización citado. Se detectaron dos problemas en la demostración impresa de la fuente. Véanse 117 §1, la adenda de revisiones/116.md y la versión previa en historial/2026-12-15_0356_O91/. La conclusión (854) se obtiene por otra vía en (873).

Supongamos ahora que $R$ es el paisaje dirigido $\mathcal L$. Usamos [Dauvergne y Zhang, *Characterization of the directed landscape from the KPZ fixed point*, versión 3, teorema 1.3](https://arxiv.org/pdf/2412.13032v3#page=5), con las convenciones de sus [fórmulas (2) y (6)](https://arxiv.org/pdf/2412.13032v3#page=2). Para racionales $s\le t$ consideramos los operadores $K_{s,t}$ del campo $A$ en las entradas de soporte activo racional finito no vacío y alturas racionales. Tomamos la identidad si $s=t$. Las imágenes son semicontinuas superiores, no idénticamente inactivas y con límite superior del cociente por $x^2$ en ambos infinitos a lo sumo cero. A duración positiva esto se deduce de (831) para la lista y la traslación en tiempo, simultáneamente por numerabilidad. Los operadores así registrados son medibles en el campo, por las evaluaciones de las salidas continuas para cada entrada a duración positiva. Verificamos las cuatro hipótesis.
* A cada par de tiempos y para cada entrada la ley de salida es la del punto fijo KPZ a duración $t-s$, por (853), estacionariedad temporal y la representación variacional (6) de la fuente indicada.
* En intervalos temporales disjuntos los operadores son conjuntamente independientes.
* Si $s\le r<t$ y $g\le K_{s,r}f$, entonces $K_{r,t}g\le K_{s,t}f$ por orden y (827), incluyendo $r=s$.
* La acción conmuta con sumar constantes racionales a los valores activos.

El teorema representa simultáneamente esos operadores por un mismo paisaje dirigido. Usando la lista de un único punto de altura cero en cada origen racional se recuperan todos los valores de $A$ sobre las cuádruplas racionales del dominio. Por continuidad,
$$
                       A\ \stackrel{\rm ley}=\ \mathcal L
                           \quad\text{en } C_{\rm loc}(\mathcal D).
 \tag{854}
$$
La conclusión incluye las dependencias entre lecturas con orígenes y tiempos de partida distintos.

En particular bajo los insumos de 112 y (817), todo límite de las interpolaciones de BD bilateral en (832) cumple (827)–(830) al igual que la referencia por 113. Por ajuste y (854) la sucesión converge en ley al paisaje dirigido. Como (817) se obtuvo en 107 con coeficiente de 106, vale la conclusión en BD para cada sucesión determinista de precios en un compacto interior, usando $\chi(q_T)$ en las unidades. En efecto se puede extraer de cada subsucesión una de precios convergentes y por (776) sus factores de cambio de escala convergen a los de 113 §3. La identificación se obtuvo sin invocar la existencia de $v''$ clásica. Para pasar de las unidades por secantes a las de potencias con constantes fijas se aplica después (795).
