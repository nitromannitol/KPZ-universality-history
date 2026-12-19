# Estimaciones para la sustitución de una franja a densidad fija

## 1. Escalas y leyes

Usamos las coordenadas de [cortes](../transiciones/cortes.md). Hacemos explícitas las escalas que reemplazan las de [83 de la investigación del eje](../../../eje/avances/83_geometria_de_la_sustitucion.md). Las franjas son intervalos de **tiempo físico** en dos ambientes independientes, los relojes de OSBD y el paisaje. Las composiciones de OSBD son en su red común $\mathcal G=\Delta_T\mathbb Z$. Se usa el precio $P^T$ con $-\infty$ sin acceso en las composiciones. $P^\infty$ es el paisaje dirigido.

Sea $n$ entero grande, $\Lambda=\log(2+n)$,
$$
 \begin{gathered}
        q=\Lambda^{1/3},\qquad R=n^{1/1000},\qquad
        \delta=1/n,\qquad s=n^{-1/8},\qquad
        e=\lceil n^{31/32}\rceil/n,\\
                     \Lambda\le\epsilon(\log T)^{1/40}.
 \end{gathered}
 \tag{EscalasCampo}
$$
Se toma $\epsilon\le1$ y luego se reducirá para las comparaciones de leyes. En particular $n^C=T^{o(1)}$ para todo $C$ fijo al crecer $T$. Las pendientes $r_0$ corren en un compacto interior y todas las constantes son uniformes allí. En los pasos geométricos usamos costos de orden $\le C_p n^{-p}$ para $p$ fijo que se elige antes de las constantes, con margen para uniones de tamaño polinómico. A diferencia del convenio de [horizonte](horizonte.md), $C,C_i$ aquí representan constantes independientes de $n$.

Para una pareja de posiciones $x,y$ de la red en $[-R,R]$ y $e\le t<t+\delta\le1-e$ escribimos
$$
      F(v)=P^\infty_{0,t}(x;v),\qquad
      G(v)=P^T_{t+\delta,1}(v;y).
 \tag{Caras}
$$
Se dispone de $F$ en el continuo y de $G$ en la red. Todas las parejas en una lista usan los mismos ambientes.

## 2. Recorte global

Fijemos un costo como arriba. Existe $J\ge4$ fijo tal que en cada una de las cadenas siguientes, salvo ese costo, todos los candidatos con alguna posición interior fuera de $[-JR/2,JR/2]$ pierden por al menos $R^2$ contra el supremo. Se aplican las restricciones de la red en cada corte adyacente a una franja discreta y se puede restringir también cualquier otro corte a la red.

* Son cadenas de a lo sumo tres tramos, con duraciones de al menos $\delta$ y suma entre $1/2$ y uno, para posiciones extremas $x,y$ en la red de módulo $\le R$. En cada tramo se usa un núcleo de una de las dos leyes. Los tiempos se fijan de antemano. Se permite quitar un tramo y conservar en los demás sus intervalos originales si siguen cumpliéndose las condiciones de las duraciones.
* La conclusión es simultánea para todos esos extremos a intervalos fijos. En particular se aplica a las dos caras solas, para la base $\sup_{v\in\mathcal G}(F(v)+G(v))$, y también al insertar cualquiera de los dos núcleos de duración $\delta$.

