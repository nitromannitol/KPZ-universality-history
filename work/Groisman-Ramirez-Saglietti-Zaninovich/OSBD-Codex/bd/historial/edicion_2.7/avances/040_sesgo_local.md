# 040 · Del sesgo de la semilla al acoplamiento local

14 de diciembre de 2026, versión 1. BD bilateral lateral en la recta de enteros con relojes ordinarios de tasa uno. Se desarrolla la adenda de la revisión de 037. Usamos 001 v2 §§1 y 4, 002 v2 §1, 003b v2 §2, 007 v2 §§1–3, 015 v2 §2, 017 v2 §1, 022 v1 §1, 028 v2 §2, 032 v1, 033 v2 §1 y 038 v1 §1. El argumento sólo requiere una cota del error medio en una banda. Se obtiene una estimación en la vertical aun cuando no se conoce (168).

## 1. Una estimación por variación

Sea $K(i,j)$ el núcleo $H_{0,t}(i,j)$ o su traspuesta $H_{0,t}(j,i)$, con $-\infty$ en inaccesibilidad y $K^+=\max(0,K)$ sólo en la lectura. Para un perfil $f$ finito en cada sitio, de gradientes estacionarios en espacio con media $p$, independiente de la losa, escribimos
$$
                  G_j=\max_i(f_i+K(i,j)).
$$
Supongamos $c_0\in\partial v(p)$ y que para $|d-c_0 t|\le W$, $d=j-x$, con $W\ge8$, $W=O(t)$, $D\ge1$,
$$
 \begin{aligned}
      \mathbb E(G_j-f_x)&\le t v(p)-p d+D,\\
      \mathbb E K^+(x,j)&\ge t v(p)-p d-D,\\
      \mathbb P\{K(x,j)=-\infty\}&\le C e^{-b t}.
 \end{aligned}
 \tag{239}
$$
Suponemos además segundas normas $\le C(1+t)$ de $G_j-f_x$ y $K^+(x,j)$ en la banda. Entonces si $|j-x-c_0 t|\le W/2$,
$$
     \mathbb E\left|G_{j-1}-G_j-
                       (K^+(x,j-1)-K^+(x,j))\right|\le C' D/W .
 \tag{240}
$$

Fijemos $x$ y recorramos la banda entera de destinos $[b_1,b_2]$. En el evento de acceso a todos, el exceso
$$
        E_j=G_j-f_x-K(x,j)
              =\max_i\{f_i-f_x+K(i,j)-K(x,j)\}
$$
es no negativo. La parte del máximo con $i\le x$ es no creciente en $j$ y la de $i\ge x$ no decreciente. En efecto el cruce que demuestra la desigualdad de Monge asegura también el acceso de las dos rutas intercambiadas cuando las iniciales existen, en ambas orientaciones del núcleo. Los dos máximos incluyen el origen $x$, como en 028 §2. La sucesión primero no crece y después no decrece, con variación total a lo sumo $E_{b_1}+E_{b_2}$. Por (239) su esperanza en el buen evento es a lo sumo $4D+C'e^{-b't}$. Para verlo se reemplaza $K$ por $K^+$ en los bordes y se quita el indicador por Cauchy y los segundos momentos. El aporte al lado izquierdo de (240) en el fallo, sumado sobre todas las aristas de la banda, también es exponencial. Así la suma sobre $b_1<j\le b_2$ de las esperanzas de (240) es a lo sumo $C D$.

Llamemos $L^+(d),L^-(d)$ a las esperanzas de las partes positiva y negativa de $K^+(x,j-1)-K^+(x,j)-(G_{j-1}-G_j)$. Sólo dependen del desplazamiento por traslación conjunta. A $j$ fijo, dos desplazamientos $d<d'$ corresponden a $x=j-d>x'=j-d'$. Por cruce en caso de los cuatro accesos,
$$
         K(x',j-1)-K(x',j)\ge K(x,j-1)-K(x,j).
$$
Como se resta la misma diferencia de $G$, se tiene $L^+(d)\le L^+(d')+C e^{-b't}$ y $L^-(d')\le L^-(d)+C e^{-b't}$. El error se acota de nuevo por Cauchy. Por tanto para una arista central se promedia la parte positiva hacia la derecha en desplazamientos y la negativa hacia la izquierda, con al menos $c W$ términos en cada promedio. La cota de variación total da (240).

