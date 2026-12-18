# Revisión adversarial de [34] · Una serie entre dos puentes

**13 de diciembre de 2026. Dictamen favorable** al lema y al teorema de [34](34_serie_browniana.md), versión con SHA256 2144f11f9440bd15fe2f9b40dace546d59148a70e0e667de40a83ff43863be21, usando [33, (1)–(8)](33_factorizacion_entrada.md) como insumo. La única imprecisión que detecté en la versión inicial ya está corregida justo antes de [34, (9)]. En la normalización real, la transformada de cada tramo libre de longitud $j$ lleva además la fase $e^{4i\theta\xi j}$. Su módulo es uno. La inversión y las cotas quedan justificadas.

El resultado es para $q$ entero, una serie marcada en un sitio determinista $n$ con $n,q-n\ge\gamma q$ y $\gamma>0$ fijo, con primera y última celdas libres como **parte del ensayo**. Se condiciona en las cuatro puntas de los dos puentes. No se divide por la probabilidad de que se cumplan esos requisitos sobre las celdas. La suma de las cotas se refiere a subconjuntos de sitios fijados antes de observar los puentes. La regularidad de la ley de cada núcleo se limita a los máximos de [34, §1] y su medibilidad. Se mantiene como hipótesis la doble anulación [34, (6)]. No se prueba el pasaje desde una ley sin recorte ni la selección de las ventanas.

Los §§1–5 verifican la nota. En el §6 doy **una extensión adicional para revisión independiente**, que permite integrar un desplazamiento vertical común de ambas puntas y prescindir de las dos restricciones de tamaño de [34, (7)].

## 1. El signo y las dos normas

Con $W=H-C$ y $Z=t-H-C$ se obtiene [32, (1)](32_supervivencia_transversal.md) con $W(v)-W(u)$ en el lado derecho. En las unidades de [34] la segunda condición de (2) es exactamente
$$
  M_D=\max_{u,v}\left\{
   D(u,v)+\frac{-B(u)+W(u)}2+\frac{-B(v)-W(v)}2
  \right\}\le x+\delta .
$$
Los términos prohibidos siguen excluidos. La diferencia entre $M_D$ y el máximo sin perfiles está acotada por la suma de las dos normas uniformes de los perfiles añadidos. Para $\zeta$ real el cambio de densidad $e^{\zeta W(l)-2\zeta^2l}$ da a $W$ deriva $4\zeta$ por completación de cuadrados en los incrementos. Al sustituirla en $M_D$ el cambio del núcleo es $-2\zeta(v-u)$. En particular añadir $b(v-u)$ en estas unidades equivale a inclinar con $\zeta=-b/2$. La posterior lectura desde la derecha transpone los extremos de la brecha y conserva esta inclinación.

Sea $m_i=\min_{[i-1,i]}B$. El intervalo de valores de $x$ admisibles por las puntas y por los mínimos es
$$
 I=[\max(0,-B(l),-2\delta-\min_i m_i),-\max_i m_i).
$$
Si es no vacío mide a lo sumo $2\delta$. Para $i>1$, dado el pasado hasta $i-1$, $m_i$ tiene la ley del valor actual menos el módulo de una normal de varianza cuatro. Como $m_1$ ya se conoce, exigir $|m_i-m_1|\le2\delta$ cuesta a lo sumo $C\delta$. La iteración da $\Pr(I\ne\varnothing)\le(C\delta)^{l-1}$. En $I$, $x\le-m_1$ e $y=x+B(l)\le B(l)-m_l$. Cada mayorante tiene la misma ley de módulo de normal, el segundo por inversión de la última unidad. No hace falta independencia entre ellos. Con Cauchy–Schwarz resulta para cada $p$ fijo positivo
$$
 \mathbb E\big[{\bf1}_{I\ne\varnothing}\sup_I e^{p(x+y)}\big]
       \le C_p(C\delta)^{(l-1)/2}.                              \tag{R1}
