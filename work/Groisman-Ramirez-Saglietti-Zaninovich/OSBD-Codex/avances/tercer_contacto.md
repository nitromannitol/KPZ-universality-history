# El tercer producto de un núcleo de contacto

**Criterio parcial bajo (CU) y obstrucción en un modelo auxiliar.** Se estudia una forma de obtener (CompararContactos) con $q=2$ en [objetivo.md](objetivo.md) §36.3. Supondría una correlación positiva, salvo constantes, entre las dos probabilidades condicionales observadas en un contacto. Mostramos que el minorante correspondiente falla ya en un máximo de dos puentes brownianos independientes con una tolerancia de una unidad. La conclusión es específica de esa vía. El modelo auxiliar no satisface la dinámica de OSBD y no da una refutación de (CompararContactos) para OSBD.

## 1. Núcleo simétrico y un criterio de tercer producto

En el anillo de [objetivo.md](objetivo.md) §36, identificamos los relojes del futuro con otra realización de los del pasado por reflexión del espacio y del tiempo alrededor de la marca en $(0,0)$. El perfil directo $h$ y el reflejado $a$ tienen entonces $h$ y $(a_{-j})_j$ de la misma ley en gradientes y son independientes. La máscara es $b_i=\max(a_i,a_{i+1})$. La función de los dos ambientes $K=p_0$ es simétrica y no negativa, pues
$$
  p_0=\big(1+\max(h_0,h_{-1})+\max(a_0,a_1)
                        -\max_i(h_i+\max(a_i,a_{i+1}))\big)^+ .
$$
En efecto en el último máximo se prueban las sumas $h_i+a_i$ y $h_i+a_{i+1}$ y al intercambiar los perfiles reflejados se obtiene el mismo conjunto de sumas. Se interpreta también $K$ como operador integral en la ley del ambiente de un semieje. Es de Hilbert–Schmidt por (CostoContacto).

Para $0\le x\le1$ sea $T_x$ el operador de retener cada marca con probabilidad $x$ y completar el reloj con una muestra de tasa $1-x$ independiente. Es simétrico por intercambio de los ambientes y $T_xT_y=T_{xy}$ por adelgazamiento. Ponemos $K_z=T_{\sqrt z} K T_{\sqrt z}$ y, con el producto escalar en el ambiente de un semieje,
$$
       m_j(z)=\langle 1,K_z^j 1\rangle .
$$
Por simetría en los sitios y la regla de dos ambientes con tasa común de §36,
$$
     m_1(z)=V/P,\qquad
     m_2(z)=f_P(z)/P,\qquad
     \|K_z\|_{\rm HS}^2=g_P(z,z)/P .
$$
Cauchy–Schwarz da $m_3(z)\le\|K_z\|_{\rm HS}\,m_2(z)$. Por ello sería suficiente el minorante
$$
            m_3(z)\,m_1(z)\ \ge\ c\,m_2(z)^2
 \tag{TercerContacto}
$$
uniformemente en los parámetros de §36.3 para $q=2$. En efecto daría $g_P(z,z)\ge (c/V)^2P f_P(z)^2$. Con $u_z=K_z1$, bajo la probabilidad de dos ambientes con densidad $K_z/m_1(z)$, (TercerContacto) pide que la media del producto de sus dos valores de $u_z$ sea al menos una constante por el cuadrado de la media marginal. La simetría y el signo del núcleo no implican positividad semidefinida del operador.

## 2. Un concurso de puentes brownianos ordinarios

Sea $\pi_T$ la ley de un puente browniano estándar real en $[0,T]$, de cero a cero. Como núcleo auxiliar tomamos
$$
        K(F,G)=\mathbf1_{\{\sup_{0\le t\le T}(F(t)+G(t))\le1\}},
                 \qquad F,G\sim\pi_T\text{ independientes}.
$$
Esto pregunta si el origen está a costo a lo sumo uno del máximo de la suma de los dos perfiles. Se puede reflejar el segundo puente en tiempo sin afectar las cantidades que siguen, reflejando los puentes alternos en cada producto. Para este cálculo $T_x$ denotará el operador gaussiano que sustituye $F$ por $xF+\sqrt{1-x^2}\,F'$ con $F'$ fresco de ley $\pi_T$. Conservamos las definiciones de $K_z$ y $m_j(z)$, ahora en $L^2(\pi_T)$.

