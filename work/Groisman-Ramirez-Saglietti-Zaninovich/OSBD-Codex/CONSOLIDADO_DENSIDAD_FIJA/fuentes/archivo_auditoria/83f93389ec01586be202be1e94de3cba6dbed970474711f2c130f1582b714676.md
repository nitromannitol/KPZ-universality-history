# Masa de aristas estrictas a tiempos arbitrarios

Tomemos dos destinos fijos $F,G$ en cualquier orden de filas y épocas, usando las mismas letras para las alturas alcanzadas por el equilibrio. Traslademos a cero la menor de las épocas. Hacia ellos, en un corte $u\in[-N,0)$, escribamos $P_k,Q_k$ para los premios futuros desde $k$. Usamos las listas de (Consulta) dadas por
$$
 \begin{aligned}
 j_1&=i+1,\\
 J_i&=\{P_i,Q_{j_1}\text{ finitos},\quad P_i+Q_{j_1}>P_{j_1}+Q_i\},\\
 b_{i,k}&=\max(P_k-P_i,Q_k-Q_{j_1}),\\
 D_i&=\max_k(h_k(u)+b_{i,k})-h_i(u)
     =\max(F-P_i,G-Q_{j_1})-h_i(u).
 \end{aligned}
$$
Tenemos $b_{i,i},b_{i,j_1}\ge0$ y $\mu(1)<\infty$ a $N$ fijo por el cono de acceso a $F$. Usamos $B=100$ en la definición del peso. Probaremos
$$
         A=\sup_{z\ge0}\frac{\mu(D_i\le z)}{w(z)}\le C,
             \qquad w(z)=\exp[(\log(2+z))^{100}],
 \tag{Aristas}
$$
con una constante independiente de $N$, de los dos destinos y de su separación temporal. Este peso crecerá más rápido que lo necesario para contar los posibles niveles y tiempos de un par de máximos y más despacio que cualquier exponencial de tasa positiva en $z$.

## Dos máximos y un solo cruce

Para cada entero $l$ y cada corte clasificamos los orígenes con al menos un acceso según
$$
           Q_k\le P_k+l \quad\text{o bien}\quad Q_k>P_k+l .
$$
Sean $M_l^F,M_l^G$ los máximos en los dos grupos de $h_k+P_k$ y $h_k+Q_k$ respectivamente, con valor $-\infty$ en vacío. Están acotados por $F,G$ y son no decrecientes al mover el corte hacia el futuro. Una continuación óptima de su propio lado conserva la clasificación. De perderla, empalmar el prefijo con la mejor continuación al destino opuesto habría invalidado la clasificación inicial. El puntaje al continuar no baja. Vale también entre instantes previos y posteriores a una marca con la convención de (Caminos).


A nivel y corte fijos hay a lo sumo un $i$ en $J_i$ con
$$
                   Q_i-P_i\le l<Q_{j_1}-P_{j_1}.
 \tag{Cruce-único}
$$
Para tiempos iguales vale por cruce, en cualquiera de las orientaciones de los destinos. Si $F$ es anterior, de fila $x$, en la lista de filas con acceso a $F$ la segunda clase equivale a la existencia de un $y$ en la época de $F$ con
$$
                 H(k,y)+C_y>H(k,x)+l ,
$$
donde $H$ es el premio hasta esa época y $C_y$ es el posterior hacia $G$. Para $y\le x$ esta condición define un segmento inicial de la lista. Si vale para $k$ y $k'<k$ tiene acceso a $x$, al cruzar los caminos de $k'$ a $x$ y de $k$ a $y$ se obtiene acceso de $k'$ a $y$ con diferencia respecto de $x$ al menos la anterior. Para $y\ge x$ se obtiene un segmento final. Los orígenes con acceso a $x$ forman un intervalo por el cono y los demás viables son de la segunda clase. Luego la primera clase es un intervalo en la lista viable. Si $G$ es anterior, se intercambian los destinos y se toma el nivel $-l-1$ por integralidad. La segunda clase original es entonces el intervalo. En ambos casos sólo cabe un cambio desde la primera a la segunda clase. Esta prueba permite que la diferencia de premios carezca de monotonía espacial.

