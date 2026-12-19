# Lectura adaptativa de dos barreras en una losa

Este lema compara dos evoluciones vistas en equilibrio. Es condicional a las hipótesis de [interfaces](interfaces.md). El promedio horizontal independiente de las dos barreras es parte del enunciado.

## 1. Escalas y ley de integración

Sean $P_\delta$ y $\bar P_\delta$ dos núcleos independientes de la entrada. Para cada uno se supone que
$$
    r=\delta^{2/3},\qquad
    (x,y)\longmapsto r^{-1/2}P_\delta(rx;ry)
$$
satisface (Est), (Recorte), (Tubos), con constantes uniformes para $0<\delta<1$ y lo mismo para la barra. No se requiere que sus leyes reescaladas sean constantes en $\delta$. Usaremos
$$
  \epsilon=1/100,\quad q=r^{1-\epsilon},\quad
  \alpha=q^{1/2-\epsilon},\quad L=r^{-\epsilon},
  \qquad M=L^2 .
$$
En particular $Q=q/r=r^{-\epsilon}$. Trabajamos para $r$ suficientemente pequeño, de modo que $Q\ge64$. Sea $\mu$ la medida sobre funciones continuas obtenida con $h=z+\beta$, $\beta$ browniano bilateral de varianza 2 por unidad y $dz$ Lebesgue. Para cualquier $x_0$ se puede escribir
$$
                   h(x)=z+\beta(x)-\beta(x_0),\qquad dz,
$$
por el cambio de variable vertical a incrementos fijos. En adelante $x_0=-q\lceil L/q\rceil$. La medida $\mu_M$ conserva sólo $|h(x_0)|\le M$. Bajo $\mu_M/(2M)$, el valor inicial observado es uniforme e independiente de los incrementos.

Sean $f$ semicontinua superior con valores en $[-\infty,\infty)$ y $g$ semicontinua inferior con valores en $(-\infty,\infty]$. Son finitas cada una en al menos un punto y se las extiende por $-\infty,+\infty$ fuera de $[-L/2,L/2]$. Pueden depender de $\delta$. Escribimos
$$
            F(x)=f(x-a)+u,\qquad G(x)=g(x-b)+v
$$
donde $a,b,u,v$ son cuatro uniformes independientes en intervalos fijos acotados de longitud positiva. Se denota por $\mathbb E_*$ ese promedio. Sean
$$
       K(P_\delta;F,G)=
       \int\mathbf1_{\{h\ge F\}}\,\mathbb P\{P_\delta h\le G\}\,\mu_M(dh).
$$
Las salidas se toman en versión continua con (Est). Entonces
$$
 \boxed{\displaystyle
      \mathbb E_*|K(P_\delta;F,G)-K(\bar P_\delta;F,G)|
                   \le C r^{9/5}.}
 \tag{Barreras}
$$
La constante puede depender de los cuatro intervalos y de las cotas uniformes, y es independiente de las dos funciones. La conclusión se mantiene al condicionar en barreras aleatorias (hipógrafos de $f,-g$ cerrados aleatorios medibles) conjuntamente independientes de la losa y de la entrada, antes de sortear las cuatro traslaciones.

## 2. Una cota para los casi máximos de un browniano con un perfil arbitrario

Para $x$ fijo escribamos $J_x=[x,x+2q]$, $f_a(y)=f(y-a)$. Consideremos el evento en los incrementos brownianos
$$
 E_x(f,a)=
 \left\{\beta(y)-\beta(x)\ge f_a(y)-\sup_{J_x} f_a-C_0\alpha
              \quad\text{para todo }y\right\},
$$
declarado vacío si $\sup_{J_x} f_a=-\infty$. Para todo $p>1$ fijo,
$$
      \mathbb E_a\mathbb P(E_x(f,a))
           \le C_{p,C_0}\alpha^2(1+L/\alpha^2)^{1/p}.
 \tag{Lugar}
$$
La misma cota vale para la desigualdad opuesta con $g_b$, ínfimo y $+C_0\alpha$.

