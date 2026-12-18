# 01 · Relojes y forma de crecimiento

## 1. El premio de una lista

En cada sitio de $\mathbb Z$ corre un proceso de Poisson de tasa uno en tiempo real. Los procesos son independientes. Llamamos marca al par formado por un sitio y una fecha en que sonó su reloj. Con probabilidad uno las fechas de todas las marcas son distintas. Una marca de $i$ cambia sólo la altura en $i$, por la regla
$$
             h_i\longleftarrow\max(h_i+1,h_{i-1},h_{i+1}).
 \tag{1.1}
$$
Trabajamos con la ley de esos relojes, salvo cambio explícito. Toda entrada aleatoria, incluida la familia conjunta de entradas que se comparan en los mismos relojes, es independiente de los relojes posteriores a la fecha inicial. El caso principal es el plano $h_i(0)=0$ y la variable es $B_T=h_0(T)$ para $T>0$ determinista.

Una **lista** desde $(x,a)$ hasta $(y,b)$ usa marcas en $(a,b]$ en orden creciente de tiempo. Al usar una marca se pasa de la posición actual al sitio de la marca, a distancia a lo sumo uno. Se cobra uno por permanecer, cero por saltar. Entre marcas usadas la posición se mantiene, aun si suena un reloj. El regreso a un sitio usa el mismo reloj. La trayectoria es continua por la derecha. Escribimos $H_{a,b}(x,y)$ para el máximo premio, con $-\infty$ si no hay lista. La lista vacía conecta una posición consigo misma. Llamamos geodésica a una lista óptima cuando hay conexión. El núcleo $H$ parte de una semilla de altura cero en $x$ y $-\infty$ en los demás sitios. El piso en $H^+=\max(0,H)$ se aplicará sólo en la lectura.

Para un destino dado y un intervalo de largo $t$, sea $L_t$ el máximo número de marcas usadas en una lista que llega al destino, con partida libre. Por conteo de las últimas $m$ marcas,
$$
 \mathbb P(L_t\ge m)\le 3^{m-1}t^m/m!,\qquad
             \|L_t\|_p\le C_p(1+t),\quad m,p\ge1.
 \tag{1.2}
$$
En la primera cota $m$ es entero. Hay a lo sumo $3^{m-1}$ palabras de sitios, pues el último está fijado. Cada palabra tiene número esperado de realizaciones $t^m/m!$, volumen del símplex de fechas. En efecto el conteo en una caja con $k$ sitios tiene ley Poisson de media $kt$ y, dado el conteo, los puntos son uniformes independientes. El momento factorial de orden $m$ es $(kt)^m$, también cuando varios lugares de la palabra piden el mismo sitio. La cota para una partida dada y destino libre admite un factor tres adicional. Se obtienen las normas sumando la cola desde $6\mathrm e(1+t)$.

Esto construye el proceso en la recta. Para una ventana acotada de tiempos basta trabajar con intervalos mayores de extremos enteros y prolongar sin usar marcas. Desde cada punta el número de sitios y marcas que pueden intervenir es finito. Agotar cajas donde se prohíbe salir da estabilización exacta, simultáneamente para las elecciones anteriores. Por la última marca, la evolución de un perfil $f$ de $a$ a $b$ es (1.1), y por corte en cualquier fecha intermedia $s$,
$$
 \begin{aligned}
     h_y(b)&=\max_x\{f_x+H_{a,b}(x,y)\},\\
     H_{a,b}(x,y)&=\max_z\{H_{a,s}(x,z)+H_{s,b}(z,y)\}.
 \end{aligned}
 \tag{1.3}
$$
Una marca en el corte pertenece al tramo que termina allí. El acceso desde una punta es un intervalo. Hacia adelante el frente derecho avanza al sonar el sitio inmediatamente exterior. Hacia atrás se amplía el intervalo cuando suena su propio extremo, incluida la primera ampliación en que el único sitio da acceso a ambos vecinos. En cada sentido, para cada lado el alcance marginal en un intervalo fijo es Poisson de media $t$ por las esperas sucesivas, sin hipótesis de independencia entre los lados.

