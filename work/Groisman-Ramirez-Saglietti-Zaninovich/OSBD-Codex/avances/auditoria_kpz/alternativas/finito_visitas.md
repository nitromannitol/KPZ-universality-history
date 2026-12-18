# Comparación antes del límite · II. Visitas con observaciones suavizadas

Usamos las convenciones, los dos núcleos $P$ y los errores rápidos de [I](finito_entrada.md). Trabajamos a la escala de una losa normalizada, con $X=P\beta-\beta$ y $Y=P\beta$. Todas las longitudes auxiliares que se califican de grandes están comprendidas entre $l^a$ y $l^b$ para constantes fijas $0<a<b$. Las listas y los costos Lipschitz se admiten de tamaño polinómico en $l$. Usamos polinomios y series **formales** a cada grado fijo. La relación $\simeq$ se interpreta coeficiente a coeficiente, también en operaciones de producto y en cocientes con denominador de término constante uno. Los coeficientes involucrados tienen crecimiento polinómico para cada grado fijo por (Corriente-finita) y los momentos brownianos.

## 1. El salto sin pasar al límite en la longitud

Con $\Delta_{a,b}\beta=\beta(b)-\beta(a)$ pongamos, para $L$ grande,
$$
 \begin{aligned}
 T_{x,L}(p,q)&=
       \exp\{p\Delta_{x-L,x}\beta+q\Delta_{x,x+L}\beta-L(p^2+q^2)\},\\
 H_L(p,q;z)&=\mathbb E[T_{0,L}(p,q)e^{zX(0)}],\qquad
 J_L(p,q)=H_L(p,q;p-q).
 \end{aligned}
$$
Se puede trasladar el centro cero a cualquier $x$ a costo rápido por (Fase-finita). La misma afirmación vale al sustituir $L$ por $L/8$ en $H_L$, manteniendo el centro. En efecto, recortar la corriente en el intervalo de radio $L/8$ con el núcleo completo y truncar su valor a ese radio cuesta un error rápido por I §2 y Hölder en cada coeficiente. Las inclinaciones normalizadas del exterior se integran a uno independientemente de lo que queda. Además $H_L(p,q;0)=1$.

La identidad diagonal es
$$
                      \partial_z H_L(u,u;0)\simeq u^2 .
 \tag{Diagonal-finita}
$$
Para probarla empecemos con $u$ real, $|u|\le1$, y $m_L(u)=\mathbb E[T_{0,L}(u,u) X(0)]$. La inclinación agrega a $\beta$ una deriva de pendiente $2u$ en $[-L,L]$ y cero fuera, conservando el ancla. Se verifica tomando cocientes de las dos densidades gaussianas de incrementos y manteniendo los puentes. El recorte al radio $L$ permite sustituir esa deriva por la de toda la recta con error rápido uniforme en $u$, pues las dos entradas recortadas coinciden en ley y para ambas valen (Corriente-finita) y la localización. Así $m_L(u)=u^2$ más un error rápido por (Equilibrio-finito).

Las derivadas de orden fijo de $m_L$ en $[-1,1]$ se acotan por potencias de $1+L$. La derivación bajo la esperanza a parámetros fijos se justifica por Hölder y momentos exponenciales gaussianos. Dividida por la densidad, cada derivada de ésta es polinómica en $L$ y $\Delta_{-L,L}\beta-4Lu$, gaussiana centrada de varianza $4L$ bajo la ley inclinada. En esta ley las normas fijas de la corriente son uniformes por el control de las dos derivas. Para la derivada de orden $j$ en cero usamos la diferencia progresiva de orden $j$ de paso $l^{-b_1}$ dividida por la potencia $j$ del paso. Su error es $\le C_j l^{-b_1}\sup|m_L^{(j+1)}|$, por integración de la derivada en un cubo de ese paso. Para cada precisión se elige $b_1$ suficientemente grande y después se paga el factor $l^{j b_1}$ con el error en valores. Se obtienen todas las derivadas con error rápido, lo que prueba (Diagonal-finita).

Apliquemos ahora en la salida $Y$ las inclinaciones normalizadas de parámetros $p_1,\ldots,p_k$ en intervalos consecutivos de longitud $8L$, con $k=1,2$ y $p_0=p_{k+1}=0$. En cada coeficiente la media es la de la entrada más error rápido por (Equilibrio-finito), por lo que la serie es $\simeq1$. En términos de la entrada, el integrando es la inclinación de entrada por el producto de $e^{(p_i-p_{i+1})X(x_i)}$ sobre los extremos $x_i$, $0\le i\le k$. Aplicamos (Tubos) con radio $L$ a esos extremos. Las corrientes localizadas se separan en producto con los incrementos correspondientes y los trozos intermedios de las inclinaciones se integran a uno. Se restituyen las corrientes por los momentos en cada factor y se trasladan al mismo centro. Así
$$
             \prod_{i=0}^k J_L(p_i,p_{i+1})\simeq 1.
