# Intersecciones de caminos casi óptimos cerca de una punta

**Contexto y alcance.** Se supone (CU) localmente en la pendiente $\rho$ en un compacto interior $K$. Usamos $c=v'(\rho)$, $R=T^{2/3}$, $B=T^{1/3}$, y $H=-\infty$ sin acceso. Se incluye el premio efectivo de los caminos que omiten cobros verticales. Los resultados son para los relojes ordinarios. No requieren la identificación del paisaje.

En [eje, 130, §1](../../eje/avances/130_dos_cadenas_disjuntas_con_una_salida_comun.md) del 13 de diciembre, entonces en revisión, se proponen cotas de potencia dos y cuatro para cadenas disjuntas con un corte común, con distintas hipótesis sobre el corte. Su §2 usa [eje, 08] y la segunda longitud de una palabra que permite omitir filas. La desigualdad cuadrangular de su (4) vale también para nuestros premios, por intercambio en encuentros con el cobro asignado en el lado correspondiente. La eliminación del corte con una segunda longitud de RSK no se traslada directamente a las visitas obligatorias. Además la ventana $\ell^\eta\le m\le M\le\ell^P$ no permite un $m$ divergente con $\ell$ acotado. En densidad fija damos una cota con potencia positiva, sin especificar que se alcancen aquellos exponentes. El sustituto de la inversión es imponer la intersección en una proporción positiva de las escalas cercanas al extremo.

## 1. Resultado

Fijemos $0<d<D<\infty$, $A\ge1$, y $h\ge0$, con
$$
        \theta=(1+h)/B,\qquad
 \begin{aligned}
     \mathcal P&=\{(i,-s):dT\le s\le DT,\ |i+cs|\le A R\},\\
     \mathcal V&=\{(j,t): |t|\le A(1+h)^3,\ |j-ct|\le A(1+h)^2\}.
 \end{aligned}
$$
Para $\theta$ suficientemente pequeño y cada $p\in\mathcal P,q\in\mathcal V$, consideramos todos los caminos de $p$ a $q$ con pérdida $\le h$ respecto de $H(p;q)$. Se admite también un camino con pérdida $\le h$ hacia $q$ desde una entrada ordinaria estacionaria $h^\rho$ en cualquier corte $-s$ del rango anterior, incluyendo esa entrada en el valor. En ambos casos se permite elegir $p,q,s$ después de ver los relojes.

Existen $\alpha>0,C<\infty$ tales que salvo probabilidad $\le C\theta^\alpha$ hay acceso en todas las parejas y se verifica lo siguiente.
$$
 \boxed{\begin{gathered}
   \text{Hay al menos }\alpha\log(1/\theta)\text{ losas de tiempo disjuntas}\\
   \text{en cada una de las cuales toda pareja de esos caminos}\\
   \text{cobra al menos una marca común.}
 \end{gathered}}
 \tag{Punta}
$$
Las losas tienen tiempos negativos de antigüedad comparable a $S$ en escalas diádicas $\theta^2 T\le S\le\theta T$. Cada una puede tener una marca común distinta para cada pareja. La altura $h$ se expresa en unidades originales, sin convertirla en un error de pendiente. Para los caminos exactos daremos también una marca común simultánea a todos los orígenes y destinos.

## 2. Una losa corta y dos datos exteriores

Para $S$ en ese rango usamos $R_S=S^{2/3},B_S=S^{1/3}$, coordenada transversal $(i-ct)/R_S$ y premios centrados en la pendiente $\rho$ divididos por $B_S$. Consideramos la losa
$$
                     [-S,-S+\sigma S],\qquad 0<\sigma<1/8,
$$
con $\sigma$ fijo pequeño que se elegirá al final. Las duraciones en ambos lados de la losa son positivas y el extremo $q$ está a distancia temporal comparable a $S$, con coordenada transversal acotada por $A\theta^{2/3}$. El cociente $h/B_S$ es a lo sumo $\theta^{1/3}$. Además $S\ge\theta^{-1}$ pues $T\ge\theta^{-3}$.

Sea $f_p(x)$ el perfil de premios de $p$ a la sección inferior de la losa y $g_q(y)$ el de la sección superior a $q$, ambos con el centrado de camino, normalizados restando en cada caso su valor en el sitio más cercano a cero transversal. La ausencia de acceso sólo admite el valor $-\infty$ antes de restar. Exigimos acceso en los sitios de normalización. Para una entrada estacionaria se usa como $f$ la altura de equilibrio en $-S$ con el mismo centrado espacial y reanclaje.

