# Borrado en la marca de cambio para la regla de pares

Investigación en curso. Santiago de Chile, 2026-12-15 01:49:05 -0300. Usamos 082_hueco.md v1 §§2–5 y la propuesta revisiones/fijacion_fpp.md v1 (D)–(F). El precedente es la sustitución de una caja excepcional en [el manuscrito de FPP del 13 de diciembre](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), líneas 431–455. La regla de pares dirigida presenta una restricción adicional de acceso.

## Eventos y medida

En relojes de Poisson ordinarios unitarios en todas las aristas de $\mathbb Z$, la regla en $j$ reemplaza $(x,y)$ por $(\max(x+1,y),\max(x,y))$. Dos semillas en $i<0$ y $0$ llevan precios iniciales $-pi$ y $z$. Se compara para horizonte real determinista $T$ el máximo de las dos lecturas con precio terminal común $p y-\lambda|y-a|-b$, para $\lambda=0$ o $\lambda=\log(2+T)^{-3}$ y $p\le0$ en un compacto interior. Usamos $\Delta=F_i-F_0$ con los premios sin $z$, incluidos todos los precios terminales. Sea $\mathcal A$ el evento de existencia de un destino óptimo común, eventualmente intersectado con condiciones sobre los dos valores de máximo leídos. La integración en el precio se hace en un intervalo determinista $I$, que puede ser $\mathbb R$. Excluimos los empates de clases en sitios vivos, que sólo ocurren en $-pi+\mathbb Z$.

En $\mathcal A$ y $1/8<\Delta-z<1/4$, sea $(k,u)$ la marca de cambio de 082 §4. Se escoge el menor destino óptimo común y se retrocede por la segunda semilla eligiendo el menor predecesor óptimo en cada sitio. Se toma una óptima de la primera semilla hasta el cambio, con la misma regla de desempate, y el sufijo común desde el cambio. Por el orden y la integridad de los cobros, antes de la marca las dos rutas son estrictas de clases opuestas. Al cruzar la marca empieza el sufijo común. Se pueden omitir todas las marcas con permanencia a la derecha sin premio.

Sea $\mathcal S_z(k,u)$ ese evento con la marca indicada. Medimos excepciones mediante
$$
  \mathcal M(B)=
    \int_I\mathbb E\sum_{(k,u)\ {\rm marca}}
                    \mathbf1_{\mathcal S_z(k,u)}\mathbf1_{B(k,u,z)}\,dz .
$$
En particular $\mathcal M(1)\le 1/8$, por unicidad ambiente por ambiente y por la longitud del intervalo de precios. En cada instante $s$ llamamos contacto ancho de nivel $h$ a la existencia de dos prefijos de clases opuestas estrictas en sitios separados por $\le h$, con continuaciones hasta el horizonte que dan ambos un premio de por lo menos $U_z-h$, donde $U_z$ es el máximo global con el precio relativo. El instante se cuenta una sola vez. Usamos como insumo pendiente de demostración un control de activación
$$
       J(h)=\int_I\sum_{s=0}^{\lfloor T\rfloor}
                     \mathbb P(\text{contacto ancho de nivel }h\text{ en }s)\,dz
              \ \le\ (\log(2+T))^C\exp(o(h)).                         \tag{H}
$$
Para los usos de (H) con $h\ge C_0\log\log(3+T)$, $o(h)$ debe ser uniforme y se puede truncar la hipótesis en $h=C'\log(2+T)$ aumentando $C'$ fijo. En este régimen la cota trivial es $J(h)\le 2h(1+T)$ por la cercanía de las dos lecturas de cada familia. Esta definición no presupone que la altura de la segunda clase permanezca estricta al continuar.

## Basta el lado menos cargado de la marca