$$
Para $D_L(p)=J_L(p,0)$ se deduce $J_L(p,q)\simeq D_L(p)/D_L(q)$ usando primero un intervalo y después dos. La derivada formal en $p$ a $p=q=u$ es $\partial_z H_L(u,u;0)$ porque $H_L(p,q;0)=1$. Usando $D_L(0)=1$ y (Diagonal-finita) se tiene $D'_L/D_L\simeq u^2$. Integrar el logaritmo y exponenciar a cada grado finito da
$$
                 J_L(p,q)\simeq e^{(p^3-q^3)/3}.
 \tag{Salto-finito}
$$
No se necesita una extensión analítica de la corriente.


## 2. Momentos de dos huecos

Sean $a\le b$, $b-a$ a lo sumo polinómico en $l$, y $\mathcal Y\subset[a,b]$ una lista de puntos distintos, ordenados, que incluye los extremos. Se permite la lista de un punto. Sean
$$
  U=Y(a)-\beta(a-L),\qquad V=\beta(b+L)-Y(b),\qquad
  W=(Y(y)-Y(a):y\in\mathcal Y).
$$
Sea $W_0$ la lista análoga con $\beta$ en lugar de $Y$. Para $\phi$ de módulo y constante Lipschitz polinómicos en la norma uniforme,
$$
       \mathbb E[e^{uU+wV}\phi(W)]
         \simeq e^{L(u^2+w^2)+(u^3-w^3)/3}\mathbb E\phi(W_0).
 \tag{Huecos-finitos}
$$
En efecto con la inclinación normalizada de **salida** en $[a-L,a]$ y $[b,b+L]$ de parámetros $u,w$, la media del test de salida por esa inclinación es $\simeq\mathbb E\phi(W_0)$. Esto usa (Equilibrio-finito) para cada polinomio por el test, e independencia browniana de los incrementos interiores respecto de los huecos. El integrando se escribe como
$$
      T e^{-uX(a-L)+wX(b+L)}e^{uX(a)-wX(b)}\phi(W),
$$
con $T$ la misma inclinación de entrada. A la lista aumentada con los dos puntos extremos exteriores se aplica (Tubos) a radio $L/8$. El error es rápido incluso en el interior del test, por la coincidencia exacta salvo en la unión de una cantidad polinómica de fallos de probabilidad rápida y las cotas de momentos a cada grado usando Hölder. Los dos grupos exteriores y el central son independientes con sus incrementos locales. Las porciones restantes de las inclinaciones se integran a uno y, al evaluar cada grupo separadamente, se pueden completar las inclinaciones normalizadas hasta longitud $L$ con incrementos independientes. Restituimos los valores de las corrientes verdaderas. Como en (Huecos) de [70](../prueba/70_interfaces.md), la contribución exterior es
$$
          J_L(0,u)J_L(w,0)\simeq e^{(-u^3+w^3)/3}.
$$
La central es $e^{-L(u^2+w^2)}\mathbb E[e^{uU+wV}\phi(W)]$ salvo error rápido. Esto prueba el despeje.

## 3. Variación total de una visita después de suavizar sus incrementos

Sea $Q$ una longitud grande, $L=\sqrt Q$, $D=L/8$ y $\widehat Y=\beta+\widehat X$ en un acoplamiento de (Tubos) de radio $D$ de cualquier lista que incluya $\mathcal Y$. Tomemos
$$
 \left(\widehat Y(a)-\beta(a-Q),\,\Gamma(\widehat W),\,
                         \beta(b+Q)-\widehat Y(b)\right),
 \qquad
 \Gamma(w)=(w_{i+1}-w_i)_{1\le i<|\mathcal Y|},
$$
con $\widehat W$ construido como $W$ a partir de $\widehat Y$. El vector del medio es vacío para una lista unitaria. Añadimos **a sus componentes medias** ruidos uniformes independientes en $[-\epsilon,\epsilon]$ con $\epsilon>0$ de inversa a lo sumo polinómica en $l$. No alteramos los dos escalares. Llamemos $N_\epsilon$ al vector de ruidos independiente. Existe una probabilidad $\rho_Q$, la misma para ambas leyes, tal que la distancia en variación total entre la ley suavizada y
$$
                \rho_Q\otimes
       \mathcal L(\Gamma(W_0)+N_\epsilon)\otimes\check\rho_Q
 \tag{Visita-finita}
$$
es rápida en las dos escalas. $\check\rho_Q$ es la imagen por cambio de signo. La conclusión se conserva por proyección y por cambio simultáneo de los signos, intercambiando las distribuciones de los extremos en este último caso.