Llamamos buenas las condiciones siguientes para el pasado y para el futuro, por separado. Cada condición exige su parte para todas las entradas o todas las salidas. Con $M_0$ grande fijo y $r\in(0,1)$ fijo pequeño se pide
$$
 \begin{aligned}
    f_p(x)&\le M_0(1+|x|)^{3/4}+\lambda |x|,
       &|f_p(x)|&\le 1/20 &&(|x|\le r),\\
    g_q(y)&\le M_0-k |y|,
       &|g_q(y)|&\le 1/20 &&(|y|\le r)
 \end{aligned}
 \tag{Bordes}
$$
con $k>0$ fijo y $0<\lambda<\min(1,k)/2$. Se imponen las cotas superiores en toda la recta, y la condición de módulo pequeño incluye el acceso. La primera condición usa sólo los relojes hasta $-S$ y la segunda sólo desde $-S+\sigma S$. Los cortes de esas dos secciones deterministas no llevan marcas casi seguramente.

**Ensayo.** Cuando valen las dos condiciones, se utiliza el evento (Premios) de [premios locales §1](premios_locales.md) con un solo centro en cero, radio $r$, error $1/20$, penalización $L=1$ y altura $H_0'$ grande. En efecto para un camino inactivo de extremos $x,y$ en la losa el valor total con los datos de borde es a lo sumo
$$
          M_0(1+|x|)^{3/4}+\lambda |x|+M_0-k|y|
                   +\tfrac1{20}(1+|x|)^{1/20}-|x-y| .
$$
Su supremo es finito. Por un camino activo hay un candidato de valor $\ge H_0'-3/20$ con acceso a ambas continuaciones. Tomamos $H_0'$ mayor que el supremo anterior más dos y que el mínimo de (Premios). Así cada camino de la lista del §1 es activo y su premio en la losa es $\ge H_0'-1$, pues su pérdida normalizada es $\le\theta^{1/3}$ y los dos datos de borde están acotados en módulo por $1/20$ en el radio activo. Esto prueba el cobro común por parejas en cada éxito del ensayo con ambos bordes buenos. El evento de ensayo, que incluye las condiciones locales y de fondo de (Premios), tiene probabilidad uniforme $\ge p_*>0$ al elegir $\sigma$ suficientemente chico y $\theta$ suficientemente pequeño después. Sólo utiliza los relojes dentro del intervalo temporal de la losa.

## 3. Frecuencia en bloques de índices desplazados

Escribimos $S=2^j$, $j_0\le j\le j_1$ según el rango del §1, $m=j_1-j_0+1=\log_2(1/\theta)+O(1)$. Las escalas satisfacen $j_0\to\infty$ cuando $\theta\downarrow0$, pero $j_0$ no tiene por qué ser comparable a $m$.

Usamos [coronas §§2–3](coronas.md) en estos índices para un centro determinista fijo en tiempo y fila cero y para un número fijo de pendientes, permitiendo que varíen con $T$ en un compacto interior. Para cada tolerancia fija $\epsilon>0$, con $O(e^{-c m})$ de fallo se obtienen los controles citados allí con $\le\epsilon m$ índices excepcionales. Verificamos la extensión a un bloque desplazado. Para (Interior) la suma sobre coronas $k\ge j_0$ involucra a lo sumo $m+2$ variables independientes, con momentos exponenciales tan cercanos a uno como se necesite, fijado el parámetro exponencial. Para $k<j_0$ una corona sólo puede afectar al bloque si $W_k>L 2^{(j_0+2-k)/100}$. Se puede usar la misma cota $3+100\log_2^+(W_k/L)$ del número de excepciones, ahora multiplicada por ese indicador. El momento exponencial menos uno de cada término es a lo sumo $C_b L^{-1}2^{-(j_0-k)}$ para cualquier parámetro fijo $b$, usando los momentos de orden alto de $W_k$. El producto en esas coronas queda acotado. Para el control del perfil inicial en (Entorno), los intervalos índice de las pruebas de oscilación sólo comienzan en $j_0,\ldots,j_1$. La cuenta de subfamilias disjuntas da la misma suma elevada a $m$ y prefactor exponencial en $-m$. Las pruebas de corona en §3 de esa nota se suman también con $m$ en lugar de la cantidad total de índices desde cero. Esto prueba la extensión y permite desplazar por cualquier constante entera el rango para incluir fracciones temporales fijas.

### 3.1. Futuro del ensayo

Usamos (Trayecto) y (Enlace) en torno al centro con velocidad $c$. En las escalas buenas, para todos los destinos de $\mathcal V$ en las unidades indicadas, el premio desde $y$ en el corte superior de la losa es $\le C-k|y|$, pues las duraciones son comparables a $S$ y las posiciones finales están en un compacto. Es la penalización de (Trayecto) con la punta final como referencia. El coeficiente $k$ puede tomarse fijo y positivo uniformemente en $\sigma\le1/8$.

