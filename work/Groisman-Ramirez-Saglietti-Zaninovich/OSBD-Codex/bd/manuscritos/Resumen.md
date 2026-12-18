# Resumen

En cada sitio $i\in\mathbb Z$ hay un reloj de Poisson de tasa uno. Los relojes son independientes y en una marca de $i$ sólo cambia
$$
               h_i\gets\max\{h_{i-1},h_i+1,h_{i+1}\}.
$$
Una permanencia en la marca propia cobra uno. Un salto a una marca vecina cobra cero. Al volver se usa el mismo reloj. Para el plano inicial nulo escribimos $B_T=h_0(T)$ a tiempo real determinista, con la ley ordinaria.

**Resultado principal.** Sean $v(r)$ la velocidad desde la recta $-ri$, $\chi(r)$ la compresibilidad de (775) y $s(r)=(v''(r)\chi(r)^2/2)^{1/3}$. Para $G_1$ de ley Tracy–Widom GOE,
$$
 \begin{aligned}
     \frac{B_T-Tv(0)}{s(0)T^{1/3}}&\Longrightarrow 2^{-2/3}G_1,\\
     T^{-2/3}\operatorname{Var}B_T&\longrightarrow
                        s(0)^2 2^{-4/3}\operatorname{Var}G_1>0 .
 \end{aligned}
$$
Hay convergencia de todos los momentos de orden fijo. El sesgo $Tv(0)-\mathbb E B_T$ es de orden $T^{1/3}$. En 109 se prueba ya $dT^{2/3}\le\operatorname{Var}B_T\le CT^{2/3}$ para $T\ge1$ sin identificar las leyes. Para las constantes y distribuciones ver 121, fórmulas (886)–(889).

**Forma.** Sea $g(c)=\inf_r(v(r)-rc)$ la forma puntual, $R(c)=-g'(c)$ en $(-1,1)$ y $r_*=\lim_{c\uparrow1} R(c)>0$. En $|r|<r_*$ se tiene $v''(r)>0$ y en las direcciones $c=v'(r)$, $g''(c)=-1/v''(r)$. Ambas derivadas segundas son localmente Hölder. En particular
$$
       v'(0)=0,\qquad \max\{c\in[0,1]:g(c)=g(0)\}=0,\qquad
       g(0)-g(c)\sim c^2/(2v''(0))\quad(c\to0).
$$

**Equilibrio.** Para la ley minimizante de gradientes $h_{i-1}-h_i$ de media $r$ interior, la suma centrada en $n$ aristas tiene varianza $\chi(r)n+O(n^{1-d_0})$ con $d_0>0$. En 106 se identifica $\chi(r)>0$ mediante una respuesta a la traslación de un grupo de destinos. Para el perfil completo, 127 da un acoplamiento browniano con tasa de potencia.

**Método.** La inserción de una marca y dos futuros independientes dado el pasado dan una identidad de varianza. En 008 la hipercontractividad y los promedios espaciales llevan a $CT/\log(2+T)$. El exponente óptimo requiere después los contactos, la comparación de franjas y el acoplamiento entre dos separaciones de rutas óptimas.

**Alcance.** Manuscrito de investigación con revisión adversarial interna. Se conservan en orden histórico las hipótesis descartadas y las vías condicionales. La identificación de 118 evita 116 §5, en reserva. Falta arbitraje externo.

## El paisaje y las tres leyes

**Campo de cuatro coordenadas.** Sea $r$ cualquier precio interior, $c=v'(r)$, $D=s(r)T^{1/3}$ y $L=2D^2/\chi(r)$. El premio máximo de un camino de la fila $i$ en $Ta$ a la fila $j$ en $Tb$ se denota por $H_{Ta,Tb}(i,j)$, con $-\infty$ en inaccesibilidad. Definimos
$$
 \begin{aligned}
       i&=\lfloor cTa+Lx\rfloor,\qquad j=\lfloor cTb+Ly\rfloor,\\
       A_T(x,a;y,b)&=\frac{H_{Ta,Tb}(i,j)+r(j-i)-T(b-a)v(r)}{D}.
 \end{aligned}
$$
El campo interpolado converge en ley al paisaje dirigido $\mathcal L$ para la topología uniforme en compactos de $a<b$. En una realización común se tiene acceso eventual y convergencia uniforme del campo crudo en cada uno de estos compactos. Con el piso sólo en la lectura, $H^+=\max(0,H)$, el error uniforme converge a cero en todas las normas finitas.

