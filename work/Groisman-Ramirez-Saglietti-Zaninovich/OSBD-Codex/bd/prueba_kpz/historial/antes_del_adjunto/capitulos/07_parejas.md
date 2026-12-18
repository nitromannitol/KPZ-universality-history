# 07 · Traslado de una semilla y ganancia en el encuentro

La estimación superior procede del coste de separar dos destinos. Para la inferior necesitamos una ganancia al separarlos. El recurso será factorizar la dinámica para ganar la posibilidad de intercambiar partida y llegada. En este capítulo se obtiene una ganancia con pérdida logarítmica. La formulación separa exactamente lo que habrá que probar para retirar la pérdida.

## 1. Una regla simétrica en el tiempo

A cada marca de $i$ apliquemos a las alturas $x,y$ de $i,i+1$ la transformación
$$
                  V_i(x,y)=(\max(x+1,y),\max(x,y)),
$$
dejando lo demás igual. En los pares se puede cruzar en cualquier sentido, o permanecer cobrando uno sólo a izquierda. Los demás pagos son cero. La matriz de la marca para el máximo de sumas es simétrica, de modo que invertir el orden de las marcas transpone el núcleo $P$ de esta regla. Con $4^m$ en vez de $3^{m-1}$ rige (1.2) desde ambas puntas. En cada lado el alcance tiene la misma ley de Poisson. Vale (1.4), pues si dos listas se cruzan en saltos opuestos sin encuentro podemos reemplazar los dos saltos por permanencias e intercambiar sufijos, mejorando la suma en uno. También se aplica el producto de §2.5, con certificados que incluyen todas las marcas usadas por la lista.

Con $(\mathcal L h)_i=\max(h_i,h_{i-1}-1)$, por sustitución directa,
$$
 \begin{aligned}
     \mathcal L U_i &= V_i\mathcal L,\\
  \max(H(x,y),H(x,y-1)-1)&=\max(P(x,y),P(x+1,y)-1).
 \end{aligned}
 \tag{7.1}
$$
La segunda igualdad usa una misma losa y una semilla en $x$. En gradientes, $V_i$ cambia la terna de índices $i,i+1,i+2$, de valores $l,m,n$, a
$$
             (l-A,\ m+A-B,\ n+B),\qquad A=\max(1,-m),\quad B=m^+ .
$$
Se conserva el orden coordenado.

A precios de un compacto, el máximo de $P(x,y)+p(y-x)-tv(p)$ sobre $x$ hacia un destino prefijado tiene el techo positivo de (1.10) con prefactor constante, pues por (7.1) bastan dos lecturas de $H$ con corrección acotada. Rige también (1.11) para $P$. Para el piso, a tolerancia $z$ grande con $z\le t$, reservamos una duración inicial $\epsilon z$ para que suene la arista de la semilla, lo que permite las dos partidas del lado derecho de (7.1) en el tiempo restante. Basta el piso clásico desde la partida original. La forma cambia en $\le C\epsilon z$ por el margen del compacto y el fallo inicial vale $e^{-\epsilon z}$. Se toma $\epsilon$ pequeño.

## 2. Separar dos orígenes

Fijemos $T\ge2$, $i<0$ entero, $r$ en un compacto interior, $0\le\lambda\le1/4$ y $a,b$ reales. En los mismos relojes de pares consideremos, para $l=i,0$,
$$
 F_l(a)=\max_y\{P_{0,T}(l,y)-r(y-l)-\lambda |y-a|\}-b,\qquad
                   U_z=\max(F_i(a),F_0(a)+z).
 \tag{7.2}
$$
El precio relativo $z$ evita $ri+\mathbb Z$. Las semillas parten de $i,0$ con valores $ri,z$, respectivamente, y su precio terminal común es $-ry-\lambda|y-a|-b$. En cada corte llamamos A o B a los sitios viables según cuál de las semillas tenga mayor valor en ellos. Por (1.4) para pares todas las A preceden a las B, y cada óptimo de la competencia hasta un sitio sigue la clase que gana allí, pues una mejora en un corte mejoraría el final.