Para cada $A<\infty$ y uniformemente en $1-A/\sqrt T\le z\le1$, cuando $T$ es grande,
$$
 \boxed{\begin{aligned}
     &m_1(z)=1-e^{-1/T},\qquad
       m_2(z)\ge c_A T^{-3/2},\\
     &m_3(z)\le C T^{-2-\delta}(\log T)^{2+\delta},
                 \qquad \delta=1/1000 .
 \end{aligned}}
 \tag{PuentesContacto}
$$
En particular $m_1m_3/m_2^2\to0$ y falla (TercerContacto). La prueba se incluye para distinguir el defecto del tercer producto de un cálculo solamente formal de exponentes de conos.

En la integral de $m_j$ se usa una cadena de $j$ contactos, con ambientes independientes en cada vértice de la cadena antes del remuestreo. Cada arista prueba la suma de los dos puentes de sus extremos tras aplicar $T_{\sqrt z}$ independientemente en cada aparición. Dos aristas sucesivas comparten un vértice y hay covarianza $z$ por unidad de tiempo entre los puentes que ese vértice aporta. Las demás aristas usan datos disjuntos. En consecuencia, restando de uno las sumas probadas, se obtiene un puente vectorial de $\mathbf1$ a $\mathbf1$ con matriz de covarianza por unidad de tiempo
$$
    \Sigma_j(z)_{ab}
        =2\mathbf1_{\{a=b\}}+z\mathbf1_{\{|a-b|=1\}}.
$$
La condición es permanecer en el ortante positivo. En una dimensión el principio de reflexión da $1-e^{-1/T}$, pues la densidad de retorno desde uno de un movimiento de varianza dos se reduce en la densidad de viaje de uno a menos uno al matar en cero.

Para $j=2,3$ usamos el cambio de variables por $\Sigma_j(z)^{-1/2}$. Resulta un puente estándar de $x=\Sigma_j(z)^{-1/2}\mathbf1$ hasta $x$ en el cono $C=\Sigma_j(z)^{-1/2}(0,\infty)^j$. Las matrices son definidas positivas uniformemente en $z\in[0,1]$ para estas dimensiones, por ejemplo por completación de cuadrados. El módulo de $x$ está acotado arriba y abajo por constantes positivas. El borde del cono puede incluirse o excluirse sin cambiar las probabilidades, porque al tocar un plano de borde antes del tiempo final la coordenada normal de un browniano cruza inmediatamente, y el puente es absolutamente continuo respecto del movimiento hasta cualquier tiempo estrictamente anterior al final.


## 3. El ángulo de dos restricciones

Escribamos $p_t(x,y)$ para la densidad gaussiana estándar de transición en la dimensión correspondiente y $q_t(x,y)$ para la densidad antes de la salida del cono. Esta última puede definirse por $p_t(x,y)$ multiplicada por la probabilidad del puente de $x$ a $y$ de permanecer dentro hasta $t$. Es simétrica por reversión del puente y cumple la identidad de composición por condicionamiento en el punto intermedio. En particular
$$
                 m_j(z)=q_T(x,x)/p_T(x,x).
$$

Para $j=2$, las normales interiores a los dos lados tienen producto escalar $z/2$ una vez normalizadas, pues son las filas normalizadas de $\Sigma_2(z)^{1/2}$. El ángulo del sector es $\theta_z=\pi/2+\arcsin(z/2)$ y $x$ está sobre la bisectriz por simetría. En coordenadas polares con ángulo medido desde uno de los lados,
$$
          H(r,\theta)=r^{b_z}\sin(b_z\theta),
                   \qquad b_z=\pi/\theta_z
$$
es positiva en el interior, armónica y nula en el borde. Con $B$ un movimiento estándar que parte de $x$ y $\tau$ su salida del sector,
$$
 \begin{aligned}
     \mathbb E_x[H(B_t)\mathbf1_{\{\tau>t\}}]&=H(x),\\
     \mathbb E_x[H(B_t)|B_t|^2\mathbf1_{\{\tau>t\}}]
                     &=H(x)\big(|x|^2+(2+2b_z)t\big).
 \end{aligned}
