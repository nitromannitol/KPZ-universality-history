# Reducción de una familia de máximos a un par de perfiles

**13 de diciembre de 2026.** En cada cambio de franja queremos información sobre varios máximos con el mismo núcleo aleatorio en su interior. Usaremos la coincidencia de incrementos de [84] para comparar funciones de distribución conjuntas. Si esa coincidencia falla, conservamos un control de las medias condicionales.

## 1. Variables de un cambio interior

Usamos [83]–[84] con $\eta$ como en [84, (7)], una lista de $D\le H^{1/100}$ pares y los dominios de [83, (7)]. Condicionemos en las dos bandas exteriores, con los perfiles $F_i,G_i$, los valores $b_i$ y los conjuntos $E_i$ de [84, §1]. Sea $T$ uno de $\widetilde Q_{n,d},B_{n,d}$ independiente de estos datos, en el cuadrado $I^2$. Pongamos
$$
 \begin{split}
     X_i(T)&=\max_{u,v\in I}\{F_i(u)+T(u,v)+G_i(v)\},\\
     Z_i(T)&=(X_i(T)-b_i)/s_d .
 \end{split}                                                       \tag{1}
$$
Usaremos $\mathbb E_Q,\Pr_Q$ y $\mathbb E_B,\Pr_B$ para los promedios y probabilidades condicionales con la opción real y la browniana. Para cualquier dato exterior,
$$
                     |\mathbb E_Q Z_i-\mathbb E_B Z_i|
                                                   \le H^{-200}.  \tag{2}
$$
En efecto $|I|/w_d=2 L^{40}(m/d)^{2/3}\le H^2$. Se aplica [83, (2)] al par de perfiles correspondientes a $i$, dividiendo por $s_d$ y mandando el umbral a $-\infty$ en [29, (1)]. La sustracción de $b_i$ es idéntica en ambos casos.

Probaremos que en un evento $\mathcal O$ de los datos exteriores con excepción arbitraria, para ambas opciones
$$
        \Pr_T\{\max_i|Z_i|>L^4\}=O_A(H^{-A})\quad(A>0),           \tag{3}
$$
donde $\Pr_T$ designa la probabilidad en la franja interior. Además, en $\mathcal O\cap\mathcal C$ con $\mathcal C$ de [84, (1)], se tiene
$$
    \sup_{t\in\mathbb R^D}
       |\Pr_Q\{Z_i\le t_i\ \forall i\}
                   -\Pr_B\{Z_i\le t_i\ \forall i\}|\le H^{-80}. \tag{4}
$$
Las excepciones en (3) se pagan bajo las leyes originales de la franja central, sin condicionar en un máximo obtenido al componerla con el exterior.
## 2. Incrementos en la escala de la pieza

Tomamos para $\mathcal O$ el evento
$$
     |F_i(u)-F_i(v)|\le C Ls_d
         \qquad(i\le D,\ u,v\in I,\ |u-v|\le w_d).               \tag{5}
$$
Para verlo, sea $v_0$ el desplazamiento del corte antes de las últimas $d$ filas de una trayectoria óptima de $F_i(v)$. La pendiente de la banda entera es comparable. Por [74, (4)] y [83, (6)],
$$
       |v_0-v|\le C L^{1/2}w_d+2 L^{40}w_m\,d/n
                                       \le C'L^{1/2}w_d.
$$
Se usó $L^{40}H^{-1/3+1/32}=o(1)$. La diferencia entre las dos terminaciones desde $v_0$ hacia $v,u$ es $\le C Ls_d$ por [74, (1)–(2)] en la misma tangente, pues $L^{1/2}d^{-1/3}=o(1)$ y ambas pérdidas cuadráticas están acotadas por $C Ls_d$. Al conservar el prefijo esto acota $F_i(v)-F_i(u)$ por arriba. Se intercambian los puntos para el otro sentido. Todo el argumento usa sólo las filas del prefijo y estimaciones simultáneas. Se obtiene (5) salvo excepción arbitraria.

En $\mathcal O$, si $F_*$ es cualquier función continua que en cada celda $J$ tiene los incrementos de un $F_i$ fijo en esa celda, entonces para $F=F_*$ o cualquier $F_i$ se tiene
$$
        |F(u)-F(v)|\le C' L s_d(1+|u-v|/w_d).                    \tag{6}
$$
Basta subdividir primero en intervalos de longitud $\le w_d$. Cada uno toca en longitud positiva a lo sumo dos celdas, pues el único posible resto corto es terminal. Los extremos comunes se pueden usar desde ambos lados por continuidad.

Para cada opción de $T$, salvo excepción arbitraria **sólo de esa pieza**, simultáneamente en $I^2$,
$$
   T(u,v)/s_d\le C L-c(|u-v|/w_d)^2,\qquad T(v,v)/s_d\ge-C L . \tag{7}
$$
Esto es [74, (1)–(2)] en duraciones comparables y con piso inactivo. El cuadrado es válido en todo el dominio pues $|I|=o(d\lambda)$, y la ley del acierto es independiente de las dos bandas exteriores.

