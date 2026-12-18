# Activación de contactos por una travesía en el pasado

**Conclusión condicional para revisión.** Bajo (A) de *revisiones/ganancia_tubo.md* se obtiene el control de *054* §1 con peso $\exp(z/\log^{100}(C+z))$ en todo compacto interior de pendientes. Se admiten destinos a tiempos distintos, testigos a distancia $d\ge1$, rectas de edad finita, una penalización angular pequeña y la regla simétrica de pares. La integral en tiempo y precio de los contactos anchos de radio $h$ es $\le C h^2\exp(2h/\log^{100}(C+2h))$ para $h\ge1$, sin dependencia del horizonte. La variante de la travesía sin hipótesis angulares, con $a<1/4$, no alcanza para los pesos de esta prueba.

15 de diciembre de 2026, Santiago de Chile (UTC−3), versión 1. Investigación interna de BD. El principio de buscar una región regular sobre un camino y redibujarla proviene de [*Fluctuations and curvature in planar first-passage percolation*, archivo del 13 de diciembre](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), líneas 604–714. En BD se cobra un aumento de los máximos de *054*. Para evitar una conexión dirigida entre dos visitas demasiado próximas se dejan márgenes en ambos extremos de la cuerda antigua y se comparan alturas desde los dos lados.

## 1. Insumos, leyes y enunciado

