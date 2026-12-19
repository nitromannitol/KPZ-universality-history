# Incrementos bajo la medida de aristas sin tope de edad

**14 de diciembre de 2026. Objetivo B.** Un cambio de peso permite consultar los relojes hasta tiempos exponenciales en un cuadrado logarítmico y conservar la absorción de fallos por el método de [255]. Con [268] y [271] dos comparaciones sucesivas con rectas de alturas dan el control espacial relativo necesario para retirar el término de horizonte de [257].

## 1. Una clase de candidatos

Sea $r=r(c)$, $M=c^{-1/2}$ grande y sea $h$ el equilibrio ordinario. En un intervalo temporal determinista acotado consideramos, para cada corte $u$ y fila $i$, un evento $J_i$ de los relojes futuros, y sobre él una lista de precios $b_{i,k}$ con soporte finito, $b_{i,i}\ge0$, y un umbral $e_i\in[0,\infty)$, también del futuro. Admitimos $-\infty$ fuera del soporte. Suponemos medibilidad conjunta y $\int \mathbb E\sum_i{\bf1}_{J_i}\,du<\infty$. Definimos
$$
 \begin{aligned}
  d_i(h)&=\max_k(h_k+b_{i,k})-h_i,\\
  \mu_z(X)&=\int\mathbb E\sum_i{\bf1}_{J_i}
              {\bf1}_{\{e_i\le z,\ d_i(h(u))\le z\}} X_i(u)\,du ,\\
  w(z)&=(1+z)^{210}\exp[(\log(2+z))^{100}],\qquad
  A=\sup_{z\in\mathbb Z_{\ge0}}\mu_z(1)/w(z).
 \end{aligned}                                                       \tag{1}
$$
El valor de $A$ es finito, sin suponer por ahora una cota uniforme. Para la elección de [255] basta tomar $e_i=(P_{i+1}-P_i)^+$. No requerimos tiempos iguales de los destinos. Llamamos $\mathcal G_u$ a la información de los relojes posteriores a $u$ y $\mathcal F_v$ al pasado hasta $v$, con el perfil en diferencias. Sólo se trasladan en el tiempo los observables del perfil, sin mover la lista.

Para todo entero $z\ge0$ se cumplen las siguientes desigualdades con constantes independientes del intervalo, de la elección de candidatos y de $M$.

* Sea $D\ge1$ determinista y $E$ un evento por índice con probabilidad condicional $\le\delta$ en $J_i$ dada $\mathcal G_u\vee\mathcal F_{u-D}$. Se permiten auxiliares independientes. Entonces
$$
               \mu_z({\bf1}_E)\le C A w(z)
                   \exp[C\log^{100}(2+D)]\sqrt\delta .              \tag{2}
$$
* Para cualquier fila $k=k_i(u)$ elegida por $\mathcal G_u$, $a\ge0$ determinista e $y\ge1$,
$$
          \mu_z({\bf1}_{\{\eta_k(u-a)>y\}})
              \le C A w(z)\exp[C\log^{100}(2+a)-d y] .              \tag{3}
$$
* Sean $b_0>0$ fijo, $s\ge M^8$ determinista y $1\le n\le s$ entero determinista. Para $Y=h_k(u-a)-h_{k+n}(u-a)$ y $M$ suficientemente grande según $b_0$, hay $C_2=C_2(b_0)$ tal que
$$
 \begin{aligned}
   &\mu_z({\bf1}_{\{|Y-rn|>M^2\sqrt n\,(\log s)^{C_2}\}})\\
   &\hspace{12mm}\le C A w(z)\exp[C\log^{100}(2+a)-(\log s)^{b_0}].
 \end{aligned}                                                       \tag{4}
$$
Se puede reemplazar $s$ por un múltiplo fijo para cubrir $n\le C_1 s$, aumentando $C_2$.

Las fuentes de la línea de densidad fija son `07_encaje.md`, 2bdf74abb1464766, y `14_testigos.md`, 32ed25d81821bcc7, en `../avances/auditoria_kpz/prueba/`, leídas el 14 de diciembre. Se usan (Desde-recta) en cada precio fijo, (Testigo) en un precio auxiliar fijo y el método de (Consulta) e (Intervalo). Para el argumento de 07 usamos la concentración afín de [223, (2)] y la separación por [268]. Consultamos en `lecturas/` de la misma auditoría `encaje.md`, c8c9a1f144bbe9ea, `testigos.md`, a86d95eda01fbb7d, y `arista_nueva.md`, 860f8c6e090241d2, con revisiones favorables al encaje, al cambio de medida y a su precisión de varias escalas. Las constantes de (Local) e (Intervalo) del interior no se extrapolan. Evitamos el uso de (CU) incluso para el testigo de una sola fila mediante la versión de 07.

## 2. Retirar la entrada

