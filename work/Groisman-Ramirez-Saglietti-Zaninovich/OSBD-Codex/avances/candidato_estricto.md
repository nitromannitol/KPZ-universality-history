# Rareza relativa al fijar una arista estricta del futuro

**Lema bajo (CU).** Se pueden descontar los fallos recientes de la evolución de entrada contra una suma de candidatos de [actividad](objetivo.md) §79, manteniendo exactamente la arista original. La normalización es global en cortes, aristas y futuros. Estas cotas no suponen una cota uniforme de la normalización.

## 1. Ley y normalización

Trabajamos en el equilibrio ordinario bilateral de pendiente $s$ de un compacto interior $K$, con $c=v'(s)$, y con permanencia del ancla durante cada comparación. Fijamos $n\ge1,N>0$. En cada corte determinista $v\in[-N,0]$ condicionamos por los relojes futuros $(v,0]$, que denotamos por $\mathcal G_v$. Dados éstos, $B_k^F,B_k^G$ son los premios futuros **sin centrar** desde $k$ a los sitios $0,n$ en cero, con $-\infty$ si falta acceso. En la arista $i,j=i+1$ pedimos
$$
 J_i(v)=\{B_i^F,B_j^G\text{ finitos},\
            B_i^F+B_j^G>B_i^G+B_j^F\}.
$$
Se puede añadir cualquier otra restricción medible en $\mathcal G_v$. En particular se puede prescribir que un nivel de esa información separe estrictamente o con la convención de [extinción de marca](extincion_marca.md) §3 las dos diferencias de premios $B^G-B^F$. No condicionamos en la posición de un ganador del equilibrio.

En $J_i(v)$ y para cualquier perfil $h$ escribimos
$$
 b_{i,k}=\max(B_k^F-B_i^F,B_k^G-B_j^G),\qquad
 M_i(h)=\max_k(h_k+b_{i,k}),\qquad
 D_i(h)=M_i(h)-h_i .
$$
La lista de precios finitos es casi seguramente finita por los conos de acceso. No es necesario que $b_{i,i}=0$. Basta $b_{i,i}\ge0$. En el perfil $h(v)$ la condición $D_i(h(v))\le z$ equivale exactamente a
$$
              F-h_i(v)-B_i^F\le z,\qquad G-h_i(v)-B_j^G\le z .
$$
En particular la segunda desigualdad usa $h_i$, no $h_j$. Para familias de variables no negativas $X=(X_i(v))$ ponemos
$$
 \mathcal I_z(X)=\int_{-N}^0\mathbb E\sum_i
             \mathbf1_{J_i(v)}\mathbf1_{\{D_i(h(v))\le z\}}X_i(v)\,dv ,
 \qquad A=\sup_{z\ge0}\frac{\mathcal I_z(1)}{(1+z)^d}
$$
con $d>0$ fijo arbitrario. A $n,N$ fijos es finito pues el número medio de orígenes con acceso al primer destino es $1+|v|$. La evolución de entrada se puede remontar tanto como haga falta, incluso antes de $-N$.

### 1.1. Retroceder la entrada sin cambiar la lista

Para $L\ge0$ determinista, dentro de la integral se puede usar $D_i(h(v-L))$ en lugar de $D_i(h(v))$, conservando $v$, $J_i(v)$ y todos los $b_{i,k}$, si los observables restantes se trasladan al mismo tiempo de entrada y sólo usan ese perfil en diferencias y $\mathcal G_v$. En efecto ambos perfiles en diferencias tienen la misma ley, independiente de $\mathcal G_v$. Esta sustitución es una igualdad de esperanzas a $v$ fijo. No se desplazan las fechas de los premios futuros ni los extremos de integración.

## 2. Testigos recientes y gradientes

Sea $L\ge1$ y $E_i(v)$ un evento tal que en $J_i(v)$
$$
    \mathbb P(E_i(v)\mid\mathcal G_v\vee\mathcal F_{v-L})
                                      \le\delta,\qquad 0\le\delta\le1,
$$
donde $\mathcal F_{v-L}$ es el pasado hasta $v-L$. Se permite aleatorización adicional independiente. En particular, basta que el evento sólo mire la losa $(v-L,v]$ y auxiliares independientes con la cota indicada a futuro fijo. No se exige independencia entre ensayos. Entonces
$$
 \boxed{\displaystyle
   \mathcal I_z(\mathbf1_E)
     \le C_{K,d}\sqrt{\delta}\,(1+L)^{d+2}(1+z)^d A .}
 \tag{RecienteEstricto}
