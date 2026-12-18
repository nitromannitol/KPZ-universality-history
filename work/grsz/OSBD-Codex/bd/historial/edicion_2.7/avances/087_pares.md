# 087 · Coste uniforme de la marca de cambio y pisos espaciales

15 de diciembre de 2026, versión 1. Modelo bilateral clásico en la recta, y como auxiliar la regla $V_k$ de pares que cambia $(x,y)$ en $k,k+1$ por $(\max(x+1,y),\max(x,y))$. En ambos casos relojes de Poisson unitarios independientes, no renovados al volver a una columna. Se admiten omisiones y los inaccesibles conservan su valor $-\infty$. Los horizontes son deterministas. Usamos 001 v2 §§1–4, 010 v2 §2, 018 v1 §3, 046 v1 §1, 081 v1 §6, 082 v1 §§2–5 y 7–8, 083 v2 §§4–6, 085 v1 §§4–6 y 086 v1 para el control de contactos. Se desarrolla el argumento de revisiones/borrado_piso.md del 15 de diciembre con el precio terminal de revisiones/fijacion_fpp.md v1.

## 1. Separación con precio terminal

Sean $r$ en un compacto $K$ de $(-r_*,r_*)$, $T\ge2$, $i<0$ entero y $a,b$ reales. Para $\lambda\ge0$ suficientemente pequeña según el compacto denotemos por $P_T$ el núcleo de pares y por
$$
 \begin{aligned}
 F_i(a)&=\max_y\{P_T(i,y)-r(y-i)-\lambda |y-a|\}-b,\\
 U_z&=\max(F_i(a),F_0(a)+z),\\
 U'_z&=\max(F'_{i-1}(a-1),F'_0(a)+z)
 \end{aligned}
$$
las lecturas. Las primas se refieren al segundo ambiente del acoplamiento de 082 §3 a precio relativo $z$. Se inician las dos semillas antiguas con precios $ri,z$. El precio terminal antiguo común es $-ry-\lambda |y-a|-b$. Para cada $z\notin ri+\mathbb Z$ las dos marginales son ordinarias y $U'_z\ge U_z$ casi seguramente.
En efecto la asignación predecible de relojes previa a cada marca se basa sólo en los dos perfiles de semillas. Una óptima de la primera clase conserva su valor desplazada una unidad a la izquierda, incluida la posición $a$ de la penalización. La óptima de la segunda puede mantenerse sin desplazar. La clase vencedora de un óptimo combinado se conserva en todos los cortes porque el precio terminal antiguo era común.

Sea $\Delta=F_i(a)-F_0(a)$, $I$ un intervalo determinista de precios y $\mathcal C$ el evento de destino óptimo común a ambas lecturas, eventualmente con restricciones sobre $F_i(a),F_0(a)$ fijadas antes del muestreo. Sea $\phi$ la identidad o el recorte a $[-A,A]$ con $A\ge2$. En el segundo caso impongamos en $\mathcal C$ que $|F_i(a)|\le A/2$. Se permite promediar en $a$ según cualquier ley de soporte finito independiente, incorporada a las esperanzas. Para cada $\zeta>0$ fijo, si
$$
         \int_I\mathbb P\{\mathcal C,\ 1/8<\Delta-z<1/4\}\,dz
                                \ge\zeta ,
 \tag{600}