En efecto, al trasladar $a$ se puede evaluar todo sobre un solo browniano en las coordenadas de $f$, pues sus incrementos son estacionarios. El punto de referencia pasa a ser $z=x-a$ y el intervalo pasa a $J_z$. Salvo un error menor que cualquier potencia de $r$ para cada $z$, la oscilación del browniano desde $z$ en $J_z$ es a lo sumo $\alpha$, por la cola gaussiana y $\alpha/\sqrt q=q^{-\epsilon}$. En el evento, en un punto de máximo de $f$ en $J_z$ el valor de $f-\beta$ difiere de su máximo global en a lo sumo $(C_0+1)\alpha$. Esto resulta restando la desigualdad del evento y usando la oscilación en ese punto.

Partimos $[-L/2,L/2]$ en celdas de una malla de lado $d=\alpha^2$, usando celdas enteras también en los extremos. Para una celda $I$ que contiene un punto a tal distancia vertical del máximo, levantamos $f-\beta$ en $I$ en $(C_0+2)\alpha$, con transición lineal a cero en las dos celdas contiguas y cero fuera de la terna $I^+$. Para realizarlo por un cambio del browniano se quita a la función de cambio su valor en el ancla, una constante sin efecto en los máximos. La integral del cuadrado de la derivada es $\le 2(C_0+2)^2$. Bajo el cambio, todo punto de máximo pertenece a $I^+$. Por la fórmula gaussiana en los intervalos de derivada constante, la densidad de la ley cambiada tiene norma $p$ acotada por una constante que sólo depende de $C_0,p$. Por Hölder,
$$
 \mathbb P\{I\text{ contiene un casi máximo}\}
 \le C_{p,C_0}\mathbb P\{Z\in I^+\}^{1-1/p},
$$
donde $Z$ es el primer punto de máximo global de la función original. Los máximos existen por semicontinuidad y soporte compacto. Se pueden elegir mediblemente, por ejemplo comparando máximos en subintervalos cerrados. Por solapamiento acotado, la esperanza del número de celdas así seleccionadas es $\le C_{p,C_0}(1+L/d)^{1/p}$. Para cada una, la longitud de los $z$ tales que $J_z$ la toca es $\le d+2q\le3d$. Integrando y agregando la excepción gaussiana queda (Lugar).

Para dos barreras fijas e $x$ fijo, el evento de $f$ es creciente y el análogo de $g$ es decreciente en el campo centrado $\beta(y)-\beta(x)$. Ambas ramas se escriben como sumas de incrementos independientes orientados hacia fuera de $x$. La desigualdad de Harris da la cota del producto para la intersección. Para pasar de listas finitas a las condiciones para todo $y$, en cada intervalo cerrado de una malla que refina se puede tomar un maximizador determinista del perfil correspondiente ($f_a$ o $-g_b$), siempre que su máximo sea finito. La unión de esas listas basta por continuidad del browniano. Tras integrar las dos traslaciones horizontales independientes el producto se acota por
$$
                  C_p\alpha^4(1+L/\alpha^2)^{2/p}.
 \tag{Opuestos}
$$
No se requiere independencia entre las dos formas de las barreras antes del promedio.

## 3. Lecturas secuenciales que dejan un hueco al cambiar

Partimos $[x_0,-x_0]$ en $N=2\lceil L/q\rceil$ celdas cerradas $[x_j,x_{j+1}]$ de longitud $q$. Los soportes de las dos barreras trasladadas quedan en el interior, con más de dos celdas vacías en cada extremo. Usamos una malla determinista con los extremos de cada celda y $\lceil q/r^{10}\rceil$ subintervalos iguales en ella. Sea $H$ el número total de puntos. Tanto $N$ como $H$ están acotados por potencias de $r^{-1}$.

Al comenzar en $x_0$ se conoce $h(x_0)$ bajo $\mu_M/(2M)$ y el tipo de lectura es la entrada. Al llegar a $x_j$ se conoce la altura en el tipo actual, entrada $h$ o salida $h'=P_\delta h$. Usando sólo el historial y las barreras ya fijadas se puede terminar, leer el tipo actual en toda la malla de la celda y conservar el tipo, u omitir la celda y leer sólo el tipo opuesto en $x_{j+1}$, cambiando a él. El historial de cualquier algoritmo de este tipo, para las dos leyes, tiene distancia en variación total menor que toda potencia positiva de $r$, uniformemente en las barreras y las reglas comunes.