$$

El factor absoluto de inclinación promedia $e^{2\xi^2l}$ si $\zeta=\theta+i\xi$ con normalización compleja y uno con la normalización real. Es independiente de $B$. El primer cálculo de [34, (3)] queda acotado por
$$
 C\delta\sum_{l\ge1}e^{4l}(C\delta)^{(l-1)/2}.
$$
Esta norma de variación con peso acota también la del operador y la de su traspuesto.

Para el cálculo signado, fijos $B,W$, sea $U(t)=(\mathbb E_{Q_l}-\mathbb E_{P_l})(M_D-t)_+$. La integral de la diferencia de funciones de distribución en $x+\delta$ para $r<x<s$ vale $U(s+\delta)-U(r+\delta)$. Esto sale integrando los indicadores de cola y vale incluso con átomos. Tiene módulo a lo sumo $2d e^{\alpha l}$. La primitiva con origen en la punta izquierda de $I$ queda acotada por esa cantidad. La norma uniforme más la variación de $f(x)g(x+B(l))$ en $I$ es a lo sumo $(1+4\delta)\sup_I e^{x+y}$ en las dos bolas unidad. La integración por partes funciona también para pruebas complejas sin conjugación. Se obtiene
$$
 \sum_l e^{2l}\|A_l^Q-A_l^P\|
       \le C d\sum_l e^{(4+\alpha)l}(C\delta)^{(l-1)/2}.
$$
La diferencia conserva $d$ en norma de operador. No se está afirmando tal ganancia en variación total de las medidas. Para cada $l$ los momentos exponenciales gaussianos en $W(l)$ permiten derivar en variación con peso en cualquier disco acotado. Las sumas pertinentes convergen uniformemente en el disco unidad al elegir $\delta$ pequeño. De hecho las mismas cotas de la normalización compleja valen en toda la franja $|\operatorname{Im}\zeta|\le1$, por la fórmula del promedio absoluto.

## 2. Adaptación de [33] y diferencias en la duración

El nuevo espacio $E$ es completo por convergencia uniforme en compactos de funciones y derivadas, seguida del paso al límite en la norma con peso. Las estimaciones de $G_j$ de [33, (4)] siguen valiendo. En efecto la inclusión del espacio de peso polinómico en $E$ es continua, luego se puede restringir cualquier funcional de $E^*$ al espacio anterior, aplicar el operador allí y volver por la inclusión. Esto vale igualmente para el resto tras sustraer $c_*j^{-3/2}V$. La suma de $l^4\|A_l^J\|$ se hace arbitrariamente pequeña y la correspondiente de $D_l=A_l^Q-A_l^P$ es $\le C_\alpha d$ por el §1. En particular todas las estimaciones de [33, (5)] para $U_s$ quedan intactas.

Escribo
$$
  w_t(a,\lambda)=e^{\lambda a-2\lambda^2t},\qquad
  R=(1+|\lambda|\sqrt q)^3,\qquad |\lambda|\le1/2 .
$$
En una derivada de orden espacial $i$ y temporal $p$ de $\phi_t(u)$, extraer $t^{-1/2-i/2-p}$ deja la gaussiana en $u/\sqrt t$ multiplicada por un polinomio de grado a lo sumo $i+2p$. Completar el cuadrado en $u-4\lambda t$ da [34, §2]. Para $u=a\pm y$, pasar al peso $w_t(a,\lambda)$ cuesta $\le e^{y/2}$. En consecuencia para $1\le n\le q$,
$$
 \begin{split}
 w_n\|H_n\|&\le C R/n,\\
 w_n\|H_{n+1}-H_n\|&\le C R/n^2\qquad (n<q),\\
 w_n\|H_n-r_n v\|&\le C R/n^2 .
 \end{split}                                                     \tag{R2}
