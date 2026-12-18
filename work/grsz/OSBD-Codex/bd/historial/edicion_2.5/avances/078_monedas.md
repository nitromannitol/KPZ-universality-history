# 078 · Separación de una binomial en el perfil entero

15 de diciembre de 2026, versión 1. Modelo lateral bilateral de tasa uno. Usamos 001 v2 §1 y 077 v1 §§1–3. Son relojes ordinarios, sin peso de selección de sitios. El centro de lectura puede trasladarse a cualquier sitio determinista y la ley de entrada es una de las de 077 §1. Uniformidad en el compacto $K$ de allí y en la edad de la entrada. El argumento da regularidad al paso **uno** aun en variación total. Se conserva la ley de Poisson en el muestreo de la evolución.

## 1. El resultado para una ventana

Fijemos $0<\beta<1$ y consideremos $T\ge L$ con $L$ suficientemente grande. Escribimos
$$
       w=\left\lfloor\exp((\log L)^\beta)\right\rfloor,\qquad
       \mathbf F=(h_i(t): |i|\le w,\ T-w\le t\le T+w).
$$
Denotamos por $\mathbf Z$ la entrada y todos los relojes excepto los de
$$
       \{i:|i|\le 20 L\}\times(T-L,T-2w].
$$
Se pueden incluir variables adicionales conjuntamente independientes con la entrada de los relojes futuros, es decir, que el par formado por la entrada y esas variables sea independiente de los relojes. Existe un acoplamiento de la ley ordinaria de $(\mathbf F,\mathbf Z)$ con un campo $\mathbf V$ en la ventana y una variable $N$ tales que para constantes $c,d,C>0$,
$$
 \begin{aligned}
    N&\sim\operatorname{Bin}(\lfloor c\log\log L\rfloor,1/2),
        \qquad N\ \text{independiente de }(\mathbf V,\mathbf Z),\\
    \mathbb P\{\mathbf F\ne\mathbf V+N\mathbf1\}
         &\le C(\log L)^{-d}.
 \end{aligned}
 \tag{488}
$$

El campo $\mathbf V$ es entero si lo es la entrada. La igualdad o desigualdad entre campos se refiere a trayectorias completas. En el argumento toda trayectoria es constante por tramos, continua por la derecha, en un conjunto finito de sitios. Se toma $d_{\rm TV}$ con la convención del supremo sobre eventos.

## 2. Una representación condicional

Para la entrada $f$ de una losa en caja como en (487), escribamos $Q_1,Q_2$ para las dos marginales de $Q_f$. Fijemos $\rho>0$ suficientemente pequeña, independiente de $f$, de modo que $\rho(Q_1+Q_2)/2\le P$ y $\rho\le1/2$. Se puede muestrear una losa así.

- Con probabilidad $\rho q(f)$ tomamos un par según $Q_f/q(f)$ y elegimos el primero o el segundo por una moneda justa fresca. Si $q(f)=0$ se omite este caso.
- Con la probabilidad restante tomamos una sola realización con ley
$$
                   \frac{P-\rho(Q_1+Q_2)/2}{1-\rho q(f)}.
$$

Dada la entrada, el campo elegido tiene exactamente ley $P$. Cuando se usó un par, el vector sobre el radio de salida es el de la primera realización más la moneda simultáneamente en todas las coordenadas. Llamaremos base al vector de la primera realización en el caso doble y al de la única en el caso simple. Todo el procedimiento de toma de realizaciones sólo depende de la entrada módulo constantes, también en el caso simple. El vector base se traslada en la misma constante si se traslada la entrada.

## 3. Recorte de las losas

Sean $u_0=2w$, $u_j=u_{j-1}^8$ y $n$ el mayor $j$ con $u_j\le L$. Entonces
$$
         n=\frac{1-\beta}{\log 8}\log\log L+O(1).
$$
En el corte $T-u_j$ se guarda el perfil en $|i|\le R_j=20u_j$. De $j=n$ a $j=1$, se evoluciona por $s_j=u_j-u_{j-1}$ con el borde de vecinos omitidos de la caja $R_j$ para llegar al radio $R_{j-1}$.
 Se empieza con el perfil verdadero en $T-u_n$. Esta evolución recortada se termina usando la caja $R_0$ durante los últimos $3w$ hasta $T+w$. Son relojes ordinarios. El caso de una entrada inicialmente aleatoria se muestrea primero junto con los datos adicionales y los relojes fuera del recinto modificado en §1. También podemos muestrear desde el inicio todos los relojes fuera de las cajas de las $n$ losas intermedias. El estado en $T-u_n$ queda determinado por estos datos.

Usando los mismos relojes para la recta y las cajas, la probabilidad de que en alguno de los cortes guardados, o en la ventana final, difieran ambos perfiles está acotada por
$$
                              C e^{-d_1 w}.
 \tag{489}
$$
En efecto, para cada sitio de salida de la losa $j$, en el recorrido inverso de duración $s_j$ habría que alcanzar al menos $R_j-R_{j-1}$ en algún sentido para que importe el exterior. Por los dos alcances marginales de Poisson, tras unión sobre $2 R_{j-1}+1$ sitios esto cuesta $\le C e^{-d_2 u_j}$. Para la ventana final basta lo mismo a tiempo $T+w$, por la posibilidad de esperar, con duración $3w$ y margen $R_0-w$. Se suman los errores y se usa inducción sobre las losas. Denotamos por $f_j$ el perfil recortado guardado en $T-u_j$. Por (487) con $m=R_{j-1}\le s_j/4$, $R=R_j\ge10 s_j$, y (489),
$$
          \mathbb E(1-q(f_j))\le C(1+R_{j-1})s_j^{-1/6}
                                +C e^{-d_1 w}
                   \le C w^{-1/3}\qquad (1\le j\le n).
 \tag{490}