## 2. Las entradas admitidas

En la orientación directa se puede usar como $f$ una recta de pendiente $p$, su versión redondeada con fase uniforme o una altura con gradientes de equilibrio $\nu^p$, con $p$ en un compacto interior. En la recta la primera cota de (239) sigue de $m_p(t)\le tv(p)$. El redondeo sólo cuesta una constante que se absorbe aumentando $D$. En equilibrio se tiene igualdad con error cero por estacionariedad. En la traspuesta usamos $f=\mathcal B f^0$ con gradientes de $f^0$ de ley $\nu^p$. Por (220), $G=\mathcal B\widehat f^0(t)$ donde la evolución interior es la ordinaria en los relojes invertidos. Las correcciones $\mathcal B f^0-f^0$ son las actividades, de media $v(p)$ al inicio y al final. Por tanto se cancelan en la media de $G_j-f_x$. Los gradientes de esa entrada transformada son estacionarios para las actualizaciones traspuestas y tienen media $p$. En todos estos casos las segundas normas crudas se siguen del cono, los momentos de las actividades y los de los gradientes, como en 022 §1.

En particular si dos entradas admitidas para la misma orientación y pendiente se usan con los mismos relojes, la distancia de primera media entre sus gradientes finales en cualquier arista es a lo sumo $2 C' D/W$. Se interpone la lectura de semilla de (240) con un desplazamiento entero más próximo a $c_0t$. Se permite cualquier acoplamiento inicial independiente de los relojes con las marginales indicadas. La comparación sólo usa la estacionariedad espacial de cada una por separado.

## 3. Dos elecciones del coste y del ancho

Fijemos $r$ en un compacto interior, $c\in\partial v(r)$ y $T$ grande. Escribamos $\rho(u)=v(r+u)-v(r)-cu$. Para un coste $B_0\ge1$ con $B_0/T$ pequeño, sea $\delta_0$ la mayor de las dos longitudes positivas que resuelven $\rho(\pm u)=B_0/T$ y $Q_0=B_0/\delta_0$. Esas raíces existen y tienden uniformemente a cero si $B_0/T\to0$. En efecto una tangencia a $v$ en dos pendientes interiores distintas contradiría la unicidad de pendiente de $g$ en el punto de apoyo interior por 003b. Los pares de apoyo en el compacto tienen direcciones en un compacto de $\mathcal I$, por 002 y el orden de los apoyos. La positividad uniforme del error en ambos lados a distancia pequeña fija sigue por compacidad del grafo de apoyo, y se usa la convexidad. Por la propiedad Lipschitz, $\delta_0\ge B_0/(2T)$, luego $Q_0\le2T$. Por convexidad se tiene también
$$
     0\le v(r)-r(c+s)-g(c+s)=\sup_u\{s u-\rho(u)\}
                         \le \delta_0 |s|,\qquad |s|\le Q_0/T .
 \tag{241}
$$
Para $|u|\ge\delta_0$ el cociente $\rho(u)/|u|$ vale al menos $Q_0/T$, y para $|u|\le\delta_0$ se usa $\rho(u)\ge0$.

En las dos situaciones siguientes se obtiene (239) para $t=T,T/2$ con $D=C B_0$ y $W=\epsilon_0 Q_0$, $\epsilon_0>0$ fija suficientemente pequeña según el compacto. En la orientación directa $p=r,c_0=c$, y en la traspuesta $p=-r,c_0=-c$ por paridad. Se elige $\epsilon_0$ de forma que las direcciones de toda la banda sigan en un compacto de $\mathcal I$, lo que da el acceso con error exponencial.

**Sin hipótesis de rugosidad.** Se toma $B_0=\sqrt T$. La cota inferior de media se sigue de (241) con $|s|\le2\epsilon_0 Q_0/T$ y de (84), que permite un coste adicional $C\sqrt t$.