$$
La primera línea usa la derivada en $y$ y la anulación en cero. La segunda usa la derivada adicional en tiempo y **el cociente** $w_n/w_t\le e^{1/2}$ al integrar entre $n$ y $n+1$. Para la tercera se hace Taylor en $y$ con $\partial_y k_n(a,0)=r_n$ y $\partial_{yy} k_n(a,0)=0$. Los errores antes del peso de $E$ están acotados para valor y derivada por $C R n^{-2}(y^3+y^2)e^{y/2}$. Estas tres cuentas permiten usar el grado tres en $R$.

En la prueba de [33, §3] se usa ahora la norma
$$
 \max_{1\le t\le q} t\, w_t\|Y_t\|+
 \max_{1\le t<q} t^2 w_t\|Y_{t+1}-Y_t\|
$$
con máximo vacío cero. Para estimar el valor o la diferencia en $n$ en la bola unidad se tienen $w_n\|Y_t\|\le1/t$ y $w_n\|Y_{t+1}-Y_t\|\le1/t^2$ en todos los términos porque $1\le t\le n$. Esto incluye el índice $n-\lfloor n/2\rfloor$ del término aislado en la diferencia. La contracción tiene la misma constante, independiente de $R$ y de $a$. Es importante colocar el peso **fuera** de la diferencia. Por (R2) se obtiene [33, (6)] con $w_n$ en los lados izquierdos y $C R$ en vez de $C$.

En [33, (7)] el resto en el cociente por $v$ cuesta ahora $C R n^{-2}$ al multiplicar por $w_n$. Para $l+j\le n/2$ se suman las diferencias previas usando $w_n\le w_t$. Si $l>n/4$ se usa la cola en $l$ y si $j>n/4$ el resto de $G_j$ de orden $j^{-5/2}$, siempre con $w_n\|F_t\|\le CR/t$ para índices positivos $t\le n$. Evaluar en uno tiene norma a lo sumo $e$. Por tanto la elección original $p_n=[(I-S)F_n](1)$ satisface las tres cotas de [33, (3)] con estos pesos. No se ha cambiado $p_n$ al variar la inclinación auxiliar $\lambda$.

Para $m=q-n$ se multiplican las dos cotas de los lados por $w_n(a,\lambda)$ y $w_m(b,-\lambda)$. Su producto es [34, (4)]. Cuando $l\le m/2$,
$$
 w_m(b,-\lambda)|p_{m-l}^{Q,-}-p_m^{Q,-}|
   \le C R\sum_{j=m-l}^{m-1}j^{-2}
   \le C_\gamma R\,l q^{-2}.
$$
La comparación de $F_{m-l}^{Q,-}$ con $p_{m-l}^{Q,-}h^{Q,-}$ funciona con $w_m\le w_{m-l}$. El costo conjunto de los reemplazos por cada $l$ es $\le C_\gamma R^2(1+l)q^{-3}\|D_l\|$. Para $l>m/2$ la cola de $\|D_l\|$ suma $\le C_{\alpha,\gamma}d q^{-4}$, y el factor de la derecha con $w_m$ cuesta a lo sumo $CR$, incluido el caso $m-l\le0$ donde $F_{m-l}=0$. Esto verifica la versión ponderada de [33, (8)] con costo $C_{\alpha,\gamma}R^2$. Sin sustracción queda $C_{\alpha,\gamma}R^2 d q^{-2}$.

## 3. Desintegración puntual para los dos puentes

Conviene expresar cada serie mediante una medida de tres variables
$$
 \mathcal A_l^J(dx,dy,dv)=
 {\bf1}_{x,y\ge0}dx\,dy\,dv\,\phi_l(y-x)\phi_l(v)\,
 \Pr_{x\to y,\,0\to v,\,J_l}\{(2)\}.
