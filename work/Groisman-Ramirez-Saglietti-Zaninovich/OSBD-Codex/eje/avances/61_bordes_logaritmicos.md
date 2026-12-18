# Costo logarítmico de los perfiles y de las convenciones de borde

**13 de diciembre de 2026.** Damos una transferencia gráfica que requiere sólo las estimaciones cortas de [44, §§2–4.1] y el conteo de [56, (3)]. En particular las estimaciones de esta nota se prueban antes de la inducción de [55]. Un óptimo del plano no puede omitir muchas filas al comienzo. En los dos extremos se puede conservar el segmento central de la cadena e insertar las visitas faltantes en intervalos de longitud logarítmica.

## 1. Resultado

Sean $\ell\to\infty$, $\Lambda=\log(2+\ell)$. Fijemos $0<c<C<\infty$, $B\ge0$, un grado $P\ge1$ y una precisión $A>0$. En una misma realización de los relojes independientes de tasa uno consideremos todas las bandas de $M\ge1$ columnas consecutivas con índices en $[-\ell^P,\ell^P]$ y tiempos en esa misma ventana, con
$$
   c\ell M\le v-u\le C\ell M,\qquad
      u\le u'\le u+B\Lambda,\qquad v-B\Lambda\le v'\le v .
$$
Se pueden trasladar las ventanas por orígenes deterministas. Para un intervalo temporal $I$ escribimos $K[d](I)$ para el valor crudo de visitas a las últimas $d$ columnas de la banda, con $K[0]=0$. Las puntas que se admiten están indicadas por los corchetes. En particular $K[M]([u,v])$ es el núcleo de [44, §2]. Sea
$$
                  U=\max_{0\le h\le M} K[M-h]([u,v]).
$$
Hay constantes $C_A<\infty$ y $c_1>0$ tales que, con probabilidad $\ge1-O_A(\ell^{-A})$, simultáneamente en todos esos datos,
$$
  K[M]((u',v'))>-\infty,\qquad
            0\le U-K[M]((u',v'))\le C_A\Lambda,                 \tag{1}
$$
$$
  K[M-h]([u,v])\le K[M]([u,v])-c_1 h\sqrt\ell
                        \qquad(C_A\Lambda\le h\le M).            \tag{2}
$$
Las constantes admiten dependencia de los parámetros fijos del enunciado. El umbral de $\ell$ también puede depender de ellos.

Toda caja de OSBD entre esos dos intervalos, en cualquiera de las convenciones de inclusión de puntas y con $S\le G\le F$, queda entre los dos valores de (1). En efecto desde la semilla se puede tomar cualquier cadena de visitas completas, y desde el plano las columnas con marcas de una cadena no vacía forman un sufijo, por [59, §2]. El plano en el intervalo cerrado realiza $U$. La diferencia de dos alturas cualesquiera, incluso con perfiles y tiempos elegidos según los relojes, es por tanto de módulo $\le C_A\Lambda$ en el acierto. Por (1)–(2) una cadena que omita $h\ge C_A\Lambda$ columnas antes de su primera marca queda al menos a $c_1 h\sqrt\ell/2$ del óptimo del perfil que la admite, para $\ell$ suficientemente grande. Se cuenta como omisión de todas las columnas el caso de la cadena vacía.

## 2. Estimaciones en una sola realización

Usaremos en las pruebas bandas de $d$ columnas cualesquiera, y escribiremos $P_d^{\rm lib}$ para el máximo libre de Poisson con puntas cerradas. Las constantes $c',C'$ para pendientes comparables con $\ell$ se toman desde el comienzo con holgura suficiente, por ejemplo $c'=c/100$ y $C'=100C$. Todas las cotas de esta sección se imponen simultáneamente en una ventana polinómica ampliada, para bandas también en el orden revertido junto con la inversión de tiempo. La familia de relojes tiene la misma ley tras esta inversión. Hay sólo dos sentidos a ensayar.

Para $\theta\in[c'\ell,C'\ell]$, $0\le V\le 4d\theta$ y origen $w$, se tiene
$$
 \begin{split}
 P_d^{\rm lib}(w,w+V)
 &\le \mathcal T_{d,\theta}(V)
      -c_2 d\sqrt\theta\left(\sqrt{V/(d\theta)}-1\right)^2
      +C_A d\sqrt\ell\, E_d ,\\
 E_d&=(\Lambda/d)^{2/3}+\ell^{-1/200},\\
 \mathcal T_{d,\theta}(V)&=d\sqrt\theta+(1+\theta^{-1/2})V .
 \end{split}                                                     \tag{3}