$$
Para cualquier elección de índices enteros $k_i(v)$ medible en $\mathcal G_v$, y $w\ge0$, $\ell\ge0$ deterministas, se tiene además
$$
 \boxed{\displaystyle
   \mathcal I_z(\mathbf1_{\{|\eta_{k_i(v)}(v-\ell)|>w\}})
       \le C_{K,d}(1+\ell)^{d+2} e^{-c_{K,d}w}(1+z)^d A .}
 \tag{GradienteEstricto}
$$
Las constantes son independientes de los horizontes y de la arista. Si se elige un sitio después de observar los relojes de la losa, se puede usar una unión sobre un conjunto de sitios permitido por la información futura.

**Prueba.** Sea $m>d+2$ fijo. Introducimos
$$
 B=\sup_{z\ge0,\,k}
     \frac{\mathcal I_z((1+|\eta_{k_i(v)}(v)|)^m)}{(1+z)^d},
$$
donde $k$ recorre las elecciones medibles en el futuro de cada corte, conjuntamente medibles en los parámetros. Es finito por independencia del perfil, los momentos locales de [F] (EspP) y la cota del tamaño medio del cono. Vale $A\le B$.

Sea $P_i$ el mayor número de marcas cobrables por un camino con origen libre en $v-L$ y extremo $(i,v)$. Por [A] (Cam), condicionalmente en $\mathcal G_v\vee\mathcal F_{v-L}$, su cola en $u\ge16 L$ es a lo sumo $C e^{-c_1 u}$. Dividimos en $P_i\le u_0=\lceil16L\rceil$ y $u/2<P_i\le u$ con $u=2^a u_0$, $a\ge1$. En cada clase con extremo superior $u$, reteniendo la misma ancla desde $v-L$,
$$
 M_i(h(v))\ge M_i(h(v-L)),\qquad
 h_i(v)\le h_i(v-L)+u(1+Y_i),\quad
 Y_i=\max_{0\le b<u}|\eta_{i-b}(v-L)|.
$$
La primera desigualdad usa los caminos verticales. La segunda usa que cada origen posible está entre $i-u$ e $i$. Así el candidato observado exige en la entrada
$$
                  D_i(h(v-L))\le z+u(1+Y_i).
$$
La condición del lado izquierdo con el umbral indicado es medible en $\mathcal G_v\vee\mathcal F_{v-L}$. Para sumar su probabilidad con $J_i(v)$ basta la sustitución de §1.1. En $Y_i\le1$ usamos $A$, y en $2^{b-1}<Y_i\le2^b$ con $b\ge1$ usamos $B$ y la unión sobre los $u$ índices. Así el costo después de la suma e integración es a lo sumo
$$
 A(1+z+2u)^d+
 u B \sum_{b\ge1} 2^{-m(b-1)}(1+z+u(1+2^b))^d
                  \le C(1+u)^{d+1}(1+z)^d B .
$$
Antes de sumar, la probabilidad condicional de la clase y $E_i(v)$ se acota por $\delta$ en la clase inicial y por $C\sqrt{\delta}\,e^{-c_2u}$ en las restantes, por la cota de $P_i$ y el mínimo de ambas probabilidades. Por tanto se multiplican las cotas anteriores por esos factores. Al sumar en las clases resulta (RecienteEstricto) con $B$ en lugar de $A$.

Para retirar $B$ se usan los testigos del gradiente de [premio espacial](premio_espacial.md) §1.1, que no llevan peso. En un sitio determinista la excedencia de $w$ suficientemente grande en módulo se cubre, salvo un conjunto nulo, por un número acotado de eventos por nivel $b\ge0$, de duración hasta $C L_0^{b+1}w$ y probabilidad
$$
                 \le C (1+L_0^b w)^2 e^{-c_3 w2^b}.