$$
La probabilidad usa dos puentes independientes, con [34, (2)] en sus coordenadas originales y núcleo fresco. Integrar contra $e^{\zeta v-2\zeta^2l}$ devuelve $A_l^J(\zeta)$. Se puede tomar una familia independiente de núcleos para cada inicio y longitud posibles antes de mirar los movimientos. Para cada partición sólo se leen los de sus series.

En una partición admisible hay $k\ge1$ series con variables $(x_r,y_r,v_r)$, y $k+1$ tramos libres de longitudes $j_0,\ldots,j_k\ge1$. Sean $y_0=a$, $x_{k+1}=b$, $J=\sum_{r=0}^k j_r\ge2$. La contribución a
$$
 \phi_q(b-a)\phi_q(w)\mathcal B_n(a,b,w;q)
$$
es exactamente
$$
 \int\phi_J\Big(w-\sum_{r=1}^k v_r\Big)
     \prod_{r=0}^k k_{j_r}(y_r,x_{r+1})
     \prod_{r=1}^k \mathcal A_{l_r}^{\,\circ}(dx_r,dy_r,dv_r).     \tag{R3}
$$
El superíndice indica $P$ antes de la marca, $Q-P$ allí y $Q$ después. Esta fórmula se obtiene directamente de las densidades de los valores intermedios de los puentes para **cada** $a,b,w$. En los tramos libres se usa reflexión en $X$ y se integran los incrementos de $W$ con la suma fijada por los $v_r$. La condición interna de cada serie sólo usa incrementos de $W$. En particular no hay que afirmar continuidad de los ensayos internos en las puntas. Los valores intermedios en las series se integran contra densidades. Si $a=0$ o $b=0$ el tramo libre adyacente tiene probabilidad cero y su núcleo se anula. Si no cabe la marca, por ejemplo $q-n=1$, la suma es vacía.

Al sumar (R3) en las particiones y transformar en $w$, con normalización compleja se obtiene $M_{n,q-n}(\zeta)$ de [33, §5]. El lado izquierdo de la marca empieza y acaba por tramos libres, y también el derecho de longitud $q-n-l$. La lectura inversa de este último usa $k_j(x,y)=k_j(y,x)$ y transpone las medidas en $x,y$ sin conjugar ni invertir $v_r$. Para longitudes totales fijadas las sumas son finitas. La variación con peso del §1 justifica Fubini. El factor $\phi_J$ en (R3) da continuidad en $w$ de la densidad, incluso tras la inclinación real. Así se puede identificar la inversión en todo $w$ sin elegir una versión condicional fuera de un conjunto nulo dependiente de las puntas.

## 4. Las dos regiones de frecuencia

Denotemos por $\widehat\mu(\zeta)$ la transformada de la suma de (R3) con signo positivo en la exponencial. Para $\lambda=(a-b)/(4q)$ se dispone del peso
$$
 \mathcal W=w_n(a,\lambda)w_{q-n}(b,-\lambda)
       =\exp((a-b)^2/(8q)).
$$
Es legal para $|a-b|\le2q$. Se elige $\theta=w/(4q)$ al invertir en el valor dado $w$. Para $|w|\le q/2$ y $|\xi|\le1/4$ se tiene $|\theta+i\xi|^2\le 5/64<1/4$. La pequeña norma de [33, (1)] da $\|h^P\|+\|h^{Q,-}\|\le C$. Así $|c|\le C_\alpha d$ en el disco unidad de holomorfía, y [34, (6)] con Cauchy en radio $3/4$ da $|c(\zeta)|\le C_\alpha d|\zeta|^2$ en el de radio $1/2$. Se sigue del §2 que
$$
  \mathcal W\,|e^{-2\theta^2q}\widehat\mu(\theta+i\xi)|
    \le C_{\alpha,\gamma}d R^2 e^{-2\xi^2 q}
      \big(q^{-3}+q^{-2}(\theta^2+\xi^2)\big).                  \tag{R4}
