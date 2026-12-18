# Una entrada de Airy en la comparación de barreras

## 1. Sustitución de la evolución de una sección

Sea $U(x)=R_1(0;x)$, primera línea de Airy parabólica, independiente del núcleo siguiente $P$, que es bien $A=D_S$ o bien una copia de $R=R_1$. Para $C_0\ge1$ fijo y $1\le D\le(\log S)^{1/3}$, consideremos cualquier barrera superior $g$ en la red $\Delta_S\mathbb Z$ activa sólo en $[-C_0D,C_0D]$. Los umbrales son arbitrarios. Hay constantes $C,d,\kappa>0$ uniformes en las direcciones interiores de un compacto, los redondeos acotados y la barrera, tales que
$$
      \big|\mathbb P(AU\le g)-\mathbb P(RU\le g)\big|
                          \le C e^{-dD^3}+C S^{-\kappa} e^{C D^3}.
 \tag{CambiarAiry}
$$
El segundo evento también se lee sólo en los nodos activos. En particular para $D^3$ comparable a $\log S$ con coeficiente suficientemente pequeño obtenemos error de potencia.

Sea $W=J D$ para $J$ grande fijo según $C_0$. Reemplazamos $U$ fuera de $[-W,W]$ por dos brownianos libres de varianza dos con incrementos independientes, pegados a las alturas en los extremos. Llamamos $U^*$ al perfil resultante. Salvo costo $C e^{-dD^3}$ el resultado de $P$ coincide para las dos entradas en todos los puntos de prueba. En efecto el camino desde cero da un piso $-C D^2$ por (PisoCaja) y (CajaAiry) de [techos](techos.md). Para el precio desde $x$ a cualquier $y$ de la ventana, (TechoRecta) da el techo $C D^2-kD |x|$. Además $U(x)\le C D^2$ en toda la recta. Las dos prolongaciones quedan por debajo de $C' D^2+(k/2)D (|x|-W)$ fuera de la ventana de entrada al costo anunciado, por la martingala exponencial browniana. Las constantes de estas cotas se eligen antes de $J$. Se toma $J$ de modo que ninguna contribución exterior alcance el piso. Los valores de salida de $U$ quedan simultáneamente en $[-C D^2,C D^2]$ con esa probabilidad. Por lo tanto, si hay un umbral menor que $-2C D^2$ ambas probabilidades originales son pequeñas, y se pueden suprimir umbrales mayores que $2C D^2$ al mismo costo. Admitimos en lo que sigue que queda al menos un umbral y que todos los activos son de ese orden. Las barreras vacías se comparan directamente.


## 2. El puente libre en la ventana ampliada