**Independencia lógica.** En (873) se identifica el límite incluso antes de usar 108. Para ese argumento se mide el espacio y la altura por las unidades de (832), calculadas con secantes de la velocidad y la compresibilidad. La equivalencia con las potencias anteriores sí usa 108 y 109. La convergencia abarca las cuatro coordenadas para cada sucesión determinista de precios de un compacto interior.

**Tres lecturas.** En los mismos relojes, para cada $t>0$ y $j=\lfloor cTt+Ly\rfloor$, observamos el premio desde cero, la altura desde $-ri$ y la altura desde el equilibrio de precio $r$ con ancla inicial en cero e independiente de los relojes futuros. Sumamos $rj-Ttv(r)$ y dividimos por $D$. Las tres curvas límite, con un browniano bilateral $\beta$ de varianza dos por unidad independiente de $\mathcal L$, son
$$
 \begin{gathered}
       \mathcal L(0,0;y,t),\qquad
       \max_x\mathcal L(x,0;y,t),\\
       \max_x\{\beta(x)+\mathcal L(x,0;y,t)\}.
 \end{gathered}
$$
En $y=0,t=1$ sus leyes son respectivamente Tracy–Widom GUE, $2^{-2/3}$ por Tracy–Widom GOE y Baik–Rains. Para las dos últimas curvas la convergencia se extiende hasta $t=0$.

**Caminos.** En la misma realización convergen los óptimos entre puntas convergentes con solución límite única. Esto incluye cada pareja prefijada y, para entradas libres, cada destino prefijado. Toda geodésica del paisaje puede aproximarse por óptimos exactos variando las puntas. Para las parejas excepcionales con redondeo prescrito se admite un déficit $o(D)$. El orden de la excursión en un corte interior es $T^{2/3}$ y se obtiene una densidad conjunta acotada en varios cortes interiores separados.

## Uniformidad en dirección y precisión del equilibrio

**Direcciones interiores.** Toda velocidad $-1<c<1$ admite un único precio $r=R(c)$ en $(-r_*,r_*)$ con $v'(r)=c$. Por eso las estimaciones y los límites de las dos páginas anteriores rigen uniformemente sobre compactos de todas esas velocidades. En 128 se prueba que no puede haber un tramo lineal de la forma que llegue a uno de los frentes. Queda abierta la finitud de $r_*$. No se prescribe un límite KPZ en los frentes de acceso.

**Perfil espacial.** Sea $Z_i=h_i-h_0+ri$ en equilibrio minimizante de gradiente medio $r$, o desde la recta de cualquier edad previa determinista. La cota de 129 es
$$
                 \mathbb P\{\max_{|i|\le n}|Z_i|>x\}
                  \le C\exp\{-d\min(x^2/n,x)\}.
$$
Para el equilibrio hay un acoplamiento de $Z_n^{\rm lin}$, interpolación de $Z_i/\sqrt n$ en $i/n$, con un browniano bilateral estándar $\mathcal W$ anclado en cero, para el cual
$$
          \mathbb E\sup_{|u|\le D}
                 |Z_n^{\rm lin}(u)-\sqrt{\chi(r)}\,\mathcal W(u)|
                               \le C_D n^{-\kappa}.
$$
Se puede tomar algún $\kappa>0$ uniforme en un compacto interior de precios, incluso alrededor de cero. La construcción de 126 y 127 se hace a cada precio y tamaño por separado. En (944) se especifica la tasa con una pérdida logarítmica que se absorbe reduciendo el exponente.

**Empates y excursiones.** A tiempo $s\ge1$ de la punta prescrita más cercana, la probabilidad de que un sitio dado pertenezca a alguna trayectoria óptima es a lo sumo $C s^{-2/3}$. Esta cota de 123 incluye todos los empates. Cuando la entrada es libre se cuenta desde la llegada. La varianza de la posición de cualquier elección es comparable a $s^{4/3}$ para $s$ grande.