Insumos de *avances/* con sus versiones de trabajo. *001_insercion* v2 §§1–4, *002_afin* v2 §§1–4, *003b_diferenciabilidad* v2 §2, *004_gradientes* v1 §§3–4, *007_equilibrio* v2 §§1–3, *009_frente* v2 §5, *010_semilla* v2 §2, *013_penalizacion* v2 §1, *018_extincion* v1 §3, *032_apoyos* v1 §§1–3 y *081_separacion* v1 §§1–6. En particular (506) cubre (168) en los compactos ampliados para (184). De *046_vecinas* v1 §§1–2 uso el entrelazamiento y el orden. Se adaptan *053* v1 §§1–2 y *054* v1 §§1, 6–7. No se usa (323) como insumo.

Sean $K\Subset(-r_*,r_*)$ compacto de pendientes y $q\in K$, con $R=-g'$ y $\mathcal I$ de *010*. Se pueden ampliar y reflejar los compactos de precios con margen. Fijamos
$$
     0<d_0<d_1<d_2<1,\qquad
     \max_K |q|<R(d_0),\qquad [-d_2,d_2]\Subset\mathcal I .
$$
Por continuidad y monotonía de $R$ esto es posible. **Hipótesis angular.** En *revisiones/ganancia_tubo.md* v1 §§1,4–6 se admite (A) en $[-d_1,d_1]$ con margen para usar (U) y (D) con $b=(\log h)^{-102}$ y $\xi=1/10$. Bastaría como hipótesis el lema de travesías con estos parámetros.

Relojes ordinarios independientes unitarios en la recta. En BD clásico una marca en $i$ permite permanencia en $i$ de premio uno o salto hacia $i$ desde un vecino de premio cero. En la regla de pares $V_i$ la transición es $(x,y)\mapsto(\max(x+1,y),\max(x,y))$. Sólo cobra la permanencia en $i$ y ambos sentidos de cruce son gratuitos. Se permiten omisiones y los retornos usan los relojes originales. Se conservan los valores $-\infty$ de los núcleos inaccesibles.

Para BD clásico se admiten el equilibrio minimizante $\nu^q$, la recta $-qi$ o su redondeo con fase uniforme común. Para pares se admiten las imágenes por $(L_0 f)_i=\max(f_i,f_{i-1}-1)$, incluida la recta salvo una constante. El entrelazamiento $L_0 U_i=V_iL_0$ preserva esta representación. También se admite, en cualquiera de las reglas, una entrada con gradientes en $[q-\delta_0,q+\delta_0]$ para $\delta_0>0$ suficientemente pequeño según $K$. Esto incluye $-qi-\lambda|i-y_0|$ para $|\lambda|\le\delta_0$. Se permite sumar al dato una perturbación acotada por una constante fija en norma uniforme. Los relojes posteriores son independientes de la entrada. Para edades finitas se fija un único tiempo inicial $t_0$. En equilibrio se puede prolongar el pasado cuanto haga falta y anclar las alturas antes de las operaciones. Sólo cuentan las diferencias entre alturas.

Sean $F,G$ las alturas de dos destinos deterministas. El tiempo terminal menor es cero. Para $u\in[-N,0)$, $N\ge1$, requerimos además $u\ge t_0$ en el caso de edad finita. Los premios futuros $P_k,Q_k$ desde $(k,u)$ valen $-\infty$ si no hay acceso. Una marca de corte se cuenta en el pasado. Para un entero $d\ne0$, $j=i+d$, $d'=|d|$, sea
$$
 \begin{aligned}
   J_i&=\{P_i,Q_j>-\infty,\ P_i+Q_j>P_j+Q_i\},\\
   b_{i,k}&=\max(P_k-P_i,Q_k-Q_j),\\
   D_i&=\max_k(h_k(u)+b_{i,k})-h_i(u)
        =\max(F-P_i,G-Q_j)-h_i(u),\\
   \Lambda(X)&=\int \mathbb E\sum_i\mathbf1_{J_i}X_i(u)\,du .
 \end{aligned}
 \tag{B1}
$$
Se pueden intercambiar los destinos. La integral puede reemplazarse por suma sobre una malla de paso uno trasladada determinísticamente. En ambas convenciones afirmo
$$
      \Lambda(D_i\le z)\le C w(z+d'),\qquad
      w(x)=\exp\!\left(\frac{x}{\log^{100}(C_*+x)}\right),\quad z\ge0 .
 \tag{B2}
$$
Tomamos $C_*\ge e^{201}$ fijo, de modo que $x/\log^\gamma(C_*+x)$ sea creciente para todos los exponentes $0\le\gamma\le100$. Es subaditiva por decrecimiento del cociente por $x$. Se puede incluir cualquier coeficiente positivo fijo en el exponente de $w$ ajustando constantes. La cota es uniforme en $q,N,d$, posiciones y tiempos terminales y tiempo inicial.

Para un precio real $c$ clasifiquemos las filas viables por $P_k\ge Q_k-c$ o $P_k<Q_k-c$. Si en $i,j$ a distancia $\le h$ hay testigos de clases opuestas que ofrecen $h_i(u)+P_i$ y $h_j(u)+Q_j-c$ ambos $\ge\max(F,G-c)-h$, entonces $|G-F-c|\le h$ y vale $J_i$. Si $h_i\ge h_j$ se tiene $D_i\le h$ y si $h_j>h_i$ se intercambian las lecturas y el signo de $d$. Por unión en $d$ e integración en $c$, (B2) da
$$
 \int_{\mathbb R}\!\int\mathbb P(\text{contacto ancho de radio }h
                 \text{ en }u\text{ a precio }c)\,du\,dc
          \le C h^2 w(2h),\qquad h\ge1 .
 \tag{B3}
$$
Esto incluye la convención de empates de *081*, por integración en precio o cambio del lado de desempate. Las compensaciones deterministas de las dos alturas sólo trasladan el precio.

## 2. Precios enteros, conteo y edades iniciales

En $J_i$ puede elegirse un precio entero $l$ tal que
$$
                    Q_i-P_i\le l<Q_j-P_j .
 \tag{B4}
$$
Se permiten los extremos infinitos. Llamamos clase F a $P_k\ge Q_k-l$ y G a la desigualdad estricta opuesta, entre filas viables. Los dos máximos $M_l^F,M_l^G$ de $h_k(u)+P_k$ y $h_k(u)+Q_k$ en sus respectivas clases son no decrecientes en $u$ y están acotados por $F,G$. El vacío vale $-\infty$. Al continuar por una ruta óptima al destino propio se conserva la clase en todo corte, pues cualquier pérdida de prioridad impugnaría la elección inicial mediante el mismo prefijo. La altura real en el nuevo corte no reduce el puntaje.

Para cada $l,u$ hay a lo sumo $d'$ índices $i$ con (B4) y $J_i$. Si F es el destino temprano en $x$, en el intervalo de acceso a $x$ la desigualdad $Q_k>P_k+l$ es unión, sobre sitios $y$ del corte temprano, de las comparaciones $H(k,y)+C_y>H(k,x)+l$ donde $C_y$ es el premio restante hacia G y $H$ el núcleo de la regla usada. Las comparaciones con $y\le x$ definen intervalos iniciales y con $y\ge x$ finales por Monge con accesos. Las filas sin acceso a F no son de clase F. La clase F es por tanto un intervalo entero y para cada signo de $d$ se cruza su borde correspondiente en a lo sumo $d'$ pares. Si G es temprano se invierten los papeles con precio $-l-1$ por integralidad. El acceso a cada destino es un intervalo por saltos unitarios y posibilidad de esperar. En pares, si las dos rutas intentan intercambiar posiciones en una sola marca se las deja en su sitio, pues la suma de los premios diagonales es uno y la de los dos saltos es cero. El resto del intercambio de sufijos es el de *054* §1.

En $D_i\le z$ elijamos $l$ en (B4) lo más próximo posible a $Q_j-P_i$. Con $Y=h_i(u)$ y $Y_j=h_j(u)$, las restricciones
$$
 0\le F-P_i-Y\le z,\qquad
 Y_j-Y\le G-Q_j-Y\le z
$$
y $Q_i-Q_j\le z$, $P_j-P_i\le Y-Y_j+z$, dan
$$
       |l-(G-F)|\le C(1+z+|Y-Y_j|).
 \tag{B5}
$$
Bastan las desigualdades finitas cuando hay inaccesibilidad cruzada. Para una entrada de edad cero de los casos de horizonte finito, $|Y-Y_j|\le C(1+d')$. Por tanto, a futuro y entrada fijados, para el déficit $D_i^0$ calculado con esa entrada de edad cero,
$$
            \#\{i:J_i,D_i^0\le z\}\le C d'(1+d'+z).
 \tag{B6}
$$

Si la edad real es $\le L$, $L\ge1$, se tiene $D_i^0\le D_i+h_i(u)-h_i(t_0)$ por monotonía. El incremento es $\le C(1+a)$ cuando las listas hacia $i$ tienen largo $\le a$ por la cota inicial de gradientes. Para $a\ge C_0 L$ la probabilidad de mayor largo es $\le C e^{-c_0 a}$ por el cono, condicionalmente en el futuro y la entrada. Por clases diádicas de ese largo y (B6), la contribución de edades $\le L$ a $\Lambda(D_i\le z)$ es
$$
                    \le C(1+L)d'(1+z+d'+L).
 \tag{B7}
$$
Si se añade una prueba de probabilidad condicional $\le\delta$ dados esos mismos datos, aparece el factor $\sqrt\delta$ por el mínimo con la cota de cada clase. Esta estimación permite mantener fijo el inicio al contar los aumentos.

## 3. Retroceso ponderado de las pruebas

Para una constante pequeña $\gamma>0$ que fijaremos en §4 según el margen de pendiente, tomamos $\delta_0<\gamma/8$. Escribimos
$$
  B_k(v)=\sup_{m\in\mathbb Z}
       (|h_{k+m}(v)-h_k(v)+qm|-\gamma |m|)^+,\qquad
  \Phi(x)=\exp\!\left(\frac{x}{\log^{20}(C_*+x)}\right).
$$
Por (72), $B_k$ tiene cola exponencial uniforme a sitio y edad fijos. Para los datos con gradientes en una banda se comparan ambas orientaciones con las rectas exteriores por el orden de los gradientes. El error de una perturbación inicial acotada permanece acotado por contracción. En pares el orden vale por (276), y el entrelazamiento con la recta o el equilibrio da (72) tomando un margen menor. En detalle, los incrementos de $L_0h$ están entre los de $h$ sobre las dos parejas de extremos trasladadas cero o una unidad, por la desigualdad para diferencias de máximos. Son suficientes dos envolventes de BD clásico. No hay supremo sobre tiempos dentro de este control ordinario.

Fijados destinos, $N,d$ y la regla, tomamos
$$
 \mathcal A=1+\sup\frac{\Lambda(D_i\le z)}{w(z+d')},\qquad
 \mathcal A_*=1+\sup\frac{\Lambda(\mathbf1_{D_i\le z}\Phi(B_k(u)))}{w(z+d')}.
$$
Los supremos son sobre $z\ge0$, leyes permitidas, tiempos iniciales fijos y, en el segundo, sitios $k$ elegidos para cada $u,i$ por el futuro posterior a $u$. Se puede mantener fijo $q$. Son finitos antes de cualquier mejora, pues $\Lambda(1)\le C(1+N)^2$ por el cono del destino temprano, y el perfil anterior es independiente del futuro. El ancla no interviene. Para un suceso $E$ de probabilidad condicional $\le\delta$ dados el futuro posterior a $u$ y toda la información hasta $u-L$ con $L\ge1$, en los cortes disponibles de edad $\ge L$, vale
$$
        \Lambda(D_i\le z,E,\ \text{edad}\ge L)
         \le C\mathcal A_* w(z+d')w(C L)\sqrt\delta .
 \tag{B8}
$$
En equilibrio se interpreta la edad como infinita. Si en el resto se mantiene la probabilidad condicional dada la entrada y el futuro, vale la misma cota quitando la restricción de edad por (B7) y la dominación de polinomios por $w$.

Para demostrar (B8), separamos el largo máximo al llegar a $i$ en duración $L$ en clases de cota $a_0=\lceil C_0 L\rceil$, $a=2^j a_0$, $j\ge1$, como en (B7). El incremento de $h_i$ está acotado por $C a+B_i(u-L)$. Todas las alturas son no decrecientes, por lo que en $D_i\le z$ el déficit con **los mismos precios futuros** y el perfil de $u-L$ es a lo sumo $z+C a+B_i(u-L)$. Esto ya sólo usa la información condicionante. La primera clase junto con $E$ cuesta $\sqrt\delta$ y las restantes $\le C\sqrt\delta e^{-c a}$. Para integrar el perfil anterior con la misma lista de precios se puede sustituir su ley por la de la entrada iniciada en $t_0+L$ y leída en $u$ en los cortes con edad $\ge L$. El nuevo inicio es fijo para todo el intervalo. En equilibrio basta estacionariedad.

Separando $B_i(u-L)\in[n,n+1)$, la medida de la condición sobre el perfil anterior cuesta a lo sumo
$$
   \mathcal A_*\sum_{n\ge0}
       \frac{w(z+d'+C a+n+1)}{\Phi(n)}
            \le C\mathcal A_* w(z+d') w(C a).
$$
La serie converge por los exponentes $100>20$ y la submultiplicatividad. Sumar en $a$ da (B8).

### 3.1. Testigos de la envolvente

Para $k$ elegido como arriba y $\ell\ge0$ determinista, se tiene
$$
 \Lambda(D_i\le z,\ \text{edad}\ge\ell,\ B_k(u-\ell)>x)
     \le C\mathcal A_* w(z+d')w(C(1+\ell))e^{-c x}.
 \tag{B9}
$$
En particular se conserva el exponente lineal en $x$. Hay que mantener la dependencia en el índice de escala hasta después de multiplicar por el peso.

Para $x$ grande y $m\ne0$ pongamos $n=\lceil x+|m|\rceil$, $s_j=2^j n$ para $j\ge0$. Por orden basta encerrar los incrementos de entrada con las rectas de pendientes $q_\pm=q\pm\delta_0$ a su edad efectiva, con perturbación acotada. Para el equilibrio usamos la recta de pendiente $q$ desde edades que tienden a infinito, en los mismos relojes por (39). Para $V$ basta comparar sus dos rectas exteriores por orden y usar $(L_0 h)$ en ellas, con los dos pares de sitios necesarios. Trabajamos por ello sobre las rectas clásicas.

Para el control superior de las sumas de gradientes de izquierda a derecha usamos los precios
$$
                    p_j=q_++\frac{\gamma}{4(j+1)} .
$$
El inferior usa $q_- -\gamma/(4(j+1))$ y reflexión. Elegimos $\gamma$ con margen en el compacto ampliado. El segundo renglón de (184) de *032* da para la diferencia de convexidad de dos $p_j,p_{j+1}$ consecutivos
$$
        v(p_j)+v(p_{j+1})-2v((p_j+p_{j+1})/2)
                  \ge c(j+1)^{-8}.
$$
En efecto la separación es $\asymp (j+1)^{-2}$ y se puede debilitar la potencia tres con logaritmos de (184) a potencia cuatro. La desigualdad vale también al reemplazar $p_{j+1}$ por $q_+$ o $q$ por convexidad.

La comparación (23) en *004* §3 entre la recta más reciente de precio $p_j$ a edad $s_j$ y la más antigua de precio $p_{j+1}$ a edad $2s_j$ falla en cada gradiente con probabilidad a lo sumo
$$
                   C(1+s_j)^C e^{-c s_j/(j+1)^{16}} .
 \tag{B10}
$$
Recordemos que se descuenta del piso del horizonte largo la parte anterior al último tramo, se usan los dos pisos a precios propios y una cota superior a precio medio en ese tramo. Tomando error $\le s_j c(j+1)^{-8}/10$ por prueba, la ventaja de desplazamiento de la recta reciente es mayor que una unidad y las rutas se cruzan. Los errores por (9) tienen precisamente el exponente de (B10). El mismo cálculo sirve si la edad real está entre $s_j$ y $2s_j$, usando al final $q_+$ o $q$ a esa edad. Se hace la unión sobre los $|m|$ gradientes y las escalas. En el equilibrio se pasa por una subsucesión casi segura de las aproximaciones de (39) en los sitios considerados, sin necesidad de tasa. De este modo todo exceso se cubre por sucesos de relojes en intervalos de duración $\le2s_j$ y una prueba inicial a edad $n$.

En la prueba inicial se compara la suma con la de la recta de precio $p_0$. Su deriva difiere de $q$ por menos de $\gamma/2$. El error admisible $x+\gamma|m|/2$ absorbe la perturbación acotada para $x$ grande. La diferencia de lecturas compensadas de la recta tiene centro de media cero y (8) da probabilidad $\le C e^{-c n}$ de excedencia, también si la edad efectiva es menor que $n$ y se usan directamente las rectas de precios $q_\pm$. Se dispone así de pruebas que sólo consultan relojes en las duraciones indicadas. En edad finita la última comparación acortada y la prueba a edad menor son las de la edad determinista correspondiente a $u$. No se pide un supremo sobre edades dentro del evento.

Para integrar cada prueba se usa (B8) a duración $L=\ell+2s_j$ y, si el inicio está más cerca, (B7) con el mismo factor de probabilidad, pues la prueba truncada usa sólo los relojes disponibles y es independiente de la entrada. Se puede incluir aquí el coste polinómico en $|m|$ y $s_j$. Por submultiplicatividad se separa $w(C(1+\ell))$. Para todo $n$ grande y uniformemente en $j$,
$$
             w(C s_j)(1+s_j)^C
                  \le \exp\{c' s_j/(j+1)^{16}\}
$$
con $c'>0$ arbitrariamente pequeño. En efecto $\log(C_*+Cs_j)$ domina una constante por $\log n+j$, y $100>16$. Queda, tras la raíz de probabilidad y la absorción, una suma sobre $j$ de orden $C e^{-c' n}$ con otra constante, ya que $2^j/(j+1)^{16}\ge c_1 2^{j/2}$. Sumar en $m$ prueba (B9). Para $x$ acotado basta la definición de $\mathcal A$.

Tomando $\ell=0$ e integrando (B9) contra $\Phi'(x)$ para $x\ge x_0$ suficientemente grande, su contribución al cociente de $\mathcal A_*$ es $\le \mathcal A_*/2$. Hasta $x_0$ se paga $\Phi(x_0)\mathcal A$. Resulta
$$
              \mathcal A_*\le C\mathcal A .
 \tag{B11}
