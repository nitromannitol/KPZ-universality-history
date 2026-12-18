# Módulo en ventanas crecientes y cartas inclinadas

**15 de diciembre de 2026. Objetivo B.** Extendemos el control de [288] después de la prueba de curvatura. En la carta del precio exacto el incremento espacial cuesta casi la raíz cuadrada de la distancia, el temporal casi la raíz cúbica. En ventanas crecientes se separa la forma determinista en el desplazamiento real y se mide el incremento en cartas de velocidad variable.

## 1. Enunciado

Usamos la notación de [381, (1), §5], con $0<c\le c_0<1$, $K=cT$, $B=K^{1/3}$, $\theta\in[0,1)$ y $C(z)=V'(z)$. Escribimos $A^+$ para el campo con piso y $A$ para el crudo. Para $m\ge2$ fijo y $L\ge1$ sea
$$
 \mathcal D_L=\{(x,s;y,t): |x|,|y|\le L,\ |s|,|t|\le m,\
                                             d=t-s\ge1/m\}.
$$
Hay $\eta>0$ tal que para $L\le\eta B$ está bien definido, en una ampliación fija de los precios de [361, (2)], el $z$ cercano a $p$ dado por
$$
      C(z)=1+\frac{\omega (y-x)}{Bd}.
$$
Centramos con la función
$$
  \Phi(l,d)=\frac{dB^2}\alpha
       \{V(z)-V(p)-(z-p)C(z)\},\qquad l=y-x.
$$
Aquí usamos la diferencia real de coordenadas en $\Phi$ y los índices efectivos de los pisos en $A^+$. Escribamos $E=A^+-\Phi$.

