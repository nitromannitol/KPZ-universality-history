# Error de la ley de una semilla y geometría de las entradas

Comprobamos la mejora del [segundo lector, §6](../lecturas/revisar_espigas.md), sobre la prueba de [espigas, §§1–5](../lecturas/espigas_cuantitativas.md). La comparación de masas (K) es aquí el **teorema** (Masas) de [III](finito_barreras.md). No se pasa por la ley conjunta límite del campo ni por la convergencia cualitativa de la semilla.

## 1. Orientación, escala y precio suplementario

Sean $A,A^+,R,\sigma,\tau,B,N$ los de espigas §1, a precio determinista en un compacto interior y con fase determinista arbitraria común en las dos partes enteras. Los supremos en esos parámetros son exteriores. Sea
$$
  u_0\le u\le a_0\sqrt{\log T},\qquad
  w=\sqrt u,\qquad \Delta=2^{-\lceil u/\log 2\rceil},\qquad
  b(s)=w(\sqrt s+s)
$$
con $a_0$ fijo y $T$ grande. Las siguientes cotas son simultáneas para $P=A$ y, en su propia ley, para $P=R$, salvo probabilidad $Ce^{-du}$.
$$
 \begin{aligned}
 P(x;y)&\le Cu-kw|x| && (x\in\mathbb R,\ |y|\le 2w),\\
 |P(x;y)|&\le Cu && (|x|,|y|\le 2w),\\
 |P(x;y)-P(x';y')|&\le C b(s\vee\Delta)
      && (s=|x-x'|+|y-y'|).
 \end{aligned} \tag{Ventana}
$$
La última línea vale dentro del mismo cuadrado. En particular se accede en todo el cuadrado. No se usa el piso en la primera línea. En las líneas locales se pueden ampliar las ventanas por cualquier factor fijo modificando las constantes.