$$
En adelante aplicaremos (B8) y (B9) con $\mathcal A$.

## 4. Geometría de los bloques en una ruta elegida

Pongamos
$$
 h=h_0+z+d',\qquad b=(\log h)^{-102},\qquad
 L=h^{11/10},\qquad \mathcal R=\lceil e^{\sqrt h}\rceil .
$$
El número $h_0$ se fijará grande. Sean $a_0,a_1$ dos constantes grandes según los márgenes, fijadas a continuación,
$$
 t_*=a_0 h,\qquad B=L+2a_1h,\qquad m=\lfloor\mathcal R/B\rfloor,
 \qquad S_0=mB+t_* .
$$
Por (B7) las edades $<S_0$ cuestan $\le C(1+\mathcal R)^C$. En el resto, sobre $D_i\le z$, llamaremos error a una contribución acotada por
$$
                       C\mathcal A w(z+d')e^{-c h}
 \tag{B12}
$$
con constantes uniformes cuando $h_0$ es grande. Las pruebas cortas de duración $O(h)$ y fallo $\le C e^{-c h}$ cuestan errores por (B8), y lo mismo las envolventes (B9) con $\ell=O(h)$ y tolerancia una fracción fija positiva de $h$. En duración $\le 2\mathcal R$ basta probabilidad
$$
                      C\exp(-c\mathcal R h^{-1/5})
 \tag{B13}
$$
para que (B8) dé un error, pues $\log w(C\mathcal R)\le C'\mathcal R h^{-50}$, y se admite una unión de cualquier potencia fija de $\mathcal R$. Se usa el mismo cálculo en (B9) para tolerancias proporcionales a $\mathcal R$ y edades de retroceso $O(\mathcal R)$.

### 4.1. El último tramo y las velocidades interiores

Elegimos una ruta óptima $\chi$ desde las alturas en $u-S_0$ hasta $i$ en $u$. Sus prefijos dan las alturas verdaderas y cada pieza entre dos de sus posiciones realiza el núcleo de esos extremos. El cono finito permite desempatar mediblemente. Los controles siguientes valen para cualquier elección fuera de errores.

Pongamos $p\in(\max_K |q|,R(d_0))$. Existe $\Delta>0$ tal que para $q\in K$ y $\sigma=\pm1$,
$$
           (p-\sigma q)d_0-v(\sigma p)+v(q)\ge\Delta .
 \tag{B14}
$$
En efecto $v(r)-d_0 r$ decrece estrictamente hasta su minimizador único $R(d_0)$, y se usa paridad para el otro lado. Para un tramo de duración $t$, desplazamiento $D$ y premio $H$, sea
$$
                   Z=H+qD-t v(q).
$$
Con $y$ su destino, llamemos $E_t(y)$ al máximo entre cero y los excesos sobre $tv(\rho)$ del premio afín a $y$ para $\rho=q,\pm p$. Vale
$$
              Z\le E_t(y)-\Delta t\,\mathbf1_{\{|D|\ge d_0 t\}} .
 \tag{B15}
$$
Basta comparar con $q$ y con el precio de signo del desplazamiento. De (8) y (4) de *ganancia_tubo*, para $0<\theta\le\theta_0$ tenemos
$$
        \mathbb E e^{\theta E_t(y)}
                        \le C\exp(C\theta^2 t).
 \tag{B16}
$$
Para pares se usa la suma de los momentos de las dos lecturas clásicas vecinas con corrección acotada. Para el piso a dirección interior en pares sirve asimismo (4) de ese documento. Reservando una primera duración $\epsilon t$ para alcanzar cero y uno desde cero por una marca de arista y escogiendo $\epsilon$ suficientemente pequeño, (10) de *002* da el piso con error lineal arbitrariamente pequeño y fallo exponencial. Para error $O(h)$ en duraciones $t\le B$ con $t\ge C h$ se reserva una unidad de longitud proporcional a $h$ con margen de velocidad, como se precisa en §4.2.

Para un óptimo al destino fijo $y$ en una duración $t=t_*$ o $mB$, desde la altura verdadera al comienzo, se tiene
$$
                         Z\ge-\Delta t/8
 \tag{B17}
$$
salvo errores. Para verlo, restringimos los orígenes a distancia $D_0 t$ por (1) de *ganancia_tubo*, con $D_0$ grande fijo. Usamos como competidor el desplazamiento entero más próximo a $ct$ para $c\in\partial v(q)$, de módulo $<d_0 t+1$. Su premio más $q$ por el desplazamiento es $\ge t v(q)-\epsilon t$ salvo fallo exponencial por (10) y el piso anterior. En la entrada de ese tramo, las alturas en radio $D_0t$ difieren de la recta de pendiente $q$ anclada en $y$ en $\le(\gamma D_0+\epsilon)t$, salvo la excepción $B_y>\epsilon t$ de (B9). Elegir $\epsilon,\gamma$ tan pequeños que $3\epsilon+2\gamma D_0<\Delta/8$ prueba (B17). En el caso $t=t_*$ el final es $u$ y para $t=mB$ es $u-t_*$. Se admite la unión sobre todos los $O(h)$ destinos en radio $D_0t_*$ de $i$ al corte $u-t_*$. Las edades de retroceso para las envolventes son respectivamente $t_*$ y $S_0$, de modo que se pagan con las estimaciones de las escalas correctas.

En el último tramo de $\chi$, por (B15)–(B17) y Chernoff, el sitio $y_*$ ocupado en $u-t_*$ está a distancia $\le d_0t_*$ de $i$. Elegimos $a_0$ tan grande que $d_0+1/a_0<d_1$. Todos esos sitios tienen acceso a $j$ en el último tramo salvo fallo exponencial en $h$ por los alcances de Poisson y la unión sobre los sitios. El premio del último tramo hacia $i$ es $\le C h$ por (1). Además $|h_j(u)-h_i(u)|\le C h$ por (B9) en $i$ y $d'\le h$. Éste es el paso que permite ganar simultáneamente en los dos testigos. No se exige que la probabilidad de que un segmento casi frontal llegue a ambos sea alta.

Partimos el resto de $\chi$ en los $m$ bloques de duración $B$. Todos sus cortes están en radio $C\mathcal R$ de $i$ por el cono salvo error. Sobre cada sucesión prefijada de esos sitios, los $E_B(y)$ son independientes. Por (B16), tomando $\theta$ pequeño fijo, la probabilidad de que su suma exceda $\Delta mB/8$ es $\le C e^{-c mB}$. El número de sucesiones es a lo sumo $(C\mathcal R)^{m+1}$ y $(m+1)\log(C\mathcal R)=o(mB)$. Así por (B13) la cota de suma vale para la sucesión elegida fuera de errores. Por (B15) y (B17) a duración $mB$, a lo sumo $m/4$ bloques tienen velocidad de módulo $\ge d_0$.

### 4.2. Pruebas locales para un bloque de velocidad interior

Fijemos de antemano un bloque $[v,v+B]$ con extremos $x,y$ y $c=(y-x)/B$, $|c|\le d_0$. En los tiempos $v+a_1 h$ y $v+B-a_1 h$ se eligen los enteros $x',y'$ más próximos a la cuerda de velocidad $c$. Sea $\mathcal H$ el tubo de radio $h$ alrededor de la cuerda corta que une estos puntos en duración $L$, y $c'=(y'-x')/L$. Se tiene $|c'|\le d_1$ para $h$ grande. Llamamos $A_0$ al conjunto de relojes del tubo, incluyendo un ensanchamiento de dos columnas para las aristas de la regla de pares. Sólo se redibujarán esos relojes. Fijamos $a_1$ grande para que cada punto a distancia $\le h+6$ del eje corto en ese tiempo tenga desplazamiento de módulo por unidad de tiempo $\le d_2$ desde el inicio largo y hacia el final largo, incluso redondeando los tiempos en una unidad hacia dentro de las conexiones. Esto usa $d_0<d_2$.

La primera prueba impone al núcleo viejo entre $x,y$ el techo $B g(c)+h$. Pide además pisos de forma con error $C h$ desde el inicio largo y hacia el final largo en todos los sitios del tubo ampliado hasta $h+4$, a tiempos de una malla de paso uno incluyendo los dos extremos cortos. Se incluyen $x',y'$ en sus tiempos. Para BD clásico basta (10) con error $h$ y unión polinómica. Para pares se reserva una primera duración $h$ en cada prueba de piso, aumentando antes $a_1$ para conservar el margen de las velocidades en $(-1,1)$. Una marca en la primera arista permite cualquiera de los dos arranques requeridos por (4) de *ganancia_tubo*. El cambio de la forma es $\le C h$ por Lipschitz local y la probabilidad de fallo del arranque es $e^{-h}$. Así en ambas reglas la probabilidad de fallo de la prueba entera es
$$
                         \le C e^{-c_1 h^2/B}.
 \tag{B18}
$$
Se puede tomar la malla desde el comienzo de la cuerda corta, añadiendo su tiempo final si hace falta. Para un tiempo real se usa el corte anterior para la llegada y el posterior para la salida, completando con espera. Se aplican los controles a ambos lados de las marcas. Los tiempos de prueba deterministas carecen de marcas casi seguramente.

Si $x,y$ son sitios de $\chi$ en esos cortes, se deduce simultáneamente en todos los puntos $(k,t)$ a distancia $\le h+3$ de la cuerda corta
$$
       |h_k(t\pm)-h_x(v)-(t-v)g(c)|\le C_5 h .
 \tag{B19}
$$
El piso usa la conexión desde $x$. Para el techo se conecta hacia $y$ y se usa $h_y(v+B)=h_x(v)+H_{v,v+B}(x,y)\le h_x(v)+B g(c)+h$. En las dos conexiones la forma se aparta del tiempo por $g(c)$ en $O(h)$ por el margen de las velocidades y el desplazamiento transversal. Esta comparación no afirma que el camino viejo haya permanecido en el tubo.

**Segunda prueba.** Para $c',L$ tomamos el umbral $S$ de *ganancia_tubo* y la prohibición de dos rutas disjuntas (D) en el tubo de radio $2h$, con constante $M$ suficientemente grande a precisar en §5. Usamos la versión de §6 de ese informe con centro $t g(c')$ para duración $t$, incluidos los tiempos cortos. Añadimos como suceso prohibido la existencia de una lista que empiece en algún sitio del tubo ampliado durante la losa corta y use más de $C_6 L$ marcas en ella. Basta esperar desde el inicio corto en el sitio inicial de la lista y aplicar (1) con una unión sobre $O(L)$ sitios. Tomando $C_6$ grande, el coste de este segundo suceso es $\le C e^{-c L}$. Los dos sucesos se evalúan en la losa corta y sin restricciones fuera del tubo para las trayectorias.