Construimos un segundo ambiente ordinario, indicado por primas, en que
$$
          U'_z=\max(F'_{i-1}(a-1),F'_0(a)+z)\ge U_z .
 \tag{7.3}
$$
Si hay dos clases sean $k$ la última A y $x,y_0$ los valores ganadores en $k,k+1$, con $y_0=-\infty$ para una vacante. La marca de índice $j$ se reasigna con los valores estrictamente anteriores, según
$$
       j\longmapsto
       \begin{cases}
         j-1 & j<k,\\
         j & j>k,\\
         k-1& j=k,\ x+1>y_0,\\
         k& j=k,\ x+1<y_0 .
       \end{cases}
$$
Un único reloj auxiliar de tasa uno, independiente, ocupa el índice libre, $k$ o $k-1$. Si sólo queda A desplazamos todo por $-1$, si sólo queda B dejamos todo fijo, en ambos casos sin auxiliar.

La asignación predecible e inyectiva conserva la ley. En una familia finita de índices nuevos los conteos tienen compensador de tasa uno por índice y no hay coincidencias. En efecto para cada índice sólo pueden contribuir dos relojes viejos y el auxiliar y a cada instante está designado exactamente uno. Para $0<z_j\le1$ el producto de los $z_j$ elevados a sus conteos desde una fecha fija $s$ hasta $t$, multiplicado por $\exp((t-s)\sum_j(1-z_j))$, es martingala en $t$ por compensación, acotada en tiempo acotado. La función generadora condicional en $s$ da así los incrementos independientes con la ley requerida.

Toda ruta ganadora de A se transfiere desplazada una unidad a izquierda, con compensación exacta de los precios y el centro de la penalización. Las ganadoras de B se conservan sin desplazar. En la marca de interfaz, si $x+1>y_0$ gana A en la salida izquierda y se transfiere la marca. Si a derecha gana B, sólo permaneció allí sin cobro. Si $x+1<y_0$ ambas salidas son B y se conserva la marca. Fuera de la interfaz los ganadores se transfieren directamente. Se pueden omitir las marcas sobrantes. Esto prueba (7.3) para cada precio por separado.

## 3. Una ganancia con un intervalo de silencio

Sea $\mathcal C$ el evento de que los dos máximos de (7.2) antes de comparar con $z$ tengan algún destino óptimo común. Permitimos restricciones adicionales en sus valores y promediado de $a$ con una ley de soporte finito independiente de los relojes. Escribimos $\Delta=F_i(a)-F_0(a)$. Sobre $\mathcal C$ y
$$
                         1/8<g_0=\Delta-z<1/4 ,
 \tag{7.4}
$$
fijamos el menor destino común $y$. Allí gana A por $g_0$, con $\Delta\in ri+\mathbb Z$. Sigamos hacia $y$ una óptima de la segunda semilla sola, fijando al retroceder el menor predecesor en cada empate. La diferencia de los valores de A y B a lo largo de esa ruta es no decreciente, pues A puede seguir el mismo sufijo y B realiza exactamente su óptimo. Empieza en $-\infty$, toma valores finitos en $g_0+\mathbb Z$ y termina en $g_0$. Al primer cambio a la clase A toma exactamente ese valor. El sufijo restante es también óptimo para A.


El cambio ocurre en una marca $(k,u)$ con sitios $k,k+1$ de tipos A y B antes de la marca. En efecto en el par se necesitan los dos tipos y rige el orden. La ruta B venía de $k+1$ y su valor en la salida $d\in\{k,k+1\}$ es $y_0$. El de A es $x+\mathbf1_{\{d=k\}}=y_0+g_0$. En particular $x+1>y_0$ y la marca se mueve a $k-1$.