**Todos los horizontes.** Desde una punta fija miramos todos los recorridos óptimos de duración $\ge s$ cuya velocidad esté a distancia $\le A s^{-1/3}$ de $c$. En el tramo de duración $s$ contiguo a la punta, la excursión máxima respecto del eje de velocidad $c$ tiene cola $\le C e^{-d u^3}$ al nivel $u s^{2/3}$, $1\le u\le s^{1/3}$. En 131 se cubren las dos orientaciones del tiempo. En 130 se controla la variación de posición y premio en todos los cortes, incluso para caminos de déficit dado. El premio acumulado normalizado converge uniformemente casi seguramente en la realización común bajo unicidad.

## Cómo se estima el sesgo desde dos orígenes

Una estimación espacial permite controlar a la vez la varianza de la altura y la diferencia entre su media y la forma. En 135 el argumento funciona antes de determinar las escalas características, con pérdidas logarítmicas, y vuelve a servir después de obtener la escala raíz en el espacio.

**El dato.** A un precio $q$ y radio $0<h\le1$, elijamos una velocidad $c$ y midamos
$$
         D=\max_{\sigma=\pm1}
           \{v(q+\sigma h)-v(q)-\sigma hc\}.
$$
En los precios del intervalo y a todo tiempo $s$ desde la recta supongamos que la oscilación centrada en radio $n$ tiene norma $8p$ a lo sumo $A_s\sqrt n+A_s^2$, con $A_s=A(1+s/T)^{1/8}$, $A\ge1$, $p\ge2$. No se requiere que $c$ sea característica.

**La estimación.** A sitio prefijado y para $t\le T$,
$$
       \|W_t(q;0)-t v(q)\|_p\le
                  C\big(A^2/h+A\sqrt{TD/h}\big).
$$
El mayor desvío de los orígenes óptimos respecto de $-ct$ tiene la misma norma acotada por $C(A^2/h+TD)/h$. Esas constantes no cuestan potencias adicionales del orden $p$.

**El mecanismo.** Para dos destinos sin origen óptimo común, las listas ganadoras no se pueden encontrar. Si se encuentran basta intercambiar las continuaciones para obtener orígenes comunes. Por tanto los excesos simultáneos de altura tienen certificados disjuntos salvo que un origen se aleje mucho de su característica. En (980) se pasa de la cola de una diferencia espacial a la de la altura respecto de su mediana. Para corregir el sesgo, en (984) se cambia de precio en la última de dos losas iguales. El nuevo precio permite pagar el coste espacial de elegir un sitio de unión según los relojes. La suma en duraciones diádicas converge sin necesitar una tasa previa del sesgo.

**El primer uso.** En 134 se obtiene $A=C\sqrt p(\log(2+T)+p)$ antes del control uniforme de contactos. Para el plano, 136 llega en esa etapa a varianza
$$
          \le C T\exp(-d\log T/\log\log T)
$$
para $T$ grande. La mejora tiene exponente que tiende a cero. El resultado final de 109 usa un control espacial sin pérdidas.

## Una potencia sin activar los contactos

Las notas 143 a 145 permiten separar dos preguntas. Para el plano o una recta de precio $p$ en un compacto interior se busca cualquier $\epsilon>0$ con
$$
                  \operatorname{Var} W_T(p;0)\le C T^{1-\epsilon}.
$$
Se consigue sin utilizar el piso de fluctuación espacial ni la regla de pares. Para probar además que el ancho del intervalo de velocidades de precios en $[p-h,p+h]$ es $\le C h^\alpha$ se usa como entrada alternativa el piso espacial de 082. En ambos casos las constantes son uniformes en el compacto.

**Si la varianza fuese demasiado grande.** De haber varianza al menos $T^{1-o(1)}$ a lo largo de una sucesión, el argumento de dos orígenes exigiría que muchas velocidades tuvieran precios muy próximos a $p$. Habría también una restricción en todas las escalas intermedias. En cada duración $u$ entre $T^\zeta$ y $T^{1-\zeta}$ con $\zeta>0$ fijo pequeño, para todo desplazamiento $n$ con velocidad en un compacto interior, el defecto medio de la semilla cumpliría
$$
            \mathbb E(uv(p)-pn-H^+_{0,u}(0,n))^+
                                           \ge T^{-o(1)}\sqrt u .
$$
Para verlo se elige una edad algo menor por promedio. Se retira una losa de duración $u$ y se traslada la parte futura en $-n$. La lectura acortada ofrece la misma comparación para la losa original y un redibujo independiente. Por Efron y Stein y el control espacial con pérdidas logarítmicas, un defecto menor en potencia impediría la varianza grande.