Pedimos que, dados los relojes de esa losa **exteriores a $A_0$**, la probabilidad condicional ordinaria de esa unión sea $\le e^{-1.4 b h}$. La probabilidad de fallo de esta prueba es $\le C e^{-0.3 b h}$ por (D) con constante $1.7$ y Markov. Para los parámetros elegidos esta probabilidad y (B18) están acotadas por $C e^{-c h^{9/10}}$ para $h$ suficientemente grande, ya que $h/\log^{102}h\gg h^{9/10}$. La constante $M$ se fija antes del umbral de $h$. La definición de bloque bueno exige ambas pruebas. Todas sus condiciones dependen sólo de la losa de duración $B$.

**Elección.** Para una sucesión prefijada de sitios en los cortes de los $m$ bloques, los fallos de las pruebas en los bloques de velocidad interior son independientes. La probabilidad de que fallen en al menos $m/4$ de esos bloques es
$$
                 \le 2^m(C e^{-c h^{9/10}})^{m/4}.
$$
Se admite la unión sobre $(C\mathcal R)^{m+1}$ sucesiones porque $\log\mathcal R=O(\sqrt h)=o(h^{9/10})$. Queda (B13) al usar $m\asymp\mathcal R h^{-11/10}$. Por (B8), en $D_i\le z$ se ha pagado un error. Junto con §4.1 se concluye que queda al menos un bloque bueno de velocidad interior sobre $\chi$. Lo seleccionamos por ejemplo por el menor índice admisible. La búsqueda es sobre un camino observado, pero la independencia sólo se usó con sucesiones fijadas antes de mirar los relojes.