Para verlo, sean $Z_1,Z_2$ independientes, ambos con la ley de $Y(0)-\beta(-L)$ en la **referencia**, e independientes de $W_0$. (Huecos-finitos) para la lista unitaria identifica con error rápido la serie de momentos de $Z_1$ con $e^{Lu^2+u^3/3}$. Por tanto el lado derecho de (Huecos-finitos) se puede obtener con $(Z_1,W_0,-Z_2)$, con errores rápidos. El lado izquierdo se puede reemplazar por $(\widehat U,\widehat W,\widehat V)$ del acoplamiento dado, cambiando únicamente la salida central a $\widehat Y$. El error sigue siendo rápido por la cota de fallo de la lista y los momentos. Esta última comparación no requiere que el acoplamiento de esta lista se prolongue al usado en §2.


Las extensiones de los dos huecos de $L$ a $Q$ añaden a los escalares dos normales independientes de varianza $2(Q-L)$, independientes también de los tres datos localizados. Lo mismo hacemos en el producto auxiliar, de donde $\rho_Q=\mathcal L(Z_1)*N(0,2(Q-L))$. Sea $g$ la densidad de esas dos normales. Para $v=(\widehat U,\widehat V)$ o $(Z_1,-Z_2)$, la expansión de $g(z-v)$ en $v$ hasta orden $m-1$ tiene resto de norma uno en $z$ a lo sumo $C_mQ^{-m/2}|v|^m$, por el resto integral y la escala de las derivadas. Por los incrementos de longitud $L$, (Corriente-finita) y la coincidencia salvo fallo rápido con una corriente truncada a $D$, la media de $|v|^m$ es a lo sumo $C_m L^{m/2}$. Por tanto el resto cuesta $C_m Q^{-m/4}$, tan pequeño como se quiera eligiendo $m$.

Sea $\Psi$ cualquier test boreliano de la terna de módulo a lo sumo uno. Al integrar un término de grado $j<m$ contra ese test se obtiene un momento de los dos escalares de grado $j$ por un test del centro de la forma
$$
     w\longmapsto \int_{\mathbb R^2}\partial^\gamma g(z)
                \,\mathbb E\Psi(z_1,\Gamma(w)+N_\epsilon,z_2)\,dz,
             \qquad |\gamma|=j .
$$
Tiene cota $C_jQ^{-j/2}$ y costo Lipschitz a lo sumo $C_jQ^{-j/2}|\mathcal Y|/\epsilon$. En efecto basta telescopar la diferencia de las densidades uniformes trasladadas de cada componente, y cada cambio de una componente de $\Gamma(w)$ cuesta a lo sumo dos veces el cambio en norma uniforme. Así se aplica (Huecos-finitos) a cada término. Los exponentes polinómicos se fijan a cada precisión después de elegir $m$. Esto prueba (Visita-finita) con la convención de variación total como supremo en tests de módulo uno. En ningún momento se requiere que una lista no suavizada de incrementos de red esté a distancia pequeña en variación total de un vector gaussiano.

## 4. Historiales en coordenadas originales

Tomemos una losa de duración macroscópica $d$, con $\ell=d^{2/3}$, $l=\ell^{-1}$, duración física $S=dT$ y
$$
    q=\ell^{0.99},\qquad L_0=Q=\ell^{-0.01},\qquad
    x_0=-q\lceil L_0/q\rceil,\qquad M=L_0^2 .