**La contradicción.** En una familia de bandas se registra la primera fecha diádica a la que el defecto medio restringido cae por debajo de un nivel lineal. Se elige un solo índice por (1046), con una penalización por las longitudes de los dos lados de la banda. Si al ampliar algo la banda una longitud cambia apreciablemente se gana mucho en el cociente de fechas. Si ambas se mantienen estables se puede ensayar un gran cambio de precio con poco cambio adicional en la velocidad. En ambos casos la misma comparación entre ocho franjas por tramo da (1063), imposible. La ruta con el piso de 082 alcanza la misma contradicción a partir de un supuesto fallo de regularidad angular.


## Dos colas y una ventana espacial

Sea $q$ un precio interior. Tomemos como $Y$ la lectura de la recta desde $-qi$, corregida sumando $qy$ en el destino $y$. Incluimos el plano $B_T$ con $q=0$, $y=0$. Se puede tomar también el tránsito estacionario en la característica con la corrección del precio respecto de la partida determinista, o el premio de semilla con piso más $q(y-x)$ si $|y-x-Tv'(q)|\le A T^{2/3}$. Para $1\le z\le\epsilon T^{2/3}$, $d=zT^{1/3}$, las notas 140, 141 y 146 dan
$$
 \begin{aligned}
     -\log\mathbb P\{Y-Tv(q)\ge d\}&\asymp z^{3/2},\\
     -\log\mathbb P\{Y-Tv(q)\le-d\}&\asymp\min(z^3,d).
 \end{aligned}
$$
Aquí $\epsilon$ es pequeño fijo y $T$ grande, con constantes locales uniformes. Para el nivel acotado se usa el piso de la cola opuesta. En equilibrio las comparaciones también rigen a perfil inicial fijo fuera de una excepción de probabilidad arbitrariamente pequeña. En ese caso las constantes y los umbrales dependen del tamaño admitido para la excepción.

**La asimetría.** Un tramo de premio muy alto puede servir a la vez a todas las consultas de una ventana de cuatro coordenadas, como se ve en (1016). Para un premio muy bajo en una consulta hace falta que fallen muchos canales disjuntos. El coste cúbico se paga si $z\le T^{1/6}$. Pasado ese nivel, el silencio de la columna de llegada durante las últimas $C d$ unidades es más barato. En 146 se construyen canales con anchos variables para probar el techo en ambos regímenes.

**Una ventana entera.** En el plano, para $R\ge1$, la nota 147 da
$$
  -\log\mathbb P\left\{\max_{|y|\le R\sqrt z\,T^{2/3}}
                   h_y(T)\le Tv(0)-d\right\}\asymp Rz^3 .
$$
Aunque el silencio sigue siendo posible en un solo sitio, en esta ventana caben suficientes bandas verticales independientes. Dentro de cada una se puede volver al centro en cada corte incluso en ausencia de marcas. El coste cúbico subsiste para todo el rango indicado. Las comparaciones de colas prescinden de la identificación del paisaje y dejan abiertas las constantes exactas de los exponentes.

## Fluctuaciones según la pendiente

Para la entrada afín $h_i(0)=-ri$, escribimos $W_T(r;y)=h_y(T)+ry$. Un precio $r$ positivo favorece los desplazamientos a la derecha. En las pendientes interiores $|r|<r_*$ la dirección $c=c(r)$ satisface $g(c)=v(r)-rc$.

**Punto de partida en pendientes típicas.** Para Lebesgue casi toda pendiente interior $r$, con $n$ el entero más próximo a $cT$ y $p\ge1$ fijo, las notas 056 y 057 dan
$$
  \begin{aligned}
     \|W_T(r;y)-Tv(r)\|_p
              +\|H^+_{0,T}(y-n,y)-Tg(n/T)\|_p
                     &\le C_{r,p} T^{1/3},\\
     c_r T^{1/3}
         \le \operatorname{Var} F &\le C_r T^{2/3} .
  \end{aligned}
$$
Aquí $F$ es cualquiera de las dos lecturas, a tiempo real determinista suficientemente grande. Se admite también el tránsito en equilibrio $h_y(T)-h_{y-\lfloor cT\rfloor}(0)+r\lfloor cT\rfloor$ con centro $Tv(r)$. Este paso inicial se amplía en 109 a toda pendiente interior.

