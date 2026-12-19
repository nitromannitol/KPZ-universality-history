# Del plano a la semilla en la semirrecta

Se supone (CU) en $I$, con $\rho$ en un compacto interior $K$. Usamos $c=v'(\rho)$, $B=T^{1/3}$, $R=T^{2/3}$ y los mismos relojes ordinarios para todos los datos iniciales. La semilla comienza con altura cero en la primera fila $x$ y las demás alturas en $-\infty$. El plano tiene todas las alturas cero a partir de esa primera fila. En la fila $j\ge x$ al tiempo $T$ son, respectivamente,
$$
        H(x,j),\qquad K_x(j)=\max_{x\le i\le j}H(i,j).
$$
La letra $K$ sin índice sigue designando el compacto. Usamos $-\infty$ sin acceso de la semilla y
$$
             G(x,j)=K_x(j)-H(x,j)\qquad(+\infty\text{ sin acceso}).
$$
Las afirmaciones de momento usarán explícitamente el piso de la semilla en cero en esa excepción.

El contraste es con el [manuscrito de la línea del eje, teoremas A y B](../../eje/avances/manuscrito_eje.md) y [eje, 61](../../eje/avances/61_bordes_logaritmicos.md), consultados el 13 de diciembre de 2026. Allí se acotan las filas omitidas y el costo de recuperarlas en cajas con razón temporal $\ell$ divergente. El argumento usa esa divergencia y horizontes hasta potencias fijas de $\ell$. Para $j-x\sim cT$ la razón queda acotada. Usamos en cambio la inversión **exacta** de la lista en la última marca y el equilibrio reflejado, con una distinción de fases según el signo y tamaño de la pendiente. Los nombres de las dos formas en [A, §2](../../notas/A/OSBD_integrabilidad_bulk.md) se conservan. Aquí $g$ se expresa por unidad de tiempo y $k-1$ cuenta los avances desde cero.

## 1. Probabilidad de una ganancia pequeña

Para $A\ge1$ fijo, $T$ suficientemente grande según $A,K$, suponemos
$$
                  |j-cT|\le AR,\qquad \rho B\le A,\qquad
                  d=|\rho|+B^{-1}.
$$
Se tiene para todo $h\ge0$,
$$
  \boxed{\qquad
       \mathbb P\{G(0,j)\le h\}
                \asymp_{K,A}\min\{1,d(1+h)\}.
       \qquad}
 \tag{PlanoCerca}
$$
Se incluyen la ventana crítica cuando $0\in I$, las pendientes negativas fijas y las pendientes negativas que tienden a cero. En particular, en la característica de pendiente cero, la probabilidad **exacta** de empate entre plano y semilla en los mismos relojes es de orden $T^{-1/3}$. En cada pendiente fija negativa es de orden uno. Más adelante daremos la ley límite para estas últimas pendientes.

## 2. Invertir desde la última marca y encerrar incrementos

Si hay una marca de $j$ en $(0,T]$, sea $s_*$ la última. Invertimos las dos coordenadas de los relojes y denotamos sus premios por $\widehat H$. Para $p=(-j,-s_*)$, usando en la cronología invertida el punto **después** de la marca en $p$, escribamos
$$
            f(i)=\widehat H(p;-i,0),\qquad b^p_i=\max(f(i),f(i+1)).
$$
Se tiene simultáneamente para todo $i\le j$,
$$
                            H(i,j)=1+b^p_i .
 \tag{UltimaMarca}
$$
En efecto un óptimo con acceso cobra esa última marca, verticalmente o al entrar en $j$. Las listas de cobros anteriores tienen índices no decrecientes a pasos de cero o uno con primer índice en $\{i,i+1\}$, añadiendo la marca de $j$ para incluir el caso vacío. Al invertir y negar las filas se comienza en $-j$ con esa marca ya cobrada y se termina en $-i$ o $-i-1$. El recorrido vacío se permite si coincide la fila inicial con una final. La inversión recíproca preserva la lista, admitiendo omitir marcas verticales, lo que no afecta el máximo. Así se incluyen el no acceso y $i=j$. Es una versión con la última marca fijada de (Reflejar) de [presión §1](presion.md).

En estos mismos relojes invertidos tomamos los perfiles de equilibrio ordinarios $a_i^\lambda=\widehat h_{-i}^\lambda(0)$, $b_i^\lambda=\max(a_i^\lambda,a_{i+1}^\lambda)$. Para $u_0\le u\le u_* B$, con $u_0$ grande según $K,A$ y $u_*$ fijo pequeño según $K$, usamos
$$
           \rho_-=\rho-u/B,\qquad \rho_+=\rho+u/B .