$$
Las alturas de la losa en las coordenadas originales se obtienen multiplicando las de la losa normalizada por $\sqrt\ell$, y las coordenadas espaciales por $\ell$. Usamos [71](../prueba/71_barreras.md), (Orientación), con el campo finito en el sentido directo y el de referencia en el inverso. Es decir, si se denotan aquí por $\beta_d,Y_d$ los dos perfiles después de escalar,
$$
 \begin{array}{ll}
 +& (h,h')=(w+\beta_d-\beta_d(x_0),\,w+Y_d-\beta_d(x_0)),\\
 -& (h,h')=(w-Y_d+Y_d(x_0),\,w-\beta_d+Y_d(x_0)),
 \end{array}
$$
con $w$ uniforme en $[-M,M]$ e independiente. En la orientación directa sólo $h$ tiene necesariamente incrementos exactamente brownianos. En la inversa los tienen ambos perfiles.

En la malla de 71, con $N=2\lceil L_0/q\rceil$ celdas y $\lceil q/\ell^{10}\rceil$ subintervalos por celda, tomamos el mismo procedimiento de lectura. Al leer una celda en el mismo perfil se entrega la lista de incrementos **consecutivos** de la malla de esa celda más ruidos independientes de radio $\sqrt\ell\,\ell^{30}$. Se reconstruyen los valores sumando esos incrementos al último valor presentado. Al cambiar de perfil saltando una celda sólo se entrega la diferencia verdadera entre el nuevo valor y el último valor verdadero, que se suma igualmente al valor presentado. El nivel $w$ se entrega sin ruido. Cada valor presentado difiere del correspondiente valor verdadero en módulo por a lo sumo
$$
          C\ell^{-10.01}\sqrt\ell\,\ell^{30}\le\ell^{10}
$$
para $\ell$ pequeño, en toda ejecución con cualquier itinerario.

**Afirmación.** Para cualquier procedimiento boreliano común que sólo use los datos entregados y parámetros fijados antes del sorteo de los perfiles y de los ruidos, o de ley común independiente conjuntamente de todos ellos, la distancia en variación total entre las leyes de los historiales entregados es rápida en las dos escalas, uniformemente en el procedimiento.

Como intermediario usamos $w$ y, sucesivamente, incrementos brownianos independientes más los mismos tipos de ruido en cada lectura sin cambio. Al pasar de $h$ a $h'$ se entrega una variable de ley $\rho_Q$ multiplicada por $\sqrt\ell$, y al pasar de $h'$ a $h$ una de ley $\check\rho_Q$ con el mismo factor. Cada operación usa datos nuevos independientes dado lo pedido. Las instrucciones del procedimiento se ejecutan sin alterar la regla reconstruida por suma.

Para la ley real a cada lado apliquemos (Tubos) con $D=\sqrt Q/8$ sobre la lista completa de $H=O(\ell^{-10.01})$ puntos en las coordenadas normalizadas. Sustituimos $Y_d$ en toda la lista por la versión localizada, también en los dos términos con $Y_d(x_0)$ en el caso inverso. Dejamos $w$ igual. El fallo tiene probabilidad $\le C_j HD^{-j}$ para cualquier $j$.

En esa muestra localizada agrupamos una visita al perfil que usa $Y_d$ desde el cambio que lo alcanza en $a_0$, viniendo de $a_0-q$, hasta el último extremo $b_0$ donde se está en él, incluida la entrega del retorno en $b_0+q$ si se retorna. Para extremos prefijados, tomamos $\mathcal Y$ formada por los puntos de malla en $[a_0,b_0]$, en unidades $\ell$. Los datos nuevos se leen en unidades $\sqrt\ell$ y son exactamente los de §3 con $\epsilon=\ell^{30}$, negados en la orientación inversa, usando la simetría de los ruidos. El intermediario presenta los productos de (Visita-finita) con los mismos signos, ya que al negarlos se empieza con un cambio de $h'$ a $h$ y el bloque browniano central es simétrico. Si la visita se inicia en $x_0$ en la orientación inversa falta el primer escalar. Si se termina el procedimiento en la visita, falta el último. Ambas excepciones pueden concurrir y se permite $a_0=b_0$. Tomamos en cada caso la proyección correspondiente.


Fijado el itinerario, los incrementos externos anteriores a la visita terminan en $a_0-q$ y los posteriores comienzan en $b_0+q$. Los centros auxiliares anteriores se encuentran a lo sumo en $a_0-2q$ y los posteriores a partir de $b_0+2q$. La visita misma usa incrementos de $[a_0-q,b_0+q]$, centros en $[a_0,b_0]$ y ruidos de sus subintervalos. Se omite el prefijo salvo $w$ para la visita inicial inversa, y el sufijo en caso de parada. Estos tres grupos de datos son independientes por separación, con $2\ell D<q$, y porque los incrementos en la reconstrucción sólo se usan en intervalos con interiores disjuntos. Los tramos de lectura sin cambio en el perfil que usa $\beta_d$ son ya los del intermediario.

Para cada prefijo numérico y cada final posible se restringe la ley de los datos de la visita a las decisiones que conducen a dicho final. La decisión de retornar se toma antes de ver el dato de retorno. Para esa submedida el costo en variación total está acotado por (Visita-finita), sin dividir por la probabilidad del final. Al sumar las submedidas sobre los finales se obtiene un núcleo de probabilidad, pues en la ley localizada la lista es común a todas las elecciones y en el intermediario las variables se pueden sortear por adelantado. El producto sucesivo de estos núcleos da la ley deseada por la factorización para cada itinerario fijo restringida por los indicadores de decisión. Así se suman a lo sumo $2(N+1)$ costos por visita y se componen a lo sumo $N+2$ núcleos, completando con la identidad después de una parada. La contracción de la variación total por núcleos de probabilidad prueba la afirmación en ambos sentidos, incluido el costo de localización. No hay factor correspondiente al número total de itinerarios.