**Orden.** Dos trayectorias que invierten su orden se encuentran. En efecto, en una marca todas las que saltan llegan a un único sitio y los saltos son unitarios. Al intercambiar las continuaciones desde un encuentro se conserva la suma de premios. En particular, si $x\le x'$ e $y\le y'$,
$$
          H(x,y)+H(x',y')\ge H(x,y')+H(x',y).
 \tag{1.4}
$$
Aquí se omite un intervalo temporal común. El mínimo y el máximo puntuales de dos trayectorias pueden realizarse conservando la suma, por intercambios sucesivos. Para iguales puntas, o con un perfil inicial común y llegada común, si ambas eran óptimas las dos nuevas lo son. En los destinos de altura finita, los orígenes extremos óptimos de un mismo perfil son no decrecientes con el destino, por el mismo intercambio. Todo esto admite empates.

## 2. Tres herramientas de los relojes

Sea $\omega$ la configuración y $d\lambda$ la medida de conteo por longitud. Para $F$ medible no negativa,
$$
 \mathbb E\sum_{z\in\omega} F(z,\omega\setminus\{z\})=
                 \int \mathbb E F(z,\omega)\,d\lambda(z).
 \tag{1.5}
$$
Al restringir la suma a una caja y fijar su exterior la identidad se obtiene separando uno de los puntos uniformes, pues el factor de elección $k$ convierte la probabilidad del conteo $k$ en la del conteo $k-1$ multiplicada por el volumen. Se agotan cajas. Para integrandos que usan sólo el pasado estricto a la fecha de $z$, borrar el punto no cambia su evaluación. Es la regla de compensación, disponible también al recorrer el tiempo a la inversa con el correspondiente pasado de la exploración.

Las funciones crecientes por inclusión de marcas están asociadas. Para dos acotadas basta condicionar en los conteos de particiones finitas que generan la configuración en el límite. Las esperanzas condicionales crecen con los conteos por el acoplamiento que añade puntos uniformes. La asociación para variables independientes se prueba condicionando sucesivamente y usando en una variable que las diferencias entre dos copias tienen el mismo signo para ambas funciones. Se pasa al límite en segunda media. Esto da también la desigualdad en sentido contrario para una función creciente y otra decreciente.

En una fecha de parada para la información revelada por los relojes, los incrementos posteriores, en tiempos relativos, tienen la ley de partida y son independientes de esa información. Para una parada acotada se redondea hacia arriba a la malla diádica y se usa independencia en fechas fijas. En todo conjunto finito de sitios la continuidad por la derecha de los conteos da el límite. Se localiza para paradas finitas, también en un recorrido inverso, usando en éste la convención de revelar la marca al alcanzarla. Ninguna de estas reglas permite reiniciar un reloj en una fecha seleccionada usando el futuro.

## 3. Velocidad desde una recta

Para $r\in\mathbb R$ tomamos $h_i^r(0)=-ri$. Llamaremos precio a $r$, que es la media del gradiente $\eta_i=h_{i-1}-h_i$. Sean
$$
 W_t(r;y)=h_y^r(t)+ry=\max_x\{H_{0,t}(x,y)+r(y-x)\},\qquad
 m_r(t)=\mathbb E W_t(r;0).
$$
La ley del campo $W$ es estacionaria en el espacio. El aumento en una marca de $i$ es $a_i=\max(1,\eta_i,-\eta_{i+1})$. Por compensación $m'_r(t)=\mathbb E a_i(t)$, con derivada continua por (1.2) y ausencia de marcas en fechas deterministas. Afirmamos
$$
 1\le m'_r(t)\le C(1+|r|),\qquad
      \mathbb E|\eta_0^r(t)|\le C+|r|,\qquad t\ge0 .
 \tag{1.6}
$$

La transformación del par de gradientes es
$$
 (u,v)\longmapsto (\min(u-1,0,u+v),\ \max(v+1,u+v,0)).
$$
Preserva el orden coordenado y la suma. Por comparación con el mínimo y el máximo coordenados de dos pares, contrae en sentido amplio la distancia en norma uno. Para dos evoluciones en los mismos relojes con ley conjunta de gradientes estacionaria en espacio, resulta
$$
     \mathbb E|\eta_0(t)-\xi_0(t)|\le\mathbb E|\eta_0(0)-\xi_0(0)|.
 \tag{1.7}