$$
Todas las pendientes se mantienen en una ampliación compacta interior. La primera es negativa y $\delta_u=-\rho_-\asymp_{K,A}|\rho|+u/B$ si $u_0>2A+2$. Se omite $j$ en $K_x(j)$ y en algunos premios a destino común.

Con fallo $\le C_{K,A,q} u^{-q}$ para cada $q$ ocurre simultáneamente lo siguiente, admitiendo cualquier $j$ en el rango indicado.

* Hay última marca con $T-B\le s_*\le T$ y acceso desde todos los inicios en $[-5R,5R]$. Para $-4R\le x\le y\le4R$ se tiene
$$
 b_y^{\rho_-}-b_x^{\rho_-}
       \ \le\ H(y,j)-H(x,j)\
       \le\ b_y^{\rho_+}-b_x^{\rho_+}.
 \tag{Mascara}
$$
  La cota superior vale también hasta $y=j$ si $|x|\le 4R$.
* Para cada $x\in[-2R,2R]$ la cola desde $x$ del perfil $b^{\rho_-}$ alcanza su máximo en $[x,4R]$.

Para el primer punto la ausencia de marca en la última duración $B$ cuesta un polinomio en $T$ por $e^{-B}$. Los óptimos de comparación hacia las filas extremas de $[-5R-2,5R+2]$ en el tiempo cero invertido, en duración $T$, a antigüedades $s\in[T-B,T]$ están a ambos lados de **todas** las filas $-j$, los de $\rho_+$ a la izquierda y los de $\rho_-$ a la derecha, por (TubM) y la separación $\ge\kappa_K u R$ de centros respecto del original en duración $T$, absorbiendo el error $O(B)$ del tiempo. Los márgenes pueden tomarse de más de dos filas aun a ambos lados de una marca. Aplicando el cruce de [equilibrio local §3](equilibrio_local.md) en las filas físicas invertidas, se obtienen acceso y (Mascara) primero con $f$ y $a$ en lugar de las máscaras. Para la cota superior hacia un sitio arbitrariamente a la izquierda de la referencia en esa recta, basta el comparador de $\rho_+$ hacia la referencia y el cruce con cualquier ganador hacia el sitio de prueba. Si no hay conexión para ese sitio de prueba, la cota superior es automática. Para pasar a las máscaras, para $y\ge x+1$ se usan todas las parejas $i\in\{x,x+1\},l\in\{y,y+1\}$, pues $l\ge i$. Si $f(l)-f(i)\le a_l-a_i$ para todas, entonces $b_y^p-b_x^p\le b_y-b_x$, aplicando la desigualdad al máximo en $l$ y usando el $i$ que maximiza $a_i$. El otro sentido se obtiene invirtiendo los papeles.

Para el segundo punto basta que $a_i^{\rho_-}<a_{\lceil2R\rceil}^{\rho_-}$ para todo $i>\lfloor4R\rfloor$. La cota para la excepción es $C_q(\delta_u\sqrt R)^{-q}$ por la estimación diádica del máximo de los incrementos centrados, como en [récords](records.md). Denotamos por $E_u$ el suceso conjunto. No se ha condicionado en una última marca aleatoria para afirmar la independencia del pasado de un equilibrio.


## 3. Mayorante de (PlanoCerca)

Ponemos $m=\lfloor R\rfloor$, $n=\max(2,\lceil h^2\rceil)$. Si $n>m$ o $d(1+h)\ge1$ basta aumentar la constante. Por traslación promediamos sobre $x=0,\ldots,m-1$ la prueba de $G(x,j+x)\le h$. Usamos los sucesos $E_u$ del §2 aumentando $A$ en dos. En el éxito la prueba implica
$$
                     M_x^{\rho_-}-b_x^{\rho_-}\le h
                   \quad\Longrightarrow\quad P_n^{\rho_-}(x),
$$
con la notación de [récords](records.md). El máximo $M_x^{\rho_-}$ es también el del perfil $a^{\rho_-}$ desde $x$. Para el primer paso usamos la cota inferior de (Mascara) y el segundo requisito de $E_u$.

Se toma el primer éxito entre $u_0,2u_0,4u_0,\ldots\le u_* B$. La probabilidad de no tener ninguno es $\le C_q B^{-q}$ por el último ensayo. El promedio de las indicadoras de $P_n^{\rho_-}(x)$ tiene segunda norma $\le C_K\delta_u\sqrt n$ por (DeslizarRecord) de [cobertura de récords](cobertura_records.md), pues $\delta_u\sqrt m\ge1$ tomando $u_0$ grande. En el primer ensayo se usa esa cota directamente, y en cada posterior se multiplica por la raíz del costo del fallo anterior por Cauchy–Schwarz. La suma es $\le C_{K,A}d(1+h)$ al tomar $q>2$. La estimación promedia con las mismas alturas de equilibrio para todas las traslaciones, sin pedir independencia de éstas respecto de $E_u$.