$$
Aquí $L_0>1$ es fijo. El sitio puede elegirse por $\mathcal G_v$ ya que las pruebas sólo usan relojes hasta el instante observado $v-\ell$ y la elección queda fija al condicionar. Aplicamos la versión recién probada con $L=\ell+C L_0^{b+1}w$ aumentado a uno si hiciera falta. La suma es a lo sumo $C(1+\ell)^{d+2}e^{-c_4w}(1+z)^d B$. Con $\ell=0$ integramos desde $w_0$ contra $m(1+w)^{m-1}$, escogiendo $w_0$ tan grande que el coeficiente de $B$ sea menor que $1/2$. Hasta $w_0$ usamos $A$. Al tomar supremos se obtiene $B\le C A+B/2$. Esto prueba las dos cotas, ampliando la constante también para $w$ acotado. $\square$

## 3. Confinamiento relativo

Sea $p$ una potencia de presión disponible en una ampliación del compacto, admitiendo $p=2$. Fijemos
$$
      \xi=(p+1)/(2p)<\alpha<1,\qquad \beta=2p/(p-1).
$$
Hay $D<\infty$ tal que, para $S\ge1$ entero y $k_i(v)$ como en §2, si $U_i(v,S)$ es el evento de existencia de un óptimo de equilibrio hacia $(k_i(v),v)$ que sale en la losa de longitud $S$ de la banda
$$
       |x-k_i(v)+cu|\le D S^\alpha\qquad
                  \text{al tiempo }v-u,\quad 0\le u\le S ,
$$
entonces para todo $q>0$
$$
 \boxed{\displaystyle
       \mathcal I_z(\mathbf1_U)\le C_{K,d,q} S^{-q}(1+z)^d A .}
 \tag{TuboEstricto}
$$
Se puede usar en particular $k_i(v)=i$. Al tomar $p=2$ basta cualquier $\alpha>3/4$ menor que uno.

**Prueba.** Usamos la cobertura por testigos de [premio espacial](premio_espacial.md) §§2.1–2.2, antes de sumar sobre los candidatos. Recordamos el control de sus parámetros. Por traslación fijamos el extremo en cero y escribimos $a=S^{\alpha-1}$, $j_*=-\lfloor cS\rfloor$. En la entrada $v-S$, para $-3S\le j\le0$ se pide
$$
 |h_j-h_{j_*}+s(j-j_*)|\le C_1(Sa^2+a|j+cS|).
$$
Para cada fila, si $b_*=|j-j_*|>0$, (TestigoPremio) cubre el fallo por pruebas de nivel $l\ge0$ hasta esa entrada, de duración $\le L_0^{l+1} t_*$ con $t_*=C_0\max(S,b_*/a)$, y probabilidad $\le C(1+L_0^l t_*)^2\exp(-c_5 t_* a^\beta 2^l)$. Son pruebas en relojes. Se obtienen comparando rectas de pendientes $s\pm\theta^l a$ a horizontes $L_0^l t_*$ con $L_0\theta^\beta\ge2$. El paso al equilibrio en esa cobertura es por promediar los horizontes iniciales y conservar las pruebas de cada lista finita de niveles.

En la losa se pide el cono inverso de tamaño $\le3S$ y se controlan los máximos lineales por encima de su forma con error $Sa^2$ en las dos partes de cada corte entero, para cada fila del cono y para las pendientes $s,s\pm D_1a$ con $D_1>C_1+1$ fijo. Se pide la cota inferior del máximo total a $s$ con el mismo error. Por [F] (ColPu) y el cono, el conjunto de fallos de la losa tiene probabilidad $\le C(1+S)^C\exp(-c_6 S a^\beta)$ a $S$ suficientemente grande. En los éxitos, para una trayectoria desde $j$ hasta cero que pasa por $x$ a edad entera $u$, se resta del premio inclinado la penalización $D_1 a(|x-j-c(S-u)|+|x+cu|)$ a costo $O(Sa^2)$, usando la cota cuadrática de (CU) al variar la inclinación. Para el óptimo lineal total esto obliga a $|j+cS|\le C Sa$. Valorado con la entrada ordinaria, este competidor da al menos $h_{j_*}+sj_*+Sv(s)-CSa^2$, donde $v(s)$ denota el flujo. Para toda otra trayectoria la corrección de entrada se absorbe en la penalización dejando al menos $a|x+cu|$. Así los óptimos de equilibrio satisfacen la banda en los cortes enteros. La monotonía de los avances da todos los tiempos ampliando $D$.