Sea $N^-(k,u)$ la cantidad de antecesoras de la terna $k-1,k,k+1$ en $(u-1,u)$ de 082 §5, y $N^+(k,u)$ la cantidad de descendientes de la misma terna en $(u,u+1)$. Se excluye la marca central. Para $1\le u\le T-1$, cualquier $l\ge1$ y $\tau=1/(l+1)$, sea $B$ el evento de silencio en los tres relojes en $(u-\tau,u)$. Afirmamos
$$
    \mathcal M(B)\ge(2e)^{-1}
       \mathcal M\big(1\le u\le T-1,\ \min(N^-,N^+)\le l\big).          \tag{S}
$$
La parte de $N^-\le l$ es la compresión de 082 §5 en la unidad anterior, después de aplicar Mecke a la marca distinguida, con factor $1-\tau$. Para la parte de $N^+\le l$, se aplica Mecke en $(k,u)$ y se mueve la **propia marca** a $v=u+\tau$. Se envía cada descendiente en $(u,u+1)$ a
$$
                     s'=u+\tau+(1-\tau)(s-u).
$$
El resto permanece en su lugar. Si una marca se mueve, todas sus sucesoras de índices iguales o vecinos anteriores a $u+1$ también se mueven. Quedan preservados todos los órdenes que afectan a las actualizaciones de pares. Los dos perfiles inmediatamente anteriores a la marca cambiada no necesariamente coinciden enteros, pues pueden intercalarse marcas alejadas de la terna. En las coordenadas $k,k+1$ sí coinciden. Al permutar marcas de pares disjuntos se preservan las dos lecturas finales y la reconstrucción hacia atrás de cada ruta local de desempate, visitando los mismos sitios en cada una de sus marcas relevantes. Por tanto el cambio distinguido sigue ocurriendo en la marca que se desplaza.

A $v$ fijo se recuperan $u=v-\tau$ y la familia movida por las mismas listas de descendencia en $(v,u+1)$. Toda marca en la terna en $(u,u+1)$ se movió, así que hay silencio en $(v-\tau,v)$. Como en 082 §5, la aplicación es inyectiva y el coste de densidad es $\le(1-\tau)^{-l}\le e$. En la integral de Mecke se usa $du=dv$. Acontece de nuevo un único cambio al regresar al campo ordinario. Cada una de las dos partes está acotada por $e\mathcal M(B)$, lo que prueba (S).

Con el mismo razonamiento, si $0<t\le R/4$ y $N^\pm_s$ usa horizonte $s$ en la dirección indicada, se obtiene para $u$ con espacio temporal $R$ hacia ese lado
$$
          \mathcal M(N^\pm_t\log 2-2(t/R)N^\pm_R\ge b)
                           \le e^{-b}/8\qquad (b\ge0).               \tag{T}
$$
En la coordenada de distancia temporal a la marca fija, se estira $[0,t]$ a $[0,2t]$ y se contrae $[t,R]$ a $[2t,R]$, linealmente en cada trozo. Las antecesoras, o las descendientes, se alejan de la marca. La preservación del orden y la reconstrucción valen como antes. El logaritmo del jacobiano directo es
$$
  N^\pm_t\log 2+(N^\pm_R-N^\pm_t)\log((R-2t)/(R-t)),
$$
que domina la cantidad en (T). Se puede trabajar en cajas crecientes o cortar primero a número acotado de marcas de la familia y después quitar el corte por convergencia monótona.

## Lectura inversa de la arista de cambio

Esta sección reemplaza la necesidad de (H). La idea es conservar la variante posterior de (S) y emplear una medida como la de 054_aristas.md v1 §1 para la regla de pares **invertida**.

En Mecke se quita la marca distinguida antes de leer los campos de comparación a $(k,u)$ determinista. Sea $h_j$ el máximo futuro en $(u,T]$ desde $j$ con el precio terminal común. Su evolución al disminuir $u$ es la regla $V$ en tiempo invertido por simetría de la matriz local, 046_vecinas.md v1 §1. Las listas hacia los dos destinos en esa lectura son
$$
            P_j=P_{0,u}(i,j),\qquad Q_j=P_{0,u}(0,j).