## 5. Activación, exclusión de dos rutas y aumento de nivel

En el bloque seleccionado redibujamos los relojes de $A_0$ mediante Poisson ordinario independiente. Escribimos primas para la evolución resultante. Condicionalmente en el ambiente viejo, la travesía (U) dentro del tubo corto, de premio $\ge L g(c')+S$, tiene probabilidad $\ge e^{-1.1 b h}$. Es un suceso de los relojes nuevos en $A_0$, pues todas las marcas de sus listas se encuentran allí. Se quitan los dos sucesos prohibidos de la segunda prueba. El exterior ahora fijado era bueno para la cuerda seleccionada. Por tanto la probabilidad de éxito condicional es al menos
$$
                    e^{-1.1 b h}-e^{-1.4 b h}\ge e^{-1.2 b h}.
 \tag{B20}
$$
Esta resta no presupone independencia entre la travesía y la prohibición.

Concatenamos el prefijo viejo hasta $x$, los dos conectores de la primera prueba desde $x$ hasta $x'$ y desde $y'$ hasta $y$, la travesía nueva entre esos conectores y el resto de $\chi$ desde $y$. Tanto los conectores como el resto de $\chi$ utilizado se encuentran fuera del intervalo redibujado. Las correcciones de forma son $O(h)$ porque los dos intervalos extremos suman $2a_1 h$ y $|c'-c|\le 1/L$. La primera prueba da el techo al premio viejo entre $x,y$. Además en $u-t_*$ podemos sustituir el último tramo de la ruta por la conexión hacia $j$ de §4.1, perdiendo a lo sumo $C h$. Así para una constante fija $C_7$,
$$
                   h'_i(u),\ h'_j(u)\ \ge Y+S-C_7 h .
 \tag{B21}
$$
El futuro de $u$ no se modificó. Tomando el entero $l$ de (B5), los dos sitios siguen en sus respectivas clases. Por $z\le h$,
$$
       M_l^{F\prime}(u)\ge F+S-(C_7+1)h,\qquad
       M_l^{G\prime}(u)\ge G+S-(C_7+1)h .
 \tag{B22}
$$

**Conversión de una ganancia en un cruce alto.** Cualquier ruta nueva que llegue a F con ganancia positiva respecto de $F$ o a G con ganancia positiva respecto de $G$ usa una marca de $A_0$. Se toma el sitio justo antes de la primera marca de $A_0$ utilizada y el sitio justo después de la última, tiempos $t_1\le t_2$. Ambos están a distancia $\le h+3$ de la cuerda corta. El prefijo anterior a esa primera marca era disponible en el ambiente viejo. La continuación estrictamente posterior a la última marca también era disponible. Por la comparación con las alturas viejas en esos instantes, la ganancia total está acotada por
$$
         Q_{\rm medio}+ h_{k_1}(t_1-)-h_{k_2}(t_2)
              \le Q_{\rm medio}-(t_2-t_1)g(c')+C_8 h ,
 \tag{B23}
$$
donde $Q_{\rm medio}$ incluye las dos marcas extremas, una sola vez si coinciden. Se usó (B19) y Lipschitz local. Una marca sola da $O(h)$ en este techo, insuficiente para la ganancia $S-O(h)$ pues $S/h\to\infty$. Para representar el trozo como una lista sobre un intervalo abierto a izquierda, se retrocede el instante inicial una cantidad positiva arbitrariamente pequeña sin usar ninguna marca adicional. El primer toque está estrictamente después del comienzo corto casi seguramente para todos los redibujos de un corte fijo, y hay margen de una columna en el tubo de radio $2h$. Se absorbe el cambio de centro en la constante. El premio intermedio puede incluir visitas fuera del tubo, como admite (D).

Por la exclusión de listas demasiado largas y (B23) resulta $F'\le F+C_9 B$, $G'\le G+C_9 B$. Usando (B5), (B21) y (B22),
$$
 \begin{aligned}
    |l-(G'-F')|&\le C_{10}B,\\
    M_l^{F\prime}(u)&\ge F'-C_{10}B,\qquad
    M_l^{G\prime}(u)\ge G'-C_{10}B .
 \end{aligned}
 \tag{B24}
$$

Supongamos que los dos máximos en $u-S_0$ fueran $\ge F+S-(C_7+2)h$ y $\ge G+S-(C_7+2)h$, respectivamente, en el ambiente nuevo. Desde un ganador de cada máximo seguimos su continuación óptima hacia el destino propio. Hasta $u$ ambas conservan clases opuestas. Son disjuntas en las marcas usadas dentro de la losa corta. En BD clásico compartir una marca implicaría terminar en la misma columna tras ella. En pares se omiten las permanencias derechas de premio cero. Si se usara la misma marca con dos sitios de llegada distintos y dos sitios de salida distintos, sólo podría tratarse de un cruce en sentidos opuestos. Esto también es imposible para ganadores de clases opuestas. En efecto el precio combinado $\max(P_k,Q_k-l)$ se propaga por $V$ hacia atrás. Para que ambos saltos opuestos maximizaran, la suma de los dos valores después de la marca tendría que ser al menos la misma suma más uno por la diagonal. Cada continuación de clase ganadora realiza el precio combinado en cada paso hasta $u$, lo que da la contradicción.

Aplicando (B23) a cada ruta, ambas tendrían entre sus toques extremos sendos tramos disjuntos de ganancia $\ge S-(C_7+2+C_8)h$. Se toma $M>C_7+3+C_8$ en la segunda prueba. Las constantes anteriores sólo dependen del margen de dirección, las reglas y los conectores. La existencia de esos tramos contradice la exclusión de dos cruces. Se concluye que al menos uno de los máximos de (B22) aumentó en más de $h$ entre $u-S_0$ y $u$, admitiendo valor inicial $-\infty$. Esta comparación da longitud de aumento y permite alturas iniciales reales sin restringir el tamaño de cada salto.

## 6. Conteo en la imagen y cierre

Para cada $i,u$ llamemos marca de conteo a la condición siguiente en un ambiente ordinario. Se exige (B4), $J_i$ y $|l-(G-F)|\le C_{10} B$ para algún entero $l$. Además alguno de los dos máximos de clase, recortado por debajo en la altura de su propio destino menos $C_{11}B$, aumentó al menos uno en $[u-S_0,u]$. Se fija $C_{11}> C_{10}+2$. En la imagen del éxito anterior vale esta condición por (B24) y la ganancia superior a $h$, incluso con un aumento desde el vacío.

Para cada $i,u$ y a $h$ fijado se enumeran el índice del bloque y los posibles sitios $x,y$ de los extremos en radio $C\mathcal R$ de $i$. Son a lo sumo $C(1+\mathcal R)^3$ opciones deterministas. Cada redibujo a opción fija preserva la ley completa del ambiente, pues el tubo queda determinado por esa opción y se reemplaza por relojes frescos en la misma región. La elección dependiente del pasado y de la trayectoria se elimina sumando sobre estas posibilidades después de (B20). Así, la probabilidad de la condición vieja $J_i,D_i\le z$ fuera de los fallos, multiplicada por $e^{-1.2bh}$, es a lo sumo $C(1+\mathcal R)^3$ veces la probabilidad ordinaria de la marca de conteo. Ninguna condición sobre la selección de la cuerda queda impuesta al evaluar esta última.

Para sumar las probabilidades de las marcas de conteo volvemos a una sola evolución con ancla fija. Hay a lo sumo $2C_{10} B+2$ precios enteros posibles para toda la realización. Para cada uno, a cada corte hay $\le d'$ índices por §2. Cada máximo recortado es no decreciente y de variación total a lo sumo $C_{11}B$. Por Tonelli, integrar su incremento en la ventana móvil $[u-S_0,u]$ cuesta a lo sumo $C_{11}B(S_0+1)$, tanto en tiempo continuo como en la malla unitaria. Basta integrar primero cada unidad de variación sobre la longitud de cortes que la contienen. Los máximos y sus cambios son medibles por los conos finitos en cualquier horizonte acotado. Para las entradas de edad finita se cuentan sólo las ventanas contenidas en el intervalo de evolución.

Con (B7), (B12) y este conteo queda
$$
      \Lambda(D_i\le z)\le
       C(1+\mathcal R)^C e^{1.2 b h}
          +C'\mathcal A w(z+d') e^{-c h},
                    \qquad h=h_0+z+d'.
 \tag{B25}
$$
Las constantes no dependen de $h_0$ una vez grande. Escogemos $h_0$ para que $C'e^{-c h_0}\le1/2$. Con él ya fijo, el primer término dividido por $w(z+d')$ está acotado, pues
$$
      \sqrt h+\frac{h}{\log^{102}h}
                        =o\!\left(\frac{h}{\log^{100}(C_*+h)}\right).
