# Traslación de la hoja de Airy y rectángulos sin costo de dimensión

## 1. Enunciado

Sea $\mathcal S(x,y)=\mathcal L(x,0;y,1)$ la hoja de Airy con parábola. Si $D$ es un rectángulo compacto no vacío del plano, escribimos $\mathsf P_D$ para la ley de la restricción de $\mathcal S$ en $C(D)$ con norma uniforme. Tomamos $d_{\rm TV}$ como el supremo en conjuntos medibles de la diferencia absoluta de masas.

**Teorema.** Para toda función absolutamente continua $f$ en la proyección terminal $J$ de $D$ con derivada en $L^2$,
$$
 d_{\rm TV}(\mathsf P_D,\operatorname{Ley}((\mathcal S(x,y)+f(y))_{(x,y)\in D}))
       \le C_D \big(\|f\|_\infty+\|f'\|_2\big).
 \tag{Traslación}
$$
En un intervalo puntual cuenta sólo el valor. La misma estimación vale en la coordenada inicial. Para sumar una función de cada extremo se suman los dos costos. El desplazamiento $f\equiv a$ da cota $C_D|a|$ en la ley **de la hoja restringida entera**. El resultado vale también al sumar a la hoja un centro determinista continuo arbitrario.

En particular, si $\Phi:C(D)\to\mathbb R$ es boreliana y $\Phi(h+a)=\Phi(h)+a$ para toda constante $a$, entonces
$$
       \mathbb P\{b<\Phi(\mathcal S)\le b+\eta\}\le C_D\eta
                  \qquad(\eta>0).
 \tag{Nivel uniforme}
$$
En efecto se comparan las probabilidades de una misma semirrecta antes y después de la traslación. Este enunciado abarca el máximo de todas las diferencias con niveles prefijados, en familias de tamaño arbitrario. La demostración no requiere insumos de OSBD. La aplicación a los premios de OSBD se da al final.


## 2. Las líneas ordenadas y el cambio de ley

Usaremos [Dauvergne, Ortmann y Virág v7, DOV](https://arxiv.org/pdf/1812.00309v7) con la numeración de esa versión. Una traslación común determinista en el plano lleva $D$ a $[x_0,X]\times[Y_0,Y]$ con $x_0>0$, preservando la ley de la hoja. Es la única condición que ponemos en el inicio. Fijamos
$$
        a=Y_0-1,\qquad b=Y+1,\qquad
        \bar x=2xn^{-1/3},\qquad \hat z=1+2zn^{-1/3}.
$$
Tomamos $n$ suficientemente grande para que $0<\bar X<\hat a<\widehat Y_0$. Sea $W=(W_1,\ldots,W_n)$ la transformación en líneas ordenadas de $n$ movimientos brownianos estándar independientes desde cero, el *melon* de DOV. Escribimos
$$
 \begin{aligned}
 A_i^n(z)&=n^{1/6}\big(W_i(\hat z)-2\sqrt n-2z n^{1/6}\big),\\
 S_n(x,y)&=n^{1/6}\big(W[(\bar x,n)\to(\hat y,1)]
                              -2\sqrt n-2(y-x)n^{1/6}\big).
 \end{aligned}
$$
En el segundo renglón se maximiza la suma de los incrementos en las líneas recorridas, en orden de índices decrecientes. Por [la proposición 4.1 de DOV](https://arxiv.org/pdf/1812.00309v7#page=23), estos valores coinciden simultáneamente con los de los movimientos originales. Por [el teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=4), $S_n\Rightarrow\mathcal S$ en $C(D)$.


**Ley en un intervalo positivo.** Se la necesita en todo $[u,v]=[\bar x_0,\hat b]$. Respecto de $n$ brownianos independientes de varianza uno desde cero, observados en ese intervalo, tiene densidad proporcional a
$$
   \Delta(W(u))\Delta(W(v))\,
   \mathbf1_{\{W_1>\cdots>W_n\ \text{durante }[u,v]\}},
   \qquad \Delta(z)=\prod_{i<j}(z_i-z_j).
   \tag{Orden de Dyson}
$$

En [DOV p. 14](https://arxiv.org/pdf/1812.00309v7#page=14) aparecen niveles iniciales $i\epsilon$ con el orden opuesto al que satisfacen. Para no depender de esa aproximación, justificamos la fórmula por [O'Connell y Yor, *A representation for non-colliding random walks*, teorema 7 y (34)–(37)](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=9). En la cámara de índices crecientes, la entrada a tiempo $u$ es proporcional al cuadrado de Vandermonde por la gaussiana, con restricción a la cámara. De $u$ a $v$ la transformación de Doob aporta el cociente de Vandermonde final e inicial y la supervivencia. Invirtiendo el orden de las líneas se obtiene (Orden de Dyson).

Para comprobar la convención, la operación de dos líneas de (4)–(6) de O'Connell y Yor da en orden inverso las dos de [DOV (17)](https://arxiv.org/pdf/1812.00309v7#page=22), pues la segunda línea en DOV vale $g(t)+\min_{s\le t}(f(s)-g(s))$ para dos movimientos $f,g$ desde cero. Al aplicar en orden cronológico los operadores de DOV en las posiciones $1,\ldots,n-1$ se lleva al fondo la primera coordenada de (7) de O'Connell y Yor. Las líneas restantes son precisamente la lista interior de (8). 

Se continúa con las posiciones $1,\ldots,n-2$ y así sucesivamente. Esta es una palabra reducida para la inversión total, válida en DOV (18). Por inducción el resultado es la lista de O'Connell y Yor leída en sentido inverso. Para la igualdad de valores escalares basta además la invariancia en cada operación de dos líneas, probada en DOV §4.

**Subgaussianidad.** Toda combinación lineal $U$ de evaluaciones del proceso de (Orden de Dyson) satisface
$$
        \mathbb E e^{\lambda(U-\mathbb E U)}
                      \le e^{s^2\lambda^2/2}
                     \qquad(\lambda\in\mathbb R),
        \tag{Lineal}
$$
si $s^2$ es su varianza bajo los brownianos libres. En efecto, en una malla finita con los dos extremos y con todas esas evaluaciones se pondera primero sólo por la expresión de (Orden de Dyson) restringida a la malla. El peso es logcóncavo, pues es el producto de formas lineales positivas sobre un conjunto convexo y cero fuera. Si $p$ es la densidad gaussiana libre de la malla y $w$ el peso, al completar cuadrados
$$
 \log\mathbb E e^{\lambda U}-s^2\lambda^2/2
   =\log\int p(z-\lambda m)w(z)\,dz
                         -\log\int p(z)w(z)\,dz
$$
con $m$ el vector de covarianzas libres con $U$. El miembro derecho es cóncavo por logconcavidad conjunta integrando en $z$. La tangente en cero da (Lineal).


Recordemos el argumento para integrar una coordenada de una función logcóncava. Sean $p_0,p_1$ dos secciones positivas en el interior de sus intervalos de soporte de masas $m_0,m_1$ positivas y finitas. El transporte creciente $T$ por cuantiles satisface $p_1(T)T'/m_1=p_0/m_0$, con la identidad de densidades en los interiores por continuidad. Para $0<\lambda<1$, se integra la sección intermedia usando $z=(1-\lambda)x+\lambda T(x)$ en su imagen. El integrando es por lo menos $p_0(x)^{1-\lambda}p_1(T(x))^\lambda$ y el jacobiano es al menos $(T'(x))^\lambda$. Su integral es por tanto al menos $m_0^{1-\lambda}m_1^\lambda$. Las secciones de masa cero no requieren prueba. Se itera en las coordenadas gaussianas, con integrabilidad por los factores gaussianos y polinómicos.

En mallas anidadas densas la restricción decrece al orden débil salvo conjuntos nulos. El contacto sin cruce de dos movimientos libres en el intervalo tiene probabilidad cero por reflexión y las densidades de los extremos. El denominador límite es positivo por separación posible desde $u>0$. Convergencia dominada, también con factores exponenciales lineales, lleva a (Lineal) en el intervalo.

## 3. Cuántas líneas es necesario elevar

Fijemos la trayectoria óptima más a la derecha del par $(X,Y)$ en $W$. Sea $K_n$ su índice en el instante $\hat a$, con cada salto en dicho instante ya efectuado. Los óptimos más a la derecha se ordenan en ambos extremos por [DOV, lemas 3.5 y 3.6](https://arxiv.org/pdf/1812.00309v7#page=19). Así, para toda pareja de $D$, un óptimo usa sólo índices $\le K_n$ entre $\hat a$ y su propio destino.


Los tiempos de salto del óptimo más a la derecha son medibles. Para cada salto se maximiza su tiempo entre los óptimos. Tener máximo al menos $t$ equivale a la igualdad de dos valores, uno de ellos con esa restricción cerrada. Con extremos fijos ambos máximos se toman sobre compactos deterministas y son continuos en las curvas cuando los conjuntos respectivos son no vacíos. Conservar el conjunto completo de óptimos conserva en particular esta elección.

Usaremos sólo
$$
             \sum_{k=1}^\infty\limsup_{n\to\infty}
                             \mathbb P(K_n>k)<\infty.
             \tag{Profundidad}
$$
Se desprende de [DOV, (32), proposición 6.1](https://arxiv.org/pdf/1812.00309v7#page=30). Damos el paso para no necesitar una convención de reescalado de los tiempos de salto. Para $n>k$ pongamos
$$
 \begin{aligned}
 F_k^n(x,z)&=n^{1/6}\big(W[(\bar x,n)\to(\hat z,k)]-W_k(\hat z)\big)+2xn^{1/3},\\
 G_k^n(z,y)&=n^{1/6}\big(W_k(\hat z)+W[(\hat z,k)\to(\hat y,1)]\big)
                      -2n^{2/3}-2yn^{1/3}.
 \end{aligned}
$$
En el dominio común $F_k^n(x,z)+G_k^n(z,y)\le S_n(x,y)$, con igualdad si un óptimo pasa por $(\hat z,k)$, incluidos los saltos instantáneos. $F$ es no decreciente en $z$ porque se puede prolongar en la línea $k$. Para $G$, comenzar antes en $k$ permite conservar el camino anterior, así que es no creciente en $z$.


Fijemos $X'>X$ y tomemos $n$ bastante grande para que también $\bar X'<\hat a$. En $K_n>k$, la trayectoria considerada pasa por la línea $k$ a una abscisa $\hat z$, $a\le z\le Y$. Por las dos monotonías
$$
 \begin{aligned}
 S_n(X,Y)&\le F_k^n(X,Y)+G_k^n(a,Y)\\
          &\le F_k^n(X,Y)+S_n(X',Y)-F_k^n(X',a).
 \end{aligned}
$$
Por DOV §6, para $x>0,z$ fijos, $F_k^n(x,z)$ vale
$2\sqrt{2kx}+2zx+o(\sqrt k)$, donde para cada $\epsilon>0$ son sumables en $k$ los límites superiores en $n$ de la probabilidad de error mayor que $\epsilon\sqrt k$. Este es el sentido preciso de (32) en esa fuente. Aquí sólo cuenta el término de orden $\sqrt k$. En consecuencia, salvo errores sumables de ese tipo, $F_k^n(X',a)-F_k^n(X,Y)\ge c\sqrt k$ para $k$ grande con $c>0$ fijo. Las probabilidades límite superior de $S_n(X',Y)-S_n(X,Y)\ge c\sqrt k$ son asimismo sumables por convergencia conjunta, Portmanteau en el cerrado y, por ejemplo, el cuarto momento de los valores límite por [DOV, proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58). Esto demuestra (Profundidad).

La cota no intercambia suma y límite superior. En particular para $m$ fijo
$$
   \limsup_n\mathbb E(K_n\wedge m)
      \le 1+\sum_{k=1}^{m-1}\limsup_n\mathbb P(K_n>k)\le C_D.
$$
Se hará tender $m$ a infinito **después** de $n$.


## 4. Una traslación que conserva su propio índice

Comencemos con $f\ge0$ no decreciente, lineal a trozos. Se prolonga a $\psi$ uniendo por rectas $(a,0)$ con $(Y_0,f(Y_0))$ y $(Y,f(Y))$ con $(b,0)$, y por cero fuera. Sea
$$
      \eta=\left(\int (\psi')^2\right)^{1/2}
            \le\sqrt 2\|f\|_\infty+\|f'\|_2 .
$$
Para $1\le k\le n$ sea $\Theta_k$ la traslación de las primeras $k$ líneas de $W$ por la misma función $n^{-1/6}\psi(z)$ en el punto $\hat z$. Puesto que $\psi\ge0$, se conserva el orden estricto. Ni las alturas en $u,v$ ni los factores de Vandermonde cambian.

Hasta la salida de cualquier pareja de $D$ la función agregada es no decreciente. Para cualquier camino el incremento de premio en unidades de $S_n$ es la integral de $\psi'$ en la parte del recorrido sobre las primeras $k$ curvas. Los saltos no agregan nada. Esta integral es a lo sumo $f(y)$. Si $K_n=k$, para el óptimo más a la derecha de **cada** pareja se obtiene la igualdad. Por tanto sobre $\{K_n=k\}$
$$
   S_n(\Theta_k W)(x,y)= S_n(W)(x,y)+f(y)
                 \qquad ((x,y)\in D).
   \tag{Aumento}
$$
Más aún, para el par extremo todo óptimo pasa la rampa en las primeras $k$ curvas por maximalidad del de la derecha. Se conservan todos esos óptimos y ninguno nuevo puede incorporarse. En particular $K_n(\Theta_k W)=k$. Esta última propiedad permite sumar las densidades después de elegir $k$ mirando las líneas.


## 5. Costo total de la traslación elegida

Para $B$ medible de curvas estrictamente ordenadas en $[u,v]$, el cambio de variables da
$$
 \begin{aligned}
   \mathbb P\{W\in\Theta_k B\}
     &=\mathbb E\left[\mathbf1_{\{W\in B\}}
                       \exp\{-V_k-k\eta^2/4\}\right],\\
 V_k&=\tfrac12\sum_{i\le k}\int_a^b\psi'(z)\,dA_i^n(z).
 \end{aligned}
 \tag{Densidad}
$$
La integral es una suma de incrementos en los tramos de pendiente constante. Condicionando los movimientos libres en las evaluaciones de la partición, las desviaciones de puente no cambian bajo la traslación. En la coordenada $z$ y altura $n^{1/6}$ los incrementos gaussianos libres tienen varianza dos por unidad. El centrado afín desaparece en el producto con $\psi'$ por $\int\psi'=0$. El cociente de densidades en la **imagen** respecto del punto original da los dos signos negativos de la fórmula. La densidad adicional de (Orden de Dyson) coincide en ambos puntos. No se divide por la probabilidad de $\{K_n=k\}$.

La varianza de $V_k$ en la ley de los movimientos libres es $k\eta^2/2$. Por (Lineal),
$$
            \mathbb P\{V_k-\mathbb E V_k>t\}
                         \le e^{-t^2/(k\eta^2)}\qquad(t>0)
$$
si $\eta>0$. El caso $\eta=0$ corresponde a la identidad.


También $|\mathbb E V_k|\le C_D k\eta$. En efecto $\mathbb E W_i(t)=m_i\sqrt t$ por escala, y $\max_i|m_i|\le C\sqrt n$ por [DOV, teorema 2.5](https://arxiv.org/pdf/1812.00309v7#page=16) en la línea superior y la simetría por negación e inversión de índices de la ley en un punto. En $\partial_z \mathbb E A_i^n(z)$ se anulan contra $\psi'$ los términos constantes. El módulo de la segunda derivada de $\mathbb E A_i^n(z)$ es
$$
        |m_i| n^{-1/2}(1+2zn^{-1/3})^{-3/2}\le C
                              \qquad(a\le z\le b).
$$
Se aplica Cauchy–Schwarz sobre ese intervalo fijo. De aquí
$$
       V_k\le (C_D+1) k\eta+\eta U_n
            \quad(1\le k\le n),\qquad \sup_n\mathbb E U_n\le C .
$$
Basta tomar $U_n$ como el máximo de las partes positivas de $(V_k-\mathbb E V_k)/\eta-k$. Se suma sobre $k$ la cota $\exp(-(t+k)^2/k)\le e^{-2t-k}$. No se exige independencia entre $U_n$ y el índice elegido.

Fijado $m$ y $n>m$, restringimos la transformación a los conjuntos $\{K_n=k\}$ para $k\le m$. Las imágenes de esos conjuntos son disjuntas por §4. Para todo boreliano $B$ de $C(D)$ aplicamos (Densidad) a las preimágenes en esos conjuntos de la condición $S_n+f\in B$. Por (Aumento),

$$
 \begin{aligned}
 \mathbb P(S_n+f\in B)-\mathbb P(S_n\in B)
 &\le\mathbb P(K_n>m)
        +\mathbb E\left[\mathbf1_{\{K_n\le m\}}
                        (1-e^{-V_{K_n}-K_n\eta^2/4})_+\right]\\
 &\le\mathbb P(K_n>m)
        +C_D(\eta+\eta^2)(1+\mathbb E(K_n\wedge m)).
 \end{aligned}
$$
El complemento da el otro signo. La misma cota vale para la diferencia de esperanzas de todo test continuo con valores en $[0,1]$. Al hacer $n\to\infty$ para cada uno y luego $m\to\infty$, (Profundidad) deja una cota $C_D\eta$ para $\eta\le1$. La cota uno basta para $\eta>1$. El supremo sobre tales tests da $d_{\rm TV}$ por regularidad de las probabilidades en este espacio métrico separable completo.

Para una función lineal a trozos de signo cualquiera tomamos la diferencia de las dos funciones no negativas y no decrecientes que comienzan en $f(Y_0)^+, f(Y_0)^-$ y tienen derivadas $(f')^+,(f')^-$, respectivamente. La suma de sus normas requeridas se acota por $C_D(\|f\|_\infty+\|f'\|_2)$. La desigualdad triangular y la invariancia de $d_{\rm TV}$ por una misma traslación dan el resultado. Pasamos a las funciones del enunciado por interpolación en particiones finas, con convergencia uniforme y sin aumentar la norma de la derivada, volviendo a los tests continuos. Para la otra cara sirve la inversión $(x,y)\mapsto(-y,-x)$ de [DOV, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54).


## 6. Restricciones de una hoja

Para cualquier familia determinista no vacía $\{(x_i,y_i,a_i)\}$ en $D\times\mathbb R$ con $\inf_i a_i>-\infty$ tomamos
$$
               \Phi(h)=\sup_i (h(x_i,y_i)-a_i).
$$
Es real, 1-Lipschitz y equivariante. Así vale (Nivel uniforme), también si la familia la determinan datos externos independientes con eventos conjuntamente medibles. Si los niveles no están acotados por abajo la prueba simultánea es imposible para toda función continua en $D$.

El costo sobre rectángulos de abscisas y destinos de lado uno es independiente de las dos posiciones de sus centros. Se usa que $\mathcal S(x,y)+(x-y)^2$ es estacionaria por traslaciones separadas según DOV 10.2. Un centro determinista adicional se puede restar de los niveles. En una losa estándar de duración $d>0$ la misma estimación se hace sobre rectángulos de lado $d^{2/3}$ con constante multiplicada por $d^{-1/3}$.

En un compacto fijo de una hoja, [N348, §9](potencia_campo.md) da, por ejemplo en primera norma, un acoplamiento a costo $C T^{-\rho_1}$. Para el campo con piso, la discrepancia de probabilidades entre OSBD y el paisaje de las condiciones simultáneas de techo es a lo sumo
$$
     C T^{-\rho_1}/\eta + 2C_D \eta .
$$
Basta pedir que los campos disten a lo sumo $\eta$, y en la referencia sólo queda la franja de anchura $2\eta$. Tomar $\eta=T^{-\rho_1/2}$ da una potencia **independiente de la cantidad de consultas y de los niveles**. La estimación incluye la interpolación. Para el crudo se agrega el fallo de acceso simultáneo en el compacto, de orden exponencialmente pequeño. Estas mismas cotas rigen tras condicionar al acceso a las consultas.


## 7. Tiempos variables y campo completo

La aplicación se extiende a listas arbitrarias de consultas con puntos $q_i=(x_i,s_i;y_i,t_i)$ en un compacto $\mathcal K\subset\{s<t\}$, sin costo por su cardinalidad finita. Más precisamente, para cada $\nu<1$, $\nu>0$,
$$
  \mathbb P\left\{b<\sup_i(\mathcal L(q_i)-a_i)\le b+\eta\right\}
                            \le C_{\mathcal K,\nu}\eta^\nu .
                       \tag{Franja}
$$
También se permiten familias deterministas infinitas por continuidad y separabilidad del gráfico de puntos y niveles. Si $\inf_i a_i=-\infty$ el supremo es infinito y la afirmación inmediata.

Se cubre el compacto por una cantidad finita de cajas de tiempos en cada una de las cuales se eligen cortes deterministas $s_i<u<v<t_i$ con margen fijo positivo. Para la franja del máximo basta sumar las probabilidades para los grupos no vacíos. En uno de ellos usamos
$$
 \mathcal L(q_i)=\sup_{p,r}\big[
  \mathcal L(x_i,s_i;p,u)+\mathcal L(p,u;r,v)+\mathcal L(r,v;y_i,t_i)\big].
$$
Los dos términos extremos se pueden fijar manteniendo la ley completa del central por independencia temporal. Antes de hacerlo, acotamos la probabilidad de necesitar posiciones de corte de módulo mayor que $D\ge1$ para **alguna** consulta.

Por [DOV, proposiciones 10.5 y 10.6](https://arxiv.org/pdf/1812.00309v7#page=57), a duraciones acotadas superiormente y separadas de cero y en la caja temporal fija, el error respecto de la parábola queda acotado simultáneamente por $Z(1+|x|+|y|)^{1/4}$, con $Z$ de todos los momentos. 

En particular los factores logarítmicos del control global se absorben en la potencia indicada. En cada consulta el competidor $p=r=0$ proporciona un piso $-C(1+Z)$. Las parábolas de los dos términos exteriores fuerzan un descuento al menos $c(p^2+r^2)-C$ y la del centro es no positiva. Así, con excepción de probabilidad $\le C_m D^{-m}$ para cada $m$ fijo, se puede restringir la composición a $[-D,D]^2$ para todas las consultas. El recorte es simultáneo antes de restar niveles y su fallo se paga antes de condicionar.

Se cubre este cuadrado por $O_{\mathcal K}(D^2)$ rectángulos de lados a lo sumo $(v-u)^{2/3}$. El supremo con posiciones intermedias en cada rectángulo es una función 1-Lipschitz y equivariante de la hoja central restringida, al fijar los datos exteriores. Los niveles efectivos son los $a_i$ menos los dos términos exteriores. Su ínfimo en un rectángulo es finito por continuidad y las cotas de las posiciones. Por §6 y la unión sobre los rectángulos, el costo de la franja es
$$
                     C_m D^{-m}+C_{\mathcal K}D^2\eta .
$$
Basta $D=\eta^{-(1-\nu)/2}$ y $m\ge2\nu/(1-\nu)$ para $0<\eta\le1$. No se ha expuesto dónde maximiza la hoja central.


Por fin, para cada compacto hay $C,\rho>0$ tales que para toda lista de longitud finita positiva arbitraria y todos sus niveles,
$$
 \left|\mathbb P\{A(q_i)\le a_i\ \forall i\}
         -\mathbb P\{\mathcal L(q_i)\le a_i\ \forall i\}\right|
                       \le C T^{-\rho}.
                       \tag{Rectángulos del campo}
$$
En efecto, si $\rho_1$ es la potencia de la comparación de primera norma del campo, se toman $\nu=1/2$ y $\eta=T^{-2\rho_1/3}$ en la estimación anterior con el acoplamiento. Se obtiene $\rho=\rho_1/3$. Para una norma $p$ con potencia $\rho_p$ se obtiene igualmente $p\nu\rho_p/(p+\nu)$. Rigen los convenios de [N348 §1](potencia_campo.md) sobre precio, fase y muestreo ordinario. Se incluyen el crudo, la lectura con piso, la interpolación y el condicionamiento al acceso en la lista. Para la interpolación vale también toda familia determinista infinita. Este último enunciado se extiende al crudo y al piso cuando las intersecciones son medibles y se usa el control de acceso y de supremo en el compacto entero.

La prueba es para restricciones superiores simultáneas. Para restricciones todas inferiores se toma el ínfimo en lugar del supremo en (Nivel uniforme) en el caso de una hoja. En tiempos variables esos ínfimos no admiten en general el mismo argumento de unión después de dividir el plano de las posiciones de corte en rectángulos.