En el tiempo $-S/2$ se puede iniciar un enlace a cada uno de los destinos con origen dentro de un compacto fijo y con pérdida acotada por una constante, por (Enlace). De $-S+\sigma S$ a $-S/2$ exigimos todos los accesos y una cota de módulo absoluto fija de los premios centrados a ese compacto desde $|y|\le1$, por [coronas §3.1](coronas.md) en una corona negativa. Así hay un minorante simultáneo $-C$ para el valor antes de reanclar en $y$ próximo a cero. (Trayecto) para el recorrido entero confina entonces las posiciones intermedias de todos los ganadores a otro compacto fijo. Se pide el módulo espacial de los premios entre $-S+\sigma S$ y $-S/2$ en los dos compactos por la misma prueba de corona. De ese modo el máximo sobre posiciones intermedias tiene oscilación $\le1/20$ en un radio $r$ suficientemente chico, incluyendo la fila de normalización. Todas las pruebas de esos puentes se pueden hacer simultáneamente para las duraciones indicadas, usando [G] §§14.1–14.2. Se ha probado así la frecuencia para el segundo renglón de (Bordes). Las estimaciones auxiliares pueden haber usado más relojes, pero la condición exigida en (Bordes) sólo se lee en el futuro de la losa breve.

### 3.2. Pasado del ensayo

Ponemos
$$
                a=\theta^{-1/4}/B,\qquad \rho_\pm=\rho\pm a,\qquad
                c_\pm=v'(\rho_\pm).
$$
Son pendientes interiores con margen porque $B\ge1/\theta$. Se tiene $a S^{1/3}\le\theta^{1/12}$ en todas las escalas. En los equilibrios de esas dos pendientes y de $\rho$ aplicamos el control anterior de frecuencia, con sus propias características. En $-S$ los centros de coordenadas difieren en $O(\theta^{1/12})$ en unidades de $R_S$. Para cada uno, tras anclar en el sitio más próximo a $-cS$, el perfil centrado en su propia pendiente queda acotado en módulo por $C(1+|x|)^{3/4}$, por (Entorno). Al cambiar a $\rho$ se añade un término de módulo $\le a S^{1/3}(|x|+1)$, admisible con la $\lambda$ del §2 para $\theta$ suficientemente pequeño. Los perfiles centrados y anclados en la misma fila cumplen además el módulo de $1/20$ al escoger $r$ pequeño, con margen. Para ello se usa el máximo desde $-2S$, con orígenes en un compacto fijo por (Entorno), (Trayecto) y (Enlace), y el módulo sobre esos puentes en una corona negativa. Así (Bordes) vale para las tres entradas estacionarias en las escalas buenas.

Para comprobar la estimación simultánea de $f_p$ desde semilla, se piden adicionalmente los óptimos de los dos equilibrios inclinados hacia los sitios con $|x|\le1$ en $-S$. En toda época $-s$ de $\mathcal P$ sus posiciones están a los dos lados del rango de orígenes de $\mathcal P$, las de $\rho_+$ a la izquierda y las de $\rho_-$ a la derecha. Este requisito puede imponerse a los elegidos simultáneamente en todas las escalas con fallo $O_q(\theta^q)$ para cada $q$. Basta el orden de los elegidos hacia las dos filas extremas y (TubM) de [G] hasta $-DT$, con radio $\gamma\theta^{-1/4}R$ para $\gamma$ suficientemente chico. La diferencia de desplazamiento es al menos $\kappa_K a(s-S)\ge (\kappa_K d/2)\theta^{-1/4}R$, y se absorben los radios fijos. Se suma en los $m$ índices, aumentando antes los momentos.

En particular todas las semillas tienen acceso hasta los sitios de $|x|\le1$, por la espera y el encuentro de [equilibrio local §3](equilibrio_local.md). Para un sitio cualquiera a la derecha de la fila de anclaje, la diferencia de valores desde $p$ entre ese sitio y el ancla se mayora por la del equilibrio $\rho_-$ en el mismo centrado. Basta intercambiar en el cruce con su camino hacia el ancla, que pasa a la derecha de $p$ en $-s$. Si el sitio carece de acceso sólo se pide el mayorante. Para un sitio a la izquierda se usa el equilibrio $\rho_+$. Para $|x|\le r$ se tiene también el minorante por el cruce opuesto, usando ahora la trayectoria del equilibrio hacia el sitio de prueba. Esto da (Bordes) para todas las entradas de semilla. Se ha usado el cambio de pendiente en toda la recta con el pequeño término lineal de (Bordes), pues una estimación meramente sublineal no absorbería esa inclinación para $|x|$ arbitrariamente grande.

Eligiendo los presupuestos de fallos en las pruebas anteriores, podemos exigir simultáneamente que como máximo $m/10$ índices fallen por el pasado y como máximo $m/10$ por el futuro, salvo probabilidad $O(e^{-c m})$. En el pasado exigimos también (Bordes) para las dos entradas estacionarias inclinadas. Las constantes y $r$ se toman antes de elegir $\sigma$ y $p_*$.