## Tolerancias y aumento cerca de una fila

Fijemos $z\ge0$ y usemos $h$ sin índice para una tolerancia, con $r_0$ entero grande a elegir. Para $g_0(x)=\lceil\exp[(\log(2+x))^4]\rceil$ pongamos
$$
 \begin{gathered}
 h=r_0\lceil1+z\rceil,\qquad P=g_0(h),\quad W=10P,\quad Z=W^4,\\
 L=g_0(Z),\qquad a=L g_0(L),\quad S=2a .
 \end{gathered}
 \tag{Duraciones}
$$
Recordemos $L_s=\exp(\kappa\sqrt{\log s})$, $R_s=s/L_s^8$. En particular $L_P,L_L,L_a$ dominan, respectivamente, toda potencia fija de $h,Z,L$ a $h$ grande. Los logaritmos de las duraciones son a lo sumo $C(\log h)^{64}$.


En este capítulo llamamos error a una cantidad de módulo $\le C_b A \exp[-(\log h)^b]$ para cada $b>0$ fijo, a $h$ suficientemente grande según $b$. Se pueden multiplicar los errores por cualquier potencia fija de $S$ o de $w(Z)$, pidiendo al comienzo un exponente mayor. Todas las constantes son independientes de $r_0$ para $h$ grande, pues usaremos sólo $z\le h$. Al intersectar con $D_i\le Z$ se pagan como errores las excepciones pequeñas a escala $h$ para pruebas de relojes de las últimas $S$ unidades, por (Consulta), también con auxiliares independientes. Asimismo los excesos de gradiente por encima de $h$ en filas y cortes prefijados de la losa por (Sitio), y los fallos de (Ahorro) con tolerancia $\sqrt s/L_s^2$ en duraciones $s=P,L,a,S$ por la transferencia a varias escalas. Cuando una fila dependa de los relojes de la losa se pedirán las pruebas para toda una lista previa.

Con $Y=h_i(u)$ y las demás alturas al mismo tiempo, definimos $E$ por las condiciones
$$
 \begin{aligned}
 h_k+b_{i,k}&\le Y-3h &&(|k-i|>W),\\
 h_k&\le Y+Z,\qquad b_{i,k}\le Z,\qquad h_k+b_{i,k}\le Y+Z &&(|k-i|\le W).
 \end{aligned}
 \tag{Separar-filas}
$$
Entonces $E$ implica $D_i\le Z$. Probaremos
$$
               \mu(D_i\le z)\le C\mu(E)+\text{error}.
 \tag{Aumentar}
$$
Para cada $i,u$ de la integral añadimos en las últimas $P$ unidades un Poisson independiente de tasa $\lambda=12h/P$ en la banda de radio $R_P$ hacia $(i,u)$. Sobre $D_i\le z$ salvo error hay un óptimo hacia $i$ contenido en la banda. Fijado ese camino antes de añadir, tiene cobros adicionales disponibles de media $12h$, por lo que con probabilidad condicional $\ge3/4$ gana al menos $6h$. Los precios y $J_i$ no cambian.