Para $u_0,v\ge0$ se tiene
$$
         w(u_0+v)/w(u_0)\le C\exp[C\log^{100}(2+v)] .
$$
Para $u_0\le(1+v)^2$ basta el numerador. En el resto el incremento de $\log w$ se acota por $Cv(1+\log^{99}(2+2u_0))/(1+u_0)$ que permanece acotado. Como en [255, §2] introducimos
$$
       B_*=\sup_{z,k}\mu_z(\exp\sqrt{\eta_k^+(u)})/w(z) .
$$
Es finito por [269, (2)], la integrabilidad de $\sum_i{\bf1}_{J_i}$ y la elección de la fila por el futuro. El argumento de retroceso de [255] vale con el umbral $e_i$ en vez del precio cruzado, pues al ampliar $z$ se conserva $e_i\le z$.

En detalle, clasificamos la máxima cantidad de marcas cobrables hacia $i$ en las últimas $D$ unidades en $[0,v_0]$ y $(v/2,v]$ con $v_0=\lceil16D\rceil$, $v=2^l v_0$ para $l\ge1$. En la clase de tope $v$, si $y$ es el máximo de $\eta^+$ en $i-v+1,\ldots,i$ a tiempo $u-D$, es necesario $d_i(h(u-D))\le z+v(1+y)$. Por estacionariedad, independencia y unión sobre esas filas el costo con ese $y$ es a lo sumo
$$
    v e^{-\sqrt y} B_* w(z)
       C\exp[C\log^{100}(2+v)+C\log^{100}(2+y)] .
$$
Se suma en $y$ y se paga antes de integrar la probabilidad condicional de la intersección de $E$ con la clase. Es $\le\delta$ para la primera y $\le C\sqrt\delta e^{-d v}$ para las demás por la cuenta de palabras. Sumando se obtiene (2) con $B_*$ en lugar de $A$.

Para un precio fijo mayor que todos los $r$ considerados, (Testigo) de 07 cubre cualquier exceso $\eta>y$ con $y$ grande, salvo nulo, por ensayos de los relojes anteriores a ese corte. Por orden de los dos equilibrios en los mismos relojes sirve la misma inclusión al precio $r$. Los ensayos tienen duraciones $R\ge c_* y$ en número acotado por intervalo diádico y probabilidades $\le C\exp(-d_* y(R/y)^{2/9})$, ajustando constantes. La cobertura se puede aplicar a $k$ elegido por el futuro por unión numerable y Tonelli en el corte. Usando la versión obtenida de (2) a duración $a+R$ y sumando las raíces de las probabilidades con costo $\exp(C\log^{100}(2+R))$ resulta (3) con $B_*$. A $a=0$ la integral contra la derivada de $e^{\sqrt y}$ a partir de $y_0$ grande cuesta $\le B_* w(z)/2$. El costo inicial es $\le A w(z)e^{\sqrt{y_0}}$. De aquí $B_*\le C A$ y se cierran (2)–(3). En particular en (2) el costo adicional es menor que $\exp(D^\gamma)$ a $D$ grande para todo $\gamma>0$ fijo.

## 3. Comparación con rectas mediante ensayos de relojes

Sea $s\ge M^8$, $\Delta=s^{-4}$ y
$$
              T=\exp(C_0\log^2 s),\qquad T_j=T^{(3/2)^j}.