$$
Para $V/d\in[c'\ell,C'\ell]$,
$$
              K_d^{\rm raw}((w,w+V))
             \ge V+2\sqrt{dV}-C_A d\sqrt\ell\, E_d .            \tag{4}
$$
Aquí $K_d^{\rm raw}$ denota las visitas a esa banda, con el intervalo abierto mostrado. La probabilidad del fallo conjunto de (3)–(4) es $O_A(\ell^{-A})$.

En efecto, si $d\le m_b=\lfloor\ell^{1/20}\rfloor$, para extremos enteros separados por $V\le 4C'd\ell+2$ se puede tomar el factor de la primera parte del error en [44, (6c)] igual a $C_A\Lambda^{2/3}$. La variable $d^{1/6}|L_d^B(0,1)-2\sqrt d|$ tiene cola $\le C_3\exp(-c_3 a^{3/2})$ al nivel $a$, por [DOV, Teo. 2.5] y la ley de la línea superior. Se usa [44, (4)] para el error adicional $C d\ell^{31/100}$ y se suman fallos de potencia suficientemente alta sobre las bandas y pares enteros. Las longitudes necesarias caben en $O(\ell^{21/20})$. El paso a extremos arbitrarios usa intervalos mayores para (3) y estrictamente interiores para (4), con cambios de duración de a lo sumo cuatro. La variación de la forma $V+2\sqrt{dV}$ es $O(1+\sqrt d)$. Para la cota inferior en los intervalos interiores también vale [44, (4a)] con pérdida $O_A(d^2\Lambda)$. Ambos costos y $C d\ell^{31/100}$ son $o(\sqrt\ell\,d^{1/3})$ uniformemente para esas alturas. El primer error en (6c) es $\le C_A\Lambda^{2/3}\sqrt\ell\,d^{1/3}$. La identidad exacta al restar la tangente de [43, §2] da (3), y queda también (4).

Si $d>m_b$, se divide en $\lceil d/m_b\rceil$ bandas equilibradas de alturas entre $m_b/3$ y $m_b$. Se usa [44, (6a)] en los tiempos de corte de una trayectoria libre, que ahora podrían dar duraciones parciales arbitrarias. Se suma la tangente común y se aplica Jensen a $(\sqrt x-1)^2$ con pesos proporcionales a las alturas. Para la cota inferior se concatenan visitas completas con cortes proporcionales, aplicando (4) para las bandas cortas con su pendiente común. Los errores tras dividir por $d\sqrt\ell$ están acotados por un polilogaritmo por $m_b^{-2/3}$, que es $o(\ell^{-1/200})$. Esta prueba de (3) en altura grande funciona para el libre entero, incluidas las omisiones. Las uniones se hicieron en las estimaciones de los bloques cortos antes de tomar los cortes.

## 3. Duración de los extremos de un óptimo

En el acierto de (3)–(4), consideremos una cadena óptima de visitas completas en $d$ columnas con duración $V=d\theta$, $\theta\in[c\ell,2C\ell]$. Permitimos en esta sección cualquier convención en las puntas. Sea $R=\lceil C_4\Lambda\rceil$ con $C_4$ suficientemente grande según las constantes de (3)–(4). Dados $R\le h\le d$, al dividir sucesivamente el número de columnas por dos redondeando hacia abajo, sea $p$ la primera altura $<2h$ de la lista que empieza en $d$. Así $h\le p<2h$. Si $p<d$, el tiempo transcurrido hasta la última marca de las primeras $p$ columnas está entre
$$
                        c\ell p/2\quad\text{y}\quad 4C\ell p .    \tag{5}
$$
Si $p=d$ se usa toda la duración $V$ con esas mismas cotas. Desde el otro extremo se acota del mismo modo la duración $v-a_2$, donde $a_2$ es el primer tiempo en el orden cronológico original que la cadena eligió en las últimas $p$ columnas. Es la última marca de ese grupo al recorrer la cadena en tiempo invertido. Si $p=d$, se toma de nuevo la duración entera.

Para probarlo tomemos una etapa de altura $l\ge2h$ y pendiente actual $\theta_l$ en $[c\ell/2,4C\ell]$. Cortamos después de $i=\lfloor l/2\rfloor$ columnas, en el tiempo de la última marca de esas columnas, y sea $r$ el tiempo utilizado hasta ese corte desde la punta inicial. Este prefijo es óptimo en su intervalo, con la misma convención a la izquierda y punta derecha cerrada. Si se lo mejorara, la marca siguiente de la cadena original sería estrictamente posterior y se podría concatenar. En la primera etapa la optimalidad es la hipótesis, y en cada etapa siguiente se usa esta observación.