$$
En efecto las dos marcas que afectan la coordenada cero contribuyen en la compensación, por traslación, con el cambio esperado de la distancia total en un par. Basta primer momento inicial finito. Para verlo se fijan los valores iniciales en el origen a cero y se acotan las oscilaciones iniciales por sumas de gradientes absolutos en el intervalo que determina (1.2), independiente de la entrada. Así los primeros momentos de las coordenadas pertinentes se acotan en intervalos acotados.

En el plano, $\mathbb E|\eta_0^0(u)|\le 2m'_0(u)$ porque el gradiente tiene media cero. Por $m_0(s)\le C(1+s)$ y promediando sobre $0\le u\le t+1$ hay un $u$ con $\mathbb E|\eta_0^0(u)|+\mathbb E|\eta_0^0(u+t)|\le C$. Aplicar (1.7) durante $t$ desde los gradientes planos y los de edad $u$ da la cota uniforme para el plano. Una segunda aplicación a la recta y al plano prueba (1.6).

Elegir el origen de una oferta ganadora en el último tramo, prolongándola óptimamente en el primero independiente, da superaditividad de $m_r$. Por (1.6) y división en tramos iguales con resto no negativo existe
$$
 v(r)=\lim_{t\to\infty}m_r(t)/t=\sup_{t>0}m_r(t)/t,\qquad
       g(c)=\inf_{r\in\mathbb R}\{v(r)-rc\}.
 \tag{1.8}
$$
La función $v$ es par por reflexión, convexa por el máximo y de constante Lipschitz uno por las dos fronteras de Poisson, cuyo máximo dividido por $t$ converge a uno en primera media. Quedarse, alcanzar el extremo favorable y sumar (1.2) desde $(3\mathrm e+\epsilon)t$ dan
$$
 \max(1,|r|)\le v(r)\le v(0)+|r|,\qquad v(0)\le 3\mathrm e<9 .
$$
Así $g$ es par, cóncava, semicontinua superiormente, con $0\le g\le g(0)=v(0)$ en $[-1,1]$ y $-\infty$ fuera. Es continua hasta los extremos por concavidad y semicontinuidad. En cada compacto interior los ínfimos se alcanzan en un compacto por coercividad y $g$ es Lipschitz. Las rectas de apoyo de $v$ dan $v(r)=\max_{|c|\le1}(g(c)+rc)$. Escribimos $G(t,x)=t g(x/t)$ para $t>0$.

## 4. Exploración desde el destino

**Lema 1.** Para $a=(1+|r|)^{-1}$, $t>0$ y $|\theta|\le1$,
$$
 \log\mathbb E\exp\{\theta a(W_t(r;0)-m_r(t))\}
                       \le C\theta^2t .
 \tag{1.9}
$$

Sea $X_i(s)=a h_i^r(s)$ y $m(s)=a m_r(s)$. Para un vector $A$ finito en un soporte finito no vacío y $-\infty$ fuera, pongamos $V_s(A)=\mathbb E\max_i(A_i+X_i(s))$. Retroceder por una marca de $i$ transforma $A$ en $R_i A$, que suma $a$ en $i$ y eleva los dos vecinos por máximo con el valor **anterior** de $A_i$. Es la transpuesta de (1.1) para el máximo de sumas en esas unidades. Sólo cuentan las marcas del soporte actual. La respuesta a una marca insertada al final de los $s$ primeros instantes satisface
$$
 \begin{aligned}
 0\le p_i&=V_s(R_i A)-V_s(A)\le m'(s),\\
             \partial_s V_s(A)&=\sum_i p_i=\mathcal G V_s(A).
 \end{aligned}
$$
La primera cota usa que el aumento del máximo está entre cero y el aumento en $i$ de la entrada al máximo. La segunda identidad usa compensación en el soporte fijo y continuidad en media. $\mathcal G$ denota el generador de la exploración inversa.