Si hay silencio de los índices $k-1,k,k+1$ en $(u-\tau,u)$ para $0<\tau\le\min(u,1)$, la interfaz no cambia allí y el auxiliar ocupa $k$. Con $m$ marcas auxiliares en ese intervalo, la ruta B transferida puede cruzar de $k+1$ a $k$ y cobrar $m-1$. La marca trasladada del cambio le da acceso a $d-1$ desde donde sigue el sufijo trasladado de A. Llegando a $y-1$ pero conservando el centro $a$ de la segunda semilla mejora $U_z$ en al menos
$$
      m-1-g_0+r+\lambda(|y-a|-|y-1-a|)\ge1/2
 \tag{7.5}
$$
para $m=2+\lceil\max_K|r|\rceil$, o $m=2$ cuando $r\ge0$. La probabilidad condicional de esas marcas auxiliares dados los relojes antiguos es $\ge e^{-1}\tau^m/m!$.

**Lema 12.** Sea $I$ un intervalo determinista y sea $\phi$ la identidad o el recorte a $[-A,A]$, $A\ge2$. Para el recorte se exige $|F_i(a)|\le A/2$ en $\mathcal C$. Si
$$
             \int_I\mathbb P\{\mathcal C,\ 1/8<\Delta-z<1/4\}\,dz
                             \ge\zeta>0 ,
 \tag{7.6}
