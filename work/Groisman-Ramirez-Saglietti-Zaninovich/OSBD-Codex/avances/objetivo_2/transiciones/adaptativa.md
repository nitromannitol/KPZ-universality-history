# Selección de los puntos iniciales

## 1. Comparación de transiciones

Con las convenciones de [datos finitos](finitas.md), fijemos $A,C_1\ge1$. Hay $\epsilon,H_0,c_1,C>0$ tales que, para $H$ entero en
$$
                  H_0\le H\le\epsilon(\log T)^{1/10},
$$
se tiene
$$
 \begin{split}
   &\left|\mathbb P\{f_i+D_T([u_i];[y_j])\le g_j
                                 \text{ para todo }i,j\}\right.\\
   &\hspace{8mm}\left.-
        \mathbb P\{f_i+R_1(u_i;y_j)\le g_j
                                 \text{ para todo }i,j\}\right|
                                     \le C e^{-c_1 H}.
 \end{split}
 \tag{TransicionGeneral}
$$
Los datos $(u_i,f_i)$, $(y_j,g_j)$ son familias deterministas arbitrarias, incluso infinitas, con $|u_i|,|y_j|\le A H^{1/3}$, alturas y umbrales reales y redondeo determinista con error $\le C_1\Delta_T$. Las restricciones inactivas se pueden eliminar. Se admite $H^+$ en los precios del modelo discreto y hay uniformidad local en la pendiente. En particular la tasa para una ventana fija es mejor que toda potencia inversa de $\log T$.

La estimación sirve para cualquier barrera superior de la salida de un único dato inicial. Los redondeos conservan todas las alturas en las posiciones redondeadas. Para datos semicontinuos superiores se admite, por ejemplo, tomar el supremo de la altura en cada celda como valor en su representante. El mero muestreo de un dato discontinuo en una red que no toca sus picos puede perderlos.

## 2. Consultas y eventos terminales

Primero sean finitas y no vacías las dos familias. Sea $P_i(j)$ el precio correspondiente en cada ley, con redondeos en OSBD. Ponemos
$$
                 V_i=f_i+\max_j (P_i(j)-g_j),\qquad M=\max_i V_i .
$$
Una consulta en $i$ compara $V_i$ con umbrales deterministas. Para celdas de tamaño $h=2^{-l}$, $0\le l\le H$, definimos $d_h=B_0\sqrt{hH}$ con $B_0$ suficientemente grande. En las dos leyes, con probabilidad de fallo $\le C e^{-c H}$, se tiene acceso y
$$
   |P_i(j)-P_{i'}(j)|\le d_h
     \quad\text{para todo }j,\ l,\ i,i'\text{ con } |u_i-u_{i'}|\le h .
 \tag{ModuloBusqueda}
$$
Es (ModuloCaja) de [módulo](../cuantitativo/modulo.md) con radio $A H^{1/3}+1$, $D=C_2 H^{1/3}$ y $u=C_2\sqrt H$ para $C_2$ grande. En OSBD la distancia a usar es a lo sumo $2h$ y se admiten $2h$ hasta dos dividiendo en dos o tres incrementos de red si hace falta. El término $T^{-1/3}H$ está absorbido incluso en el último nivel. Se une en los niveles incluyendo el costo de $O((1+A H^{1/3})2^H)$ ventanas del término gaussiano.

Se parte de las celdas $[a,a+1)$ con $a$ entero y alguna entrada de la lista. Se sigue por niveles, en el orden espacial en cada uno. Se omiten siempre las celdas vacías. Para una celda de longitud $h$ usamos el índice de mayor $f_i$ entre las entradas de la celda, con desempate determinista. Se procede así.

* Si $V_i>0$, terminamos con rechazo.
* Si $V_i\le-d_h$, cerramos la celda.
* Si $-d_h<V_i\le0$, conservamos sus hijas para el nivel siguiente, si lo hay.

Si se completa la exploración sin rechazo, se acepta. Interrumpimos además con respuesta de desborde si se debe hacer una consulta más allá de $Q=\lceil C_3 H^5\rceil$ consultas, para $C_3$ a fijar. El árbol con las tres salidas por consulta es el mismo en ambas leyes. Se puede repetir una consulta en un índice a niveles distintos.