$$
El primer subíndice indica un intervalo de tiempo en el núcleo de pares. Las listas no incluyen los dos precios iniciales. En el ambiente sin la marca definimos
$$
      F=\max_j(h_j+P_j),\qquad G=\max_j(h_j+Q_j).
$$
En la arista $k,k+1$ escribimos, con referencia $d\in\{k,k+1\}$,
$$
 \begin{aligned}
 J_k&=\{P_k,Q_{k+1}>-\infty,\ P_k+Q_{k+1}>P_{k+1}+Q_k\},\\
 b_{k,j}&=\max(P_j-P_k,Q_j-Q_{k+1}),\\
 D_{k,d}&=\max_j(h_j+b_{k,j})-h_d
              =\max(F-P_k,G-Q_{k+1})-h_d.
 \end{aligned}
$$
Tanto $b_{k,k}$ como $b_{k,k+1}$ son no negativos. Las dos clases estrictas inmediatamente antes de la marca agregada fuerzan $J_k$, por suma de sus dos desigualdades. Sea $d$ el sitio de salida de la marca en la ruta común. Los máximos de cada familia **con** la marca, sin sus precios iniciales, son exactamente
$$
           h_d+P_k+\mathbf1_{\{d=k\}},\qquad h_d+Q_{k+1}.
$$
Los máximos sin la marca son menores o iguales, pues omitirla es admisible. Por tanto
$$
                          J_k,\qquad 0\le D_{k,d}\le1 .              \tag{I}
$$
No se paga el gradiente de la altura inversa al pasar de $k$ a $k+1$. Es preciso permitir las dos referencias geométricas en la medida de contactos.

Para un proceso inverso a horizonte $T$ denotemos
$$
       \Lambda_T(X)=
            \int_0^T\mathbb E\sum_k\mathbf1_{J_k}X_k(u)\,du .
$$
La medida utiliza los relojes ordinarios, sin punto agregado. $J_k,b_{k,j}$ dependen de lo que en el tiempo inverso es el futuro del corte y $h$ se obtiene de la entrada y del pasado inverso independiente de ese futuro. Por Mecke, (I) y la longitud de precios a cada marca **impuesta**, para cualquier $l\ge1$,
$$
 \begin{aligned}
  &\mathcal M(1\le u\le T-1,\ N^+>l)\\
  &\qquad\le \tfrac18\sum_{e=0}^1
          \Lambda_T(1\le u\le T-1,\ D_{k,k+e}\le1,\ N^+>l).
 \end{aligned}                                                     \tag{II}
$$
La cantidad $N^+$ es precisamente el número de antecesoras de la terna en la última unidad **inversa** de la entrada. La cola ordinaria es $\le C e^{-dl}$ por 082 §5. El lado derecho de (II) requiere combinarla con la medida de déficit, pues no se tiene independencia de $h$.

La unidad $u<1$ se excluye por el conteo de conos cuando $|i|\to\infty$. Para $u>T-1$ se usa la compresión normal anterior con $N^-$, o el tratamiento de borde expuesto abajo. El argumento con $N^+$ funciona igualmente cuando $T-u$ es menor que uno y mayor que $2\tau$, comprimiendo en una ventana más corta.

## Reducción determinista de la prueba inversa de pares a cuatro pruebas clásicas

La reducción siguiente vale tanto para la recta como para la penalización de destino. En la regla clásica denotemos por $U_j$ el operador en la columna $j$ y por $U_j^*$ su traspuesto para el máximo de sumas. En (273) de 046_vecinas.md v1 §1 se verifican
$$
       (Lh)_j=\max(h_j,h_{j-1}-1),\quad
       (Rh)_j=\max(h_j,h_{j+1}-1),\quad
            LU_j=V_j L,\qquad RV_j=U_j^* R .
$$
Para $f(y)=p y-\lambda|y-a|-b$ y $h^U$ la altura clásica desde $f$ hasta el corte en **tiempo invertido**, se tiene
$$
             h_j\le (Lh^U)_j\le h_j+C_0 .