En el acierto de (7) y $\mathcal O$, consideremos para cada $i$ y $F$ como en (6)
$$
            Y_i(F,T)=\max_{u,v\in I}
      \{F_i(v)+G_i(v)+F(u)-F(v)+T(u,v)\}.
$$
La prueba sobre la diagonal en un maximizador de $b_i$ da $Y_i\ge b_i-C Ls_d$. Con $z=|u-v|/w_d$ el aumento sobre $F_i(v)+G_i(v)$ en unidades $s_d$ es a lo sumo
$$
                      C' L(1+z)+C L-cz^2.
$$
Su máximo es $\le C'' L^2$ y para $z>L^3$ es menor que $-C L$ al crecer $H$. Así $|Y_i-b_i|\le L^4s_d$ y todo maximizador tiene $v\in E_i$ y $|u-v|\le a_0=L^3 w_d$. Con $F=F_i$ tenemos $Y_i=X_i$. Esto prueba (3).
## 3. Un solo perfil por la izquierda

Fijados los datos exteriores en $\mathcal O\cap\mathcal C$, formemos $F_*$ desde la punta izquierda de $I$ tomando allí valor cero y copiando en cada celda los incrementos del $F_j$ de menor índice marcado, o los de $F_1$ si la celda carece de marcas. Se fija por continuidad el valor en cada extremo común. Esta elección es medible. Para cada $i$, si $v\in E_i$ y $|u-v|\le a_0$, todas las celdas que corta el segmento de $u$ a $v$ tienen la marca de $i$. En efecto $v$ pertenece a cada ampliación. Sumando incrementos y usando [84, (1)] se obtiene
$$
                     F_*(u)-F_*(v)=F_i(u)-F_i(v).                \tag{8}
$$
Los máximos $Y_i(F_*,T)$ y $Y_i(F_i,T)$ se realizan en este mismo dominio restringido cuando se cumple (7). Así coinciden, sin imponer que los puntos que maximizan se conozcan al fijar los incrementos de $F_*$.

Para $t\in\mathbb R^D$ sea
$$
     G^t(v)=\max_{1\le i\le D}
                   \{G_i(v)+F_i(v)-F_*(v)-b_i-s_d t_i\}.
$$
Es semicontinuo superior con máximo real. Por (8), en el acierto de (7) se tiene, para todos los umbrales a la vez,
$$
         \max_i\{Z_i(T)-t_i\}
                       =s_d^{-1}(F_*\star T\star G^t).            \tag{9}
$$
En efecto el máximo en $i$ en el lado derecho se puede tomar por fuera de los de $u,v$. Para cada $i$ queda exactamente $(Y_i(F_*,T)-b_i)/s_d-t_i$.

Para ver (4) comparamos primero las probabilidades de que el lado derecho de (9) sea $\le0$ bajo las leyes completas de cada $T$. Con los perfiles exteriores fijos, por [83, (2)] las esperanzas de la parte positiva sobre cualquier umbral difieren a lo sumo en $H^{-200}$. Por [63, (1)] bajo la ley browniana el escalar tiene densidad acotada por $C H^4$. Aquí ambos intervalos tienen longitud $\le H^2$ en las unidades propias y todas las duraciones relativas están en $[1/2,2]$ con margen. Si $a>0$, la función $((x)_+-(x-a)_+)/a$ está entre los indicadores de $x>a$ y $x>0$. Usando ésta y la trasladada en $-a$ se obtiene una diferencia absoluta de probabilidades a lo sumo
$$
                            2H^{-200}/a+C H^4 a .
$$
Tomamos $a=H^{-100}$ y pagamos en cada ley la excepción de (7). Esto da (4), incluida la posibilidad de átomos en la ley real. La comparación de la derecha de (9) se hizo con los datos exteriores fijados, sin seleccionar la ley central según el acierto de (7).

## 4. Momentos mixtos recortados

Sea $\chi(z)=(-L^4)\vee (z\wedge L^4)$. Para $1\le l\le3$, con índices que pueden repetirse, en $\mathcal O\cap\mathcal C$ vale
$$
 \left|\mathbb E_Q\prod_{j=1}^l\chi(Z_{i_j})
                 -\mathbb E_B\prod_{j=1}^l\chi(Z_{i_j})\right|
                                         \le C L^{4l}H^{-80}.     \tag{10}
$$
En efecto $\chi(z)=L^4-\int_{-L^4}^{L^4}{\bf1}_{z\le t}\,dt$. En cada producto de indicadores, si hay repeticiones se usa el menor umbral para el mismo índice, y los índices ausentes se incorporan con umbral tendiente a $+\infty$. Expandir e integrar (4) da (10) con constante independiente de $D$. Al retirar recortes en esperanzas no condicionadas, en $\mathcal O$ se puede pagar la excepción de (3) por los momentos polinómicos de [83, §1]. En el término lineal es mejor usar directamente (2), que sigue disponible cuando $\mathcal C$ falla.