**Con (188).** Se toma $B_0=B$ de 033, de modo que $\delta_0=\delta$ y $Q_0=Q$. A $t=T$ se aplica (190) y a $t=T/2$ las escalas recalculadas con el mismo $M$ cumplen $h'\ge h$, $B/2\le B'\le B$ para tiempos grandes. La condición de masa de (188) se conserva. Si $B'\le\sqrt t$, el nivel $B'/t$ está entre $B/T$ y $2B/T$ y por convexidad $\delta'\le2\delta$, $Q'\ge Q/4$. Basta (190) en la nueva escala con $W\le Q/256$. Si $B'>\sqrt t$ se usa (241) y (84) pues $\sqrt t\le B$.

Por consiguiente para dos de las entradas directas de §2 con igual pendiente y gradientes resultantes $\eta(t),\xi(t)$, y también para las dos entradas traspuestas en su propia orientación,
$$
             \mathbb E|\eta_j(t)-\xi_j(t)|\le C\delta_0
                           \qquad (t=T,T/2).
 \tag{242}
$$
La cota para una de ellas comparada con el gradiente de semilla rige en la mitad central de la banda. Para $r=c=0$ la primera elección da en particular para la entrada plana y una de equilibrio con los mismos relojes
$$
 \begin{aligned}
  \mathbb E|\eta_0^{\rm plano}(T)-\eta_0^{\rm eq}(T)|
          +\left|\frac d{dT}\mathbb E B_T-v(0)\right|
         &\le C\,\psi(T^{-1/2}),\\
             \psi(u)&=\sup\{z\ge0:v(z)-v(0)\le u\}.
 \end{aligned}
 \tag{243}
$$
Se usa la dependencia Lipschitz de la actividad en los dos gradientes locales y la identidad de compensación de 001. Esto da una tasa en términos de la forma, aun sin un módulo de potencia determinado. Por ejemplo un piso $v(z)-v(0)\ge b|z|^\gamma$ local daría $O(T^{-1/(2\gamma)})$.

## 4. Acoplamiento independiente de las dos ventanas

Tomemos $|y_0-x_0-cT|\le1$ e intervalos de enteros $I,J$ centrados o anclados en $x_0,y_0$ con $|x-x_0|,|y-y_0|\le\epsilon_0 Q_0/8$. En ambos regímenes de §3 se puede realizar (224), con las mismas leyes independientes de las diferencias de los dos perfiles, con probabilidad de fallo
$$
                           \le C (|I|+|J|)\delta_0 .
 \tag{244}
$$
Para ello se usan primero los comparadores directo y traspuesto de equilibrio de §2 en la losa entera, desde sus respectivos extremos, con entradas independientes de los relojes. A continuación se reinicia cada evolución a tiempo medio en el sentido correspondiente con una entrada fresca de su ley, independiente de todo lo demás. Los comparadores reiniciados usan las dos mitades disjuntas y por tanto sus gradientes finales son independientes, con las leyes de $g$ y $\mathcal B f$ de (224). En cada orientación, la entrada vieja a tiempo medio y la nueva son conjuntamente independientes de su propia continuación, y tienen las mismas marginales. Por (242) a media duración y por (240) a duración completa el coste en primera media de comparar en una arista el núcleo con el perfil reiniciado es $\le C\delta_0$.

Para cada arista final en $J$, la diferencia de las dos lecturas vecinas del núcleo es monótona en el origen en $I$ si todas las parejas son accesibles. Basta comparar los dos orígenes extremos con el mismo gradiente reiniciado. Análogamente bastan los dos destinos extremos para cada arista de $I$ en la traspuesta. Todos los gradientes comparados son enteros. Se aplica unión sobre esas aristas y se absorbe el fallo de acceso a la caja entera por $\delta_0\ge1/(2T)$. Cuando coinciden los incrementos, telescopar desde $(x_0,y_0)$ da (224). Se prueba así (244).

Para $r=c=0$ y $|I|+|J|=o(1/\psi(T^{-1/2}))$ se obtiene esta separación con probabilidad tendiente a uno **sin (168)**. Para las pendientes cubiertas por (188) se suprime el coste de los precios más alejados de (221). Sigue sin afirmarse independencia respecto del valor central. En el caso $c_*>0$, $\psi(T^{-1/2})\le T^{-1/2}/c_*$ por la pendiente lateral de $v$ en cero. Si se dan controles adicionales del sesgo en la banda, (239)–(240) permiten aprovecharlos directamente.