Ponemos $b_s=(e^{\theta m'(s)}-1)/(\theta m'(s))$ con valor uno en cero. Por convexidad en el intervalo $[0,m'(s)]$,
$$
    \mathcal G e^{\theta V_s(A)}
      =e^{\theta V_s(A)}\sum_i(e^{\theta p_i}-1)
      \le b_s\,\partial_s e^{\theta V_s(A)} .
$$
La desigualdad vale con ambos signos de $\theta$. Con $D(s)=\int_0^s b_w^{-1}dw$ recorramos las marcas de $t$ a cero desde $A(0)$ igual a cero sólo en el destino cero. Si $A(u)$ es el vector tras recorrer $u$, entonces
$$
           \exp\{\theta V_{D^{-1}(t-u)}(A(u))\}
$$
tiene deriva no positiva porque la derivada del tiempo interno es $-b_{D^{-1}(t-u)}$. Se puede parar tras un número fijo de marcas del soporte, que acota las posiciones y los valores finitos. Se retira la parada por (1.2) y Fatou. El valor final es $e^{\theta a W_t(r;0)}$ y el inicial es $e^{\theta m(D^{-1}(t))}$. Como $m'$ está acotada uniformemente, $|D^{-1}(t)-t|\le C|\theta|t$. Queda probado (1.9).

**Sesgo.** Para $0<\theta\le1$ la suma
$$
 Z(t)=\sum_n\mathbb E\exp\{\theta a(H_{0,t}(-n,0)+rn)\}
$$
es submultiplicativa por (1.3), imponiendo valor cero a la exponencial de $-\infty$ y acotando cada máximo de exponenciales por la suma. Los dos intervalos son independientes. Por tanto $Z(t)^k\ge Z(kt)\ge\exp(\theta a m_r(kt))$ y $Z(t)\ge\exp(\theta atv(r))$. Para $t\ge1$ la parte $|n|>Dt$ está acotada por $\mathbb E[(1+2L_t)e^{L_t}\mathbf1_{\{L_t>Dt\}}]\le e^{-t}$ tomando $D$ grande fijo en (1.2). El resto está acotado por $(1+2Dt)\exp\{\theta a m_r(t)+C\theta^2t\}$. Tomando $\theta$ un múltiplo pequeño de $\sqrt{\log(\mathrm e+t)/t}$ y luego usando (1.9) con la elección de Chernoff $|\theta|=\min(1,d z/t)$, resulta para $t\ge1$ y $z\ge0$
$$
 \begin{aligned}
   0\le a(tv(r)-m_r(t))&\le C\sqrt{t\log(\mathrm e+t)},\\
   \mathbb P\{a|W_t(r;0)-tv(r)|>z\}
                     &\le C(1+t)^C e^{-d\min(z^2/t,z)} .
 \end{aligned}
 \tag{1.10}
$$
En la segunda línea para $z$ mayor que el doble del techo del sesgo basta estimar alrededor de la media al nivel $z/2$. Para el exceso positivo respecto a la forma el prefactor se reemplaza por uno, también si $0<t<1$.

## 5. De una recta a dos puntos

**Proposición 2.** Para cada compacto $J\subset(-1,1)$, $t\ge1$, $n/t\in J$ y $0\le z\le t$,
$$
       \mathbb P\{|H_{0,t}(0,n)-tg(n/t)|>z\}
                  \le C_J(1+t)^{C_J} e^{-d_J z^2/t}.
 \tag{1.11}
$$
La falta de acceso cuenta como fallo. El exceso se controla con el precio de apoyo en (1.10). El defecto requiere construir una conexión. El obstáculo es que al variar el precio la partida ganadora puede saltar sobre el punto pedido. Usaremos dos ofertas ganadoras que encierran un desplazamiento intermedio y prolongaremos sólo una de ellas.

Traslademos la partida a $x_0=-n$ y el destino a cero. Denotemos por $T$ el tiempo total y fijemos
$$
       L=\sqrt{\log(\mathrm e+T)+u},\qquad 0\le u\le bT .
$$
Tomaremos una constante absoluta grande $C_0$, luego $b>0$ pequeño según $J,C_0$ y $T$ grande para que $T>1.10 C_0^2 L^2$. En las duraciones $t=T,0.99T,0.99^2T,\ldots$ hasta la primera $\le 1.10 C_0^2 L^2$ inclusive, mostraremos con fallo total $\le Ce^{-u}$ que, simultáneamente para $|y-x_0|\le t$,
$$
          H_{0,t}(x_0,y)\ge G(t-C_0L\sqrt t,y-x_0).
 \tag{1.12}
$$
Al tiempo más corto, $t>1.089 C_0^2 L^2$ y el lado derecho, si es finito, exige $|y-x_0|\le0.047t$ y es menor que $0.43t$. Basta llegar monótonamente antes de $t/4$ y luego cobrar por lo menos $t/2$ en la columna de llegada desde $t/4$. Por las colas de Poisson se paga $\le Ce^{-dt}$ por columna, suficiente tras la unión.

Para cada paso restante, en la losa final de duración $\tau=t/100$ con $h=t-\tau$, sea $W(r)=\max_q(H_{h,t}(y-q,y)+rq)$. Pedimos
$$
       |W(r)-\tau v(r)|\le e v(r),\qquad
               e=K L\sqrt\tau,\qquad r\in\mathbb R.
 \tag{1.13}
$$
Elegir primero $K$ grande, luego $C_0\ge 5000K$ asegura $e\le\tau/100$. Al dividir por $1+|r|$ cada oferta finita es $(1-|\lambda|)H+\lambda q$ con $\lambda=r/(1+|r|)$ y constante Lipschitz $\le 2L_\tau$. El límite $v(r)/(1+|r|)$ es Lipschitz absoluto en $\lambda$ por paso al límite en las medias normalizadas y (1.2). Además vale al menos $1/2$. Bajo $L_\tau\le DT$, basta una malla en $(-1,1)$ a distancia a lo sumo $T^{-2}$ de todo punto de $[-1,1]$ y la prueba al nivel $e/4$ en las unidades divididas. Por (1.2) y (1.10), con $D,K$ grandes la unión sobre malla, destinos y niveles cuesta $\le Ce^{-u}$. Sólo se han usado intervalos y puntos de prueba deterministas.

Sean $A=\tau+e$, $B=h-C_0L\sqrt h$ y $m=y-x_0$. Se verifica
$$
      A\le B\le100A,\qquad C_0L(\sqrt t-\sqrt h)\ge(1+2B/A)e .
$$
Para la primera desigualdad basta $t>1.10 C_0^2L^2$, para la segunda $1-\sqrt{0.99}>1/200$. Si el lado derecho de (1.12) es finito, $|m|\le t-C_0L\sqrt t$. Por tanto $A+B-|m|\ge2e(1+B/A)$ y
$$
                         q_*=\frac{A m}{A+B},\qquad |q_*|\le\tau-e .
$$
Los extremos de los desplazamientos accesibles en la losa final encierran a $q_*$ por (1.13) al dividir por $|r|$ en ambos infinitos. El máximo de finitas funciones afines $W(r)-rq_*$ alcanza, pues, su mínimo. Allí dos ganadores $q_1,q_2$ satisfacen $q_1\le q_*\le q_2$, con igualdad permitida. Para el ganador $q$ más próximo a $q_*$,
$$
       z_*=q_*+(A/B)(q_*-q)=(A/B)(m-q)\in[q_1,q_2].
$$
Por (1.13) a todo precio, $G(A,q_i)\ge H_{h,t}(y-q_i,y)=W(r)-r q_i$ para $i=1,2$. Por concavidad $G(A,z_*)\ge W(r)-rz_*$. Esto implica $|m-q|\le B$, de modo que podemos aplicar (1.12) al tiempo $h$ y destino $y-q$. La concatenación da
$$
 \begin{aligned}
 H_{0,t}(x_0,y)&\ge W(r)-rq+(B/A)G(A,z_*)\\
              &\ge (1+B/A)W(r)-rm\\
              &\ge [t-C_0L\sqrt h-(1+2B/A)e]v(r)-rm\\
              &\ge G(t-C_0L\sqrt t,m).
 \end{aligned}
$$
Así se completa la inducción. Para $n/T\in J$, tomando $b$ pequeño la pérdida del lado derecho de (1.12) a tiempo $T$ respecto de $G(T,n)$ es $\le C_J L\sqrt T$ por Lipschitz en un compacto interior ampliado. Elegir $u=d_J z^2/T-\log(\mathrm e+T)$ cuando sea positivo y usar la cota uno en caso contrario da (1.11), ajustando constantes para $T$ acotado. Con $H^+$ se deduce además convergencia de $H^+/T$ a la forma en toda norma finita por (1.2).