Cada testigo de entrada admite (RecienteEstricto) con duración $S+L_0^{l+1} t_*$. Los fallos de losa la admiten con duración $S$. Condicionalmente en $\mathcal G_v$ el sitio de prueba está fijo, por lo que las probabilidades indicadas son también cotas condicionales al inicio de cada duración. Para las filas de la entrada se puede usar una cota común $t_*\le C S/a$ para las duraciones y prefactores, y $t_*\ge C_0 S$ para el exponente. Basta sumar sobre los $O(S)$ desplazamientos y los niveles. Los factores polinómicos se absorben porque $S a^\beta=S^{1-\beta(1-\alpha)}$ crece como potencia estricta. Esto da (TuboEstricto), usando la definición de $A$ para las duraciones acotadas. $\square$

**Alcance.** Todas las cotas son relativas al mismo $A$ de §1. El argumento usa que $J_i(v)$ y los precios permanecen fijos al revelar los relojes de la entrada. No autoriza conservar una posición de ganador elegida mirando el perfil de entrada al modificar esos relojes.

### 3.1. Destino anterior al corte de la lista

Con $\ell\ge0$ determinista, sea $U_i(v,S,\ell)$ el mismo fallo para el destino $(k_i(v),v-\ell)$, en la losa desde $v-\ell-S$ hasta $v-\ell$. La banda a edad $u$ es ahora $|x-k_i(v)+cu|\le DS^\alpha$ al tiempo $v-\ell-u$, para $0\le u\le S$. Se mantiene la prueba de candidato en $v$. Para todo $q>0$ se tiene
$$
 \boxed{\displaystyle
       \mathcal I_z(\mathbf1_{U(\cdot,S,\ell)})
           \le C_{K,d,q}(1+\ell)^{d+2}S^{-q}(1+z)^d A .}
 \tag{TuboAnteriorEstricto}
$$
En efecto cada prueba de relojes en §3 con duración $L$ hasta el destino usa ahora la ventana de duración $L+\ell$ hasta $v$. Su probabilidad condicional en $\mathcal G_v$ y en el pasado hasta $v-\ell-L$ sigue acotada por el mismo mayorante. En (RecienteEstricto) el nuevo costo se acota usando $1+L+\ell\le(1+L)(1+\ell)$, antes de sumar. La constante no depende del índice elegido por el futuro. El argumento admite también edades medibles en $\mathcal G_v$ acotadas por una cota determinista $\ell_*$, pagando el factor $(1+\ell_*)^{d+2}$, ya que se puede usar la ventana determinista de duración $L+\ell_*$ en cada prueba.

En particular sirven $\alpha=69/100$ y $p=11/4$ por [objetivo](objetivo.md) §80. Entonces $\xi=15/22<69/100$ y $1-\beta(1-\alpha)=9/350>0$. Este uso de §80 es posterior a la cota logarítmica. Los apartados anteriores para $p=2$ no la requieren.

## 4. Verificación de los testigos con horizontes deterministas

Damos un cierre directo para los dos testigos utilizados. Permite evitar el horizonte final variable en la prueba de [premio espacial](premio_espacial.md). Usamos [F] (ColPu), (OrdP), (EspP) en un compacto ampliado. Recordemos el paso de [F] a la ley ordinaria. El perfil inicial redondeado $\lfloor-s i+U\rfloor$ con fase uniforme independiente es espacialmente estacionario en gradientes. Para $c=v'(s)$ la convexidad de $v$ y (CU) hacen de $s$ el único minimizador de $v(r)-cr$, ya que otro daría un tramo afín con extremo en $s$. En el promedio de las leyes de gradientes sobre $[0,H]$ todo límite es un minimizador de [A] §3 por (MinE), estacionariedad del límite y Fatou para los costos positivos en las dos partes del gradiente. Por descomposición según densidad y unicidad del minimizador escalar tiene densidad determinista $s$. La unicidad en esa densidad por [A] (Can) identifica el límite ordinario. En particular las cotas uniformes sobre horizontes suficientemente grandes de [F] §5.4, tras el redondeo, pasan a las diferencias de sitios fijos por la topología discreta de los gradientes. Aquí se usa convergencia de promedios para (EspP), sin afirmar convergencia a horizonte exacto.