$$
entonces
$$
      \int_I\mathbb E[\phi(U'_z)-\phi(U_z)]\,dz\ge c_\zeta \tau^m
 \tag{7.7}
$$
con $\tau$ elegido como sigue. Sobre los sucesos de (7.6), con la marca de cambio distinguida, basta retener masa $\ge\zeta/2$ de la integral con $T-u\ge\rho$ y $N_\rho^+\le l$, y tomar $\tau=\rho/(l+1)$. Aquí $0<\rho\le1$, $l\ge1$ entero y $N_\rho^+$ cuenta las marcas distintas de $(u,u+\rho)$ en las cadenas cronológicas de índices consecutivos iguales o vecinos con primer índice en $k-1,k,k+1$.


**Demostración.** No suponemos que el cambio sea una parada. Usamos (1.5) sobre la suma de marcas distinguidas y a $k,u$ fijos movemos la marca impuesta de $u$ a $v=u+\tau$ y cada marca contada en $N_\rho^+$ de su fecha $s$ a
$$
                         v+(1-\tau/\rho)(s-u).
$$
Si una se mueve, también se mueve toda sucesora de índice igual o vecino antes de $u+\rho$. Se preserva el orden de todas las marcas que actúan en pares con algún sitio común. Las demás conmutan. Los perfiles finales y los valores locales al procesar cada marca se conservan, así como la reconstrucción de la ruta con desempate local y la identificación del cambio. Para el desempate basta observar que permutar dos pares disjuntos conserva los predecesores en ambos. En la imagen hay silencio de la terna en $(v-\tau,v)$, con $v\ge\tau$ incluso si $u<\tau$.

La inversión recupera $u$ desde $v$ y la familia movida mediante la misma regla de cadenas en $(v,u+\rho)$. En una caja con conteos dados, se puede partir por órdenes y por la familia movida. Las imágenes se distinguen por la inversión y el jacobiano inverso no supera $(1-\tau/\rho)^{-l}\le \mathrm e$, con $du=dv$. Esta dominación de medidas se extiende a la recta por estabilización de la familia en cajas crecientes, primero en eventos cilíndricos. La estabilización se sigue de la cuenta de (1.2) para cadenas. Volvemos a (1.5) a fecha $v$. Para cada realización y precio sigue habiendo a lo sumo una marca distinguida y queda masa al menos $\zeta/(2\mathrm e)$ con el silencio pedido. Podemos tomar $c_\zeta=\zeta/(4\mathrm e^2 m!)$. En (7.5) la mejora subsiste tras el recorte porque $U_z=F_i(a)$ en el suceso. Aplicamos (7.3) en el resto y promediamos el auxiliar. Esto prueba el lema.

## 4. El extremo del tiempo y el primer truncamiento

Para medir las marcas distinguidas integramos en $z\in I$ su conteo esperado con las condiciones de (7.6). A ambiente fijo y $a$ dado, la longitud de los precios admisibles no supera $1/8$. Vamos a probar que la masa con $T-u<\rho$ es $\le C\rho$. Esta estimación no pierde un factor proporcional al volumen de los conos.

Después de aplicar (1.5) retiramos el punto de cambio. A $k,u$ fijos, retrocedamos desde el dato terminal $f_y=-ry-\lambda|y-a|-b$ hasta el corte $u$, obteniendo el perfil $h$ en la regla de pares. Las ofertas del resto son $P_j^1=P_{0,u}(i,j)$, $P_j^2=P_{0,u}(0,j)$ sin el punto. Sea $F^s=\max_j(h_j+P_j^s)$, $s=1,2$. En el ambiente sin marca se cumple
$$
 \begin{aligned}
    &P_k^1,P_{k+1}^2>-\infty,\qquad
       P_k^1+P_{k+1}^2>P_{k+1}^1+P_k^2,\\
   &0\le D_{k,d}=\max(F^1-P_k^1,F^2-P_{k+1}^2)-h_d\le1 .
 \end{aligned}
 \tag{7.8}
$$
La primera línea suma las dos victorias estrictas anteriores al cambio. Las ofertas con el punto, quitando los precios iniciales, alcanzan los máximos en $h_d+P_k^1+\mathbf1_{\{d=k\}}$ y $h_d+P_{k+1}^2$, pues ambas usan el sufijo común. El punto se puede omitir y sin él está la oferta de la fila $d$. Esto da la segunda línea.


Fijadas las dos listas de ofertas, repitamos las definiciones con $f$ en vez de $h$, añadiendo un subíndice cero. Si rige la primera línea de (7.8) y $D_{k,d,0}\le w$, hay un entero en
$$
          [P_k^2-P_k^1,\ P_{k+1}^2-P_{k+1}^1)
$$
a distancia $\le C+w$ de $F_0^2-F_0^1$. En efecto tanto $f_k+P_k^1$ como $f_{k+1}+P_{k+1}^2$ están a distancia $\le w+C$ de los correspondientes máximos por el gradiente inicial acotado. Esto da un techo para el extremo izquierdo y un piso para el derecho con el error indicado, y basta aumentar $C$ para el redondeo. Se admiten extremos infinitos. Por orden cada entero corresponde a una sola arista a lo sumo.

Para $T-u<\rho$, si el largo máximo en el perfil inverso hacia $d$ es $\le m'$, entonces $h_d-f_d\le C m'$ y $D_{k,d,0}\le1+C m'$ en (7.8) por monotonía de las alturas. Agrupamos los largos en $[0,1]$, $(1,2]$, $(2,4]$ y así sucesivamente. Hay $O(1+m')$ aristas candidatas en cada grupo de extremo $m'$. Cada una paga la cola factorial de largo $>m'/2$ salvo en el primer grupo, por independencia de las listas y la evolución de $f$. Sumando en los grupos y las dos salidas, usando la longitud en precio antes de eliminar las restricciones, queda un coste acotado por corte y se prueba la cota $C\rho$.

A $k,u$ fijos la cola de $N_\rho^+$ al nivel $l$ es $\le Ce^{-c l}$ para $\rho\le1$. Salir de radio $\lfloor l/10\rfloor$ exige una cadena de ese orden en una unidad, y dentro basta el conteo de Poisson en $\le l/5+5$ índices. Para las marcas distinguidas basta por ahora considerar $|k|\le C_0 T$ pues la segunda semilla debe llegar a $k+1$, y la masa del resto se puede hacer menor que $\zeta/8$ eligiendo $C_0$ según $\zeta$ por el cono y la longitud en precio. Por (1.5) la masa restante con conteo excesivo cuesta $\le C T^2e^{-c l}$. Esto prueba que en el lema 12 se puede tomar $\rho>0$ pequeño fijo y $l=\lceil C_\zeta\ell(T)\rceil$.


## 5. Un piso para las diferencias de alturas

**Proposición 13.** Para el modelo original desde la recta y $T$ suficientemente grande,
$$
   \mathbb E|W_T(r;-n)-W_T(r;0)|\ge c\sqrt n/\ell(T)
           \qquad\big(\ell(T)^3\le n\le c_0 T^{1/3}\big).
 \tag{7.9}
$$
Si en el lema 12 con $\lambda=0$ se pudiera tomar $\tau$ separado de cero en función de $\zeta$ y del compacto, la misma prueba daría $c\sqrt n$ para $n_0\le n\le c_0 T^{1/3}$.

**Demostración.** Es suficiente tomar $r\ge0$ por reflexión de la regla original. Fijamos $\lambda=b=0$, escribimos $F_i$ sin argumento y usamos la trasposición simultánea de los núcleos de pares. Por (7.1) y $\mathcal L(-ri)=-ri+(r-1)^+$ tenemos la igualdad de leyes de campos
$$
        (F_i)_i\ \stackrel{\rm ley}=
       ( W_T(r;i)+(\eta_i^r(T)-1)^+-(r-1)^+ )_i.
 \tag{7.10}
$$
Para $r\ne1$, si los destinos $y-1,y$ tienen un origen óptimo común $x$ en la regla original desde la recta, en la regla de pares al destino $y$ es óptimo $x$ para $r<1$ y $x+1$ para $r>1$. En efecto, restando $rx$ en (7.1), en el primer caso la segunda opción derecha pierde estrictamente frente a la primera desde $x+1$. En el otro caso la primera pierde frente a la segunda desde $x-1$. La igualdad se aplica al máximo de la izquierda que alcanza $x$.

Así por (5.6), unión en las $j+1$ aristas de $[-j-1,0]$ y trasposición, la probabilidad de destino óptimo común para $F_{-j},F_0$ es $\ge1-C(j+1)T^{-1/3}$. Para $1\le j\le n\le c_0 T^{1/3}$ tomamos $c_0$ pequeño y $T$ grande para que sea $\ge3/4$.


Por (7.3) y la ley común de cada $F_i$, la función $G_j(z)=\mathbb E(F_{-j}-F_0-z)^+$ es no decreciente en $j$ para todo $z$ por continuidad, incluido $j=0$ por Jensen. En particular $M_j=\mathbb E|F_{-j}-F_0|=2G_j(0)$ es no decreciente. En cada pareja $(-j,0)$ para $1\le j<n$, la condición de destino común y $|F_{-j}-F_0|\le4M_n$ tiene probabilidad al menos $1/2$ por Markov. Con $I=[-4M_n-1,4M_n+1]$ se cumple (7.6) con $\zeta=1/16$. Sumando (7.7) con $\phi$ identidad y $m=2$,
$$
    c(n-1)\tau^2\le\int_I (G_n-G_0)(z)\,dz\le 2(4M_n+1)M_n ,
$$
pues la parte positiva es de Lipschitz uno. Obtenemos $M_n\ge c'\sqrt n\,\tau$ cuando $n\tau^2$ es grande. La corrección de (7.10) cuesta una constante en primera media por (1.6). Tomando $\tau$ de orden $1/\ell(T)$ se deduce (7.9), y con $\tau$ fijo la variante indicada. Si el precio $1$ es interior se pasa por continuidad desde los precios vecinos a $T,n$ fijos, usando (1.2). Ninguna constante dependía de la distancia a $1$.