**Todas las pendientes interiores.** Sea $S_k^r=h_0-h_k-rk$ a una edad determinista desde la recta o en la ley minimizante de pendiente $r$. Para cada compacto de pendientes interiores hay constantes positivas tales que
$$
 \mathbb E\exp\left(\frac{a}{\sqrt n}\max_{0\le k\le n}|S_k^r|\right)
         \le C \qquad(n\ge1).
$$
En equilibrio $\mathbb P(\pm S_n^r\ge b\sqrt n)\ge d$ para cada signo y $n$ grande. El control superior de 085 y 086 utiliza un precio entre dos destinos y un cambio de los relojes en un tubo. El inferior de 087 usa la lectura inversa de la marca de cambio de ganador.

**Escalas adaptadas.** Escribamos $U(r,s)=c(r+s)-c(r-s)$. Hay $\kappa\ge1$ finito y $\alpha>0$ tales que para $0<s\le S$ pequeños
$$
 C^{-1}(s/S)^\kappa\le U(r,s)/U(r,S)\le C(s/S)^\alpha,\qquad
 v(r\pm s)-v(r)\mp s c(r)\asymp s U(r,s).
$$
Definamos $h_T$ por $T h_T^2 U(r,h_T)=1$ y $\sigma_T=1/h_T$. Por 088 y 089, para cada una de las tres lecturas anteriores y cualquier pendiente interior, incluso para semilla con $|n-cT|\le A\sigma_T^2$ a $A$ fijo,
$$
        \operatorname{Var} F\asymp\sigma_T^2,\qquad
        \sigma_T^3/T=U(r,h_T)/h_T.
$$
Todo límite subsecuencial con centro de tangente en unidades de $\sigma_T$ es no degenerado. Para la recta y la semilla el centro excede la media en orden $\sigma_T$ por 092. Para el tránsito es la media exacta. 
**Curvatura y exponentes.** La duplicación obtenida en 088 permitiría densidad nula, infinita u oscilante. Para descartarlo, 108 compara en una ventana de precios con un solo movimiento browniano. Una coordenada normal tiene efecto monótono en el origen ganador. Su contribución es estrictamente positiva y las restantes no pueden cancelarla. Se deduce en 109, localmente uniforme en el interior,
$$
       \sigma_T\sim(2v''(r)T)^{1/3},\qquad
       \operatorname{Var} F\asymp T^{2/3}.
$$
El piso para el tránsito vale incluso para la esperanza de la varianza condicionada en toda la entrada. La posición del origen extremo de las tres entradas libres de 092 tiene varianza de orden $T^{4/3}$.

## Perfiles locales y ruido de Poisson

**Desde el plano.** Escribamos $\psi(u)=\sup\{z\ge0:v(z)-v(0)\le u\}$. La convexidad estricta en pendientes interiores garantiza $\psi(u)\to0$ cuando $u\downarrow0$. En la evolución desde cero, el gradiente en una arista y el de una muestra de equilibrio de pendiente cero con los mismos relojes discrepan en primera media a lo sumo en $C\psi(T^{-1/2})$. Éste es también un control del error de la velocidad instantánea media.

Para un intervalo de enteros $J$ que contiene al origen, se pueden acoplar todos los incrementos $h_j(T+s)-B_T$ con los incrementos correspondientes en equilibrio, en $j\in J$ y simultáneamente para $0\le s\le b$, con probabilidad de fallo
$$
                         \le C(|J|+b)\,\psi(T^{-1/2}).
$$
Por (506) se aplica (185) en cero. Al usar además (794) se obtiene $\psi(T^{-1/2})\sim\sqrt{2/v''(0)}\,T^{-1/4}$.

**Dos extremos de semilla.** En ventanas espaciales $I,J$ alrededor de un origen y un destino en la vertical, y en ventanas temporales de duraciones $a,b$ en las dos puntas, las diferencias del núcleo se pueden representar como una suma de dos evoluciones de equilibrio independientes, con fallo a lo sumo $C(|I|+|J|+a+b)\psi(T^{-1/2})$. La evolución en el extremo inicial se lee hacia atrás y se le aplica a todas las columnas la transformación
$$
                     (\mathcal B f)_i=\max(f_{i-1},f_i+1,f_{i+1}).