## 4. Ensayos con dos requisitos de exterior

Sea $E_j$ el indicador del ensayo de (Premios) en la losa breve, con media $p_j\ge p_*$, y sean $U_j,V_j$ los indicadores de fallo de (Bordes) en el pasado y en el futuro respectivamente. No usamos independencia de esas dos sucesiones con la sucesión completa de ensayos.

Al leer las losas en orden de tiempo creciente, $U_j$ está fijado antes de observar $E_j$, y $E_j$ es independiente de ese pasado. Por tanto las sumas de $U_j(E_j-p_j)$ son una martingala con diferencias acotadas por uno. Con el orden temporal inverso ocurre lo mismo para $V_j(E_j-p_j)$. También se aplica el cálculo a $E_j-p_j$. La independencia requerida incluye los relojes del pasado o futuro completos en cada paso por los intervalos de tiempo disjuntos. Con fallo $O(e^{-c(p_*)m})$ el valor absoluto de cada una de las tres sumas es $\le m p_*/10$, por la desigualdad exponencial de martingalas de diferencias acotadas. De ahí
$$
 \begin{aligned}
   \sum_j E_j(1-U_j)(1-V_j)
   &\ge \sum_j p_j(1-U_j-V_j)-3m p_*/10 .
 \end{aligned}
$$
Para evitar cobrar con pesos $p_j$ distintos en la intersección de los dos fallos, se puede y se hará **igualar las probabilidades** antes de aplicar este cálculo. En cada éxito usamos un uniforme independiente auxiliar y lo retenemos con probabilidad $p_*/p_j$. Así los indicadores que se usan tienen todos media $p_*$ y siguen siendo independientes de cada pasado y futuro respectivos. Los requisitos exteriores sólo usan los relojes. Por §3 el número de éxitos retenidos con ambos bordes buenos es entonces $\ge m p_*/2$ salvo probabilidad $O(e^{-c' m})$. Al olvidar los uniformes no se pierde ningún éxito necesario. Como $m=\log_2(1/\theta)+O(1)$, el argumento del §2 concluye (Punta). El paso de martingalas importa cuando la probabilidad de (Premios) es muy inferior a la fracción admitida de escalas con malos bordes.

## 5. Una marca común a todos los óptimos exactos

En cada losa exitosa hay una marca cobrada por **todos** los óptimos exactos del §1 simultáneamente, cualquiera que sea su origen, destino o desempate. Damos el refuerzo sugerido en la revisión independiente.

Los tramos de estos óptimos en la losa son óptimos entre sus propias puntas. Todos quedan en el radio $r$ y tienen premio $U\ge H_0'-5/20$, por el candidato del §2 y los dos datos de borde. Se toman un tramo cuya fila de entrada sea la mínima y otro cuya fila de salida sea la mínima. Esas filas existen por el confinamiento. El mínimo y el máximo puntuales son admisibles y conservan la suma de los premios. En efecto todo óptimo cobra una marca de la losa exactamente cuando está en la fila marcada inmediatamente después, sea por avance o verticalmente. Se usa esta regla en ambos caminos ordenados. En cada marca el multiconjunto de filas posteriores se conserva y los términos afines también se conservan. Tanto el mínimo como el máximo quedan en el radio $r$, luego sus premios son $\le H_0'+1/20$ incluso si alguno es inactivo, por (Inactivo). Así el mínimo une las dos filas mínimas y su premio es $\ge H_0'-11/20$. Entre estas puntas tomamos el inferior de todos los óptimos de la losa. Simétricamente entre las dos filas máximas tomamos el superior de los óptimos. En ambos casos se considera la optimización sin restricción. El premio es $\ge H_0'-11/20$ y por (Inactivo) ambos caminos son activos.

Con puntas ordenadas en ambos extremos el mínimo y el máximo de dos óptimos son a su vez óptimos para las puntas respectivas, por la misma conservación. Los óptimos extremos existen por finitud en el cono de cada destino y esta operación. Por tanto los dos elegidos encierran todos los tramos originales. Por (Premios) comparten una marca en la losa, pues ambos superan $H_0'-1$. Inmediatamente después de esa marca todos los tramos están en la fila marcada y por optimalidad todos la cobran.

Para candidatos con déficit positivo se conserva la conclusión por parejas.  Tampoco se deduce aquí la potencia particular de [eje, 130]. Los insumos de inversión y omisiones de [eje, 119–129] estiman errores cuando $\ell\to\infty$. En el presente argumento el costo que se puede hacer pequeño proviene de las escalas entre $\theta^2T$ y $\theta T$, y el requisito de entrada se deriva de las dos pendientes de comparación en la recta.