$$
En efecto $f\le Lf\le f+C_0$ con $C_0$ fijo en los compactos indicados. Los operadores de máximos preservan el orden y los desplazamientos constantes. También se admite $h^U$ obtenido desde $\lfloor f\rfloor$ con error unitario en ambas desigualdades. Si la entrada es un perfil de equilibrio transformado por $L$, se tiene la igualdad exacta con la altura del equilibrio clásico inicial.

Denotemos $K(j,d)$ el núcleo clásico desde $j$ en el corte al destino $d$ en el tiempo final de la observación invertida. Entonces
$$
   (RP)_j=\max(K(j,i),K(j,i-1)-1),\qquad
   (RQ)_j=\max(K(j,0),K(j,-1)-1).
$$
Se aplica $RV_j=U_j^*R$ desde las dos semillas y se lee la composición de los adjuntos en el orden correcto. En particular el nuevo máximo con los dos destinos de la primera familia es
$$
 \max_j(h^U_j+(RP)_j)=\max_j((Lh^U)_j+P_j)\le F+C_0 ,
$$
con el mismo ajuste si se ha redondeado. Hay igual cota con $Q,G$.

En $J_k$ existe un precio relativo real $z'$ tal que $P_k>Q_k+z'$ y $P_{k+1}<Q_{k+1}+z'$. En los sitios viables para las listas $P,Q$ no hay empates si se elige $z'$ fuera del conjunto numerable de diferencias de precios. Por el orden de los dos territorios de 082 §3, toda posición viable a la izquierda de $k$ tiene la primera clase y a la derecha de $k+1$ la segunda. Es suficiente el orden entre orígenes y la monotonía de las clases en las columnas de destino, con los vacíos excluidos. Por tanto
$$
          (RP)_{k-1}>(RQ)_{k-1}+z',\qquad
          (RP)_{k+1}<(RQ)_{k+1}+z'.
$$
La posición $k$ de estas listas transformadas es viable. Evitando también los empates de esas listas existe $l\in\{k-1,k\}$ con la primera clase estricta en $l$ y la segunda en $l+1$.

Elijamos $a_1\in\{i,i-1\}$ y $a_2\in\{0,-1\}$ que realizan $(RP)_l$ y $(RQ)_{l+1}$. Con $e_j\in\{0,1\}$ el descuento del destino escogido para la familia $j$, tenemos
$$
  K(l,a_1)-e_1=(RP)_l\ge P_k-1,\qquad
  K(l+1,a_2)-e_2=(RQ)_{l+1}\ge Q_{k+1}-1 .
$$
Las dos desigualdades estrictas entre las listas transformadas implican
$$
          K(l,a_1)+K(l+1,a_2)>K(l+1,a_1)+K(l,a_2).
$$
En efecto las dos ofertas perdedoras seleccionadas no superan sus envolventes y los descuentos se cancelan al sumar. Queda la condición $J_l^U$ de 054 §1 con esos destinos físicos. Si los dos destinos elegidos coincidieran la desigualdad estricta sería imposible. Los dos accesos directos quedan garantizados.

Sean $F_1^U,F_2^U$ las alturas de los destinos físicos respectivos con el perfil clásico utilizado. Por las cotas de los dos máximos y las ofertas elegidas,
$$
 \begin{aligned}
 D_l^U
    &=\max(F_1^U-K(l,a_1),F_2^U-K(l+1,a_2))-h_l^U\\
    &\le D_{k,d}+C_0+1+h_d-h_l^U\\
    &\le D_{k,d}+C_1+
                 \sum_{j=l-1}^{l+2}|\eta_j^U| ,
        \qquad d\in\{k,k+1\}.
 \end{aligned}                                                       \tag{R}