$$
Aquí no se derivan los factores $p_n,p_{q-n}$ para ganar el cuadrado. Lo proporciona por sí solo el escalar $c$ de la marca.

Para $|\xi|\ge1/4$ se usa la normalización real. La igualdad exacta para la parte libre en desplazamiento es
$$
 e^{-2\theta^2j}\int e^{(\theta+i\xi)v}\phi_j(v)\,dv
         =e^{-2\xi^2j+4i\theta\xi j}.
$$
Ésta es la corrección de fase indicada al comienzo. Tras tomar módulos, en uno de los dos tramos exteriores se retira $e^{-\xi^2}$ y todavía queda $\exp(-(2j-1)\xi^2)\le e^{-j/16}$. Todos los demás conservan al menos ese descuento por unidad de duración. Al multiplicar por $e^{c_0q}$ con $0<c_0<1/32$ se distribuye $e^{c_0j}$ a cada tramo libre y $e^{c_0l}$ a cada serie, incluida la marcada. Las duraciones exteriores $j_0,j_k$ cumplen
$$
 w_{j_0}(a,\lambda)w_{j_k}(b,-\lambda)\ \ge\ \mathcal W .
$$
Para cada extremo la suma de las cotas antes de quitar $j\le q$ es a lo sumo $CR\sum_{j\ge1}j^{-1}e^{-j/32}$. Sea $G=\sum_{j\ge1}\|G_j\|e^{-j/32}<\infty$. Con $r,s$ series no marcadas a cada lado hay exactamente $r+s$ tramos libres interiores. Por [34, (3)] en normalización real, la suma tras quitar las condiciones de duración está acotada por
$$
  C_\alpha d R^2 \sum_{r,s\ge0}(G\eta)^{r+s}
$$
si se toma $\eta$ pequeño. En particular no hay coste combinatorio adicional por las posiciones. Se obtiene [34, (9)] manteniendo $d$ en los operadores de la marca.

## 5. Inversión, denominadores y alcance de la conclusión

En la inversión se multiplica por $e^{2\theta^2q-\theta w}=e^{-w^2/(8q)}$. El término (R4), sin $C_{\alpha,\gamma}dR^2$, integra a lo sumo
$$
 C\big(q^{-7/2}+q^{-5/2}\theta^2\big)
     \le C q^{-7/2}(1+w^2/q).
$$
La integral restante es $O(e^{-c_0q})$. El producto de densidades que se divide es
$$
 (8\pi q)^{-1}\mathcal W^{-1}e^{-w^2/(8q)} .
$$
Se cancelan las dos exponenciales **antes** de acotar la probabilidad signada. La constante de Fourier $1/(2\pi)$ no influye en la potencia. Resulta
$$
 |\mathcal B_n(a,b,w;q)|
 \le C_{\alpha,\gamma}\,d q^{-5/2}
   (1+|a-b|/\sqrt q)^6(1+w^2/q).                                \tag{R5}
$$
Esto verifica [34, (7)] por sitio y da el orden $d q^{-3/2}$ en la suma de los módulos de los valores signados para los sitios interiores, con los mismos factores. Se admiten $a,b$ arbitrariamente grandes con la diferencia indicada. No se obtiene una cota del valor esperado del módulo de la prueba antes de promediar los dos puentes. Tampoco se incluyen marcas arbitrariamente próximas a los bordes. Para la distinción de este último punto véase [revisión de 33, §§6–7](revision_33.md).

## 6. Extensión propuesta para las puntas y el umbral

Este apartado es adicional al dictamen. Bajo las mismas hipótesis, tomando $\delta$ aún menor en función de $\alpha$ si hace falta, propongo para **todo** $a,b\ge0$, $w\in\mathbb R$, con $u=|a-b|$, $h=\min(a,b)$,
$$
 |\mathcal B_n(a,b,w;q)|\le
 C_{\alpha,\gamma}d q^{-5/2}(1+u/\sqrt q)^6(1+w^2/q)
              \exp\{-c\min(h^2/q,h)\}.                            \tag{R6}