$$
En efecto el generador $\Delta/2$ aplicado a $|y|^2 H(y)$ da $(2+2b_z)H(y)$ por homogeneidad. Se aplica Itô hasta la salida y tiempo $t$, localizando primero en un anillo de radios interior y exterior positivos. Al quitar los cortes, la contribución del radio pequeño tiende a cero por la potencia positiva, y la del grande por los momentos de todo orden del máximo browniano en tiempo acotado.

Por la segunda identidad, dentro de la bola de radio $D\sqrt T$ con $D$ grande fijo queda al menos $H(x)/2$ de la primera integral a $t=T/2$, uniformemente para $T\ge1$. Entonces
$$
 q_T(x,x)=\int_C q_{T/2}(x,y)^2\,dy
   \ge \frac{H(x)^2/4}{\int_{C\cap\{|y|\le D\sqrt T\}} H(y)^2\,dy}
   \ge c T^{-1-b_z}.
$$
Así $m_2(z)\ge c T^{-b_z}$. Como $b_1=3/2$ y $b_z-b_1\le C(1-z)$, sale la segunda cota de (PuentesContacto).

## 4. Tres restricciones y una tapa esférica

Para $j=3$ la fracción de superficie de la esfera ocupada por $C$ es
$$
       a(z)=\frac18+\frac1{2\pi}\arcsin(z/2)
                \le \frac5{24}.
$$
Es la probabilidad de que las tres coordenadas de un vector normal centrado con covarianza $\Sigma_3(z)$ sean positivas. Se expande cada indicador como uno más el signo dividido por dos. Los productos impares tienen media cero y cada par de correlación $\rho$ tiene producto medio de signos $2\arcsin(\rho)/\pi$, por la fracción angular de los sectores de signos iguales en un plano gaussiano isotrópico. Hay dos correlaciones $z/2$ y una cero. A $z=1$ se obtiene también contando las cinco ordenaciones estrictas de cuatro gaussianas independientes compatibles con $X_1<X_2>X_3<X_4$.

### 4.1. Comparación con la tapa desde una distribución radial

Para un movimiento estándar tridimensional con punto inicial de densidad gaussiana centrada isotrópica, la probabilidad de permanecer en $C$ durante un tiempo dado se acota por la de permanecer en un cono circular de fracción $5/24$. Probamos aquí la comparación.

Muestreamos primero en un número finito de tiempos, incluido el inicial. Dados los radios $r_0,\ldots,r_l$, la parte angular de la integral tiene, salvo factores independientes del conjunto angular $E\subset S^2$, la forma
$$
  \int \prod_{j=0}^l\mathbf1_E(u_j)
       \prod_{j=1}^l \exp(\lambda_j u_{j-1}\cdot u_j)
                   \prod_{j=0}^l d\sigma(u_j),
  \qquad \lambda_j\ge0 .
$$
Aquí $\sigma$ es superficie normalizada y $\lambda_j$ es el producto de los dos radios dividido por el tiempo entre observaciones. Fijemos un polo $e$ y un vector unitario $n$ con $e\cdot n>0$. Sea $R_n$ la reflexión respecto del plano ortogonal a $n$. En cada par de puntos reflejados, si sólo uno pertenece a $E$, movemos la pertenencia al hemisferio de $n$.

Esta transformación no disminuye la integral. En efecto, para cada variable se integra en el hemisferio positivo y se suman los dos signos $\varepsilon_j=\pm1$ de la componente en $n$. Cada factor exponencial se escribe $a_j+b_j\varepsilon_{j-1}\varepsilon_j$ con $a_j,b_j\ge0$. El indicador se escribe $c_j+d_j\varepsilon_j$ con $c_j\ge0$ y la transformación reemplaza $d_j$ por $|d_j|$. Al expandir y sumar en los signos, los términos que persisten tienen coeficientes no negativos como polinomio en los $d_j$. Por ello el reemplazo da una suma al menos tan grande.


Sea $E_*$ la tapa centrada en $e$ con la misma área que $E$. Si $b=\sigma(E_*\setminus E)=\sigma(E\setminus E_*)$, la ganancia de la intersección con la tapa por la operación anterior es
$$
 \int_{u\cdot n>0}
        \mathbf1_{E_*\setminus E}(u)
        \mathbf1_{E\setminus E_*}(R_nu)\,d\sigma(u).