Usamos [Dauvergne, *Wiener densities for the Airy line ensemble*, teorema 1.8](https://arxiv.org/pdf/2302.00097#page=6), con una línea liberada y longitud $4W$. Precisamos la forma en que se usa. Existe una ley auxiliar de líneas tales que, dados los datos exteriores de la primera en $[-2W,2W]$ y las demás líneas, la primera dentro de ese intervalo es un puente browniano libre de varianza dos entre sus dos alturas exteriores $l,r'$. Fuera del interior liberado ya se cumple el orden estricto. La probabilidad $\pi_W$ de que la primera supere también en el interior a la segunda, que llamamos $V$, cumple
$$
                         \pi_W\ge \exp(-C W^3).
$$
Condicionalmente a ese evento se obtiene la ley de las líneas de Airy parabólicas, con primera línea de ley $U$. Para mover el enunciado de $[0,4W]$ sumamos a todas las líneas evaluadas en $x+2W$ la función afín $(x+2W)^2-x^2$, que conserva el orden y el carácter libre de los puentes. Se usa la estacionariedad de las líneas después de retirar la parábola. La varianza dos está en la convención de [la introducción del mismo trabajo](https://arxiv.org/pdf/2302.00097#page=2).

En la ley aceptada podemos exigir
$$
       |l|,|r'|,\ |U(-W)|,|U(W)|\le M_0,\qquad
       \sup_{[-W,W]} V\le M_0,\qquad M_0=C_J D^2,
$$
con costo $\le C_J e^{-d_J D^3}$ por (CajaAiry) en radio $2J D$ y el orden. El costo se estima en la ley aceptada, de modo que no recibe el factor $\pi_W^{-1}$. En la ley auxiliar previa a aceptar conservamos ahora estos indicadores, sin normalizarlos. Las restricciones sobre $l,r',V$ se leen en los datos condicionantes. Las otras dos se aplican dentro de la integral de la línea libre. Las prolongaciones brownianas de §1 se sortean siempre independientemente de los datos de las líneas.

## 3. Una mezcla con signo de pruebas inferiores

Sea $p_t(z)=(4\pi t)^{-1/2}e^{-z^2/(4t)}$. Para extremos y segunda curva fijados como en §2, sea $a_-(v)$ la probabilidad de que el puente libre en $[-2W,-W]$ desde $l$ a $v$ quede estrictamente por arriba de $V$. Análogamente sea $a_+(w)$ la de la derecha desde $w$ a $r'$. Son funciones no decrecientes entre cero y uno por traslación lineal del puente. Sea
$$
 \begin{aligned}
       b_-(v)&=\mathbf1_{\{|v|\le M_0\}}p_W(v-l)a_-(v),\\
       b_+(w)&=\mathbf1_{\{|w|\le M_0\}}p_W(r'-w)a_+(w),
 \end{aligned}
$$
con $p_W$ la densidad $p_t$ a tiempo $W$. Por desintegración del puente en los dos cortes interiores, el promedio restringido de la prueba de salida para la ley auxiliar, incluyendo el indicador de aceptación y dados los exteriores, es
$$
 \frac{1}{p_{4W}(r'-l)}
 \int b_-(h(-W))\,b_+(h(W))\,
        \mathbf1_{\{h>V\ {\rm en}\ [-W,W]\}}
           \mathbb P(Ph\le g)\,\mu(dh).
 \tag{PuenteLibre}
$$
En efecto la restricción de $\mu$ al intervalo interior empieza en Lebesgue en $-W$ y tiene los incrementos libres hasta $W$. Las dos prolongaciones son las requeridas. Las densidades de los dos tramos restantes son las de los numeradores, y las evitaciones laterales son independientes condicionalmente a los valores en los cortes y la curva interior. El denominador es la densidad de toda la conexión libre.

Los factores $b_\pm$ son de variación total $\le C W^{-1/2}$ por la monotonía de $a_\pm$ y las cotas de norma uniforme y variación de la densidad gaussiana. Se pueden elegir versiones continuas por la derecha pues las alturas de los dos cortes tienen marginales Lebesgue para $\mu$. Cada uno es por tanto una integral de $\mathbf1_{\{v\ge z\}}$ contra una medida con signo en $[-M_0,M_0]$ de dicha norma. Además la desigualdad estricta interior se puede sustituir por la débil. Para cada trayectoria anclada hay a lo sumo una traslación vertical donde la diferencia con $V$ toca cero por abajo sin tomar valores negativos.

Se obtiene (PuenteLibre) como combinación de las integrales $K(P;f,g)$ de [transición](transicion.md). La barrera $f$ es $V$ en el intervalo interior elevando por máximo los dos valores extremos a los umbrales de la mezcla, e inactiva fuera. Es semicontinua superior, acotada superiormente por $M_0$ y tiene al menos un punto por encima de $-M_0$ en sentido amplio. El teorema (PruebasPotencia) aplica con $B=(\log S)^2$ para $S$ suficientemente grande. Se justifica Fubini para las medidas con signo por la integrabilidad de cada longitud vertical con cota uniforme en la mezcla a $S$ fijo, pues con un punto activo $y$ de $g$ queda dominada por $[g(y)-(P\beta)(y)+M_0+\beta(-W)]_+$.

Por último $p_{4W}(r'-l)^{-1}\le C\sqrt W\exp(C_J D^3)$ por la restricción de los extremos exteriores. Así el costo de comparar las dos integrales es $\le C S^{-\kappa} e^{C_J D^3}$, aun después de promediar en los exteriores y dividir por la probabilidad de aceptación. Sumando los errores en la ley aceptada y §1 queda (CambiarAiry). El pago de la aceptación es global. No se ha supuesto una cota uniforme para la probabilidad condicional de evitar una segunda curva arbitraria.


## 4. Anticoncentración uniforme respecto de los umbrales

Para $A\ge1$ y $g$ determinista en una familia finita no vacía de posiciones de $[-A,A]$, con valores finitos en ella, ponemos $M_g=\max_y(U(y)-g(y))$. Para todo $a\in\mathbb R$ y $h\ge0$ vale
$$
             \mathbb P\{a\le M_g\le a+h\}\le C(1+A)h .
 \tag{NivelAiry}
$$
Sirve igualmente para un supremo medible y finito sobre cualquier familia determinista en la ventana. La constante no depende del tamaño de la familia.

En la propiedad de Gibbs browniana de la línea superior parabólica en $[-A-1,A+1]$, condicionada en la segunda línea y el exterior como en [Dauvergne, introducción](https://arxiv.org/pdf/2302.00097#page=2), usemos una función $\phi$ igual a uno en $[-A,A]$, con rampas lineales en los dos tramos exteriores de longitud uno y valor cero en los bordes de la ventana grande. La traslación hacia arriba por $t\phi$, $t\ge0$, preserva toda trayectoria aceptada en el conjunto de aceptación. La ley trasladada está dominada, respecto de la original condicionada, por la densidad de la traslación gaussiana del puente libre. En efecto en el numerador se restringe a que la curva trasladada hacia abajo también esté aceptada, y la normalización condicional se cancela. Para un perfil $u$ la densidad libre es
$$
     \exp(t L_A(u)-t^2/2),\qquad
     L_A(u)=\tfrac12[u(-A)-u(-A-1)+u(A)-u(A+1)] .
$$
Esto se obtiene trasladando las alturas en $\pm A$ en las densidades de transición, pues los puentes entre los cortes se trasladan linealmente. En la ley sin condicionar, la estacionariedad de $U(y)+y^2$, (CajaAiry) en cero y Hölder dan
$$
           \mathbb E e^{|L_A(U)|/(1+A)}\le C
$$
ya que la parte parabólica de $L_A$ es $2A+1$. Para $0\le t\le 1/(1+A)$ la probabilidad de la izquierda de (NivelAiry) es por tanto a lo sumo
$$
       \mathbb E\left[e^{|L_A(U)|/(1+A)}
                  \mathbf1_{\{a+t\le M_g\le a+t+h\}}\right].
$$
Al integrar en $t$ el indicador contribuye a lo sumo $h$ en cada trayectoria. Esto demuestra la cota, incluyendo los extremos cerrados.