## 4. Un descenso del máximo sobre los inicios permitidos

Para el minorante necesitamos constantes $k,p>0$ según $K,A$ tales que
$$
        \mathbb P\{K_{-\lfloor3m/4\rfloor}-K_{-\lfloor m/2\rfloor}
                                          \ge k d R\}\ge p .
 \tag{Descenso}
$$
En el desarrollo siguiente escribimos
$$
              U(i,j)=H(i,j)+\rho(j-i)-Tv(\rho),
$$
de manera que, hasta la constante común, el puntaje del inicio $i$ es $U(i,j)+\rho i$.

Si $-\rho B$ es grande, el candidato $i=-\lfloor3m/4\rfloor$ tiene premio centrado $\ge-C B$ con probabilidad $\ge 3/4$ por (Pu) a dirección corregida y acceso. Con probabilidad $\ge3/4$ todos los premios centrados al mismo destino son $\le C B$ por el máximo libre y (PresionFinal). En esta intersección la ventaja frente a todos los inicios $i\ge-\lfloor m/2\rfloor$ es de al menos $|\rho|(m/4-1)-2CB$. Fijando suficientemente grande el umbral de $-\rho B$ queda (Descenso).

En el resto del rango $|\rho| B$ está acotado. Para $T$ grande, si hay esas pendientes, $0\in I$ por compacidad y puede usarse la característica $c_0=v'(0)$. Se tiene $|j-c_0T|\le C R$. Trabajamos con premios centrados por la pendiente cero, sin término espacial en los precios de entrada. En el primer tramo de duración $\lambda T$, $0<\lambda<1/8$, aplicamos (Premios) de [premios locales](premios_locales.md) con un centro en $-5/8$ en las coordenadas $(i-c_0 t)/R$, radio $r=1/32$, penalización uno y error $1/20$. Todo camino activo comienza estrictamente entre los dos umbrales de los inicios para $T$ grande.

En el tramo restante, con probabilidad $\ge1/2$ se imponen dos cotas simultáneas a los premios centrados en unidades de $B$. Desde una fila de coordenada transversal $y$ hasta $j$ el premio es $\le C-2|y|$ en toda la recta y es $\ge-C$ si $|y+5/8|\le r$, incluido el acceso. Se usan (Libre) de [consecuencias §2](paisaje/consecuencias.md), con coeficiente ajustado a las unidades físicas, y [G, (Todos)](../../notas/G/OSBD_RepQ_mejora_polinomica.md) a duraciones comparables a $T$. La constante puede fijarse uniforme para $\lambda\le1/8$ antes de elegir $\lambda$.

Un primer tramo inactivo tiene premio $\le(1+|y|)^{1/20}/20$ usando su extremo final en (Inactivo). Por tanto el supremo total con ese tipo de tramo está acotado por una constante. Elegimos la altura pedida a (Premios) tan grande que un candidato activo seguido por la continuación al destino supere ese supremo en al menos uno. Se elige entonces $\lambda$ suficientemente chico y se utiliza la probabilidad positiva uniforme del ensayo con ambos controles locales y de fondo. Por independencia temporal queda, con probabilidad separada de cero, una ventaja $\ge B$. En este régimen $d R\le C' B$, lo que prueba (Descenso).


## 5. Transferir el descenso a un sitio fijo

Fijamos un solo $u$ suficientemente grande en el §2 para que el fallo de $E_u$ cueste $\le p/2$ con el $p$ de (Descenso). En particular $\delta_u\asymp_{K,A}d$, $|\rho_+|\le C_{K,A}d$. Para $1\le n\le m/4$ con $d\sqrt n\le C_0$ donde $C_0$ es cualquier constante prefijada, tomemos los $x$ enteros en
$$
                       -m\le x<-\lfloor m/2\rfloor .
$$
Escribimos $D_x=K_x-K_{x+n}$. En $E_u$ se tiene
$$
                 0\le D_x\le M_x^{\rho_-}-M_{x+n}^{\rho_-}.
 \tag{CaidaComparada}