En OSBD trabajamos con los relojes ordinarios. Para un precio $z$ del compacto ampliado, sea $c_z=v'(z)$ y $Z_z=H+z(j-i)-Tv(z)$. Sean $z'=z\pm w/B$. Por (Exceso-total) a los dos precios en todas las celdas de la ventana final prescrita, de longitud $O(wN)$, tenemos $Z_{z'}\le CuB$ para todo inicio, salvo costo $Ce^{-du}$. Se usan $O(1+w)$ celdas por precio, pues las unidades propias son comparables a $B,N$. Si $D=j-i-c_zT$ elegimos el signo de $D$ y obtenemos

$$
 \frac{Z_z}B=\frac{Z_{z'}}B-w\frac{|D|}N
         +\frac TB[v(z')-v(z)-(z'-z)c_z]
 \le C'u-w\frac{|D|}N. \tag{Suplemento}
$$
Se usaron las secantes superiores y $Tw^2/B^3=u$. En $z=r$, $|D|\ge\tau N|x|-\tau N|y|-2$, lo que da el techo buscado.

## 2. Orígenes, piso y módulo

Con $U^z(i,t)=h_i^z(t)+zi-tv(z)$ en equilibrio ordinario independiente inicialmente de los relojes de la losa, vale (G2) del §2 de espigas con error
$$
 Ce^{-d\lambda^2}+CT^{-\rho},\qquad \rho>0,
 \quad t=0,T,\quad M\ge T^{1/2},\quad\lambda\ge2.
$$
Es la probabilidad de que la variación respecto de una fila determinista en radio entero $M$ supere $\lambda\sqrt M$. En efecto la cota de potencia JP8 se aplica al test acotado Lipschitz de la norma uniforme en $[-1,1]$ que sube de cero a uno entre $\lambda-1$ y $\lambda$, tras dividir el perfil reanclado por $\sqrt M$. La reflexión browniana y las cotas locales de $\chi$ dan el primer costo. No se condiciona la ley por elecciones de óptimos.

Para una salida extrema $j$ a precio $z$ y $i_0=j-\lfloor c_zT\rfloor$, el tránsito $U^z(j,T)-U^z(i_0,0)$ se acota por abajo como en (G3), con $-CuB$. En efecto (Puente-E), acceso y (Exceso-total) con oscilación dan, a constantes fijas grandes, probabilidad al menos $1/2$ de ir de $i_0$ a $j$ con $Z_z\ge-C_0 B$ en una franja de radio $C_1 N$. Trasladamos la pareja junto con su franja de a $\lceil(4C_1+10)N\rceil$ filas para obtener $\lceil u\rceil$ pruebas independientes. Basta una conexión, trasladando el tránsito de equilibrio de esa pareja a la original mediante las dos variaciones en radio $O(uN)$, con $\lambda=C\sqrt u$. El costo de altura es $O(uB)$ y el de excepción $Ce^{-du}$. Este paso conserva el radio mayor.


Para **cada** origen óptimo el radio es ahora $C_* wN$. El cono cuesta $Ce^{-dT}$ para excluir distancias a $i_0$ mayores que $3T$. En las coronas $aN\le|i-i_0|\le2aN$, $a=2^n C_* w$ hasta ese tope, el perfil inicial fluctúa respecto de $i_0$ a lo sumo $waB/2$ con excepción $Ce^{-dua}+CT^{-\rho}$ por (G2) con $\lambda=c_1 w\sqrt a$, $c_1$ pequeño. Por (Suplemento) las opciones de allí dan tránsitos a lo sumo $(Cu-wa/2+w/N)B$, estrictamente debajo del piso al elegir $C_*$ grande. La unión de $O(1+\log T)$ excepciones cuesta $Ce^{-du}$.

Aplicamos esta cota en cada orientación a los dos extremos de las ventanas de salida de radio $C_2 wN$ y con $z_\pm=r\pm A_0 w/B$. Por el piso de las secantes $|c_{z_\pm}-c|T\ge c_2 A_0 wN$ y elegimos $c_2 A_0>2C_2+C_*+10$. Los orígenes mínimos son no decrecientes por cruce. Por tanto a $z_-$ están a la derecha de toda la ventana inicial, a $z_+$ a la izquierda, todos a distancia $O(wN)$ de ella. En las filas reflejadas se traslada también el centro, con margen de varias filas para los vecinos. El tránsito de un extremo y (G2) en las dos ventanas ampliadas, con $\lambda=C\sqrt u$, dan $Z_z\ge-CuB$ en todos los caminos elegidos, pues $\sqrt{uw}\le u$. Al volver a $r$ perdemos a lo sumo $Cw^2 B=CuB$.

Para cada pareja del cuadrado se cruzan el camino directo de la derecha a la salida pedida y el reflejado de la izquierda a la fila inicial reflejada. El segundo al invertir el orden va de la entrada pedida a la derecha de la salida pedida, con posible cambio de una fila en ese extremo. La lista no es vacía por la magnitud del avance. El intercambio conserva la suma de premios y centrados salvo el costo acotado del vecino. (Suplemento) en la ventana ampliada para la segunda pareja cruzada paga su premio, dando el piso para la primera. Todo esto se pide en ventanas deterministas que cubren las filas elegibles, antes de fijar las trayectorias.


El cruce con los dos equilibrios encierra toda diferencia de salida con inicio común entre los incrementos de $h^{z_+}$ y $h^{z_-}$ en ese orden. En cada paso diádico $s$ desde $\Delta$ hasta cubrir la ventana pedimos (G2) con $\lambda=C_3\sqrt u$ en $O(1+w/s)$ intervalos solapados de radio $O(sN)$ que cubren todos los pares a distancia $\le1+\tau Ns$. Es posible pues $\Delta N\gg T^{1/2}$. La unión de $O(u^2e^u)$ consultas tiene el costo previsto eligiendo $C_3$ grande. El cambio de centrado cuesta $Cws$ en altura normalizada y la variación cuesta $C\sqrt{us}$. Para variar la entrada se usa
$$
 \max(H(i,j),H(i,j-1))=\max(H'(-j,-i),H'(-j,-i-1)).
$$
Cada reemplazo por el máximo cuesta $O(b(\Delta))$ en unidades finales, por la estimación de salida para vecinos y el cambio de centrado. Así se transfiere el módulo. Basta descartar los equilibrios auxiliares tras acotar la probabilidad de los fallos.

Para la referencia, en cada cuadrado unidad de vértice entero $(i,j)$ que toca la franja pedimos el supremo absoluto de $R(x;y)+(x-y)^2$ a lo sumo $u+|i-j|$. La proposición 10.6 de [DOV v7](https://arxiv.org/pdf/1812.00309v7#page=58) y la estacionariedad de la hoja compensada pagan la suma en los cuadrados. La parábola da el techo y el piso requeridos pues $w^2=u$. Por (104) de DOV, en las aristas de paso $s_n=Cw 2^{-n}$ en el cuadrado local, se paga una exponencial en $u+n$ de constante arbitrariamente grande para obtener módulo $C'\sqrt{(u+n)s_n}$ de la parte compensada. Hay $O(4^n)$ aristas. Encadenar desde el índice de $s\vee\Delta$ (a lo sumo $O(u)$) y sumar la variación $Cws$ de la parábola prueba (Ventana).


## 3. Espigas y cajas de entrada en la ventana menor

Sea $f$ una lista de $m\ge1$ puntos $|x_i|\le w/4$ y alturas $|f_i|\le u$, sin separación mínima. Escribimos $Y_P=Pf$. Sea $\mu$ la ley browniana de varianza 2 más nivel Lebesgue de (Masas). Para $J=\lceil w\rceil$, $a_i$ los puntos de $\Delta\mathbb Z$ más próximos a $x_i$, tomamos la malla $\mathcal M$ formada por $0,\pm J,a_i$ y los $a_i\pm2^n\Delta$ que caen en $[-J,J]$, $n\ge0$ entero. En repeticiones se incluye el punto una sola vez. Sean
$$
 g_*(x)=\max_i\{f_i-M b(|x-a_i|)\},\qquad
 E=\{ g_*(z)\le h(z)<g_*(z)+\sqrt\Delta,\ z\in\mathcal M\}.
$$
$M$ es constante suficientemente grande. Hay $\le Cmu$ nodos y $|g_*|\le C_M u$ en la ventana. En un intervalo de longitud $l$ de la malla las diferencias de sus niveles permitidos son $\le M b(l)+\sqrt\Delta$. Cada par de niveles aporta a la densidad de los nodos el factor de incremento gaussiano $(4\pi l)^{-1/2}e^{-(\delta h)^2/(4l)}$. El exponente de costo es $\le C_M(u+ul)$ por $l\ge\Delta$. La suma de longitudes es $2J$ y el costo logarítmico de anchos y normalizaciones es $O(u)$ por nodo. El nivel en cero es Lebesgue, de modo que
$$
   e^{-C_M m u^2}\le p_E=\mu(E)\le\sqrt\Delta .
$$

Para $h$ de ley $\mu(\cdot\mid E)$ independiente de $P$, escribimos $V_P=Ph$. Entonces
$$
 \mathbb P^P_E\left\{\sup_{|y|\le w}|V_P(y)-Y_P(y)|>C b(\Delta)
           \ \text{o falla (Ventana)}\right\}\le C(1+mu)e^{-du}.
 \tag{Retorno}
$$

En efecto, dados los niveles, por reflexión los puentes de longitud $l$ se apartan de la cuerda a lo sumo $\sqrt{ul}$ al costo indicado. Para un punto $x$ de un intervalo, sea $d_i=|x-a_i|$. Las distancias a $a_i$ de los dos extremos son al menos $d_i/2$ si $d_i>\Delta$, y $l\le d_i\vee\Delta$ siempre, por los nodos diádicos a ambos lados. Acotar la cuerda por su extremo más alto da
$$
 h(x)\le\max_i\{f_i-(M/2-1)b(d_i)\}+C_M b(\Delta).
$$
Se suma (Ventana) para pasar de $P(x;y)$ a $P(x_i;y)$ con costo $\le C(b(d_i)+b(\Delta))$. En sentido contrario basta tomar $x=a_i$. En cada extremo $\pm J$ se tiene $h\le u-Mu/2+\sqrt\Delta$ y por la martingala exponencial del browniano de varianza 2, en todo el semieje exterior el aumento hasta distancia $s$ es $\le u+(k/2)s$ salvo costo $e^{-ku/2}$. El techo y el piso de (Ventana) excluyen el exterior aumentando $M$. En este argumento ni la probabilidad del fallo geométrico ni los costos de los puentes llevan el factor $1/p_E$.

Para toda lista no vacía de $q$ destinos de módulo $\le w$, con umbrales $g$ de módulo $\le T^\zeta$, (Masas) y la diferencia de las dos semirrectas por nodo dan
$$
 \left|\mathbb P^A_E\{V_A\le g\}
       -\mathbb P^R_E\{V_R\le g\}\right|
 \le C T^{-\zeta}\,2^{|\mathcal M|}/p_E
 \le C T^{-\zeta}\exp(Cmu^2). \tag{Rectángulo}
$$
La división se hace **sólo** para esta comparación. Se admiten límites monótonos de los umbrales dentro del rango. No se ha condicionado un perfil de entrada por su posterior salida.


## 4. Leyes finitas y semilla

Por (D) de espigas §4 el desplazamiento de todas las caras de un rectángulo inferior en a lo sumo $l$ cuesta como máximo $Cmql$ en la ley de $Y_R$, por unión sobre las opciones. Allí se usa la densidad acotada de $F_2$ deducida a partir de [Tracy y Widom v2, (21)–(24)](https://arxiv.org/pdf/solv-int/9901004v2#page=7). En efecto la solución real global de Painlevé II satisface $|q_0(x)|=O(\sqrt{1+|x|})$, pues un valor mucho mayor, saliendo en el sentido de aumento del módulo, forzaría explosión en una distancia $O(1/|q_0(x)|)<1$ por comparación con $v''=v^3$. Entonces $F_2'(x)\le C(1+x_-^2) F_2(x)$, acotada por los momentos de la referencia.

Se pueden recortar todos los umbrales a $\pm C_0u$ con un costo $Ce^{-du}$ usando (Ventana) y eligiendo margen estricto. Por (Retorno) en las dos leyes, (Rectángulo) y un desplazamiento total de $2Cb(\Delta)$,
$$
 \sup_{g\in\mathbb R^q}
 \left|\mathbb P(Y_A\le g)-\mathbb P(Y_R\le g)\right|
 \le C(1+mu+mq)e^{-du}+CT^{-\zeta}\exp(Cmu^2).
 \tag{Espigas}
$$
Se redujo $d$ para absorber $b(\Delta)$, sin restricción de $m,q$. El mismo argumento sirve con $A^+$ y con la interpolación en los tiempos 0 y 1 pues se accede en toda la ventana y la malla espacial es menor que $\Delta$.

Para $m,q$ acotados y listas en compactos fijos elegimos $u=a\sqrt{\log T}$ con $Cma^2<\zeta/2$. Resulta un error $Ce^{-d\sqrt{\log T}}$. Para las versiones finitas también vale, con cambio de $d$, en $W_p$ para cada $1\le p<\infty$ y para momentos conjuntos de orden fijo.

 Se emparejan las masas comunes por cajas de paso $e^{-d'\sqrt{\log T}}$ en el cubo de radio $C_0u$. Como cada error cuesta $2^q$ veces la cota de rectángulos, $qd'<d/2$ conserva una exponencial. Los errores fuera del emparejamiento se pagan por Hölder con los momentos de (Puente-E) en compacto fijo y los de la referencia. Para el núcleo con posible valor $-\infty$ se puede condicionar al acceso de todas las parejas, que falla a costo $Ce^{-dT}$.

En particular, con $c=(k-1)/T$, $r=(v')^{-1}(c)$ y $G(c)=v(r)-rc$, fase cero y $x=y=0$, obtenemos
$$
 \sup_{a\in\mathbb R}
 \left|\mathbb P\left\{
 \frac{H^+_{0,T}(0,k-1)-TG((k-1)/T)}{\sigma(r)T^{1/3}}\le a
 \right\}-F_2(a)\right|
 \le Ce^{-d\sqrt{\log T}}. \tag{Semilla}
$$
La estimación es uniforme en compactos interiores de direcciones y para cada momento fijo de la variable normalizada, con sus propias constantes. Para un número fijo de destinos en una ventana fija del perfil, se puede reemplazar el centro tangente por la forma exacta al comparar con $\mathcal A_2$. En efecto $G''=-1/v''$ en el precio correspondiente, con módulo Hölder por JQ3 y (CU). El resto normalizado al desplazar la dirección en $O(1/B)$ cuesta una potencia inversa de $B$, y $\tau^2=2\sigma v''$ da el cuadrado exacto salvo $O(1/N)$ de redondeo. Se aplica otra vez (D). La cota de ley conjunta a dimensión fija no es la velocidad en norma uniforme de la curva.