$$
El beneficio principal se obtiene ya para $u\le2q$ usando el mismo signo de $\lambda$ en ambas puntas. La extensión a $u>2q$ utiliza la primera o la última serie además del tramo exterior.

### 6.1. Desplazamiento sin cota y $u\le2q$

Cuando $|w|>q/2$, la recta $\theta=w/(4q)$ puede alejarse del disco en que se controla $c$ por anulación doble. Para $|\xi|\le1/4$ vale la pequeña norma con normalización compleja para todo $\theta$ por el final del §1. Se usa la cota sin sustracción del §2. En (R4) se obtiene $q^{-2}$ en vez del paréntesis, suficiente porque $\theta^2>1/64$. Las frecuencias grandes ya se estimaron uniformemente en $\theta$.

En el §2 la estimación que usa $-\lambda$ a la derecha también vale con $+\lambda$, bajo el cambio correspondiente en el peso del producto. En el §4 la desigualdad para los pesos exteriores sigue valiendo por la suma de duraciones. Por tanto se puede tomar como peso
$$
 \exp\{\lambda(a+b)-2\lambda^2 q\},\qquad
 \lambda=\min\{(a+b)/(4q),1/2\}.
$$
Sea $\Psi(s)=s^2/(8q)$ hasta $2q$ y $\Psi(s)=s/2-q/2$ después. El nuevo exponente es $\Psi(u+2h)$. Al dividir por las densidades se recupera sólo $u^2/(8q)=\Psi(u)$. Como la derivada de $\Psi$ es no decreciente y $\Psi(0)=0$,
$$
 \Psi(u+2h)-\Psi(u)\ge\Psi(2h)
      \ge\tfrac12\min(h^2/q,h).
$$
El factor $R^2$ se acota por $C(1+u/\sqrt q)^6(1+h/\sqrt q)^6$. La última potencia se absorbe en la mitad de la ganancia exponencial de manera uniforme en $q\ge1$. Se obtiene (R6) en este rango sin cambiar los operadores.

### 6.2. Cuando $u>2q$

Tomo primero $a\ge b$, $\lambda=u/(4q)>1/2$. Sea $E_\rho$ el espacio de §2 con peso $e^{-\rho x}$, $\rho=1+\lambda$. Sólo se usará a la izquierda en el tramo exterior y en la primera serie que lo sigue. La primera estimación de (R2) se obtiene para cualquier $\lambda\ge0$ en la forma
$$
  w_j(a,\lambda)\|H_j(a)\|_{E_\rho}
       \le Cj^{-1}(1+\lambda\sqrt j).
$$
En efecto la pérdida espacial $e^{\lambda y}$ de la derivada de la gaussiana queda absorbida por el nuevo peso. No se necesita aquí una diferencia en duración ni una estimación de $F$ en $E_\rho$.

Para la primera serie se usa la norma bilineal de $E_\rho\times E$. En §1 aparece entonces $\sup_I e^{x+y+\lambda x}$. Por Hölder con exponentes $3/2,3$, $x\le-m_1$ y (R1),
$$
 \begin{split}
 \mathbb E[{\bf1}_{I\ne\varnothing}\sup_I e^{x+y+\lambda x}]
   &\le (\mathbb E e^{(3\lambda/2)(-m_1)})^{2/3}
      \big(\mathbb E[{\bf1}_{I\ne\varnothing}\sup_I e^{3(x+y)}]\big)^{1/3}\\
   &\le C e^{3\lambda^2}(C\delta)^{(l-1)/6}.
 \end{split}