$$
Esta corrección proviene del premio en la primera marca. La regla de crecimiento sigue actualizando una sola columna por vez. En ventanas fijas, tanto en el plano como en la semilla vertical, los incrementos se separan asintóticamente del valor central en el sentido de (254), uniforme en sus umbrales.

**Error de predicción.** Observemos un perfil de equilibrio de pendiente $r$ anclado en cero. Damos al predictor todas las alturas de los sitios $i\le0$ o $i\ge2n$, incluyendo las dos puntas. Si $V_n$ es el menor error cuadrático medio al predecir $h_n$ con cualquier función medible de esos datos, y $p_n$ la mejor probabilidad de acertar exactamente la altura,
$$
       \liminf_{n\to\infty}\frac{V_n}{\log n}\ge\frac{v(r)^2}{D},\qquad
       \limsup_{n\to\infty}p_n\sqrt{\log n}\le\sqrt{\frac{D}{2\pi}},
              \qquad D=|\partial v(r)|.
$$
La primera constante vale infinito si $D=0$. Además, para Lebesgue casi toda pendiente interior se tiene $V_n\ge c_r\sqrt n/\log^{3/2}(2+n)$ y $p_n\le C_{r,\epsilon} n^{-1/4+\epsilon}$. Quedan sin observar gradientes a ambos lados del sitio central.

**Desviaciones.** Para la recta y la semilla a pendiente típica, sea $F$ la lectura menos su centro de tangente y $B=T^{1/3}$. Para $T$ grande y $a\ge1$,
$$
 \begin{aligned}
     \mathbb P\{F>a B\}&\le C_r\exp\{-d_r\min(a^{3/2},aB)\},\\
     \mathbb P\{F<-a B\}&\le C_r\exp\{-d_r\min(a^3,aB)\}.
 \end{aligned}
$$
Para la segunda cola se abren corredores disjuntos en los tramos intermedios. La ausencia de marcas finales en el destino da el piso $d'_r e^{-C'_r aB}$ cuando $a$ es suficientemente grande y $aB\le\epsilon_r T$.

## El núcleo y los recorridos

**Discrepancias.** Con los mismos relojes, acoplemos los tres equilibrios de pendientes $-h,0,h$ para $h>0$ interior. Llamamos primera y segunda clase a las diferencias no negativas de gradientes entre los dos primeros y los dos últimos. En un mismo sitio la segunda clase va delante de la primera. El número esperado de adelantamientos de la segunda a la primera por columna y unidad de tiempo es exactamente
$$
                       2h\,[v(h)-v(0)].
$$
En el modelo bilateral dos unidades pueden moverse en sentidos opuestos al sonar un solo reloj. La fórmula (265) cuenta ese cruce una vez. La transformación $g_i=\max(h_i,h_{i-1}-1)$ produce una regla simétrica de pares de alturas. En los gradientes transformados una unidad, muestreada ponderando por la población local, da al menos $t/3$ pasos en media en un tiempo $t$. Esta movilidad admite retornos.

**Cuatro coordenadas.** Para Lebesgue casi toda pendiente interior $r$, sea $c=v'(r)$. Usamos las escalas de 061, con constantes según la pendiente,
$$
       B\asymp T^{1/3},\qquad h=1/B,\qquad
       R=B/h,\qquad Q=B/\delta ,
$$
donde $\delta$ es la mayor distancia a $r$ en el subnivel de altura $B/T$ del error de la tangente a $v$ en $r$. Se tiene $Q\le R$. En un mismo ambiente se pueden mover el origen y el destino de la semilla a lo largo de la característica, recortando hasta $T/8$ de tiempo en cada extremo y desplazando cada posición hasta una fracción fija de $Q$ en la transversal. Al restar la tangente a la forma y dividir por $B$, las interpolaciones de ese campo son ajustadas en el cubo de las cuatro coordenadas normalizadas. Se controlan en toda norma fija los módulos de Hölder de exponentes
$$
              \gamma<1/4\quad\text{en el tiempo},\qquad
              \zeta<1/2\quad\text{en el espacio}.
$$
Si se añade un piso cuadrático bilateral para el error de la tangente, $Q$ es comparable con $R$ y se admite $\gamma<1/3$. El primer par de exponentes no requiere ese piso.