$$
En un corte determinista y dos filas a distancia $1\le n\le s$ tomamos $S_n^z$ la altura izquierda menos la derecha en el equilibrio de precio $z$. Denotamos por $Y_t^z(n)$ la diferencia análoga a partir de una recta real de pendiente $z$ en la convención de [208], es decir de alturas iniciales $-zi$ a duración $t$ antes del corte. Para $c'\in\{c,c+2\Delta,c-2\Delta\}$ tenemos
$$
          Y_T^{r(c'-\Delta)}(n)\le S_n^{r(c')}
                                      \le Y_T^{r(c'+\Delta)}(n)       \tag{5}
$$
salvo nulo y unión de ensayos de relojes de duración $T_{j+1}$ para $j\ge0$, de probabilidades $\le C\exp(-d T_j^{5/12})$. Todos los precios usados son interiores y de módulo comparable con $M$ por [208, (4)].

En efecto a horizontes $t=T_j$, $t'=T_{j+1}=t^{3/2}$ comparamos los precios en $c'\pm2^{-j}\Delta$ con los correspondientes en $c'\pm2^{-j-1}\Delta$. Para un lado fijo sean $z_1<z_2$ ambos precios ordenados y $\lambda=v'(z_2)-v'(z_1)=2^{-j-1}\Delta$. Se tiene $n\le t\lambda/4$ para $C_0$ grande. Queremos la diferencia de alturas del precio menor acotada por la del mayor, en cualquiera de las dos asignaciones de los horizontes.

El argumento de cruce de 07 exige, en la losa común de duración $t$, que el desplazamiento de todo óptimo del menor precio hacia la fila izquierda sea $\le t(v'(z_1)+\lambda/3)$, y el de todo óptimo del mayor precio hacia la derecha sea $\ge t(v'(z_2)-\lambda/3)$. Así se invierte el orden de filas al principio de la losa común y se intercambian las dos continuaciones en un encuentro. Es un intercambio que deja sin cambiar los dos orígenes y sus respectivos precios, aunque los tiempos iniciales sean distintos.

Para imponer lo primero consideramos $z'=r(v'(z_1)+\lambda/4)$. Por [268, (1)], $z'-z_1\ge\exp[-C\log^2(C/\lambda)]$. Exigimos error afín $\le \epsilon t$ con $\epsilon=\exp[-C_1\log^2(C_1/\lambda)]$ y $C_1$ grande. Se pide para el máximo completo, para la parte anterior de duración $t'-t$ si la hay en cada fila intermedia posible en radio $3t$ de la punta y para el máximo a precio $z'$ en la losa común. El exceso del cono sobre ese radio cuesta $C e^{-d t}$. El óptimo completo debe tener entonces premio con precio en el tramo común al menos $tv(z_1)-2\epsilon t$. Por el máximo a $z'$, su desplazamiento $m$ satisface
$$
   (z'-z_1)m\le t(z'-z_1)(v'(z_1)+\lambda/4)+3\epsilon t .
$$
Basta $3\epsilon\le(z'-z_1)\lambda/12$. Para el otro signo se usa $r(v'(z_2)-\lambda/4)$ y la desigualdad de desplazamiento inversa. La prueba es enteramente sobre los relojes, sin usar un perfil aleatorio en la losa anterior. Por [223, (2)] los fallos cuestan en total a lo sumo
$$
         C(1+t')^2\exp\left[-d\frac{t^2}{t'}\frac{\epsilon^2}{M^2}\right]
                         +C e^{-d t}.
$$
Para $C_0$ suficientemente grande, $\epsilon^2/M^2\ge t^{-1/12}$ en todos los niveles, pues $\log^2(C_1/\lambda)\le C(1+j)^2\log^2 s$ y $(1+j)^2/(3/2)^j$ es acotado. Esto da los costos afirmados, bajando $d$.

En ausencia de fallos, las dos cadenas de rectas así obtenidas encierran los límites de sus diferencias. A $M,s,n$ fijos, (Desde-recta) de 07 da convergencia en primera norma a la diferencia en el equilibrio correspondiente en los mismos relojes. El desplazamiento del precio respecto del límite cuesta en primera norma $n$ por la diferencia de precios por monotonía y conservación de la media. Se extrae una subsucesión con convergencia casi segura y se obtiene (5), sin un error terminal. Los nulos son inocuos para traslaciones a los índices de (1) por Tonelli y unión numerable en las filas. Aquí $s,a,n$ son deterministas.

## 4. El segundo uso de las rectas

Para (4) aplicamos primero (5) con $c'=c$ en el corte $u-a$. Las dos rectas extremas son funciones de los relojes de las últimas $T$ unidades antes de ese corte. La probabilidad **ordinaria** de su exceso unilateral se estima usando (5) con $c'=c+2\Delta$ para acotar la superior por arriba y $c'=c-2\Delta$ para acotar la inferior por abajo. Por [271, (3)] con exponente $1/3$,
$$
    n|r(c\pm2\Delta)-r|\le C M n (M^2\Delta)^{1/3}
                                   \le C M^{5/3}s^{-1/3}\le C .
$$
La cota (1) de [270] a esos dos precios da, para todo $b_1$ fijo, salvo probabilidad $\le C\exp[-(\log s)^{b_1}]$, errores de los incrementos $\le M^2\sqrt n\,(\log s)^{C_2}$ incluyendo la diferencia de medias. Basta Markov con $q=\lceil(\log s)^{b_1+2}\rceil$ y $C_2$ suficientemente grande. Los errores de comparación de §3 caben en esa probabilidad. Se obtuvo así una cota ordinaria para el evento peligroso de **las rectas solas**.

Aplicamos (2) a ese evento con $D=a+T$, pudiendo elegir la fila por el futuro. Escogemos $b_1>b_0+202$ para absorber $\log^{100}(2+T)$. Para los fallos de la primera comparación aplicamos (2) con $D=a+T_{j+1}$ en cada nivel. La suma de
$$
        \exp[C\log^{100}(2+T_{j+1})-d T_j^{5/12}/2]
$$
es menor que $\exp[-2(\log s)^{b_0}]$ para $s$ grande. Se conserva el factor en $a$ de (4) porque $\log^{100}(2+a+v)\le C(\log^{100}(2+a)+\log^{100}(2+v))$. Esto prueba (4). Los eventos de perfil que se usaron para acotar la probabilidad ordinaria de las dos rectas no se transfirieron directamente bajo el peso de déficit. $\square$