$$
La última línea usa $l=k-1$ o $k$ y que $h_d$ está dominado por el máximo de $h_d^U,h_{d-1}^U$ hasta error constante. Los descuentos $e_j$ se cancelan al formar cada déficit. Esta comparación no necesita el signo de $p$, una estimación de desplazamiento de un ganador ni una inversión exacta del núcleo clásico sin operadores auxiliares.

En la integral (II) se puede por tanto pagar una unión sobre los cuatro pares fijos de destinos, los dos valores de $k-l$ y las dos referencias. Los sitios de los gradientes de (R) quedan dados por la arista clásica. Para cada valor de $k-l$ la prueba $N^+>b'$ en la terna de pares sólo usa los relojes de la última unidad inversa a partir de la posición ya especificada. Para los antecedentes de índices vecinos su cola sigue siendo $\le C e^{-d b'}$ en la ley ordinaria. A ningún momento se aplica la estimación de probabilidad ordinaria directamente en una arista elegida tras observar los relojes.

## Insumo preciso y cierre del coste de la marca seleccionada

Sea $w(z)$ no decreciente, $w(0)\ge1$, $\log w(z)=o(z)$. El insumo para la regla clásica a dos destinos de tiempo final común es
$$
 \begin{aligned}
 \Lambda_T^U(D_l^U\le z)&\le C w(z),\\
 \Lambda_T^U(D_l^U\le z,\ |\eta^U_{l+j}|>x)&\le C w(z)e^{-d x}
                                             &&(-1\le j\le2),\\
 \Lambda_T^U(D_l^U\le z,\ T-u\ge1,\ E)&\le C w(z)\sqrt{\epsilon_E}.
 \end{aligned}                                                     \tag{P}
$$
La prueba $E$ de la unidad anterior inversa tiene probabilidad $\le\epsilon_E$ dados la parte de entrada anterior a esa unidad y el futuro inverso del corte. Los tiempos se integran en $0\le u\le T$ en las antiguas coordenadas. Los perfiles iniciales inversos de interés para la recta y para el destino penalizado son $f$ o $\lfloor f\rfloor$, con constantes uniformes en los centros, posiciones y tiempos. El gradiente se evalúa en el mismo corte.

En equilibrio minimizante clásico con las condiciones de tangencia de 054_aristas.md v1 §1, (P) ya es consecuencia de (317) de 053_testigos.md v1 §§1–2 y (323) de 054 §§1–6, con peso polinómico. Para rectas o datos penalizados y controles de forma más débiles, (P) es la parte que se pide a la versión nueva de 053–054, bajo revisión separada. Es suficiente $w(z)=\exp(z/\log^{100}(C_2+z))$ con $C_2$ grande. Si se dispone de la extensión directamente para $V$, se usa (I) y el gradiente entre $k,k+1$ para cambiar de referencia, sin necesitar (R). La variante de equilibrio mencionada aquí sólo verifica una estimación de contactos. El uso para el piso de equilibrio se hace pasando desde la recta y evita exigir que una entrada de equilibrio tenga precio terminal Lipschitz determinista.

