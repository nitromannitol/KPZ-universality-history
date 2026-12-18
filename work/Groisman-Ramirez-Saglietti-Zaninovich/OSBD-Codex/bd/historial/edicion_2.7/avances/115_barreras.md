# 115 · Dos perfiles y barreras de signos opuestos

15 de diciembre de 2026, versión 1. Para dos campos independientes $A,R$ que cumplen las hipótesis de 113 v1 §§1–2 usaremos 114 v1 §§1–4 para comparar una operación de duración pequeña. Se desarrolla revisiones/comparacion_paisaje.md v1 §§4–5 y la prueba de ../avances/auditoria_kpz/prueba/71_barreras.md. Las decisiones sólo usan una malla finita. No se condiciona en el itinerario seguido.

## 1. Primera y segunda columna

Sea $0<d<1$ la duración. En coordenadas espaciales originales, fijamos
$$
 \begin{gathered}
  \ell=d^{2/3},\qquad Q=\ell^{-1/100},\qquad q=Q\ell,\qquad
        \alpha=Q\sqrt\ell,\\
  L=Q,\qquad M=L^2,\qquad x_0=-q\lceil L/q\rceil.
 \end{gathered}
 \tag{842}
$$
Sólo interesa $d$ suficientemente pequeño, en particular $Q\ge64$. Decimos que un error es rápido si para todo $p\ge1$ es de módulo $\le C_p\ell^p$.