**Proposición.** Para $0<\epsilon<1/4$, $1\le q<\infty$ y $K$ suficientemente grande se tiene
$$
 \begin{aligned}
   \left\|\sup_{\mathcal D_L}|E|\right\|_q&\le C L^\epsilon,\\
   \left\|\sup |E(P)-E(P')|\right\|_q
        &\le C L^\epsilon\left(B^{-1+\epsilon}
                     +(\sqrt{a+L b}+b^{1/3})^{1-\epsilon}\right).    \tag{1}
 \end{aligned}
$$
En la segunda línea se toman pares $P,P'$ del dominio con diferencias espaciales $\le a$ y temporales $\le b$, en cada coordenada. Valen todas las convenciones de inclusión de marcas en los tiempos, incluso dos distintas en la segunda línea. La probabilidad de alguna falta de acceso es $\le C e^{-d_0 M^2 K}$. Los supremos se pueden entender con mayorantes medibles. Las constantes dependen sólo de $c_0,m,\epsilon,q$. Además
$$
       -C l^2\le\Phi(l,d)\le-c_1 l^2,\qquad
        |\partial_l\Phi|\le C |l|,\qquad |\partial_d\Phi|\le C l^2.  \tag{2}
$$
Para el paisaje se tiene (1) con $E=\mathcal L+(y-x)^2/d$, $L$ arbitrario y sin el primer término dentro del paréntesis.

En particular se consiguen incrementos casi de orden $1/2$ y $1/3$ en cada compacto fijo con un solo costo microscópico $B^{-1+\epsilon}$. No se afirma regularidad continua del crudo a tiempo finito. Los parámetros del modelo y el marco son deterministas, el control interno es simultáneo.

Los antecedentes son [287]–[288], [325] y [361]. Para el complemento interior de $M$ acotado se cotejaron de nuevo el 15 de diciembre los capítulos de `../avances/auditoria_kpz/prueba/` 60 líneas 119–184, 8d40c343c8410f87 y 61 líneas 1–55, 82b19268d9721929. Se usan (Origen-E), (Puente-E) y (Dos-puntos) del segundo con las dependencias de [360, §2]. Figuran verificadas en `DEPENDENCIAS.md` 93360f01eb8804ca. Nos servimos del argumento de los semiejes del primero con el paso de inclinación dictado por la malla. La prueba es independiente de [382].

## 2. Estimaciones de punto a punto en la carta propia

Tomemos $z_0$ en la ampliación de [361, (2)], con margen fijo para nuevas perturbaciones. Consideremos la carta en que las filas son
$$
 i_t(X)=\lfloor\theta'+C(z_0)Kt+\omega B^2 X\rfloor ,
$$
con cualquier fase y traslación común de filas. La altura $F$ usa $H^+/M$, suma $z_0(j-i)$, resta $M K(t-s)v(Mz_0)$ y divide por $\alpha B$. Conservamos $\alpha,\omega$ de la dirección inicial, que están acotados con sus inversas. En este apartado las coordenadas espaciales de ambos extremos están en un compacto fijo y los tiempos en una ampliación de $[-m,m]$ con diferencia al menos $1/(2m)$.

Para $w\ge1$ grande la altura centrada con piso en tiempo reducido $w$, sin dividir por $\alpha B$, tiene norma $\le C_q w^{1/3}$ sobre todas las parejas de ventanas de radio $D w^{2/3}$ alrededor de las filas $i_0,i_0+C(z_0)w$, $D$ fijo. Se aplica [287, (1)] con [325, (4)] para $M$ grande según $q$, y (Puente-E) en el compacto de precios físicos restante. El acceso falla con probabilidad $\le C_D e^{-d_1M^2 w}$. En efecto el desplazamiento está en $[0,(1-\delta)M^2 w]$ para cierto $\delta>0$ por la elección de la ampliación, disminuyéndola si hace falta. El conteo de los avances sucesivos posibles es de Poisson de media $M^2w$. La unión sobre los pares es polinómica en $w$. Para $z$ en esa misma ampliación, la máxima distancia de los orígenes óptimos de equilibrio hacia un destino determinista a su fila característica en duración $w$ tiene norma $\le C_q w^{2/3}$ por [286, §2], [325, (4)] y (Origen-E).

Sea $h\le h_0$ y supongamos $Bh\ge B^\xi$ con $0<\xi<1$ fijo. Para dos puntos deterministas que difieren en una coordenada espacial en a lo sumo $C h^2$ o en una temporal exactamente en $h^3$ se tiene
$$
                          \|F(P)-F(P')\|_q\le C_q h.               \tag{3}
$$
Se admiten errores acotados en los índices. Empleamos para el destino $j$ de una de las parejas las dos entradas de equilibrio ordinario con precios reducidos $z_\pm=z_0\pm 1/(Bh)$, independientes de los relojes del intervalo y evolucionando con ellos. Por [361, (2)] los orígenes de los dos precios se centran a distancia al menos $d_2 B^2/h$ de la característica original, en sentidos opuestos. Para $h_0$ pequeño la separación restante respecto del origen $i$ sigue siendo de ese orden. Por los momentos anteriores hay orígenes estrictamente a ambos lados salvo fallo $O_N(h^N)$ a cualquier orden fijo. Se incorpora al fallo la falta de acceso de las parejas fijas.

En el éxito rige la desigualdad de [288, (4)] para cualquier destino, con $z_-$ hacia la derecha y $z_+$ hacia la izquierda. En efecto las dos trayectorias pertinentes se encuentran, pues la de equilibrio al destino base parte del lado correspondiente del origen y los pasos de avance son de una fila. El intercambio no pierde cobros. En espacio se aplica en ambos sentidos y se usa [361, (3)] para la altura de equilibrio. El costo después de centrar de nuevo es a lo sumo
$$
        C_q\left(\frac{\sqrt{1+h^2 B^2}}{B}
                +\frac{1+h^2 B^2}{B^2h}\right)\le C'_q h .
$$
En el fallo se usan Hölder y el momento a orden doble de los valores con piso.

Al aumentar el tiempo final en $h^3$, se baja el incremento concatenando el puente de duración $h^3 K$, con avance a distancia acotada del característico. Su costo en norma en acceso es $O_q(h)$ y el fallo de ese acceso cuesta $C e^{-d_1 M^2(Bh)^3}$. Aquí se usa la condición
$$
                    Bh\ge B^\xi,\qquad 0<\xi<1                     \tag{4}
$$
con $\xi$ fijo, para que este fallo sea de cualquier orden en $h$. Por arriba, en la fila de corte de un óptimo largo la desigualdad de semiejes permite reemplazar la diferencia desde el destino inicial por el incremento de cualquiera de los dos equilibrios según el lado. Maximizar sobre las filas de corte da el mayor de los dos incrementos de equilibrio en la extensión, como en [288, §2]. El desfase de la nueva fila respecto de la dirección inclinada cuesta $O(1+h^2 B^2)$ en filas. El costo determinista de recentrar la extensión en altura reducida es a lo sumo
$$
 C\left(Kh^3 |z_\pm-z_0|^2+|z_\pm-z_0|\right)\le C' Bh
$$
por [361, (2)] y el redondeo. El costo estocástico tras dividir por $B$ se acota por $C_q h$ usando [361, (3)]. Esto prueba (3) en el tiempo final bajo (4).

Para el origen reflejamos los dos índices y los tiempos, como en [288, §2]. A tiempos deterministas el máximo con piso entre los destinos $j,j-1$ es el máximo reflejado entre los destinos $-i,-i-1$ desde $-j$, por inversión de las listas. Se tiene $j>i+1$ en las parejas consideradas. Reemplazar cada una de las dos primeras opciones por el respectivo máximo manteniendo su centro cuesta $O_q(h)$ por el cambio final de una fila y la cota $|z_0|/B$. El centro de la primera opción es igual en las dos orientaciones. La reflexión sólo cambia los pisos en un número acotado de filas. Se obtiene la estimación para las dos coordenadas iniciales. En particular (3) se usará siempre con (4).

## 3. El último nivel de la malla

En la carta propia tomemos mallas diádicas con pasos $h^2$ en espacio y $h^3$ en tiempo. Se comienza con $h$ fijo suficientemente pequeño y se termina en $h_*\in[B^{-1+\xi},2 B^{-1+\xi})$. En un compacto fijo dentro del dominio, usando ampliaciones para las comparaciones, hay $O(h^{-10})$ aristas a cada nivel. El máximo de sus incrementos tiene norma $p_0$ a lo sumo $C_{p_0}h^{1-10/p_0}$ por (3). Para $p_0>10$ se encadenan los vértices hasta cualquier nivel anterior por un número acotado de aristas por nivel, sumando la serie geométrica.

Pasamos al campo físico en todos los puntos del compacto. Se acorta por dentro a tiempos reducidos enteros, sin cambiar filas. Para las parejas largas hay $O(K^4)$ candidatos. El fallo de acceso total cuesta $\le C e^{-d_3 M^2 K}$. Cada extremo se puede prolongar verticalmente en un tiempo reducido $\le1$ con el premio de todas las permanencias. El módulo del costo centrado en altura reducida está dominado por el máximo del conteo centrado de un subintervalo dividido por $M$ más $|V(z_0)|$. Este último término es acotado por [208, (4)] para $M$ grande en compactos negativos y continuidad para el resto. Por la desigualdad maximal de Poisson y la unión sobre $O(K^2)$ filas y unidades de tiempo, el máximo de tales costos tiene norma $p_0$ a lo sumo $C_{p_0}K^{2/p_0}$. Se incluyen ambos convenios de extremos, separando las épocas de marcas o tomando límites laterales.

Esto da una cota cruda polinómica en $K$ de toda norma fija del supremo de $|F|$. Para la parte negativa se usan los momentos de los candidatos enteros anteriores y la prolongación, y en el fallo de acceso el piso cuesta $O(MK)$ antes de dividir por $B$, absorbido por la exponencial. Para la parte positiva basta prolongar por fuera a tiempos enteros y usar el control superior de esos candidatos. Son también $O(K^4)$, con las mismas cotas de ventanas. Si falta acceso al crudo, el valor con piso centrado no tiene exceso positivo para $K$ grande. En efecto la parte determinista vale $M Kd(z_0 v'(Mz_0) M-v(Mz_0))+O(B^2)$ en altura reducida. El coeficiente entre paréntesis es $-G(v'(Mz_0))\le-1$, por dualidad y [208, (2)]. Para la última desigualdad, hacia $n/T\to c'<1$ se avanza en cuanto es posible y se permanece desde la última llegada. Los $n$ avances más los cobros posteriores dan al menos $T-o_{\mathbb P}(T)$ en probabilidad por la ley de los grandes números para la suma de $n$ exponenciales y la independencia del futuro.

Dado un punto cualquiera, tomamos una pareja de vértices interior y otra exterior con tiempos a distancias entre $h_*^3$ y $2h_*^3$ del real, espacialmente redondeadas en cada extremo a distancia $\le h_*^2$. Los cuatro conectores tienen duración reducida comparable con $(Bh_*)^3$ y desfase a lo sumo $C(1+(Bh_*)^2)$ respecto de la característica a precio $z_0$. Acortando de nuevo por dentro a enteros se conserva el alcance de las ventanas. La cota del §2 da, a todo orden $p_0$, costo en norma $\le C_{p_0}h_*$ en unidades finales por candidato entero con piso, y el costo de fallo de acceso después de la unión es a lo sumo $C K^4 e^{-d_4 M^2 B^{3\xi}}$. En el acierto el máximo de los costos de estos conectores con sus prolongaciones verticales tiene norma $p_0$ a lo sumo
$$
                  C_{p_0}(K^{4/p_0}h_*+K^{2/p_0}/B).
$$
La concatenación interior da el minorante en el punto real y la exterior el mayorante, pues la suma de los centros es exacta. En una marca a tiempo extremo puede repartirse el cobro al lado que la incluye. Los conectores usan los convenios complementarios, y los extremos de malla y enteros deterministas carecen de marcas casi seguramente. Las cotas del acierto cubren así elecciones arbitrarias de los parámetros dentro del compacto. En el fallo se usa la cota cruda a orden doble y la probabilidad anterior.

Sea $h=\max\{\sqrt a,b^{1/3},h_*\}$. Para $h$ pequeño, dos puntos a separaciones $a,b$ se remontan a una malla de parámetro entre $h$ y $2h$. Los vértices resultantes se unen por un número acotado de aristas. Para $h$ mayor basta el control de los supremos desde la primera malla. Con $0<\xi<\epsilon/4$, eligiendo $p_0$ suficientemente grande según $q,\epsilon$ se sigue, en el compacto de esta carta,
$$
 \begin{aligned}
     \|\sup |F|\|_q&\le C_q,\\
     \|\sup |F(P)-F(P')|\|_q
           &\le C_{q,\epsilon}
              \left(B^{-1+\epsilon}+(\sqrt a+b^{1/3})^{1-\epsilon}\right).
                                                                    \tag{5}
 \end{aligned}
$$
Se puede usar, por ejemplo, $10/p_0<\epsilon/4$ y $12/p_0<\epsilon/4$. Los máximos de costos son sobre conjuntos finitos o intervalos de conteo de una fila. Esto provee mayorantes medibles. También se aplica la separación en marcas y pisos de [288, §4].

## 4. Cartas de velocidad constante

Escribimos $W(v)=V(z)-V(p)-(z-p)v$ para $C(z)=v$ en la ampliación. Entonces $W(1)=W'(1)=0$, $W'(v)=p-z$ y $W''(v)=-1/V''(z)$ está entre dos constantes estrictamente negativas. Se deduce (2) por diferenciación exacta de $d B^2 W(1+\omega l/(Bd))/\alpha$.

Usamos enteros $r,j$ con $|r|,|j|\le C_m L$ y las cartas
$$
            x=j+rs+X,\qquad y=j+rt+Y,\qquad
            C(z_0)=1+\omega r/B.
$$
Basta considerar $|r|\le2mL+1$ y $|j|\le L+m(2mL+1)+1$. Reducimos $\eta$ de §1 para que los precios de todas estas cartas tengan el margen de §2. Si $a+Lb\le1$ se puede situar cada pareja de puntos de (1) en una sola carta con $X,Y$ en un compacto fijo según $m$. Para el primer punto se redondea $l/d$ a $r$ y $x-rs$ a $j$. La variación de las abscisas nuevas es $\le a+|r|b$.

En esta carta las filas son las de §2 con un desplazamiento y una fase deterministas. Con $v_0=C(z_0)$, $v=1+\omega l/(Bd)$ se tiene
$$
 A^+(P)=F(X,s;Y,t)+
       \frac{dB^2}\alpha\{W(v_0)+W'(v_0)(v-v_0)\}+e(P),
                        \qquad |e(P)|\le C/B.                      \tag{6}
$$
El único error viene del redondeo del avance en el cambio de precio. Tras sustraer $\Phi$, la parte determinista que queda aparte de $e$ es acotada junto con sus primeras derivadas en $X,Y,s,t$. En efecto $v-v_0=\omega(Y-X)/(Bd)=O(1/B)$, sus derivadas tienen el mismo orden, y en la diferencia afín el valor de la llave menos $W(v)$ es $O(B^{-2})$ con derivada respecto de $v$ de orden $B^{-1}$. La contribución se absorbe en (5).

Se toman máximos sobre $O_m(L^2)$ cartas. Usando (5) a orden superior a $q$ y $2/\epsilon$ se pierde a lo sumo $C L^\epsilon$. En la probabilidad de acceso basta absorber la unión en la exponencial. Para $a+Lb>1$ la segunda línea de (1) se sigue de la primera. Esto prueba (1) en OSBD.

Por último, en cada dominio fijo se puede tomar una dirección fija en [360, (2)] y pasar al límite por Fatou en (1). Para esa dirección $W''$ es continua, y $\omega^2=2\alpha V''(p)$ da uniformemente $\Phi(l,d)\to-l^2/d$. La constante en (1) era común a todos los radios en su rango, así que la cota límite sirve para todo $L$. $\square$