**Prueba.** Podemos trabajar con la salida localizada en toda la malla a radio $D=\sqrt Q/8$ en unidades naturales. Se añade el valor vertical correcto sumando la corriente localizada al valor de entrada en cada punto. El costo de sustituir todas las salidas simultáneamente es $\le C_jH D^{-j}$ por (Tubos). Como $D$ es una potencia positiva de $1/r$ salvo constante, basta tomar $j$ arbitrariamente grande.

En la versión localizada se empieza en modo entrada. Mientras se lea la entrada se pueden suministrar los incrementos brownianos independientes celda a celda. Supongamos que en $a_0-q$ se decide un cambio a salida. Para volver a entrada después de la lectura hasta $b_0$, hará falta el valor $h(b_0+q)$. Si se termina la lectura en salida, se puede agregar ese dato ficticio al final, usando de ser necesario una celda suplementaria. Para $b_0$ prefijado, los datos desde $h(a_0-q)$ hasta esa vuelta se describen por (Trozo) de [interfaces §4](interfaces.md), con coordenadas divididas por $r$, alturas divididas por $\sqrt r$ y la lista de puntos de malla de $[a_0,b_0]$. En particular se incluye $a_0=b_0$ si se vuelve de inmediato. La regla de terminación en $b_0$ sólo exige restringir esa ley a un conjunto medible determinado por la historia anterior, el primer escalar y las observaciones hasta $b_0$. No requiere la ley del último escalar condicionada en una trayectoria puntual. Al sumar las restricciones sobre a lo sumo $N+1$ valores de $b_0$, (TV) da una diferencia en variación total a lo sumo
$$
                 C_j (N+1)(1+H)Q^{-j}
$$
en el paso completo de salida, para cada historial anterior común.

Justificamos aquí la utilización de las leyes sin condicionamiento del trozo. Para un inicio y un final deterministas, las variables de (Trozo) se calculan con los incrementos brownianos internos a $[a_0-q,b_0+q]$ y los datos auxiliares de los puntos de $[a_0,b_0]$. El historial con el que se inicia el trozo sólo usa incrementos hasta $a_0-q$ y datos auxiliares de puntos a la izquierda o en $a_0-2q$. Los datos posteriores usan incrementos a partir de $b_0+q$ y auxiliares en $[b_0+2q,\infty)$ si se vuelve a salida. Las separaciones entre los centros de las familias auxiliares son mayores que $2rD$. Los intervalos de incrementos brownianos pueden compartir extremos y tienen interiores disjuntos. Para cualquier lista prefijada de tramos se tiene la independencia conjunta de los grupos de incrementos y auxiliares, y los valores absolutos se reconstruyen a partir de las alturas ya observadas. Los eventos de inicio y fin se leen en los prefijos correspondientes. De manera equivalente, para cada itinerario prefijado la ley restringida es el producto de las leyes de esos tramos con los indicadores de las decisiones sucesivas. Por tanto las transiciones recién descritas generan la ley del algoritmo incluso para elecciones adaptativas. Las transiciones de finalización de un trozo suman masa uno porque son restricciones compatibles de la misma lista localizada completa, con regreso forzado al final si hace falta.

Hay a lo sumo $N+1$ pasos si se cuentan las lecturas de entrada por celda y se agrupan las excursiones a la salida. Se permite añadir pasos inertes tras terminar. El telescopio de núcleos de probabilidad en variación total cuesta a lo sumo $(N+1)$ veces el error máximo por paso. Se elige $j$ después de fijar la potencia requerida. Así se evita un factor exponencial en el número de decisiones.

## 4. Prueba del evento de las dos barreras

Consideramos primero las alturas reales de entrada y salida. Se cumplen simultáneamente, salvo probabilidad menor que toda potencia de $r$ en la ley normalizada, las siguientes condiciones.

1. En cada par de celdas consecutivas la oscilación conjunta de ambas alturas es a lo sumo $\alpha$. En particular $|h(y)-h'(y)|\le\alpha$ en el dominio.
2. Dentro de cada subintervalo de malla la oscilación de cada una por separado es a lo sumo $r^3$.

En efecto, las oscilaciones por separado son brownianas. Se pueden exigir $\alpha/4$ en la primera condición, pues $\alpha/\sqrt q$ crece como una potencia de $1/r$. En cada extremo de celda la diferencia tiene normas de cada orden $m$ acotadas por $C_m\sqrt r$ por (Recorte), y $\alpha/\sqrt r$ también crece como una potencia de $1/r$. Se usa la unión sobre los puntos y la desigualdad triangular.