$$
El valor y la derivada en la bola de $E_\rho$ están ambos acotados por $e^{\rho x}$, por lo que la misma integración por partes conserva $d$ si esta primera serie es la marcada. En cualquiera de las dos normalizaciones apropiadas a su región de frecuencia, la suma en $l$ de las normas mixtas con $e^{c_0l}$ es $\le C_\alpha e^{3\lambda^2}$ para una ley y $\le C_\alpha d e^{3\lambda^2}$ para la diferencia. Aquí se reduce $\delta$ para sumar con potencia $(l-1)/6$. Se usan las normas originales para todas las demás series.

Sea $j$ la longitud del primer tramo libre. En toda partición contribuyente $j\le n$ y $q-j\ge2$ porque quedan al menos la marca y la última celda libre. Para compensar el denominador de la brecha sólo se necesita
$$
 \frac{\exp(u^2/(8q))}{w_j(a,\lambda)}\,e^{3\lambda^2}
    =e^{-\lambda b-(2(q-j)-3)\lambda^2}
    \le e^{-\lambda h-\gamma q\lambda^2/2}.                     \tag{R7}
$$
Así se paga por completo el coste de la primera serie. Para $b>a$ se toma el **último** tramo y la última serie con norma sobre $E\times E_\rho$, usando $y\le B(l)-m_l$ en Hölder. Vuelven a quedar al menos dos celdas fuera del tramo y al menos $\gamma q$ porque quedan el inicio y la marca.

Para $|\xi|\le1/4$ se acota ahora la suma de productos directamente, con normalización compleja. Los tramos exteriores cuestan en conjunto $\le C(1+\lambda\sqrt q)\log^2(2+q)$ tras sacar el peso. La suma de normas interiores libres es finita por [33, (4)]. Las series distintas de la marcada y de la que toca el extremo con peso adicional siguen dando el factor pequeño $\eta$. Para $r+s$ series no marcadas quedan al menos $\max(r+s-1,0)$ factores pequeños y $r+s$ tramos libres interiores. La suma geométrica converge y se mantiene $d$ por la única diferencia, esté o no junto al extremo con peso adicional. Por (R7) el resultado para $e^{u^2/(8q)}|e^{-2\theta^2 q}\widehat\mu(\theta+i\xi)|$ es a lo sumo
$$
 C_\alpha d(1+\lambda\sqrt q)\log^2(2+q)
   e^{-\lambda h-\gamma q\lambda^2/2}\,e^{-2\xi^2q}.
$$
Para $|\xi|\ge1/4$ vale la misma expresión con el último factor sustituido por $e^{-c_0 q-\xi^2}$, usando la distribución de descuentos del §4. La inversión y la división cuestan a lo sumo $C\sqrt q$ en conjunto una vez cancelados los dos denominadores exponenciales. Como $\lambda>1/2$, la exponencial en $q\lambda^2$ absorbe $q^3(1+\lambda\sqrt q)\log^2(2+q)$ y $e^{-\lambda h}\le e^{-h/2}$. Esto da (R6) también fuera del rango inicial, incluso sin las dos potencias en $u,w$ en este caso.

### 6.3. Qué se puede integrar

Con diferencia de puntas y desplazamiento fijos, al subir ambas puntas en una misma cantidad se integra en $dh$. El factor exponencial de (R6) integra en $h\ge0$ a lo sumo $C\sqrt q$. Por tanto, para $a_0,b_0\ge0$ con mínimo cero,
$$
 \sum_{\gamma q\le n\le(1-\gamma)q}
   \int_0^\infty |\mathcal B_n(a_0+h,b_0+h,w;q)|\,dh
 \le C_{\alpha,\gamma}d q^{-1}
     (1+|a_0-b_0|/\sqrt q)^6(1+w^2/q).
$$
Se trata del umbral común del modelo de puentes de [32, §4], después de tomar la esperanza signada en cada sitio. El cálculo tolera pesos exteriores de módulo a lo sumo uno que estén fijados antes de promediar esos puentes. La prueba no da por sí sola la desintegración en ventanas elegidas por los perfiles ni cubre series que atraviesen sus bordes.