$$
En efecto si $D_x>0$ un ganador $i$ de $K_x$ está en $[x,x+n)$. Tomamos $l$ en $[x+n,4R]$ que realiza el máximo de $b^{\rho_-}$ desde $x+n$, posible por $E_u$. Entonces $K_x-K_{x+n}\le H(i,j)-H(l,j)\le b_i^{\rho_-}-b_l^{\rho_-}$ por (Mascara), como se quería. En particular $D_x>0$ exige $P_n^{\rho_-}(x)$ en el éxito. Por (MomentosRecord),
$$
                  \mathbb E[\mathbf1_{E_u}D_x^2]
                             \le C n\, d\sqrt n .
$$
Las constantes en este paso pueden depender de $C_0$.

Por suma telescópica, usando $n\le m/4$ y el orden,
$$
      \sum_x D_x\ge n(K_{-\lfloor3m/4\rfloor}-K_{-\lfloor m/2\rfloor}).
$$
De (Descenso) y la elección de $u$ se deduce
$$
            \frac1m\sum_x\mathbb E[\mathbf1_{E_u}D_x]\ge c_1 n d.
 \tag{MediaCaida}
$$
En particular con $n=1$ podemos escoger $C_0\ge\sup_K|\rho|+1$ y por Cauchy–Schwarz en el espacio y en probabilidad obtenemos
$$
                  \frac1m\sum_x\mathbb P(E_u,D_x>0)\ge c_2 d .
$$
Para ese ancho, $D_x>0$ implica $G(x,j)=0$.

Para el ancho general definimos $W_x$ como la oscilación de $a_i^{\rho_+}-\rho_+ i$ en $[x,x+n]$ dividida por $\sqrt n$. Sobre $E_u$ con $D_x>0$, por la cota superior de (Mascara), se tiene
$$
               G(x,j)=H(i,j)-H(x,j)
                            \le (W_x+C_{K,A}C_0)\sqrt n .
$$
Además para todo $q$ y $L$ grande
$$
              \mathbb P(E_u,D_x>0,W_x>L)\le C_q L^{-q}d\sqrt n .
$$
En efecto se impone $P_n^{\rho_-}(x)$ y se repite (OscRecord) de [récords §4](records.md). La oscilación que se cubre con pruebas recientes por [celdas §3](celdas.md) puede ser de otra pendiente de la ampliación interior. Las pruebas sólo usan los relojes recientes y (RaroRecord) se aplica con la pendiente $\rho_-$. Los anchos por debajo del umbral fijo se cubren ampliando la ventana como en esa prueba.

Por la segunda media anterior podemos elegir $L$ fijo para que la contribución a (MediaCaida) de $W_x>L$ sea a lo sumo $c_1 n d/2$. Cauchy–Schwarz sobre el resto implica para algún $C_2$ fijo
$$
                 \frac1m\sum_x \mathbb P\{G(x,j)\le C_2\sqrt n\}
                              \ge c_3 d\sqrt n .
$$