La densidad respecto de los relojes ordinarios en la banda de volumen $V$ vale $e^{-\lambda V}(1+\lambda)^m$ evaluada en el conteo aumentado $m$. Se cumple $\lambda^2 V\le C h^2/L_P^8$. El logaritmo bajo la ley aumentada tiene media $O(\lambda^2 V)$. Superar $\log 2$ exige una desviación de conteo al menos $d/\lambda$ con costo $\le C\exp[-d'\min(1/(\lambda^2 V),1/\lambda)]$ por Chernoff. Es pequeño a escala $h$ y se descuenta como error sobre el déficit original, bajo la ley conjunta de relojes y auxiliares.


La banda añadida cabe en $[i-2P,i+2P]$. No se mejoran alturas a distancia mayor que $W$ salvo error. Hacia la izquierda es imposible, y para llegar a la derecha el alcance desde la fila $i+2P$ en tiempo $P$ debería superar $8P$, con costo exponencial por dominación con tasa dos. En esa misma dominación el máximo número de cobros hacia cada fila del radio $W$ es $\le40P$ salvo fallo exponencial por (Palabras). Exigimos también los gradientes ordinarios de módulo $\le P$ en radio $60P$ tanto al inicio como al final de esta losa, con fallo admisible por (Sitio). El nuevo puntaje hacia una fila del radio $W$ supera entonces al anterior a lo sumo en $CP^2$, comparándolo con la permanencia desde el inicio. Los valores anteriores en ese radio diferían de $Y$ en a lo sumo $CP^2$. De $D_i\le z$ se sigue allí $b_{i,k}\le z+CP^2$. Se satisfacen las tres condiciones interiores en el ambiente aumentado porque $Z=W^4$. Para el exterior basta el aumento de $Y$ de al menos $6h$ frente a la tolerancia $z\le h$. Por tanto el nuevo evento $E$ junto con la cota de densidad dos tiene masa al menos $(3/4)\mu(D_i\le z)$ menos errores. Quitando las demás condiciones, la masa es a lo sumo $2\mu(E)$ por el cambio de ley. Esto prueba (Aumentar).

## Elegir una trayectoria sin alterar la asociación

Fijamos la entrada a tiempo $u-S$ y los relojes posteriores a $u$. Hacia $(i,u)$ elegimos un óptimo $\chi$ desde esa entrada por prioridad determinista de certificados. Un certificado especifica sus cobros y las decisiones de avance o permanencia, admitiendo omitir marcas verticales, opción que no mejora un óptimo. Se admite el certificado vacío. Su valor suma la altura de entrada y el número de cobros especificados. Al agregar marcas, los certificados ya presentes y sus valores se conservan en esta descripción. Usamos primero el mejor valor y en empates un orden total medible de estas listas que no dependa de las demás marcas, por ejemplo número de cobros, palabra de decisiones y tiempos en orden lexicográfico. La elección existe por el cono finito.

Por (Inserción) múltiple, podemos integrar fijando primero una lista $\pi$ insertada. Se suma por longitud, decisión y filas, con los tiempos ordenados de integración. En los relojes restantes, llamados fondo, sea $E_\pi$ el evento de que valga $E$ y se elija esa lista. Es decreciente. En efecto se excluye todo certificado preferible y en (Separar-filas) se sustituye $Y$ por el valor fijo $Y_\pi$ del certificado, quedando sólo cotas superiores para las otras alturas. Al integrar las probabilidades de $E_\pi$ con la entrada, el futuro, los índices y las listas, con el peso de $\mu$, se obtiene exactamente $\mu(E)$ por la elección única y Tonelli. Usaremos esta descripción antes de toda condición adicional de regularidad en los relojes.


Dividimos la losa en $S/L$ tramos de duración $L$. En cada uno tomamos cajas de anchura $\lceil R_L\rceil$ en la coordenada lateral $x-i+c(u-t)$ para la fila $x$ a tiempo $t$, con paredes en múltiplos de esa anchura. Guardamos las cajas que tocan $[-4R_S,4R_S]$ en tal coordenada. Su unión $\mathcal B$ tiene volumen $\le C S R_S$ usando bordes semiabiertos para las medidas. En cada tramo retiramos las cajas guardadas cuyo cierre toca $\pi$, incluyendo ambas filas de cada avance y ambos lados de los cortes temporales. Sean $\mathcal U_\pi$ las retiradas y $\mathcal R_\pi$ las restantes. No hay marcas de la lista en $\mathcal R_\pi$.

La lista es regular si en cada tramo se retiran a lo sumo $C_0$ cajas con $C_0$ una constante grande fija. El costo de $E$ con $\chi$ no regular es un error. En efecto aplicamos (Ahorro) con duración $S$ hacia $i$ y con duración $L$ en cada tramo hacia todas las filas de su corte final a distancia $\le3S$ de $i$. Basta el perfil ordinario de cada corte, pues cada prefijo del óptimo realiza la altura allí. El rango de la coordenada lateral en cada tramo es por tanto $\le2R_L+2$ fuera de esos fallos. Para una lista regular toda sección de $\mathcal U_\pi$ tiene a lo sumo $C R_L$ filas.

## Un competidor lejos de la lista

Sea $Q_\pi$ la existencia de una trayectoria que llegue a distancia $\le W$ de $i$ en $u$, con valor desde la misma entrada al menos $Y_\pi-2Z$ y con tiempo en $\mathcal R_\pi$ al menos $S/4$. Puede usar las marcas de la lista. Afirmamos que
$$
                   \mu(E)\le 4\mu(E,Q_\chi^c)+\text{error}.
 \tag{Lejos}
$$
Para cada lista fija aumentamos la tasa del fondo en $\mathcal R_\pi$ en $\lambda=40Z/S$. Si antes se tenían $E_\pi$ y $Q_\pi$, al certificado elegido de $Q_\pi$ antes del cambio se agregan cobros de media al menos $10Z$. La probabilidad de ganar a lo sumo $3Z$ es $\le C e^{-dZ}$. Ganar más violaría $h_k\le Y_\pi+Z$ en la fila de llegada. Como $E_\pi$ es decreciente se sigue para la ley aumentada
$$
          \mathbb P_+(E_\pi)\le
                \mathbb P(E_\pi,Q_\pi^c)+C e^{-dZ}\mathbb P(E_\pi).
$$
El último término integrado es un error por $\mu(E)\le A w(Z)$.


El miembro izquierdo equivale a integrar la densidad de la nueva ley sobre $E_\pi$ bajo la original. En $\mathcal R_\pi$ el conteo del fondo es el conteo total, pues no hay puntos de la lista. Antes de seleccionar $\chi$, para $\mathcal B$ y cada una de sus cajas imponemos que el conteo total difiera del volumen $V$ en a lo sumo $(1+\sqrt V)(\log S)^{B_2}$. Por Chernoff el fallo de cada prueba tiene probabilidad $\le C\exp[-d(\log S)^{B_2}]$. Hay un número polinómico en $S$ de pruebas. Para cada exponente de error solicitado se puede fijar $B_2$ suficientemente grande y aplicar (Consulta) sobre $D_i\le Z$.

En una lista regular se restan del total a lo sumo $C S/L$ cajas, de volumen a lo sumo $C L R_L$ cada una. En consecuencia el logaritmo de la densidad en módulo se acota en la realización original por
$$
 \begin{aligned}
 &C\lambda^2 S R_S+
    C\lambda(\log S)^{B_2}\!\left(\sqrt{S R_S}+(S/L)\sqrt{L R_L}\right)\\
 &\quad\le C Z^2 L_S^{-8}+
    C Z(\log S)^{B_2}\big(L_S^{-4}+L_L^{-4}\big)=o(1).
 \end{aligned}
$$
Se usa (Duraciones), en particular $\log S=O((\log L)^4)$ y $L_L$ domina todo producto de potencias fijas de $Z,\log S$. El control simultáneo de conteos permite usarlo con las cajas tocadas por la lista sin imponerlo en la ley aumentada. Al reintegrar, el miembro izquierdo es al menos $\mu(E)/2$ menos errores. Esto prueba (Lejos) con holgura.

## Un competidor cercano que evita la lista

Sea $Q'_\pi$ la existencia en una de las dos mitades de longitud $a$ de un camino con las siguientes cuatro propiedades.

- No cobra marcas de $\pi$ en esa mitad.
- Termina la mitad a distancia $\le3S$ de $i$.
- Ocupa $\mathcal U_\pi$ por tiempo al menos $a/2$.
- Su premio en la mitad cumple $H+r\Delta i-ja\ge-\sqrt a/L_a^2$.

Sea $\widetilde Q_\pi$ la existencia de un camino en el fondo solo, con las últimas tres propiedades. Entonces $Q'_\pi\subseteq\widetilde Q_\pi$, puesto que un camino que no cobra marcas de la lista sobrevive al retirarlas. Esta inclusión basta aunque una permanencia en la fila de una marca reinsertada obligue a cobrarla. A lista fija $\widetilde Q_\pi$ es creciente en el fondo. Para una lista regular tiene probabilidad pequeña a escala $a$ por (Delgada), ya que $C R_L\le L_a$ a $h$ grande y hay $O(S)$ destinos por mitad.


Por asociación de los relojes, la probabilidad de intersección de $\widetilde Q_\pi$ con $E_\pi$ decreciente está acotada por el producto. En esta aplicación se fijaron la lista, la entrada y el futuro. La asociación para el fondo se obtiene también proyectando sobre conteos en particiones finitas crecientes que generen la información, pues los puntos uniformes condicionados se pueden acoplar por inclusión en cada conteo. La desigualdad para los conteos independientes pasa al límite por convergencia de martingalas. Reintegrando, el factor de $E_\pi$ cuesta a lo sumo $\mu(E)\le A w(Z)$ y la parte de listas no regulares es un error. Así
$$
                           \mu(E,Q'_\chi)\le\text{error}.
 \tag{Cerca}
$$

## Aumento forzado de un máximo

En $E$, salvo errores, imponemos $|h_{j_1}-Y|\le h$ y los controles de (Ahorro) para todos los óptimos en las últimas $S$ unidades hacia las filas en radio $W$ de $i$. Están en $\mathcal B$, pues $W=o(R_S)$, y en radio $3S$ al tiempo medio. Imponemos también la cota inferior $H+r\Delta i-ja\ge-\sqrt a/L_a^2$ en cada mitad de esos caminos. Se obtiene pidiendo (Ahorro) hacia todas las filas posibles al final de cada mitad. Los prefijos de un óptimo realizan la altura ordinaria.

Sea $l$ el entero más próximo a $b_*=Q_{j_1}-P_i$ entre los permitidos en (Cruce-único). Éstos existen por $J_i$. La distancia a $b_*$ es $\le Z+1$, porque
$$
   Q_i-P_i-b_*\le b_{i,i}\le Z,\qquad
   b_*-(Q_{j_1}-P_{j_1})\le b_{i,j_1}\le Z .
$$
Además $F-Y-P_i\in[0,Z]$ y $G-Y-Q_{j_1}\in[-h,Z]$ usando los competidores $i,j_1$. Por tanto
$$
  |l-(G-F)|\le5Z,\qquad M_l^F(u)\ge F-Z,\qquad M_l^G(u)\ge G-2Z .
 \tag{Últimos-niveles}
$$
Los ganadores de ambos lados están a distancia $\le W$ de $i$ porque fuera el puntaje con el precio corregido es a lo sumo $Y-3h$, inferior al de los dos competidores en sus propios lados. Sus alturas ordinarias son al menos $Y-h-Z\ge Y-2Z$ por la cota sobre los precios en el interior.


Supongamos ahora que faltan $Q_\chi,Q'_\chi$ y que ninguno de los dos máximos aumentó en $[u-S,u]$. Elegimos para cada lado un origen que realice su máximo en $u-S$ y una continuación óptima a su propio destino. El máximo correspondiente es finito porque lo es en $u$ y permanece constante. La continuación conserva su clase y realiza en todo corte de la losa tanto la altura ordinaria como el máximo de su lado, pues de lo contrario se mejoraría ese máximo. Denotemos los dos caminos por $\pi_F,\pi_G$.

Si en el sentido del tiempo se puede pasar de $\pi_F$ a $\pi_G$ por un tramo de $\chi$ entre dos encuentros, el origen $k$ de $\pi_F$ puede obtener hacia $G$ el puntaje $M_l^G$. En efecto los tres caminos tienen las alturas ordinarias en los encuentros, de modo que se pueden concatenar. Se sigue
$$
      M_l^G\le h_k(u-S)+Q_k(u-S)\le M_l^F+l.
$$
En el orden inverso, desde el origen de $\pi_G$ se podría obtener hacia $F$ el puntaje $M_l^F$, dando $M_l^G>M_l^F+l$ por su clasificación estricta. No pueden valer ambos órdenes. Se cuentan como encuentros las coincidencias de fila justo antes o justo después de una marca, en ese orden temporal. En consecuencia en alguna de las dos mitades uno de los caminos evita por completo a $\chi$. Si ambos lo encontrasen en cada mitad se podrían usar la primera mitad y la segunda para empalmar en ambos órdenes.

Ese camino está en $\mathcal B$, con valor hacia su fila en $u$ al menos $Y-2Z$. Como no ocurre $Q_\chi$, pasa menos de $S/4$ en $\mathcal R_\chi$. En la mitad disjunta ocupa por tanto $\mathcal U_\chi$ al menos $S/4=a/2$, sin cobrar ninguna marca de la lista. El destino y el premio de esa mitad cumplen también las condiciones de $Q'_\chi$, contradicción. El argumento usa duraciones anteriores a ambos destinos aunque éstos difieran en tiempo.

## Contar en una sola realización

Usamos un ancla común anterior a $-N-S$. Los niveles posibles de (Últimos-niveles) se reducen a lo sumo a $10Z+1$ porque la diferencia $G-F$ es la misma en toda la realización. A nivel fijo y corte fijo sólo cabe una arista por (Cruce-único). Para uno de los dos máximos hubo un aumento en la última losa. Su último aumento antes del corte tiene valor posterior a distancia $\le2Z$ de la cota terminal. Hay a lo sumo $2Z+1$ aumentos de esta clase por máximo porque son enteros y crecientes, incluso si el primero viene de $-\infty$. El horizonte extendido tiene cono finito y sólo hay finitos saltos. Cada aumento puede pagarse por una longitud de tiempo a lo sumo $S$.


Juntando (Aumentar), (Lejos), (Cerca), los fallos ya acotados y el conteo anterior, queda
$$
              \mu(D_i\le z)\le C S Z^2+C' A/h .
$$
Tomamos $r_0$ fijo suficientemente grande para la cota con exponente de error uno y $C'/r_0\le1/2$. Como $\log(SZ^2)\le C_{r_0}(1+\log(2+z))^{64}$, dividir por $w(z)$ y tomar supremos da $A\le C''+A/2$. La cantidad $A$ era finita de antemano a $N$ fijo. Esto demuestra (Aristas).

## Exponencial en el contacto

En la notación de (Datos-arista), con $m_i=f_i+f_{j_1}$ y $K_i$ el conteo de antecesoras en la unidad precedente, para algún $d>0$ se tiene
$$
      \int_{-\infty}^0\mathbb E\sum_i
        \mathbf1_{\{X_F>0,\ d_G>d_F\}}e^{d(m_i+K_i)}\,du\le C .
 \tag{Contacto}
$$
En efecto esas dos condiciones implican en el ambiente sin las inserciones, con $b_i'=h_i(u)+f_i$,
$$
 \begin{aligned}
 b_i'+P_i>F,\qquad &d_F=(1+P_{j_1}-P_i)^+,\\
 1+b_i'+Q_{j_1}>G,\qquad &d_G\le(1+Q_{j_1}-Q_i)^+ .
 \end{aligned}
$$
Así hay acceso para $P_i,Q_{j_1}$ y se tiene $J_i$, incluso si falta algún acceso cruzado. Por integralidad $F-P_i,G-Q_{j_1}\le b_i'$ y entonces $D_i\le f_i$. Si $m_i+K_i=l$ basta el umbral de déficit $l$. Para $l$ grande alguno de los dos gradientes tiene módulo $\ge l/4$ o $K_i\ge l/4$. Por (Sitio) en $\ell=0$ y (Consulta) de duración uno con la cola de $K_i$, el costo de esa clase en la integral sin exponencial a horizonte $N$ es $\le C w(l)e^{-d' l}$. Para $l$ acotado basta (Aristas). Como $\log w(l)=o(l)$ se puede sumar con $0<d<d'$ y retirar $N$ por monotonía. La cota incluye cualquier orden de las dos épocas terminales.