Para cada duración $w$ usamos la prueba de (TechoRecta) de [techos](../cuantitativo/techos.md) con el umbral siguiente en (Multiescala) de [premio superior](../forma/premio_superior.md), como en (TechoCorte). En las unidades de duración $Tw$ tomamos $D=C_0 R$, $u=D^3+\alpha R D w^{1/3}|j|$ en la celda $j\le w^{-2/3}v<j+1$ de entrada. Resulta
$$
               P(v;v')\le C R^2+R|v|-6R|v-v'|
$$
al elegir $\alpha$ pequeño y $C_0$ grande. El costo sumado es $\le C(1+w^{-1/3})e^{-dR^3}$. El mismo resultado en la referencia se obtiene a $n,w$ fijos como en [cortes §2](../transiciones/cortes.md).

En un tramo de duración $\ge1/6$ se puede pasar de $x$ a $y$ con precio al menos $-CR^2$ por (PisoCaja). En todos los demás se puede conservar la coordenada transversal de entrada o de salida, según el orden de los tramos, por el piso en la diagonal. Para éste se cubre por $O(1+R w^{-2/3})$ cajas trasladadas de radio dos en unidades propias, con parámetro $C_0 R$ en el piso. Basta entonces sumar los techos usando $|v|\le R+V$, con $V$ la suma de las distancias. Queda la cota superior $C' R^2-3 R V$. Esto da el recorte anunciado al fijar $J$ grande. Usamos en adelante $I=[-JR,JR]$ e $I_T=I\cap\mathcal G$.


## 3. Variaciones y precio de una franja corta

Para un tramo largo de duración $w\ge e/2$ y hasta uno, en cualquiera de las dos leyes, se tienen en $I$ finitud simultánea y
$$
  |P(x;y)-P(x';y')|\le C q^2 d^{1/3}
       \quad\text{si}\quad
        |x-x'|,|y-y'|\le q d^{2/3},\qquad \delta\le d\le 2e .
 \tag{VariacionCara}
$$
Se afirma con costo $\le C_p n^{-p}$ para cada $d,w$ fijo en el rango con una de las dos condiciones adicionales
$$
                   d\le s\qquad\text{o bien}\qquad w\ge1/4 .
$$
En efecto en (ModuloCaja) de [módulo](../cuantitativo/modulo.md) se toman en unidades propias
$$
          h=q(d/w)^{2/3},\quad D=C_1(Rw^{-2/3}+q),\quad
          u=C_1\sqrt{\Lambda}.
$$
La distancia $h$ es menor que uno en ambos casos para $n$ grande. El radio a cubrir es $JRw^{-2/3}$. El costo de las ventanas es polinómico y se absorbe con $C_1$ grande. Multiplicando por $w^{1/3}$, el término gaussiano cuesta $C q^2 d^{1/3}$ y para el lineal basta acotar $R d^{1/3}/w$. En el primer caso es $O(n^{1/1000-1/96})$ y en el segundo se obtiene la misma cota. El término de red cuesta $C T^{-1/3}\Lambda$, absorbible. El acceso en la red se incluye en el módulo.

En particular para cualquier sección $F_0$ de un tramo así, en la variable de entrada o de salida, se tiene
$$
           |F_0(v)-F_0(u)|\le C_2 d^{1/3}
                     (q^2+q d^{-2/3}|v-u|)
                      \qquad (v,u\in I)
 \tag{IncrementosCara}
$$
en su dominio, por encadenamiento con paso $q d^{2/3}\gg\Delta_T$. La constante admite una concatenación continua de secciones en celdas de longitud al menos $q d^{2/3}$ salvo tal vez la última, usando el mismo evento. En efecto cada paso de esa longitud corta en longitud positiva a lo sumo dos de las celdas. Se permite ajustar la altura de cada sección por una constante al concatenarlas.

Para el núcleo intermedio $Q$ de duración $d\in[\delta,2e]$, en cualquier ley, con costo $\le C_p n^{-p}$ dado y para $\lambda$ fija arbitraria,
$$
 \begin{aligned}
        Q(u;v)&\le d^{1/3}
                      (C_3 q^2-\lambda q d^{-2/3}|u-v|),\\
        Q(v;v)&\ge-C_3 q^2 d^{1/3}
 \end{aligned}
 \tag{CruceCorto}
$$
en $I$ en el dominio correspondiente. Para la primera cota basta que una sola punta esté en $I$, la otra puede ser arbitraria. Usamos (TechoRecta) y (PisoCaja) trasladados a intervalos de radio dos de la punta localizada en unidades de $d$, con parámetro $D=C_4 q$. Se cubre con $O(1+R d^{-2/3})$ intervalos y se usa $C_4$ grande para el costo deseado y para $\lambda$. Estas comparaciones admiten tramos deterministas en cualquier posición temporal.

Finalmente, para la referencia en $I$ y cualquier duración $w\in[\delta,1]$, todo movimiento de ambas puntas de a lo sumo $2\Delta_T$ cuesta a lo sumo $n^{-p}$ simultáneamente con fallo $\le C_p n^{-p}$. Basta la misma prueba de (RedondearCorte) de [cortes §2](../transiciones/cortes.md) con radio $JRw^{-2/3}$ y $D$ aumentado según ese radio. Los factores polinómicos en $n$ son $T^{o(1)}$. Si un punto en $I$ queda cerca del borde se usa redondeo hacia adentro.


## 4. Los dos extremos de la sustitución temporal

Sea $x_i,y_i$ una lista de a lo sumo $n^{1/100}$ parejas en $[-R,R]\cap\mathcal G$. Para $u\in[e,1-e]$ escribimos
$$
        M_i(u)=\sup_{z\in\mathcal G}
             \{P^\infty_{0,u}(x_i;z)+P^T_{u,1}(z;y_i)\}.
$$
Es real casi seguramente porque en OSBD hay un conjunto finito no vacío de orígenes accesibles hacia cada fila en tiempo acotado. En $u=0$ tomamos el precio entero de OSBD normalizado con $H^+$, y en $u=1$ el precio del paisaje entre las puntas. Entonces en este acoplamiento por dos campos independientes, salvo fallo $\le C_p n^{-p}$,
$$
       \max_i\big(|M_i(0)-M_i(e)|+|M_i(1-e)-M_i(1)|\big)
                                     \le C q^2 n^{-1/96}.
 \tag{BordesCampo}
$$
Para comparar en cero se deja fijo el segundo tramo de OSBD de duración $1-e$ y se prueba la primera franja de duración $e$ con ambos núcleos. Se restringe $z$ a $I_T$ por §2. Por (IncrementosCara) en el tramo largo y (CruceCorto) con $\lambda>C_2$ la suma de precios difiere al maximizar de $P^T_{e,1}(x_i;y_i)$ en a lo sumo $C q^2 e^{1/3}$. La cota inferior usa $z=x_i$. Se tiene acceso, por lo que es válida la versión con $H^+$ para el precio completo. Para comparar en uno se deja el primer tramo del paisaje de duración $1-e$ y se prueba la última franja de ambas maneras. Aquí en la opción de paisaje puro se maximiza en el continuo por composición, y en ambas opciones las mismas cotas usan $z=y_i$ para el piso. Se obtiene (BordesCampo).