Por último la ley de $G(x,j)$ es la de $G(0,j-x)$, y $G(0,j')$ es no decreciente en $j'\ge0$ en un mismo ambiente. La primera afirmación es traslación. Para la segunda, si la semilla tiene acceso al destino más lejano lo tiene también al más cercano, por espera después de llegar. Las diferencias de premio de un inicio mayor frente a cero son no decrecientes en el destino por intercambio de trayectorias. Los nuevos inicios admitidos en el plano pueden sólo aumentar la diferencia. Se mantiene la monotonía con el valor $+\infty$ en ausencia de acceso. Como aquí $x\le0$, cada probabilidad promediada minora la de la misma prueba en $G(0,j)$. Esto da primero el piso $c_2 d$ en cero. Para $h$ grande y $d$ chico tomamos $n$ la parte entera de
$$
                  \min\{(h/C_2)^2,\ m/4,\ d^{-2}\}.
$$
Como $d\ge1/B$, $d\sqrt n$ es comparable a $\min(1,d(1+h))$ en ese rango. Para $h$ acotado o $d$ separado de cero se usa la masa en cero. Esto prueba (PlanoCerca).


## 6. Ley de toda la ganancia para pendiente negativa

Sea $\rho=-\delta<0$ con $w=\delta B\to\infty$. En los relojes invertidos del §2 sea $Z_\rho=M_0^\rho-b_0^\rho$ el de [récords](records.md). Para $0<\epsilon<1$,
$$
   \boxed{\quad
       \mathbb P\{\exists j,\ |j-cT|\le A R:
                          G(0,j)\ne Z_\rho\}
                   \le C_{K,A,\epsilon}w^{-1+\epsilon}.
       \quad}
 \tag{Ganancia}
$$
En particular hay convergencia en variación total, y la ganancia tiene una misma versión exacta en toda la ventana de destinos con la probabilidad indicada. Para cualquier dato inicial entre la semilla y el plano, incluso elegido con los relojes, la diferencia con la semilla queda entre cero y esa ganancia cuando hay acceso.

Tomamos $n=\lceil w^{2\epsilon}/\delta^2\rceil+2=o(R)$. Aplicamos (Local) de [equilibrio local](equilibrio_local.md) a la pendiente $\rho$ en los relojes invertidos con las semillas $p=(-j,-s_*)$ del §2, en el tiempo final cero y con radio $n$. Con fallo $\le C_{K,A}\sqrt{n/R}+C_A (R+1)e^{-B}$ las diferencias de $f$ entre los índices $0,\ldots,n$ coinciden con las de $a^\rho$. Se han usado todos los $j$ a la vez porque $T-B\le s_*\le T$ y $|j-cs_*|\le C_A R$. Por (UltimaMarca) las diferencias de la semilla como función del inicio hasta $n-1$ coinciden con las de $b^\rho$.

Para limitar ambas ganancias a esos índices basta que las diferencias respecto de cero para $i\ge n$ sean estrictamente negativas, hasta $j$ en la comparación finita. Sea $\rho'=\rho+\gamma\delta$ con $0<\gamma\le1/2$ fija suficientemente pequeña para permanecer en una ampliación compacta interior. Se usa la cota **superior** de (Mascara) con $u=\gamma w$ y con $u_*$ elegido como allí, tomando $\gamma$ más chica si hace falta. El costo es $O_q(w^{-q})$. Por la oscilación diádica y la deriva, en las dos pendientes $\rho,\rho'$ la probabilidad de que haya $i\ge n$ con $a_i\ge a_0$ es $\le C_{K,q}(\delta\sqrt n)^{-q}$. Se elige $q$ grande según $\epsilon$. Así se prueba (Ganancia).

El enunciado admite momentos de todo orden positivo para $\delta$ veces la ganancia, sustituyendo $G$ por $K_0-H^+$ si falta acceso. En efecto $\delta Z_\rho$ tiene normas de todo orden uniformes por la suma diádica con deriva a partir de la escala $\lceil\delta^{-2}\rceil$ y el máximo centrado en los sitios anteriores. La misma afirmación vale con $\rho'$ y el mismo factor $\delta$. En el éxito de comparación con $\rho'$ la ganancia finita es menor o igual a $Z_{\rho'}$. En el complemento, de costo $O_q(w^{-q})$, se usa que el supremo de las ganancias con piso en la ventana dividido por $B$ tiene momentos uniformes. Para el plano basta el máximo de los premios centrados, pues $\rho i\le0$, usando (Libre) de [consecuencias §2](paisaje/consecuencias.md), y para la semilla el déficit en la ventana por (Todos) de [G] con piso. Multiplicando por $w$ y usando Hölder con $q$ grande se tiene integrabilidad uniforme a cada orden fijo. Con (Ganancia) se deduce que la diferencia escalada con $\delta Z_\rho$ tiende a cero en cada norma de momento positiva, también para el supremo de los errores sobre $j$.

Para $\rho$ fija negativa la ley de $Z_\rho$ tiene masa positiva tanto en cero como en valores estrictamente positivos. Para cero basta (Record). Para la positividad se puede congelar en la evolución del equilibrio reflejado las filas $0,1$ y hacer sonar en un tiempo fijo la fila $2$ suficientes veces, partiendo de un cilindro acotado de probabilidad positiva, para que $a_2>\max(a_0,a_1)$. La probabilidad es positiva por la independencia del futuro y se usa estacionariedad.

Si $0\in I$, $\delta\to0$ y $w\to\infty$, entonces
$$
              \delta G(0,j)\ \Longrightarrow\
                        {\rm Exp}\big(2/\chi(0)\big)
 \tag{GananciaExp}
$$
con parámetro de tasa y con la convención de piso en los momentos. En efecto por (IB) con pendientes móviles el perfil $\delta(a_{\lfloor z/\delta^2\rfloor}-a_0)$ converge en $z\ge0$ localmente a $\sqrt{\chi(0)}B_0(z)-z$ con $B_0$ browniano estándar. Los redondeos de la escala se absorben por continuidad del límite y $\delta(b_0-a_0)\to0$ en toda norma fija. La deriva y los máximos diádicos permiten recortar el supremo con error tendiente a cero al ampliar el compacto. El máximo del browniano con esa deriva tiene la ley indicada, por parada de la martingala exponencial con parámetro $2/\chi(0)$ entre un nivel positivo y uno negativo, enviando el negativo a $-\infty$. Se concluye por (Ganancia).