La altura de toda la etapa es al menos (4) en duración $l\theta_l$. Se mayora por (3) en las dos partes con la misma $\theta_l$, pudiendo usar puntas cerradas. Las duraciones no superan tres veces la nominal de cada parte. Al cancelar la tangente y retener la pérdida de la primera,
$$
      \left|\sqrt{\frac{r}{i\theta_l}}-1\right|
                  \le C_A\left[(\Lambda/l)^{1/3}
                                         +\ell^{-1/400}\right]. \tag{6}
$$
Las cotas de los cocientes se pueden multiplicar durante todas las divisiones. En detalle, la suma de los lados derechos es a lo sumo
$$
                C'_A\left[(\Lambda/h)^{1/3}
                                          +\Lambda\ell^{-1/400}\right]
$$
por la progresión geométrica de alturas y el número polinómico de columnas. Eligiendo primero $C_4$ y luego $\ell$ grande se hace menor que $1/10$. Ya en cada sublista, el producto de las razones de pendientes queda entre $1/2$ y $2$, usando $|\log(1+x)|\le2|x|$ para $|x|\le1/2$ y el cuadrado en (6). Esto valida en cada paso el rango usado para $\theta_l$ y prueba (5). La inversión simultánea de columnas y tiempo prueba la afirmación sobre el otro extremo.
## 4. Las omisiones grandes tienen un déficit estricto