$$
Sólo se usa la cota de (487) en la entrada **verdadera**, comparada con $f_j$ mediante (489).

## 4. Reserva de monedas

En las $n$ losas aplicamos cronológicamente la representación de §2. Dada la historia completa de las decisiones anteriores y los relojes exteriores ya expuestos, la siguiente realización elegida es ordinaria. Así todos los relojes efectivos son los requeridos por el modelo y aplican (489) y (490). Usamos uniformes independientes $U_j$ para decidir si se toma un par por $U_j\le\rho q(f_j)$, independientes también de las monedas.

Se puede dejar el lanzamiento de todas las monedas para después de la construcción recortada. En efecto, si en cada elección doble se propagara provisionalmente la primera rama, en cada corte la única diferencia entre el perfil que así se obtendría y el efectivo sería la suma de las monedas anteriores, una traslación común al radio guardado. Por §2 ni la decisión de tomar uno o dos campos ni su muestreo dependen de tal traslación. La inducción vale hasta el final porque la evolución con vecinos omitidos también conmuta con sumar constantes. Por tanto la ventana recortada tiene la forma
$$
                    \mathbf V_0+\mathbf1\sum_{j\in A}\xi_j ,
$$
donde $A$ es el conjunto de decisiones dobles y las $\xi_j$ son monedas justas independientes, independientes de $(\mathbf V_0,A,\mathbf Z)$. El argumento sólo requiere la traslación en el radio de salida de cada losa, pues sólo ese vector se propaga en la siguiente caja.

Por (490) y unión, salvo probabilidad $\le C n w^{-1/3}$, todos los $q(f_j)$ son al menos $1/2$. Entonces $|A|\ge\sum_j\mathbf1_{\{U_j\le \rho/2\}}$. Por la cota exponencial elemental para la binomial, sin condicionar en ese evento,
$$
               \mathbb P\{|A|<\rho n/4\}
                    \le C n w^{-1/3}+C e^{-d_3 n}.
$$
Se reserva una cantidad $k=\lfloor c\log\log L\rfloor\le\rho n/4$ de monedas de $A$ en orden cronológico, completándola con monedas independientes auxiliares si faltan. 
Sea $N$ su suma y $\mathbf V$ el vector $\mathbf V_0$ más las monedas de $A$ no reservadas. Al condicionar en la construcción previa al lanzamiento, la ley de $N$ es siempre la misma y las monedas no reservadas son independientes de las reservadas. Esto prueba la independencia de (488). Para la igualdad de la ventana sirven (489) y la estimación anterior, cuyos errores son en conjunto $\le C(\log L)^{-d}$ para algún $d>0$.

## 5. Diferencias y residuos

Sea $\mu=\mathcal L(\mathbf F,\mathbf Z)$ y $\tau$ la traslación del campo en una unidad, sin cambiar el segundo argumento, también actuando por imagen en medidas. Para cada $p\ge1$ entero, con norma de variación de medidas con signo,
$$
       \|(\tau-1)^p\mu\|_{\rm var}
                   \le C_p(\log\log L)^{-p/2}.
 \tag{491}
$$
Por (488) cuesta $\le 2^{p+1} C(\log L)^{-d}$ sustituir por la ley con binomial. Se dividen las $k$ monedas en $p$ grupos de tamaños que difieren a lo sumo en uno. Se distribuyen las primeras diferencias entre los $p$ factores de convolución y se usa la submultiplicatividad de la variación. Para un grupo de tamaño $m$ la primera diferencia tiene norma igual al doble de su masa máxima por unimodalidad, que por la fórmula binomial es $\le C(1+m)^{-1/2}$. Esto da (491), también si la altura de entrada es real. En particular, para $l$ entero,
$$
    d_{\rm TV}\big(\mu,\tau^l\mu\big)
                        \le C |l|/\sqrt{\log\log L}.
 \tag{492}
$$

Sea $X=h_0(T)$ y $\mathbf Y=(\mathbf F-X\mathbf1,\mathbf Z)$. Si $X$ es entero, para un módulo entero $b\ge2$ y $U_b$ uniforme en los residuos independiente de $\mathbf Y$,
$$
 \begin{aligned}
   &d_{\rm TV}\big(\mathcal L(X\bmod b,\mathbf Y),
                        \mathcal L(U_b,\mathbf Y)\big)\\
   &\qquad\le C\exp\{-d_4(\log\log L)/b^2\}.
 \end{aligned}
 \tag{493}
$$
Para ello sustituimos por la ley de (488), incluso para la marginal de $\mathbf Y$. Condicionados en $(\mathbf V,\mathbf Z)$ resta comparar la binomial trasladada con la uniforme módulo $b$. Por inversión finita de Fourier su distancia es a lo sumo
$$
              \tfrac12\sum_{j=1}^{b-1}|\cos(\pi j/b)|^k
                      \le \sum_{j\ge1}e^{-d_5 k j^2/b^2}.
$$
Si $k\ge b^2$ esta suma se acota por $C e^{-d_5 k/b^2}$. Si no, basta la distancia trivial uno. Esto prueba (493) al ajustar constantes. En particular la distribución condicional de los residuos dado $\mathbf Y$ se aproxima a la uniforme en distancia media cuando $b=o(\sqrt{\log\log L})$.

La escala de esta separación es más pequeña que la de la componente normal obtenida en distancias débiles mediante cambios de intensidad. La ley entera en (488) permite probar directamente las diferencias y la uniformidad de los residuos aun con datos auxiliares. No se deduce todavía una aproximación relativa de cada probabilidad local.