Para la cobertura de fallos en el equilibrio se puede proceder como sigue. En tiempo final cero, para dos sitios $x,x+m$ con $m\ge1$, escribimos $Y$ para su diferencia de alturas ordinarias, izquierda menos derecha, y $Y_t^r$ para la de la recta real de pendiente $r$ a horizonte $t$ en los mismos relojes. Sean $\kappa,\theta,L_0$ de [F] (OrdP). Fijemos $0<a\le a_*$ pequeño, $t\ge1$, $m\le\kappa at/4$, $ta^\beta\ge1$, y pongamos
$$
 t_j=L_0^j t,\qquad a_j=\theta^j a,\qquad
 L_0\theta^\beta\ge2 .
$$
Además de las dos comparaciones de (OrdP) en cada nivel $j$, pedimos en el nivel inicial que los cuatro máximos lineales hacia los dos extremos a pendientes $s\pm a$ disten de sus centros en a lo sumo $ta^2$. Cada fallo es un ensayo en los relojes de las últimas $L_0^{j+1}t$ unidades, con probabilidad $\le C\exp(-c_7 2^j t a^\beta)$ por [F] (ColPu) y (OrdP). En efecto $R_t(ta^2)=ta^\beta$ en la notación de [F] §5 y $t_j a_j$ es creciente.

Fuera de la unión de estos fallos y de un nulo se tiene
$$
                     |Y-sm|\le am+2ta^2 .
 \tag{TestigoEstricto}
$$
Para cerrar las comparaciones hasta un nivel $J$, comparamos allí las dos rectas a pendientes $s\pm a_J$ con el equilibrio de pendiente $s$, todos con la misma duración $t_J$. Los desplazamientos desde los extremos de las rectas difieren de $ct_J$ en el sentido indicado por el signo en al menos $3\kappa a_J t_J/4$, salvo error que tiende a cero por (ColPu) y la comparación con $s$ de [F] §5.3. Los desplazamientos de los óptimos ordinarios hacia ambos extremos distan de $ct_J$ en menos de $\kappa a_J t_J/4$ con probabilidad tendiente a uno. En efecto a horizonte $u$ sus errores divididos por $u^\xi$ forman una familia ajustada por el argumento de [objetivo](objetivo.md) §22.2, y
$$
           a_J t_J^{1-\xi}=(t_J a_J^\beta)^{1/\beta}\longrightarrow\infty .
$$
Para esa sola afirmación de ajuste se compara con el puente desde el origen característico, usando [F] (MedPu) y el cono para su falta de acceso. Los dos máximos lineales a pendientes $s\pm u^{\xi-1}$ penalizan todo desplazamiento de error $\ge D u^\xi$ en $D u^{1/p}$ a costo $O_{\mathbb P}(u^{1/p})$ por (CU) y (ColPu). En cada corona de radio $2^j D u^\xi$ la oscilación centrada de la entrada tiene primera norma $\le C(2^jD)^{2/(p+1)}u^{1/p}$ por (EspP) y subdivisiones diádicas. En estas subdivisiones se usa en cada nivel $l$ el máximo de $O(2^l)$ incrementos en norma de orden $q>(p+1)/2$, lo que da una serie de razón $2^{1/q-2/(p+1)}$. Markov y la suma geométrica en $j$ bastan.

Como $m\le\kappa a_J t_J/4$, los orígenes así comparados fuerzan el cruce entre la recta superior al extremo derecho y el equilibrio al izquierdo, y el cruce opuesto entre la recta inferior y el equilibrio. El intercambio da $Y_{t_J}^{s-a_J}\le Y\le Y_{t_J}^{s+a_J}$. El fallo de esta última comparación, que puede consultar el equilibrio, tiene probabilidad tendiente a cero. Por (OrdP) en los niveles anteriores y el ensayo inicial, la probabilidad de que fallen (TestigoEstricto) y ninguno de los ensayos en relojes es por tanto cero al hacer $J\to\infty$. No hay que multiplicar la probabilidad del fallo de cierre por un peso de candidatos antes de tomar el límite. La inclusión casi segura obtenida en un sitio determinista basta por unión numerable sobre sitios y Tonelli en el corte.

Para el testigo de §3 se usa $a=S^{\alpha-1}$ y $t=C_0\max(S,m/a)$, eligiendo $C_0$ grande. Para §2 basta $m=1$, $a$ pequeño fijo, $t$ proporcional a $w$ con un factor fijo que haga $a+2ta^2\le w/2$ y luego $w$ grande para absorber $|s|$. Así se recuperan los dos tipos de testigos, incluso sin los prefactores polinómicos de sus mayorantes.