$$
Al tomar el supremo que define $\mathcal A$ resulta $\mathcal A\le C''+\mathcal A/2$. Su finitud previa permite cerrar. Esto prueba (B2), y por §1 también (B3).

## 7. Consecuencias y límites

1. Para una sola arista de *054* §1 se toma $d'=1$. Quedan (B8)–(B9) con $\mathcal A_*$ sustituida por una constante. En particular para un gradiente de sitio elegido por el futuro en el mismo corte la cola sigue siendo $\le C w(z+1)e^{-c x}$ en la medida con $D_i\le z$. Para conteos de antecesoras en la unidad anterior basta (B8) y la cola de *018* §3. Igual que en *054* §7, en BD clásico $X_F>0,\ d_G>d_F$ implica $J_i$ y $D_i\le f_i$ tras orientar. Separar $n\le m_i+k_i<n+1$ cuesta $\le C w(n+2)e^{-c n}$ por las dos estimaciones anteriores. Se suma con una exponencial pequeña y queda (330) bajo (A), sin la vecindad de una dirección de tangencia de potencia. En el borde inicial se cuentan las antecesoras disponibles o se añaden relojes anteriores independientes para el mayorante.
2. Para $V$ en sentido inverso se usa la simetría de la matriz local y se invierte todo el orden de los relojes en la losa determinista. La prueba admite directamente la recta y la penalización de §1. En particular una penalización de módulo $\log^{-3}(2+T)$ entra en la banda para $T$ grande. Esto no identifica la ley después de seleccionar a posteriori una marca especial. Tal selección requiere antes la fórmula de adición de puntos u otra comparación de medidas.
3. La duración de búsqueda $\mathcal R=e^{\sqrt h}$ excede una potencia logarítmica del horizonte para ciertos $h$. Su coste se mantiene dentro del peso de (B2), y la prueba a edad pequeña es (B7). En equilibrio no es preciso disponer de un intervalo de observación anterior de longitud $\mathcal R$ para definir el dato, pues se puede construir desde una copia estacionaria más antigua. En edad finita no se prolonga retrospectivamente la ley de la recta.
4. La dependencia angular sólo se utiliza para el coste de una travesía y de dos listas disjuntas en §4.2. Si esa etapa admite únicamente $b=(\log h)^{-a}$ con $a<1/4$, el factor $e^{1.2 b h}$ de (B25) excede al peso elegido. Aumentar ese peso sin mejorar el control de los testigos en (B10) no justifica la absorción que lleva a (B9). Por ello la conclusión de esta nota bajo (A) no demuestra por sí misma esa hipótesis angular.