**Geometría.** Para los resultados de 049 y 050 se recalculan las escalas anteriores con $B\asymp T^{1/3}L^2$, $h\asymp T^{-1/3}L$ y $L=\log(2+T)$ como en 047. En la caja resultante, todos los óptimos, incluidos los empates, se encuentran en una franja de radio $M Q$ alrededor de la recta de referencia. Para cada óptimo con posición $i(u)$, escribamos $\xi(u)=i(u)-cu$. Se tiene simultáneamente
$$
      |\xi(u)-\xi(w)|\le M R \left(\frac{1+|u-w|}T\right)^{1/2} .
$$
El factor aleatorio común $M$ tiene todas las normas fijas acotadas uniformemente en $T$ para esa pendiente.

También se acota la variación de orden $p>3/2$ del desplazamiento transversal dividido por $R$, y de orden $q>3$ del premio centrado acumulado dividido por $B$. Las sumas se pueden tomar sobre tramos elegidos por el ambiente. Las cotas incluyen caminos con retornos.

**Direcciones interiores.** Con las unidades $\sigma_T,\sigma_T^2$ de 088 hay ajuste conjunto en compactos y composición exacta para todo límite por 091. Para el plano, la recta y el equilibrio la desviación típica de cada origen extremo es comparable a $\sigma_T^2$ y todo límite en esa escala tiene densidad acotada por 092. Por 093 la geodésica límite es única casi seguramente para cada par prefijado de extremos.

## Pérdidas grandes y última marca

**Vertical.** Sea $G_T$ la altura del plano en cero o el premio de semilla entre cero y cero. En ambas lecturas, con $v_0=v(0)$ y $e_T=(T/\ell(T))^{2/3}$,
$$
 \begin{aligned}
  \log\mathbb E e^{-\lambda G_T}
        &=-T\min(\lambda v_0,1)+O(e_T) && (\lambda\ge0),\\
  \log\mathbb P(G_T\le v_0 T-x)
        &=-x/v_0+O(e_T) && (0\le x\le v_0T).
 \end{aligned}
$$
Si $x/e_T\to\infty$, al condicionar por este déficit, el tiempo desde la última marca de cero dividido por $x$ converge a $1/v_0$ en toda norma fija. Al pesar por $\exp(-\lambda G_T)$ con $\lambda>1/v_0$, la altura y el tiempo de la última marca quedan acotados en probabilidad. Su ley límite se expresa en términos de la primera vez que una actualización en cero superaría el nivel dado.

**Rectas.** Para una recta inicial de pendiente de gradiente $r\ge0$, la altura en cero es $W_T(r;0)$. Su presión negativa, con signo cambiado y $\lambda\ge0$, es
$$
 \lim_{T\to\infty}\frac{-\log\mathbb E e^{-\lambda W_T(r;0)}}T
  =\min\left\{1,\ \min_{0\le q\le r}
           \big[\lambda v(q)+1-e^{-\lambda(r-q)}\big]\right\}.
$$
Su transformada de (399) da la tasa $J_r$ para los déficits. La simetría espacial cubre las pendientes negativas.


**Semilla.** Para $F=H^+_{0,T}(0,n)$, $c=|n|/T\le1$, $I(c)=1-c+c\log c$ con extensión continua en cero, se tiene uniformemente en $w,\lambda\ge0$
$$
 \begin{aligned}
       -T^{-1}\log\mathbb P(F\le wT)
            &=\inf_{r\ge0} J_r(w+rc)+o(1),\\
       -T^{-1}\log\mathbb E e^{-\lambda F}
            &=\min\{\lambda g(c), I(c)\}+o(1).
 \end{aligned}
$$
Para $0<c<1$ la tasa de la primera línea es $I(c)$ en un intervalo inicial de alturas dado por (412). La segunda línea usa el piso cero en el fallo de acceso. En compactos de $(0,1)$, hay un único precio $\lambda_T$ que iguala las masas de acceso y de fallo bajo el peso exponencial. Se tiene $\lambda_T=I(c)/g(c)+o(1)$. Al inclinar con $\lambda=\lambda_T+z/T$ la probabilidad de acceso es $(1+e^{zg(c)})^{-1}+o(1)$ para $z$ acotado. Se precisa el centro a tiempo finito porque $T(\lambda_T-I(c)/g(c))\to\infty$.