Aumentemos $C_4$ si hace falta. Sea $R\le h\le M$ y $d=M-h$. Si $h>M/2$, el peso de cualquier sufijo de $d$ columnas es a lo sumo el libre en las últimas $d'=\lceil M/2\rceil$ columnas. Esto incluye el sufijo vacío. Usemos (3) con $\theta=(v-u)/M$ en esas $d'$ columnas y (4) en las $M$ columnas. La duración no supera $2d'\theta$. La diferencia a favor del intervalo completo es al menos
$$
                  (M-d')\sqrt\theta-C_A M\sqrt\ell\, E_M .
$$
Como $M\ge R$, $M-d'\ge M/3$ y $E_M\le C_4^{-2/3}+\ell^{-1/200}$, se obtiene (2) en este caso.

Si $h\le M/2$ y el sufijo es viable tomemos un óptimo de visitas en sus $d$ columnas, a pendiente $(v-u)/d\in[c\ell,2C\ell]$. Tomemos $p$ de §3 con el mismo $h$. Sea $r$ la duración de (5), usando $r=v-u$ si $p=d$. En las primeras $p$ columnas del sufijo el peso es a lo sumo el libre en tiempo $r$. En las primeras $p+h$ columnas de la banda original se pueden exigir todas las visitas en el mismo tiempo $r$. Las dos pendientes son comparables con $\ell$ en el rango de §2. Por (3) en la tangente propia y (4), esta sustitución gana al menos
$$
       2\sqrt r\,(\sqrt{p+h}-\sqrt p)
                          -C_A h\sqrt\ell\, E_h
                         \ \ge\ c_1 h\sqrt\ell .                 \tag{7}
$$
En efecto $p\in[h,2h)$ y la diferencia de raíces es $h/(\sqrt{p+h}+\sqrt p)$. El resto de la cadena se conserva, ya que (4) permite usar el intervalo abierto. El argumento de (7) sirve para cualquier óptimo elegido en el sufijo. Si es inviable, (2) es inmediata. La cota resulta simultánea en todos los $h\ge R$.

## 5. Recuperar las visitas en dos intervalos cortos

Fijemos $C_5$ suficientemente grande, después de $C_4$, y pongamos $L=C_5\Lambda$. Con probabilidad $\ge1-O_A(\ell^{-A})$ se cumplen ambas condiciones siguientes.

* En todo intervalo abierto de duración $L$ se pueden visitar en orden todas las columnas de cualquier banda de altura $\le3R$.
* El libre de Poisson en una banda de altura $\le3R$ y duración $\le L+B\Lambda$ es a lo sumo $C_6\Lambda$.

Para la primera condición tomamos subintervalos con punta inicial entera estrictamente interior y longitud $L-2$. La duración de las primeras visitas tiene ley de suma de a lo sumo $3R$ exponenciales de tasa uno por [56, §2]. La probabilidad de demora para cada prueba es a lo sumo $2^{3R}\exp(-(L-2)/2)$. Se aumenta $C_5$ para la unión polinómica. Para la segunda condición se redondea el origen hacia abajo y se usa [56, (3)] para toda duración hasta $L+B\Lambda+2$, aumentando $C_6$ para la misma unión. Se pueden sumar los fallos con los de §2.

Consideremos en esta realización una cadena que da $U$. Por §4 debe tener $h<R$ omisiones iniciales, con $d=M-h$ columnas visitadas. El valor de las visitas completas es finito por (4), por lo que la cadena es no vacía. Borremos de ella las marcas que no pertenezcan al intervalo cerrado
$$
                            [u'+L,v'-L].                         \tag{8}
$$
Este intervalo tiene longitud positiva para $\ell$ grande, incluso con $M=1$.

Si $d\ge2R$, la cadena era óptima para su sufijo, con pendiente en $[c\ell,2C\ell]$ porque $h<R$. Usamos §3 con parámetro $R$ en lugar de $h$. Las primeras y las últimas $p$ columnas del sufijo son disjuntas ya que $p\le\lfloor d/2\rfloor$, y $R\le p<2R$. La última marca de las primeras $p$ está después de $u'+L$ y la primera de las últimas $p$ está antes de $v'-L$, por (5). Estas dos marcas están en el orden indicado, así que ambas se conservan. En la izquierda todas las marcas borradas pertenecían a las primeras $p$ columnas del sufijo y en la derecha a las últimas $p$. Por tanto se borran a lo sumo $2 C_6\Lambda$ marcas. Quedan visitadas filas consecutivas y las que faltan en cada extremo son a lo sumo $h+p$ y $p$, respectivamente.

Si $d<2R$, se tiene $M<3R$. También en este caso se borran a lo sumo $2 C_6\Lambda$ marcas por la segunda condición. Si queda alguna, las columnas que conserva la cadena son consecutivas por ser un segmento temporal de la cadena original.

En los dos casos se pueden completar las visitas faltantes al comienzo en $(u',u'+L)$ y al final en $(v'-L,v')$, por la primera condición. Si no quedó ninguna marca, necesariamente $M<3R$ y alcanza el primer intervalo para completar todas las visitas. El orden temporal es estricto incluso cuando una marca conservada cae en una de las puntas de (8). Esto prueba (1). En particular se utilizó un costo del libre en una banda corta. Sumar las cuentas de todas sus columnas sin imponer el orden de tiempos daría una cota cuadrática en el logaritmo.

## 6. Aplicación al campo

Tomemos los parámetros de [59, (1)]. En cualquier compacto $\mathcal C\subset U$ de los teoremas del campo, las ventanas requeridas son polinómicas en $\ell$, hay $M=\lfloor Kt\rfloor-\lfloor Ks\rfloor+1\asymp K$ columnas y la duración por columna es comparable con $\ell$ uniformemente. Apliquemos (1) ampliando los dos extremos de tiempo para cubrir las convenciones y los redondeos, incluso todas las perturbaciones de ambos tiempos de módulo $\le B_0\Lambda$ para $B_0$ fijo. Se usa por ejemplo $B=2B_0+4$ en §1 y se amplía el compacto de pendientes para absorber el cambio de duración total.

Como consecuencia directa, el valor crudo de visitas completas con puntas cerradas en los tiempos nominales y cualquiera de las alturas de OSBD en esas cajas distan simultáneamente a lo sumo $C_A\Lambda$ con probabilidad $\ge1-O_A(\ell^{-A})$. Tras dividir por $s_K=\sqrt\ell\,K^{1/3}$ la cota tiende a cero. Para pasar de [58, (2)] a [59, (2)] basta así el cambio de argumentos de [59, (6)] con $h=0$ y (1) de esta nota. No se necesita la estimación sobre cajas más cortas de [59, (7)] en esta ruta.

También hay una comparación en momentos aplicando el piso cero a ambas alturas crudas. Para cualquier $q\ge1$ fijo, la norma en $L^q$ del supremo de la diferencia absoluta sin dividir es $O_q(\Lambda)$. En efecto, en los fallos las alturas con piso cero están entre cero y la cuenta total de marcas de la ventana ampliada, cuyos momentos fijos son a lo sumo polinómicos en $\ell$. Se toma $A$ suficientemente grande según el grado y $q$ y se usa Cauchy–Schwarz. El supremo en perfiles se reduce a los dos perfiles extremos y los supremos en parámetros se pueden leer en la compleción como en [58, §5]. Sin piso el valor $-\infty$ impide la conclusión de momentos.