$$
entonces, para $|i|\ge n_0(\zeta)$, existe $\epsilon>0$ según el compacto y $\zeta$ tal que
$$
              \int_I\mathbb E[\phi(U'_z)-\phi(U_z)]\,dz\ge\epsilon .
 \tag{601}
$$
Las constantes son independientes de $T,a,b,I,A$. No se supone que los acoplamientos sean simultáneos en $z$.

## 2. Leer el corte hacia atrás

En el evento de (600) se elige el menor destino óptimo común $y$. El valor $g_0=\Delta-z$ pertenece a $(1/8,1/4)$ y $\Delta\in ri+\mathbb Z$. Al retroceder la ruta de la segunda semilla a $y$ por el menor predecesor óptimo de esa semilla encontramos el cambio único de 082 §4.
La diferencia de las alturas de las dos semillas es no decreciente hacia adelante en esa ruta, sus valores finitos son $g_0+\mathbb Z$ y termina en $g_0$. El primer valor positivo coincide con $g_0$ y desde entonces la continuación es óptima para ambas. Antes de la marca $(k,u)$ del cambio, en $k,k+1$ las clases ganadoras son respectivamente la primera y la segunda, con desigualdades estrictas. La segunda ruta viene de $k+1$, la primera puede venir de $k$. En la salida $d\in\{k,k+1\}$ de esa marca se inicia el sufijo común. Escribamos $\mathcal E_z(k,u)$ para el evento con esa marca elegida. Integramos los fallos en la medida
$$
   \mathcal M(E)=\int_I\mathbb E\sum_{(k,u)\ {\rm marca}}
                 \mathbf1_{\mathcal E_z(k,u)}\mathbf1_E\,dz .
$$
Por unicidad y la longitud del intervalo de precios a ambiente fijo, $\zeta\le\mathcal M(1)\le1/8$.

Aplicamos Mecke quitando la marca antes de leer los campos de control en $k,u$ fijos. Invertimos el tiempo, con núcleos traspuestos de $V$, que por (273) usan la misma regla en orden inverso. La entrada es $-ry-\lambda|y-a|-b$. Sea $h_j$ su altura al retroceder de $T$ a $u$. Las listas futuras en esa evolución corresponden a los destinos $i,0$ y son
$$
         P_j=P_{0,u}(i,j),\qquad Q_j=P_{0,u}(0,j)
$$
del ambiente sin punto. No incluyen los precios iniciales $ri,z$. Definimos $F=\max_j(h_j+P_j)$, $G=\max_j(h_j+Q_j)$. La elección de la marca en el ambiente **con** el punto implica, en el ambiente sin él,
$$
 \begin{aligned}
 J_k&=\{P_k,Q_{k+1}>-\infty,\ P_k+Q_{k+1}>P_{k+1}+Q_k\},\\
 0&\le D_{k,d}:=\max(F-P_k,G-Q_{k+1})-h_d\le1.
 \end{aligned}
 \tag{602}
$$
Para $J_k$ sumamos las dos victorias estrictas en las entradas de la marca. Los valores máximos de cada semilla con la marca, quitando los precios iniciales, son $h_d+P_k+\mathbf1_{\{d=k\}}$ y $h_d+Q_{k+1}$. Son superiores o iguales a los máximos sin la marca porque se puede omitir. La cota inferior usa el término con referencia $d$. Para $d=k$ es la prueba orientada desde $k$ a $k+1$ en 086. Para $d=k+1$ se intercambian destinos y se orienta desde $k+1$ a $k$.

Para $u\le T-\rho$, $0<\rho\le1$, sea $N_\rho^+$ el número de marcas del intervalo $(u,u+\rho)$ en la unión de las listas de índices sucesivos iguales o vecinos que comienzan en la terna $k-1,k,k+1$. En sentido inverso son las antecesoras de la terna. En un lugar fijo su cola ordinaria es $\le C e^{-c l}$ a nivel $l$ por el argumento de una unidad de 082 §5. Por Mecke y (602),
$$
   \mathcal M(T-u\ge\rho,N_\rho^+>l)
   \le \tfrac18\sum_{e=0}^1\int_0^{T-\rho}
              \mathbb E\sum_k\mathbf1_{J_k,D_{k,k+e}\le1,N_\rho^+>l}\,du
   \le C e^{-c_1l}.
 \tag{603}
$$
En la primera desigualdad, después de imponer el punto y antes de quitar las restricciones, la longitud en $z$ sigue siendo a lo sumo $1/8$. Para la segunda se aplica el control de 086 de los fallos en la unidad anterior bajo déficit acotado, con peso uno. El conteo inverso depende sólo de esa unidad y tiene la cola indicada condicionalmente en la parte exterior. La entrada inversa tiene gradientes en la banda de 086 para $\lambda$ suficientemente pequeña.

Precisamos el borde de edad inversa menor que uno. En esa edad, el conteo esperado en (602) por corte es uniformemente acotado y con $N_\rho^+>l$ cuesta $C e^{-c_1 l}$. En efecto, fijadas las listas de los destinos y el dato inicial inverso, si el largo máximo de las listas que llegan a la referencia $d$ en esa corta edad es $\le m$, la ganancia de $h_d$ desde el inicio es $\le C(1+m)$ por el gradiente inicial acotado. Así el déficit con el dato de edad cero es $\le C(1+m)$ por monotonía. Sólo $C'(1+m)$ aristas satisfacen esa condición y $J_k$, por el conteo de niveles de 086, el mismo de 085 §5 para datos de gradiente acotado. Tomando clases diádicas de largos, cada arista de la lista prefijada en la clase superior paga la cola factorial de largo $>m/2$, y al exigir también $N_\rho^+>l$ basta la raíz del producto de las colas. El conteo da en particular
$$
                         \mathcal M(T-u<\rho)\le C\rho .
$$
En el otro borde, $\mathcal M(u<1)$ tiende a cero uniformemente cuando $|i|$ crece, pues los dos conos de las semillas deben llegar a sitios vecinos en una unidad. Se usa aquí la longitud total en precio en el ambiente con sus marcas ordinarias.

## 3. Desplazar la marca con su futuro inmediato
Fijamos $\rho$ pequeña y $n_0,l$ grandes según $\zeta$ de modo que la masa retenida en $1\le u\le T-\rho$, $N_\rho^+\le l$ sea al menos $\zeta/2$. Aplicamos Mecke en la marca distinguida con $\tau=\rho/(l+1)$. En el ambiente con punto impuesto desplazamos éste de $u$ a $v=u+\tau$. Cada marca contada en $N_\rho^+$ se desplaza de $s$ a
$$
                         v+(1-\tau/\rho)(s-u).
$$
Las demás permanecen fijas. Si una marca se mueve también se mueve toda sucesora de índice igual o vecino antes de $u+\rho$. Las comparaciones de tiempos que afectan a los perfiles permanecen iguales. Aun si una marca lejana pasa a quedar antes de la marca distinguida, conmutan por usar pares disjuntos. La reconstrucción de cada óptimo de desempate local conserva sus posiciones en las marcas usadas, pues la permutación de marcas disjuntas no cambia ni las entradas locales ni la lectura de predecesores en ellas. Las lecturas finales, el menor destino común y la marca de cambio identificada se conservan. En la imagen hay silencio en la terna durante $(v-\tau,v)$.

Dados $k,v$ se recupera $u$ y la familia movida por las mismas listas en $(v,u+\rho)$. La transformación es inyectiva, tiene $du=dv$ y el coste de densidad en las otras marcas es $\le(1-\tau/\rho)^{-l}\le e$ por el jacobiano, como en 082 §5. En efecto en una caja con conteos prefijados se particiona por los órdenes de las marcas y la familia movida, distinguiendo las imágenes por la inversa. Luego se agotan las cajas por el cono finito de descendencia. Al volver a Mecke con tiempo $v$ se tiene de nuevo una sola marca elegida. Queda masa de precios y realizaciones al menos $\zeta/(2e)$ con el silencio previo de longitud $\tau$ en la terna.
Dado ese ambiente antiguo, el auxiliar independiente de 082 §3 actúa en la arista $k$ durante el silencio. Con probabilidad $\ge e^{-1}\tau^m/m!$ tiene $m$ marcas, para $m=2+\lceil\sup_K|r|\rceil$. Una ruta de la segunda semilla pasa de $k+1$ a $k$, cobra $m-1$ allí y usa la marca trasladada a $k-1$ para seguir desde $d-1$ el sufijo trasladado de la primera. Termina en $y-1$ con la penalización centrada aún en $a$, por haber partido de la segunda semilla. Su mejora respecto de $U_z$ es al menos
$$
      m-1-g_0+r+\lambda(|y-a|-|y-1-a|)\ge1/2 ,
$$
tomando $\lambda\le1/4$. La mejora subsiste tras el recorte pues $U_z=F_i(a)$ en el evento y se exigió margen. La dominación fuera del éxito da (601).

## 4. Coalescencia y piso sin logaritmos

Para la regla clásica en los tres datos de 083 §1, sean $I_y$ los menores o los mayores antepasados en un corte de edad previa arbitraria y duración $s\ge1$ hasta el destino, y sean $\eta^{(1)},\eta^{(2)}$ los gradientes de dos evoluciones a igual precio en la losa común de esa duración y con las condiciones de invariancia de (528). Vale
$$
       \mathbb P(I_y\ne I_{y+1})\le C s^{-2/5},\qquad
       \mathbb E|\eta_y^{(1)}-\eta_y^{(2)}|\le C s^{-1/5}.
 \tag{604}
$$
En efecto (559), por (558) verificada en 086, da norma cuarta $C\sqrt l$ de los incrementos centrados, también con la fase uniforme de 083 por el error unitario. La suma de (535) queda $\le C\sqrt{\lambda_r(s/2)}$. En (536) resulta
$$
       \lambda_r(s)\le C e^{-c s}
                   +C s^{-1/3}\lambda_r(s/2)^{1/6}.
$$
Dividiendo por $s^{-2/5}$ se cierra por inducción diádica, pues $1/3+1/15=2/5$. Para las entradas de edad arbitraria (534) con una recta fresca cobra $C\sqrt{\lambda_r(s)}$, por la misma suma. Esto da la segunda cota. La sustitución en (537) y (533) da la primera para entradas enteras de toda edad. Para la recta real la comparación de los dos extremos redondeados de 083 §5 sólo pierde un factor dos.

Volvamos a las lecturas de pares con $\lambda=b=0$, escribiendo $F_i$ sin argumento y $M_n=\mathbb E|F_{-n}-F_0|$. La comparación (518)–(519) y (538) con (604) da un destino común con probabilidad al menos $3/4$ si $1\le j\le n\le\kappa T^{2/5}$ en la pareja $(-j,0)$, tomando $\kappa$ pequeño. Se incluye $r=1$ cuando es interior por el paso al límite de 083 §6.

Por la dominación de §1 y la ley común de cada $F_i$,
$$
         G_j(z)=\mathbb E(F_{-j}-F_0-z)^+
$$
es no decreciente en $j\ge1$ para todo $z$, por continuidad incluso ante empates. Se puede incluir $G_0(z)=(-z)^+$ por Jensen. Así $M_j=2G_j(0)$ es no decreciente. Para $I=[-4M_n-1,4M_n+1]$, Markov da en cada pareja el destino común y $|F_{-j}-F_0|\le4M_n$ con probabilidad al menos $1/2$. Si $M_n=0$ la segunda propiedad es automática. Luego (600) vale con $\zeta=1/16$. Sumamos (601) con función identidad desde $j=n_0$ hasta $n-1$, obteniendo
$$
 c(n-n_0)\le \int_I(G_n-G_0)(z)\,dz
                   \le 2(4M_n+1)M_n.
$$
La cota superior usa que la parte positiva es 1-Lipschitz. Por (518) el paso a la recta clásica cuesta una constante en primera media. Ajustando $n_1$ y para $T$ grande, se tiene
$$
 \begin{aligned}
 \mathbb E|W_T(r;-n)-W_T(r;0)|&\ge c\sqrt n
                                 && (n_1\le n\le\kappa T^{2/5}),\\
 \inf_m\mathbb E|W_T(r;0)-m|&\ge c T^{1/5},\\
              \operatorname{Var}W_T(r;0)&\ge c T^{2/5}.
 \end{aligned}
 \tag{605}
$$
La segunda cota usa el entero inferior del extremo superior y la igualdad en ley de las dos lecturas.

Finalmente sea $S_n^r=h_0-h_n-rn$ en el equilibrio. Tomar $T=(2+n)^{24}$ cuesta $O(nT^{-1/5})$ por la segunda cota de (604) al comparar con el incremento de la recta. Por el centrado, (605), la norma segunda de (559) y Cauchy, para $n$ grande, uniformemente en $K$ y para cada signo,
$$
       \mathbb E(S_n^r)^\pm\ge c\sqrt n,\qquad
          \mathbb P\{\pm S_n^r\ge c'\sqrt n\}\ge c''>0 .
 \tag{606}
$$
Este control usa una sola ley de equilibrio en cada precio y un extremo espacial determinista. No requiere identificar un límite del proceso espacial ni la varianza asintótica de los incrementos.