Con (P), por (II) y (R), se tiene
$$
        \mathcal M\{T-u\ge1,\ N^+>b'\}\le C e^{-d_1 b'}
                               \qquad (b'\ge1).                     \tag{C}
$$
Hacemos estratos enteros $n\le X<n+1$ de la suma de los cuatro módulos de gradientes en (R). En cada uno basta $D_l^U\le C_3+n$. El coste de la prueba de antecesoras y de la banda se acota por
$$
             C w(C_3+n)\min(e^{-d_2 b'},e^{-d_2 n})
                    \le C w(C_3+n)e^{-d_2(b'+n)/2}
$$
usando por separado la cola ordinaria de antecesoras y la segunda línea de (P). Se suman los estratos. No se usa condicionamiento en la selección para la cola ordinaria. El mismo argumento vale con $N^+$ acortado a duración fija $\rho\in(0,1]$ y $T-u\ge1$.

## Las edades pequeñas desde una entrada determinista

Sea $f$ determinista con $|f(j+1)-f(j)|\le B$ para todo $j$. Incluimos su redondeo aumentando $B$ en uno. Para las listas clásicas de dos destinos de tiempo final común, fijas al conocer los relojes hacia esos destinos, definamos $D_l^0$ como $D_l^U$ con entrada $f$ en el corte. Para todo $v\ge0$,
$$
                       \#\{l:J_l^U,\ D_l^0\le v\}
                                     \le C(1+B+v).                  \tag{Y}
$$
En efecto si las listas son $P',Q'$ y los máximos con $f$ son $F^0,G^0$, elegimos un nivel entero $m$ que satisface
$$
             Q'_l-P'_l\le m<Q'_{l+1}-P'_{l+1}.
$$
Se escoge lo más cerca posible de $Q'_{l+1}-P'_l$. Su distancia a ese valor es $\le v+B+1$, pues $Q'_l-Q'_{l+1}\le v$ y $P'_{l+1}-P'_l\le v+B$. Los extremos infinitos no dificultan la elección por la integralidad de los premios accesibles. A su vez $F^0-P'_l-f_l\in[0,v]$ y $G^0-Q'_{l+1}-f_l\in[-B,v]$, así que $|m-(G^0-F^0)|\le 2v+2B+1$. Por orden de las dos clases hay a lo sumo una arista por nivel, como en (324) de 054 §1. Esto prueba (Y).

Si la edad inversa $e=T-u$ es $\le L_0$ con $L_0\ge1$, el crecimiento en $l$ de la altura de entrada es $\le(1+B)$ por la longitud de la lista más larga que llega a $l$, incluyendo el desplazamiento. Denotamos ese crecimiento por $Y_l$. Tiene cola condicional $\le C e^{-d v}$ en $v\ge C_B L_0$ por el conteo factorial, pues las listas de esta entrada son independientes de las dos listas hacia los destinos. Al crecer todas las alturas,
$$
                        D_l^U\ge D_l^0-Y_l .
$$
Si $E$ es una prueba en ese pasado inverso de probabilidad condicional $\le\epsilon_E$ dada la información hacia los destinos, en cada $u$ fijo de esa capa se obtiene
$$
   \mathbb E\sum_l\mathbf1_{J_l^U}
             \mathbf1_{\{D_l^U\le z\}}\mathbf1_E
            \le C_B(1+z+L_0)\sqrt{\epsilon_E}.                       \tag{Y'}
$$
Hasta $Y_l\le C_B L_0$ se usa (Y). En cada banda $n<Y_l\le n+1$ posterior se usa (Y) con $v=z+n+1$ y el mínimo de las dos cotas condicionales, acotado por $C\sqrt{\epsilon_E}e^{-dn/2}$. A $L_0=1$, la misma fórmula cubre la prueba de un gradiente por encima de $x$ con coste exponencial en $x$, pues se usan dos crecimientos y el gradiente de $f$. Cubre asimismo $N^+_\rho>b'$ para $\rho\le T-u\le1$ con coste exponencial en $b'$. Junto con (R) y la suma de estratos anterior se obtiene
$$
   \mathcal M\{0<T-u<\rho\}\le C\rho,\qquad
   \mathcal M\{\rho\le T-u\le1,\ N^+_\rho>b'\}
                       \le C e^{-d b'} .                             \tag{Y''}
$$
En particular no se introduce una potencia mínima de $T$ en la edad de los cambios útiles.

La misma cuenta facilita retirar la estacionariedad temporal al retroceder $L_0$ en el primer paso de (317). Antes de empezar se toma supremo sobre todos los horizontes $T'\le T$ con la misma entrada determinista, en las cantidades $A,A_*$ de la prueba correspondiente. En la capa $T'-u\ge L_0$, la lista al corte con la edad de entrada reducida en $L_0$ y los mismos precios futuros tiene la ley de la prueba en horizonte $T'-L_0$, con la misma coordenada antigua $u$. La región restante se trata con (Y') a coste $C_B L_0(1+z+L_0)\sqrt{\epsilon_E}$. Para usar el supremo se conserva la **misma** pendiente y, en caso de fijación, la misma penalización y el mismo centro, sin recalcular parámetros a la edad menor. Si la banda se acota por $T^{-\epsilon}$ sigue siendo admisible a todo horizonte menor.

## Coste constante y pisos en la recta y el equilibrio

Suponemos (P) para los perfiles y precios tomados aquí. Sea $\mathcal M(1)\ge b_0>0$, o bien esa cota después de promediar el centro de fijación. Por (Y'') fijamos $\rho>0$ suficientemente pequeño para que el coste de $T-u<\rho$ sea $\le b_0/8$. El de $u<1$ es también $\le b_0/8$ para $|i|\ge n_0$ con $n_0$ fijo grande, por los dos conos y la longitud $1/8$ del intervalo de precios. Por (C) y (Y'') elegimos $l$ fijo grande para perder a lo sumo $b_0/4$ al exigir $N_\rho^+\le l$ en el resto. Comprimimos hacia adelante según (S) en la ventana de longitud $\rho$, moviendo $u$ a $u+\tau$ con $\tau=\rho/(l+1)$ y factor $1-\tau/\rho$. Así $\mathcal M(B)\ge b_0/(2e)$ para el silencio de la terna en las últimas $\tau$ unidades antes del cambio, reteniendo $u\ge1$ en la imagen. Sólo se usa la transformación posterior. El reloj auxiliar da las dos marcas con probabilidad $\ge e^{-1}\tau^2/2$. Los valores $|F_i|,|F_0|$ fijados en $\mathcal A$ se preservan. En consecuencia, la ganancia de (522) de 082 §5 con $r=-p\ge0$ pasa a una constante uniforme. Lo mismo ocurre en la integral recortada de 082 §7, o en (F) de revisiones/fijacion_fpp.md v1 tras el promedio, pues allí la ruta mejorada paga a lo sumo $\lambda$ adicional. El argumento prescinde de (H).


**Simplificación con la propuesta de activación directa.** En `revisiones/activacion_contacto.md` v1 §§1–7 se anuncia precisamente el control para $V$ en las dos orientaciones, a partir del módulo (A) que da (551) de 084 v1. En su notación (B1), cuando $d=k$ en (I) se usa la arista $i=k,j=k+1$ con destinos $i_{\rm semilla},0$. Si $d=k+1$ se usa $i=k+1,j=k$ con destinos $0,i_{\rm semilla}$. En ambas orientaciones el déficit es **exactamente** $D_{k,d}$ y la misma condición estricta caracteriza $J_i$. De (B8) con $L=1$ sale (C) directamente, sin (R), sin (B9) como segundo insumo y sin pagar gradiente al cambiar de referencia. $N^+_\rho$ tiene la cota de probabilidad condicional requerida dados el futuro de la lectura inversa y todo el pasado anterior a la última unidad. La prueba de (B7) punto a punto da (Y'') por el mismo argumento de (Y') en la regla $V$. Es suficiente por tanto para el resto de esta nota (B8) con factor $\mathcal A_*$ acotado y (B6) en ambas orientaciones de $V$. Al escribir esto el resultado de activación es una propuesta en revisión independiente.

Sea $r=-p\ge0$, $\lambda=0$, $M_n=\mathbb E|F_{-n}-F_0|$ en la regla de pares. Es no decreciente por (520) aplicado a precio cero, por continuidad desde precios sin empates si se precisa. Con $K$ compacto interior de pendientes, $\ell(T)=\log(2+T)$ y $\kappa_K>0$ pequeño, por (538) de 083 v2 §6 tenemos probabilidad de extremo común $\ge3/4$ para
$$
                   n_0\le j\le n\le\kappa_K T^{2/5}\ell(T)^{-3/5}.
$$
Por Markov, en cada pareja $(-j,0)$ hay además $|\Delta|\le4M_n$ simultáneamente con el extremo común con probabilidad al menos $1/2$. En caso $M_n=0$ la restricción adicional es automática. Para $I=[-4M_n-1,4M_n+1]$ obtenemos $\mathcal M(1)\ge1/16$ en todos esos $j$ usando sólo el evento de extremo común. La ganancia constante sobre ese intervalo y la suma telescópica de 082 §7 dan
$$
       2(4M_n+1)M_n\ge c(n-n_0).
$$
Por (518) pasamos al modelo original con pérdida aditiva acotada, reflejamos para $r<0$ y usamos continuidad a $T$ fijo al precio $1$ cuando es interior. Uniformemente para $r\in K$ y $T$ suficientemente grande, en la ley ordinaria, obtenemos, bajo el insumo de activación,
$$
 \begin{aligned}
 \mathbb E|W_T(r;-n)-W_T(r;0)|&\ge c_K\sqrt n
         && (n_1\le n\le\kappa_K T^{2/5}\ell(T)^{-3/5}),\\
 \inf_m \mathbb E|W_T(r;0)-m|&\ge c_K T^{1/5}\ell(T)^{-3/10},\\
 \operatorname{Var}W_T(r;0)&\ge c_K T^{2/5}\ell(T)^{-3/5}.
 \end{aligned}                                                       \tag{L1}
$$
Aquí $n_1$ es una constante según $K$. Las dos últimas líneas usan el entero inferior del extremo derecho y la desigualdad triangular, pues las lecturas tienen igual ley.

Tomemos $T=(n+2)^{24}$ y acoplemos en los mismos relojes la recta y el equilibrio minimizante $\nu^r$ independiente de la losa. La cota (515) de 081 v1 §6 por gradiente cuesta en la suma de $n$ sitios a lo sumo $C n T^{-1/12}\ell(T)^{3/2}=o(1)$. Así (L1) da en la ley estacionaria espacial
$$
            \mathbb E(S_n^r)^+=\mathbb E(S_n^r)^-
                             \ge c_K\sqrt n\qquad(n\ge n_2).          \tag{L2}
$$
Se usó el centrado exacto de la suma de gradientes. Si además se tiene segunda norma superior $C\sqrt n$, cada signo tiene masa fija a distancia $c\sqrt n$ de cero por Cauchy.

Si se mejora (506) de 081 a cuarta norma $\le C_K\sqrt n$ en todas las edades para la recta y el equilibrio, las sumas de (535) de 083 carecen del factor logarítmico. Entonces $\lambda_r(s)\le C e^{-cs}+Cs^{-1/3}\lambda_r(s/2)^{1/6}$ y la misma inducción da $\lambda_r(s)\le C_K s^{-2/5}$. Las comparaciones de §5 y (538) de esa nota admiten también las potencias puras. En consecuencia se retiran todos los factores $\ell(T)$ de (L1). Este último paso depende de la mejora superior indicada.

Finalmente (B8) cubre literalmente la entrada penalizada indicada al comienzo, con centro arbitrario porque $|\lambda|\le\delta_0$ a tiempo grande. Las estimaciones (A),(J),(K) y su justificación en `revisiones/fijacion_fpp.md` se aplican con $\Lambda=1$ en la adenda de esa nota, sin cambiar los parámetros de penalización. En (J) queda $d\sqrt w\le D_0+C(1+\delta w)$ para toda ventana válida del enunciado allí. Bajo controles cuadráticos en ambos lados en precio interior no nulo, resulta un piso puro de orden $T^{2/3}$ para la varianza de la semilla en la dirección del apoyo, y para la esperanza de la varianza condicional de la recta y del tránsito de equilibrio. Para extender esa última implicación a $p=0$ debe verificarse el correspondiente insumo superior usado en (L)–(M) de aquella adenda. El núcleo de la deducción de (L1)–(L2) funciona también en $p=0$ y prescinde del argumento de fijación.