En cada subintervalo cerrado se reemplaza la prueba de $h\ge F$ por la del valor de $h$ en el extremo izquierdo contra el supremo de $F$ en ese subintervalo. Se hace lo mismo con $h'\le G$ y el ínfimo de $G$. Para el suceso completo de todas las pruebas, la probabilidad de desacuerdo con el evento continuo, promediada también en $u,v$, es $\le C r^3$ más la excepción anterior. En efecto los dos umbrales globales para $u$ y $v$ varían en a lo sumo $r^3$ cada uno. No se paga aquí el número de subintervalos.

Decimos que la prueba de entrada en una celda es segura desde la altura conocida $z_j$ si $z_j>\sup F+2\alpha$ en esa celda. La prueba de salida es segura desde ella si $z_j<\inf G-2\alpha$. Las pruebas en celdas vacías se consideran seguras. El algoritmo es el siguiente.

* La celda siguiente a la última se considera vacía. Si la prueba del **otro** tipo en la celda siguiente es segura desde $z_j$, leer el tipo actual en la malla de la celda presente y verificar su prueba allí. Rechazar si falla. En otro caso conservar el tipo y avanzar.
* Si aquélla no es segura, exigir que la prueba del tipo **actual** sea segura desde $z_j$ en las dos celdas, presente y siguiente. Si lo es, omitir la celda presente, cambiar al otro tipo en el borde derecho y avanzar. Si alguna de las dos condiciones de seguridad falla, rechazar sin hacer la lectura.
* Aceptar al completar el recorrido sin rechazo.

Al llegar a cada celda la prueba del otro tipo en ella ya ha sido certificada por seguridad, inicialmente por vacío. En la primera opción se certifica la del otro tipo para la siguiente, en la segunda la del tipo que se abandona para ambas. Por la primera condición de oscilación cada certificación es válida para las pruebas de malla. Por inducción no hay aceptaciones falsas bajo esa condición frente al evento de malla.

Resta un rechazo por falta de seguridad cuando son verdaderos tanto el evento de malla como el continuo. Para $x=x_j$, $J=J_x$, se tienen necesariamente
$$
        z_j\le\sup_J F+2\alpha,\qquad
        z_j\ge\inf_J G-2\alpha .
$$
En efecto una prueba de cada tipo no era segura en al menos una de esas celdas. En las buenas oscilaciones, $|h(x)-z_j|\le\alpha$. Por la verdad de las restricciones continuas se cumplen $h(y)\ge F(y)$ y $h(y)\le G(y)+\alpha$ en los soportes respectivos. Por tanto concurren las dos condiciones de §2 para los incrementos centrados en $x$, con $C_0=4$. Además, fijados $h,a,b$, las dos traslaciones verticales están restringidas por
$$
 \begin{aligned}
 h(x)-\sup_J f_a-3\alpha&\le u\le h(x)-\sup_J f_a+\alpha,\\
 h(x)-\inf_J g_b-\alpha&\le v\le h(x)-\inf_J g_b+3\alpha .
 \end{aligned}
$$
Para los extremos derechos o izquierdos provenientes de la verdad del suceso se usa la oscilación conjunta en $J$ en un punto de máximo o mínimo de la barrera. Ambos extremos de barrera son finitos si hubo tal rechazo. Las condiciones de §2 ya no usan $u,v$ ni la salida. En consecuencia el costo promedio de este rechazo en una celda, independientemente del tipo leído allí, es a lo sumo
$$
                  C_p\alpha^6(1+L/\alpha^2)^{2/p}
$$
por (Opuestos) y las longitudes de los dos intervalos verticales. La unión es sólo sobre las $N$ celdas.

Por §3 los dos algoritmos de lectura tienen probabilidades de aceptación que difieren menos que toda potencia de $r$. Se suman sus errores medios frente a los eventos buscados y se recupera la masa $2M$. El costo, con $p=100$, es
$$
  C M\big[r^3+N\alpha^6(1+L/\alpha^2)^{2/p}\big]
              +O(r^3)\le C r^{9/5}.
$$
En efecto $N=O(r^{-1})$, $\alpha=r^{0.4851}$ y el segundo exponente es $2.9106-1-0.02-0.019604>1.8$. Se concluye (Barreras). En unidades temporales la cota es $O(\delta^{6/5})$.