Para $P=A$ o $R$ y $Y=P_d\beta$ en unidades originales, sea $z$ de medida de Lebesgue, independiente del núcleo y de la entrada browniana $\beta$ de varianza dos por unidad. Consideramos las presentaciones directa $(h,h')=(z+\beta,z+Y)$ e inversa $(h,h')=(-z-Y,-z-\beta)$. Restringimos por $|h(x_0)|\le M$ y dividimos por $2M$. El cambio de variable $w=h(x_0)$ a núcleo y entrada fijos da $w$ uniforme en $[-M,M]$ independiente de ambos, y
$$
 \begin{array}{ll}
 + &(h,h')=(w+\beta-\beta(x_0),\ w+Y-\beta(x_0)),\\
 - &(h,h')=(w-Y+Y(x_0),\ w-\beta+Y(x_0)).
 \end{array}
 \tag{843}
$$
En ambas presentaciones $h'-h=Y-\beta$. Los incrementos de cada columna tienen ley browniana por (829) y escala. El recorte siempre es en la primera columna presentada, incluso en la orientación inversa.

Dividimos $[x_0,-x_0]$ en $N=2\lceil L/q\rceil$ celdas de longitud $q$, y cada celda en $\lceil q/\ell^6\rceil$ partes iguales. Hay $N=O(\ell^{-1})$ celdas y $H=O(\ell^{-6-1/100})$ puntos de malla. Se empieza en la primera columna con $w$. En cada extremo izquierdo, conocido el valor de la columna actual, se puede optar por una de tres operaciones.
* Detenerse.
* Leer los valores de la malla de esa columna en la celda actual y continuar en ella.
* Saltar la celda y obtener sólo el valor de la otra columna en su extremo derecho. Se continúa en esta última.

La regla es boreliana en el historial ya revelado y los datos fijos. Al terminar las celdas se detiene. Para toda regla común, la distancia en variación total de las leyes del historial en la orientación directa de $A$ y la inversa de $R$ es rápida, uniformemente en la regla.

## 2. Prueba del lema de lectura

Comparamos ambas leyes con un solo mecanismo. En cada lectura sin cambio se entregan incrementos brownianos de varianza dos por unidad de espacio. En cada salto de primera a segunda columna se entrega un incremento de ley $\rho$ de (837) multiplicado por $\sqrt\ell$, y en cada salto contrario se usa $\check\rho$ con el mismo factor. Condicionalmente a la instrucción se toma un sorteo nuevo independiente del pasado. Todos los niveles absolutos se reconstruyen por sumas desde el mismo dato inicial $w$.

En cada presentación aplicamos (830) sobre la malla completa dividida por $\ell$ con $D=\sqrt Q/8$. Reemplazamos $Y$ en los puntos de malla por $\beta$ más la corriente localizada multiplicada por $\sqrt\ell=d^{1/3}$. Hacemos el reemplazo también en $Y(x_0)$ en la presentación inversa manteniendo $w$ fijo. El coste en variación total para el historial es $\le C_j H D^{-j}$ para cualquier $j$, pues en el éxito simultáneo las decisiones y las lecturas coinciden.

En el experimento localizado agrupamos en una operación toda visita a la columna que usa $Y$. Incluye el salto de entrada desde $a_0-q$ a $a_0$, la lectura de la malla de esa columna entre $a_0$ y $b_0$ y el salto de retorno de $b_0$ a $b_0+q$. Se omite el salto de entrada en la visita inicial inversa, que empieza en $a_0=x_0$. Se omite el retorno si se detiene en $b_0$. Es posible $a_0=b_0$, aun en la visita inicial. Las lecturas sin cambio en la columna que usa $\beta$ se mantienen como operaciones de una celda.

Para $a_0,b_0$ fijos, los datos relativos de la visita en unidades de $\sqrt\ell$ son precisamente la terna de (837) para $a=a_0/\ell$, $b=b_0/\ell$ y su submalla, proyectando si falta un salto. En la orientación inversa se toman los tres negativos, pues la visita se hace a la primera columna en vez de la segunda. El vector central de referencia es simétrico. Por tanto (837) da como producto de referencia el del mecanismo descrito, en ambas orientaciones. En particular, una visita inversa inicial con salto inmediato de retorno entrega sólo el negativo del tercer escalar.

Para un itinerario prefijado los datos relativos localizados de operaciones diferentes son independientes. Una visita usa incrementos de entrada dentro de $[a_0-q,b_0+q]$. Cuando falta un salto puede necesitar la prolongación de longitud $\ell D$ del tramo central hacia ese lado, donde ya no hay otra operación. Las visitas usan auxiliares con centros en $[a_0,b_0]$. Los incrementos anteriores terminan a más tardar en $a_0-q$ y los posteriores empiezan en $b_0+q$. Los demás centros distan al menos $2q$ de este grupo. Así las partes de ruido browniano son disjuntas salvo extremos y los grupos de auxiliares son conjuntamente independientes por (830), ya que $2\ell D<2q$. Las constantes de (843) desaparecen al reconstruir por diferencias.

Para incluir las decisiones, fijemos un historial numérico anterior a una visita. Para cada final posible de la visita restringimos la medida de la terna por los indicadores de las decisiones que llevan a ese final. En particular el retorno se decide antes de ver su incremento. Restringir y reconstruir el historial no aumenta el error de (837). Al sumar sobre los finales resulta un núcleo de probabilidad para cada prefijo. En efecto todos los finales posibles pueden leerse en un solo experimento localizado en la malla común y sus alternativas lo particionan. En el mecanismo de referencia también se pueden generar de antemano los incrementos para las distintas opciones.

Para comprobar que la iteración de estos núcleos da la ley del historial, se fija un itinerario. Antes de imponer las decisiones, su ley de datos relativos se factoriza por la independencia anterior. Al imponerlas mediante sus indicadores se obtiene exactamente la integral iterada de las medidas restringidas. Se suma luego sobre itinerarios. No se divide por la probabilidad de una decisión. Hay a lo sumo $2(N+1)$ finales por inicio y $N+2$ operaciones agrupadas completando con pasos inertes. Por contracción de la norma de medidas al aplicar núcleos de probabilidad, el coste al comparar las dos orientaciones está acotado por
$$
         C_j\big[H D^{-j}+(N+2)^2(1+H)Q^{-j}\big] .
 \tag{844}
$$
Es rápido, como se quería.

## 3. Dos barreras y dos contactos próximos

Sean $f,-g$ semicontinuas superiores con valores reales o $-\infty$, cada una finita en algún punto y sólo activas en $[-L/2,L/2]$. Sean $a,b,u,v$ independientes uniformes en cuatro intervalos fijos acotados de longitud positiva, independientes de los perfiles y los núcleos. Escribimos
$$
  f_a(x)=f(x-a),\quad g_b(x)=g(x-b),\quad F=f_a+u,\quad G=g_b+v .
$$
Con las probabilidades normalizadas de (843) a barreras fijas, sea
$$
 K^\pm_{d,M}(P;F,G)=2M\,\mathbb P_\pm\{h\ge F,\ h'\le G\}.
$$
Denotamos por $\mathbb E_*$ la media en los cuatro desplazamientos. Demostraremos
$$
  \mathbb E_*|K^+_{d,M}(A;F,G)-K^-_{d,M}(R;F,G)|
                          \le C\ell^{9/5}=C d^{6/5}.
 \tag{845}
$$
La cota es uniforme en las formas $f,-g$, incluso dependientes de $d$. Se admite condicionamiento en formas aleatorias independientes de los desplazamientos, del browniano y de la losa cuando las lecturas son medibles, en particular para funciones continuas restringidas a compactos o listas de espigas.

Para $x$ fijo y $J_x=[x,x+2q]$ sean $S_x=\sup_{J_x}f_a$, $I_x=\inf_{J_x}g_b$. Consideremos dos condiciones sobre la misma primera columna
$$
 \begin{array}{lll}
     E_x:& S_x>-\infty,\quad&
       h(y)-h(x)\ge f_a(y)-S_x-4\alpha\quad\text{para todo }y,\\
     F_x:& I_x<\infty,\quad&
       h(y)-h(x)\le g_b(y)-I_x+4\alpha\quad\text{para todo }y .
 \end{array}
$$
Para todo $p>1$,
$$
 \begin{aligned}
   \mathbb E_a\mathbb P_\pm(E_x),\quad \mathbb E_b\mathbb P_\pm(F_x)
                 &\le C_p\alpha^2(1+L/\alpha^2)^{1/p},\\
    \mathbb E_{a,b}\mathbb P_\pm(E_x\cap F_x)
                 &\le C_p\alpha^4(1+L/\alpha^2)^{2/p}.
 \end{aligned}
 \tag{846}
$$
En efecto, al promediar en $a$ usamos estacionariedad de los incrementos y Fubini para integrar en $z=x-a$ sobre un intervalo de longitud fija con un mismo browniano $\beta$ en las coordenadas de $f$. Para cada $z$ la oscilación desde $z$ en $J_z$ es $\le\alpha$ salvo probabilidad rápida por $\alpha/\sqrt q=\sqrt Q$. Si vale $E_x$ con esa oscilación, un máximo de $f$ en $J_z$ da un punto de $f-\beta$ a distancia vertical $\le5\alpha$ del máximo global. La condición da el techo $S_x-\beta(z)+4\alpha$ y el punto da un piso $S_x-\beta(z)-\alpha$.

Cubrimos $[-L/2,L/2]$ por celdas cerradas de longitud $\alpha^2$, completando las de los extremos. Para cada celda $I$ tomamos una función que vale $6\alpha$ sobre ella, baja linealmente a cero en sus dos vecinas y vale cero fuera de esas tres celdas $I^+$. Al sustraerla de $\beta$, reanclando en cero, si $I$ contenía un punto a distancia vertical $\le5\alpha$ del máximo, todo nuevo máximo de la diferencia se encuentra en $I^+$. El cambio $\psi$ en $\beta$ verifica $\int(\psi')^2=72$. Su densidad de traslación es
$$
       \exp\left\{\tfrac12\int\psi'\,d\beta
                           -\tfrac14\int(\psi')^2\right\}
$$
por las densidades de los incrementos en los tramos afines, partiendo en cero si hace falta. Los puentes no cambian. La norma $p$ de la densidad es $e^{18(p-1)}$.

Por Hölder, la probabilidad de tal punto en $I$ se acota por $C_p\mathbb P(Z_0\in I^+)^{1-1/p}$, siendo $Z_0$ el primer máximo de $f-\beta$ sin cambio. Es medible por comparación de máximos en compactos. Por solapamiento acotado y Hölder en la suma, el número medio de esas celdas es $\le C_p(1+L/\alpha^2)^{1/p}$. Por cada una, los $z$ para los que $J_z$ la toca ocupan longitud $\le\alpha^2+2q\le3\alpha^2$. Esto prueba la primera cota para $E_x$, incluyendo la excepción de oscilación, y la de $F_x$ es igual por negación.

A $a,b$ fijos las dos condiciones son monótonas en sentidos opuestos en los incrementos independientes de las dos ramas brownianas orientadas desde $x$ hacia afuera. En una lista finita la probabilidad conjunta está acotada por el producto de las probabilidades, por comparación con una copia independiente en una coordenada e inducción. Para las barreras dadas se pueden ensayar las condiciones en una familia numerable. Para cada intervalo cerrado de mallas cada vez más finas en el compacto de interés, tomamos un máximo de $f_a$ y otro de $-g_b$ si son finitos allí. Todo punto activo se aproxima por puntos de exigencia al menos igual para su barrera. Por continuidad de $h$ basta la unión numerable de esas listas. Los supremos sobre intervalos trasladados son medibles por semicontinuidad. Promediando en $a,b$ independientes resulta la segunda cota de (846).

## 4. Decisión leyendo una sola columna en cada celda

Salvo probabilidad rápida, en cada par de celdas consecutivas la oscilación conjunta de las dos columnas es a lo sumo $\alpha$, y en cada subintervalo de malla la de cada columna es $\le\ell^2$. Para las dos oscilaciones individuales en un par pedimos $\alpha/4$, usando las colas de un máximo browniano. La diferencia de las dos columnas en la punta izquierda tiene normas $\le C_p\sqrt\ell$ por 113 §2, de modo que exigir módulo $\le\alpha/2$ allí cuesta una probabilidad rápida de fallo. En los subintervalos se usa $\ell^2/\sqrt{\ell^6}=\ell^{-1}$. Se unen estas excepciones sobre la malla determinista antes de tomar decisiones.

La prueba de malla exige en cada subintervalo cerrado que $h$ en su punta izquierda domine el supremo de $F$ y $h'$ allí no supere el ínfimo de $G$. En el buen suceso esto cambia los dos umbrales globales de $u,v$ respecto del evento continuo a lo sumo en $\ell^2$. Por las densidades acotadas, el coste medio de la diferencia simétrica es $\le C\ell^2$ más el error rápido, sin multiplicar por la cantidad de puntos.

Al llegar al extremo izquierdo $x$ de una celda, sea $w_x$ el valor observado de la columna actual. Decimos que la primera prueba es segura en una celda si $w_x>\sup F+2\alpha$ allí. La segunda es segura si $w_x<\inf G-2\alpha$. Las pruebas inactivas y las de una celda ficticia después del final son seguras. Se usa la regla siguiente.
* Si la prueba de la otra columna en la celda siguiente es segura, se lee la columna actual en la presente y se comprueba su prueba de malla. Si falla se rechaza. En éxito se sigue en la misma columna.
* En caso contrario se exige seguridad de la columna actual en la celda presente y en la siguiente. Si falta, se rechaza. Si se cumple, se salta la celda presente, cambiando de columna.
* Se acepta al final si no hubo rechazo.

La columna omitida en la celda actual ya quedó certificada por la operación anterior, o por vacío al comenzar, pues los soportes trasladados dejan celdas vacías en ambos extremos para $d$ pequeño. Las buenas oscilaciones convierten cada certificado en cumplimiento de la prueba de malla correspondiente. Luego en ese suceso la aceptación implica el evento de malla.

Si se cumplen las restricciones continuas y de malla con buenas oscilaciones, sólo puede haber rechazo en la segunda operación. La falta de seguridad de ambas pruebas en $J_x$ implica que $S_x,I_x$ son finitos y
$$
       I_x+v-2\alpha\le w_x\le S_x+u+2\alpha,\qquad
                           |w_x-h(x)|\le\alpha.
$$
Evaluando además en un máximo de $F$ y un mínimo de $G$ en $J_x$, se obtiene
$$
 \begin{aligned}
      h(x)-S_x-3\alpha&\le u\le h(x)-S_x+\alpha,\\
      h(x)-I_x-\alpha&\le v\le h(x)-I_x+3\alpha .
 \end{aligned}
$$
Por $h\ge F$ y $h\le G+\alpha$ sobre los respectivos soportes resultan $E_x,F_x$. Estas condiciones y los intervalos que encierran a $u,v$ se formulan dados $a,b,h$ sin usar la segunda columna ni el itinerario. Por independencia de $u,v$ y (846) el coste medio por celda es $\le C_p\alpha^6(1+L/\alpha^2)^{2/p}$.

Comparamos las probabilidades de aceptación por (844) a barreras fijas. Sumando los errores medios de las dos orientaciones y restituyendo la masa $2M$ resulta para el lado izquierdo de (845)
$$
        C_p M\big[\ell^2+N\alpha^6(1+L/\alpha^2)^{2/p}\big]
                              +\text{error rápido}.
$$
A $p=50$, el primer exponente es $1.98$ y el segundo al menos $1.88$, pues $L/\alpha^2\le\ell^{-1}$. Ambos superan $9/5$, lo que prueba (845).