$$
Al integrar en $n$ con $e\cdot n>0$ y medida $\sigma$, la ganancia es al menos $b^2/4$. Para verlo fijamos $u\in E_*\setminus E$. Al variar $n$ con $t=u\cdot n>0$, la imagen $v=R_nu$ tiene $v\cdot u=1-2t^2$ y el ángulo azimutal cambia en $\pi$. Por tanto la medida de los $n$ se transforma en $d\sigma(v)/(4t)$, que domina $d\sigma(v)/4$. Para $v\in E\setminus E_*$ se tiene $e\cdot u>e\cdot v$ salvo conjuntos nulos, así que $n=(u-v)/|u-v|$ cumple también $e\cdot n>0$.

Podemos elegir sucesivamente una reflexión con ganancia al menos $b^2/4$ para el $b$ de cada etapa. La distancia en medida a $E_*$ tiende entonces a cero. Para radios fijos el integrando sin indicadores es acotado, luego el valor límite es la integral con $E_*$. Esto prueba la comparación en tiempos finitos después de integrar los radios. Agrandamos la tapa hasta fracción $5/24$ y usamos mallas diádicas crecientes. Las trayectorias continuas permanecen entonces en el cono circular cerrado. La inclusión del borde no cambia la probabilidad superviviente, pues hay un plano de soporte en cada punto del borde y tras el primer contacto se cruza ese plano inmediatamente por Markov fuerte. La probabilidad de terminar justo en el borde es cero por la densidad.

### 4.2. Decaimiento estricto en la tapa

En la tapa de fracción $5/24$ se tiene $u\cdot e\ge7/12$, por lo que $(u\cdot e)^2-1/3\ge1/144$. Escribimos $b=2+\delta$ y
$$
  Q(u)=(u\cdot e)^2-1/3-1/288,\qquad
  G(y)=|y|^b Q(y/|y|).
$$
Con $\delta=1/1000$ esta función es superarmónica en el cono. En efecto $|y|^2((u\cdot e)^2-1/3)$ es armónica en dimensión tres y por el laplaciano polar
$$
   \Delta G=|y|^{b-2}
       \left[(b(b+1)-6)Q(u)-6/288\right]\le0.
$$
Además $1/288\le Q\le1$. Por parada al alcanzar radio $R$ o salir del cono, la probabilidad de alcanzar ese radio antes de salir, partiendo de $y$ dentro de la bola y del cono, es a lo sumo $288|y|^b/R^b$. Se puede detener también a tiempo acotado y en radio interior pequeño, suprimiendo los demás valores por no negatividad, y luego quitar esos cortes.

La probabilidad de permanecer dentro de la bola durante $t$ unidades de tiempo es a lo sumo $C\exp(-c t/R^2)$, uniformemente en el punto inicial, pues en intervalos sucesivos de longitud $R^2$ cada incremento tiene probabilidad fija positiva de superar $2R$ en módulo. Integrando el costo de alcanzar el radio para un punto inicial gaussiano isotrópico de varianza dos, y tomando $R=\epsilon\sqrt{t/\log t}$ con $\epsilon$ fijo pequeño, se obtiene una probabilidad de supervivencia hasta $t$ de a lo sumo
$$
                   C t^{-b/2}(\log t)^{b/2}
$$
para $t$ grande. Por §4.1 vale también para $C$ desde ese punto inicial aleatorio.

Para el punto inicial fijo $x$ del puente se descarta la condición de supervivencia durante la primera unidad de tiempo. La densidad $p_1(x,y)$ se acota por una constante uniforme por la densidad gaussiana centrada de varianza dos, pues $|x|$ está acotado. Se conserva así la última estimación con cambio de constante. Finalmente, por la composición en tres intervalos iguales, usando $q_{T/3}\le p_{T/3}$ en el central y la simetría en el último,
$$
          q_T(x,x)\le C T^{-3/2}
                   \mathbb P_x(\tau_C>T/3)^2 .
$$
Dividiendo por $p_T(x,x)$ sale la última cota de (PuentesContacto).

**Alcance.** El tercer producto puede ser demasiado pequeño incluso para una competencia de perfiles continuos independientes con una restricción geométrica de máximo en un mismo sitio. Esta conclusión no usa ni reproduce (CambiarMarca). Cualquier argumento para (TercerContacto) en el modelo original requeriría una propiedad que el concurso de puentes no refleja, o una comparación con un evento distinto, por ejemplo permitiendo mover el sitio del contacto intermedio.