En (ModuloBusqueda) todos los $V$ de una celda son a lo sumo el valor consultado más $d_h$, pues se eligió el mayor $f_i$. Por eso el rechazo implica $M>0$, ninguna celda cerrada contiene un valor positivo y la aceptación implica $M\le d_{2^{-H}}$. El evento $M\le0$ nunca causa un rechazo, incluso fuera de (ModuloBusqueda).

## 3. El costo de interrumpir

Se estima primero sólo en la referencia, pensando en el algoritmo sin límite de consultas. Si se completó un nivel sin rechazo y vale (ModuloBusqueda), entonces $M\le d_h$ considerando todas las celdas de ese nivel y las ya cerradas. Cada celda que pide subdivisión contiene algún $V_i>M-2d_h$. Se aplica (Celdas) de [celdas](celdas.md) a la lista completa de parejas con bonos $f_i-g_j$, en la coordenada inicial. Salvo un costo $\le Ce^{-c H}$ conjunto para todos los niveles, en cada nivel completado sin rechazo hay a lo sumo $C_4 H^4$ celdas que piden subdivisión. No se condicionó en completar ese nivel.

Al inicio se necesitan a lo sumo $2+2A H^{1/3}$ consultas. Cada nivel posterior empezó tras completar el anterior y por tanto consume a lo sumo $2C_4H^4$, incluso si se interrumpe por un rechazo. Con $C_3$ suficientemente grande se obtiene
$$
             \mathbb P_R\{\text{desborde}\}\le C e^{-cH}.
$$

## 4. Transferir el árbol

Una rama terminal es una intersección de comparaciones $V_i\le b$ y $V_i>b$ con datos deterministas. Por inclusión y exclusión se expresa su probabilidad como suma con signo de a lo sumo $2^Q$ términos de la forma
$$
                  \mathbb P\{V_{i_a}\le b_a,\ 1\le a\le q\},
                   \qquad q\le Q .
$$
Cada consulta aporta a lo sumo una comparación estricta. Al expandirla, los umbrales superiores repetidos del mismo $V_i$ se reúnen por mínimo. Así se tienen a lo sumo $2^Q$ términos y $q\le Q$. Es esencial que cada término use los mismos $g_j$ en todas las consultas. Se toman como alturas $f_{i_a}-b_a$. Por (Finitas) con parámetro $H'=\lceil C_5 Q\rceil$ cada término difiere entre las dos leyes en a lo sumo $C e^{-c_0 H'}$, uniforme en los umbrales y en las decisiones anteriores de la rama. Los términos sin consultas coinciden. Usamos las constantes de aquel resultado con el mismo $A,C_1$. En efecto $H'\ge H$, $H'\ge H_0'+C_0'\log(2Q+2)$ y $(Q+1)H'\le\epsilon_0\log T$ eligiendo primero $C_5$ grande y después $\epsilon$ pequeño y $H_0$ grande. Hay a lo sumo $3^Q$ ramas terminales. Tomamos $c_0 C_5>\log 6+1$. La probabilidad de cualquier colección de ramas terminales difiere por tanto en a lo sumo $Ce^{-Q}$. En particular la probabilidad de desborde en OSBD es $\le Ce^{-cH}$.

Para concluir se compara la aceptación con $\{M\le0\}$. Falta sólo el caso $0<M\le d_{2^{-H}}$. En ambas leyes (IntervaloGrande) de [dominio](dominio.md), con radio $A H^{1/3}+1$ y bonos $f_i-g_j$, acota su probabilidad por
$$
             C(1+H^{1/3})^2
                \big(B_0\sqrt{2^{-H}H}+T^{-1/3}\big)^{1/2}
                                   \le Ce^{-c H}.
$$
Se puede usar allí $p=1$, $A_0=A+1$. Se suman los costos de desborde y fallo del módulo. Esto demuestra (TransicionGeneral) para familias finitas. El acceso en la caja cubre también la versión con $H^+$.

Para familias arbitrarias se elige una subfamilia numerable densa de las ternas $(u_i,[u_i],f_i)$ y otra de las ternas $(y_j,[y_j],g_j)$, con la coordenada redondeada en topología discreta. Estos espacios tienen base numerable. Por continuidad de la referencia y constancia eventual de cada redondeo al aproximar cada terna, los dos eventos son exactamente las intersecciones sobre las subfamilias. Se pasa por continuidad de la probabilidad desde arriba. Esto también prueba su medibilidad.

