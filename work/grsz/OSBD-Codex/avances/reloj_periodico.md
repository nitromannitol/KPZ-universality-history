# Una pared periódica y el costo de cambiar toda la historia de olvidos

**Resultados bajo (CU).** En la recta, la cota del déficit de medias equivalente a la potencia $p$ admite **olvidos deterministas periódicos**. En una sucesión de fallo se pueden conservar los puentes altos a pendientes $s$ a distancia $o(d)$ del centro del récord y, a la vez, sustituir todo el pasado de olvidos de Poisson por la pared periódica a costo $o(H)$ en la suma de diferencias absolutas de gradientes hasta distancia $O(R)$. Damos una selección cuantitativa de esas pendientes. El resultado no controla los cambios de ganador con márgenes de una unidad.

## 1. Construcción con un período fijo

Usamos la notación de [frontera crítica](frontera_critica.md) §§1–5, 12 y 14. Sea $s$ una pendiente interior, $\beta=c_s=v'(s)$, $\lambda\in\{0,1\}$. En el extremo $\lambda=0$ se suprimen todas las marcas en la pared. En $\lambda=1$ se cobran verticalmente en una unidad, sin usar el vecino de la izquierda. Los sitios interiores se actualizan por OSBD y la pared avanza un sitio en cada olvido, restringiendo el perfil. Para $\phi\in[0,1)$ usamos en tiempo físico $u\in\mathbb R$
$$
                        N_u^{\mathrm{per}}=\lfloor\beta u+\phi\rfloor .
$$
Se toman los valores posteriores en las épocas de olvido. Es una observación a fase fija, incluyendo la fase cero justo después de un olvido. El valor anterior a un olvido se admite también como fase $1-$, con la pared anclada en la fila anterior hasta el corte.

Partimos de un proceso ordinario estacionario en la recta de pendiente $s$, con los mismos relojes físicos de filas de tasa uno. En cada corte inicial restringimos sus alturas y suprimimos las marcas indicadas desde ese corte. Al remontar la fecha inicial, los gradientes al tiempo cero en $i\ge1$ decrecen coordenada a coordenada. Es el orden en §2 de la referencia. Sobre los arcos comunes, el gradiente siguiente al borde recibe incrementos menores o iguales que en el completo, y en el interior las dos funciones $x\mapsto 1+x^+$ y $x\mapsto x-1-x^+$ son no decrecientes. Ese argumento vale también al comparar dos paredes si una queda siempre a la derecha, respecto de los gradientes del dominio común. Al avanzar una de las paredes se restringe el dominio común. Basta verificarlo sobre prefijos en tiempo finito.

Denotemos por $\eta_i^{[m]}$ los gradientes al tiempo cero tras $m$ períodos completos de pared, desde $-m/\beta$, y por $A_j^{[m]}$ la media de $\sum_{i=1}^j(s-\eta_i^{[m]})$. Tanto esta media como el déficit de cada coordenada son no negativos. Si $D_m$ es la pérdida media de altura en la fila cero frente al ordinario, con las alturas de inicio de ambos iguales, $D_m$ es finita y no decreciente. En efecto los incrementos de altura del semieje son no negativos y la evolución con supresiones anteriores domina hacia abajo en alturas, por monotonía y la restricción del dominio. La pérdida está acotada por el crecimiento ordinario en la misma fila desde el inicio.

Para $T=k/\beta$, $k$ entero positivo, prolongamos esa evolución desde el tiempo cero. Sean $G(0),G(T)$ los valores de la altura en la fila de la pared respectiva. Por traslación de la ejecución de $m+k$ períodos,
$$
     \mathbb E[G(T)-G(0)+s k-Tv(s)]
                         =D_m-D_{m+k}\le0 .
 \tag{PeriodoMedio}
$$

### 1.1. Déficit en la pared

En los dos regímenes de escalas precisados abajo se cumple
$$
              A_{\lfloor R_T\rfloor}^{[m]}\le C B_T
 \tag{LlegarPeriodo}
$$
uniformemente en $m,\phi,\lambda$, para $T$ como en (PeriodoMedio) suficientemente grande. El mismo control vale en la pared aleatoria ordinaria de tasa $\beta$ con entrada de ley $\nu_s^{\beta,\lambda}$, sustituyendo $A^{[m]}$ por el déficit de su propia ley.

**Demostración.** En la pared periódica se cumple la desviación solicitada en [frontera crítica](frontera_critica.md) §5.1 con error a lo sumo uno, para todas las edades simultáneamente. La parte de acceso sigue usando los relojes completos independientes. En las losas auxiliares se elige el destino antes de consultar los relojes de esa losa. En el fallo total se puede usar como origen la fila final $k$, con costo $O(T)$. Por tanto (LlegarFrontera) y (OrigenFrontera) dan un camino de premio $L$ y origen $i\ge0$ con
$$
      \mathbb E(Tv(s)-s(k-i)-L)^+\le C B_T,\qquad
             \mathbb P(i\ge R_T)\ge1/2 ,
$$
tomando fijo y grande el primer parámetro $D$ de aquella prueba. Está permitido en ambas versiones de $\lambda$ y su elección no consulta la entrada. Probarlo en (PeriodoMedio) da $\mathbb E A_i^{[m]}\le C B_T$, luego (LlegarPeriodo) por monotonía en $i$. En la pared de Poisson se usa el mismo argumento con $k=N_T$, la versión aleatoria de (LlegarFrontera) y la igualdad a cero del incremento centrado en media por estacionariedad y $e_1^\lambda=(v(s)-\lambda)/\beta$.

Los regímenes son los siguientes, con los compactos ampliados de forma fija.

* Si se dispone de una potencia de presión $p\in(2,3]$, tomamos $B_T=T^{1/p}$, $R_T=\sqrt{T B_T}$ para todo $T$ grande.
* Ante un fallo de potencia $p$ usamos el récord de [I] §7.1, con centro $\rho$, $H\to\infty$, $c_*H^{p_0}\le t=o(H^p)$ para una potencia previa $p_0>2$, $R=\sqrt{tH}$, $d=H/R$. Usamos las escalas de (EscBi) para $H\le T\le C_* t$, con cualquier $C_*$ fijo, y $|s-\rho|\le C_*d$. En efecto las edades de las losas tienen duraciones al menos $B_T\ge T^{1/3}\ge H^{1/3}$ y las pendientes auxiliares están a distancia $O(T^{1/100-1/16})$ de $s$, dentro del margen de (RecBi). Las duraciones exceden $H^{1/1000}$. Además $R_u/R_T\le(u/T)^{2/3}$ si $u\le T$ y $B_T\le\sqrt T$. Esas son las condiciones que usan los pasos de tubo, acceso y costo de [frontera crítica](frontera_critica.md) §§5.1–5.3, con (TubBi), (CarBi) y (EspBi). En particular el segundo régimen se extiende a estos $T$ incluso con $T/t$ tendiendo a cero.

Se puede redondear $T$ hacia arriba al múltiplo de $1/\beta$ siguiente, pues $\beta$ queda separado de cero y las razones de escalas están acotadas.

### 1.2. Límite periódico

Con la potencia disponible de [G] (Pol), el primer régimen aplicado a cada $j$ prueba uniformemente en $m$
$$
          A_j^{[m]}\le C j^{\alpha_0},\qquad
                       \alpha_0=2/(p_0+1)<1 .
$$
Por convergencia monótona frente al ordinario quedan definidos gradientes enteros finitos $\widehat\eta_i$ de la versión periódica. La construcción es compatible entre diferentes cortes, por dependencia en un prefijo finito de cada prefijo posterior en un tramo acotado. Se puede tomar el límite desde cualesquiera cortes deterministas que tiendan a $-\infty$, intercalando con los de períodos completos. Por la misma compatibilidad se obtiene la ley anterior a una época siguiendo la evolución desde un corte anterior. Las leyes de los gradientes se reproducen tras cada período, con la traslación física por una fila. Escribimos
$$
          \widehat A_j(s,\lambda,\phi)=
              \mathbb E\sum_{i=1}^j(s-\widehat\eta_i).
$$
Las cotas de (LlegarPeriodo) pasan al límite. Además, en el segundo régimen, si $H^{4/5}\le h\le R$ es entero,
$$
          \widehat A_h(s,\lambda,\phi)+ A_h(s,\lambda)
                      \le C H(h/R)^{1/2},
 \tag{PrefijoPeriodo}
$$
donde $A_h(s,\lambda)$ es la versión con olvidos de Poisson. Basta tomar $R_T=h$. Como $R_H\le H^{3/4}$ se tiene $T\ge H$. Por (EscBi), $B_T/H\le(h/R)^{1/2}$ al ser $T\le t$. Aquí se usó $B_T/H\le(T/t)^{1/3}$ y $h/R=\sqrt{(T/t)(B_T/H)}$. Para $h\ge R$ de orden $R$ usamos $\widehat A_h+A_h\le C H$ a factores de comparación fijos.


## 2. Reemplazar el pasado de olvidos en un récord

En el segundo régimen de §1.1 se pueden elegir pendientes $s$ que cumplen
$$
   |s-\rho|\le d\, H^{-1/4}\log H
$$
y con la siguiente propiedad. Sea $\eta$ la versión crítica de olvidos de Poisson de tasa $\beta=c_s$, en un corte ordinario con pared en cero, y $\widehat\eta$ la periódica de §1.2 en la misma fila. Se acoplan **con el mismo proceso completo ordinario y los mismos relojes físicos**, haciendo la construcción desde el pasado remoto. Para ambas $\lambda=0,1$ se tiene
$$
 \boxed{\displaystyle
     \sup_\phi\mathbb E\sum_{i\ge1}
           (1+i/R)^{-2}|\eta_i-\widehat\eta_i|
                    \le C H^{3/4}=o(H).}
 \tag{CambiarReloj}
$$
La fase se fija antes de observar los relojes. La construcción sirve también para comparar dos historias de Poisson independientes condicionando sólo en los datos físicos comunes. Es suficiente usar la desigualdad triangular con la misma pared periódica.

### 2.1. Promedio de las pendientes

Sea $b$ una velocidad cercana a $v'(\rho)$ y $r(b)$ la pendiente con $v'(r(b))=b$. Consideramos
$$
   a_i^\lambda(b)=\mathbb E_{\nu_{r(b)}^{b,\lambda}}\eta_i,
       \qquad
   F^\lambda(b)=\sum_{i\ge1}w_i a_i^\lambda(b),
       \quad w_i=(1+i/R)^{-2} .
$$
Estas medias son no decrecientes en $b$. Para verlo, se anclan las dos paredes en cero en el corte final y se acoplan hacia atrás las épocas del reloj menor como subconjunto de las del mayor. La pared de tasa mayor estuvo a la izquierda o igual durante todo el pasado. Se toman perfiles completos ordinarios ordenados en gradientes y con los mismos relojes físicos.
 El orden al pasar al semieje y al límite de cortes remotos es el de §1. La ley crítica en esa construcción es la de [frontera crítica](frontera_critica.md) §§2 y 14, pues anclar la pared al final sólo traslada los relojes físicos y los perfiles iniciales al fijar el reloj de olvidos. Para varias pendientes se puede empezar con un acoplamiento estacionario ordenado de los ordinarios en todos los tiempos, por las leyes de [A] y relojes comunes. Sólo son necesarias listas finitas.

Si $|r(b)-\rho|\le 2d$, se cumple
$$
   0\le r(b)\sum_i w_i-F^\lambda(b)\le C H .
$$
En efecto $A_{\lceil R\rceil}(r(b),\lambda)\le C H$ por §1 y el déficit de las coordenadas es no creciente en la posición, por el orden de los sufijos de la ley de Poisson. Basta sumar en bloques de largo $\lceil R\rceil$ con los pesos. En ese intervalo la oscilación de $F^\lambda$ es $\le C H$ pues $R d=H$.

Ponemos
$$
     h=\lceil R H^{-1/2}\rceil,\qquad
     \delta=C_0(\log H)/h,\qquad u_H=H^{-1/4}\log H .
$$
El intervalo $I$ imagen de $[\rho-u_H d,\rho+u_H d]$ por $v'$ tiene largo comparable con $u_H d$ por (CU). Al extenderlo en $\delta$ por ambos lados seguimos en $|r(b)-\rho|\le 2d$, pues $\delta/(u_H d)=O(H^{-1/4})$. Por monotonía,
$$
     \frac1{|I|}\int_I
            [F^\lambda(b+\delta)-F^\lambda(b-\delta)]\,db
            \le C\frac{\delta H}{u_H d}
            \le C' H^{3/4}.
$$
Se elige $\beta\in I$ donde la suma sobre $\lambda=0,1$ no exceda el doble de su promedio y $s=r(\beta)$. Esta elección no depende de la fase periódica. El número $C_0$ se fija a continuación, sin variar con el récord.

### 2.2. Paredes exteriores

Tomamos otras dos paredes de Poisson. La primera, con tasa $\beta+\delta$, está en $-h$ en el corte final. La segunda, con tasa $\beta-\delta$, está en $h$. Usan pendientes completas $r(\beta+\delta)$ y $r(\beta-\delta)$ respectivamente, con gradientes ordenados y los mismos relojes físicos que las dos versiones a comparar. Todos los olvidos son independientes de los datos físicos y se pueden usar relojes de olvidos independientes entre sí.

Hay un evento $E$ de los olvidos en el que las dos paredes con pendiente $s$ permanecen en todo el pasado entre las exteriores, con probabilidad complementaria $\le H^{-20}$. En efecto para cada Poisson de tasa $b$ del compacto, la cuenta $L_v$ en edades hasta $v$ satisface
$$
  \mathbb P\{\exists v\ge0:\ |L_v-bv|>h/4+\delta v/4\}
                   \le 2\exp(-c\delta h)
$$
por parada de las martingalas exponenciales con parámetros $\pm c'\delta$, eligiendo $c'>0$ pequeño. Las desviaciones respecto del valor medio se restan de la separación $h+\delta v$ al comparar las paredes sujetas al azar. Para la pared determinista sólo se añade una unidad de error. Se concluye tomando $C_0$ grande fijo.

En $E$, para $i>h$ los dos gradientes en comparación quedan entre los exteriores en la misma fila física $i$. La diferencia absoluta está acotada por el gradiente de la primera pared exterior menos el de la segunda. Al retirar la restricción $E$ para calcular la media del mayorante, el costo total ponderado es $O(R H^{-10})$ por Cauchy–Schwarz y los segundos momentos locales uniformes de ambas leyes de Poisson.
 La contribución al lado izquierdo de (CambiarReloj) en $E^c$ para $i>h$ satisface la misma cota. Para la versión aleatoria se procede igual y para la determinista basta la independencia de $E$ y la suma ponderada de primeras normas, $\le C R$ por la comparación con el ordinario y §1.2.

Con el mismo $\lambda$, la suma de las medias exteriores para $i>h$ es
$$
 \begin{aligned}
 \sum_{i>h}w_i
       [a_{i+h}^\lambda(\beta+\delta)-a_{i-h}^\lambda(\beta-\delta)]
 \ \le\ & F^\lambda(\beta+\delta)-F^\lambda(\beta-\delta)\\
 &+ A_h(r(\beta+\delta),\lambda)+A_h(r(\beta-\delta),\lambda).
 \end{aligned}
$$
En efecto las diferencias de medias a tasa fija por trasladar $h$ posiciones son no negativas y la suma sin peso por cada traslado se acota por el déficit de las primeras $h$, por telescopado. El primer término se controla por §2.1. Los dos últimos cuestan $O(H^{3/4})$ por (PrefijoPeriodo), pues $h\sim\sqrt t\ge H^{4/5}$ y $h/R\sim H^{-1/2}$.

Finalmente en $i\le h$ dominamos cada uno de los dos perfiles por el **mismo** ordinario de pendiente $s$ en gradientes. La diferencia absoluta se acota por la suma de sus déficits frente al ordinario, de modo que basta de nuevo (PrefijoPeriodo). Se concluye (CambiarReloj).


### 2.3. Alcance para una predicción del pasado de olvidos

Sea $f$ una función real de los gradientes con diferencias acotadas en módulo por $\sum_i w_i|\Delta\eta_i|$ entre cualesquiera dos entradas, y valor finito en la sucesión nula. Puede usar también una máscara independiente como dato auxiliar, con la misma cota al fijarla y valor integrable en la entrada nula. Entonces, para todo evento $B$ de la historia de olvidos,
$$
           |\operatorname{Cov}(\mathbf1_B,f(\eta))|
                      \le C H^{3/4}.
$$
Basta restar $f(\widehat\eta)$ en la covarianza. Por ejemplo para un máximo $g_j-g_0+b_j$ en un prefijo hasta $C R$ se aplica la cota a la función dividida por $(1+C)^2$. Esto permite desacoplar en primera media máximos del perfil a escala $H$ con su ancla. No permite reemplazar el evento de que se gane por una unidad.

## 3. Puentes conservados y criterio de medias

**Proposición bajo (CU).** Para $2<p\le3$ la potencia de presión equivale, localmente uniformemente en $s$, a
$$
   \boxed{\displaystyle
      \widehat A_j(s,\lambda,\phi)\le C_K j^{2/(p+1)}
                        \qquad(j\ge1).}
 \tag{CriterioPeriodo}
$$
Se puede exigir para ambos $\lambda$ y todas las fases, o basta para un $\lambda$ y una fase fijos. La recíproca vale incluso si en cada $s,j$ se puede elegir la fase y la versión más favorables.

**Prueba.** La necesidad resulta de (LlegarPeriodo) con $R_T\ge j$ redondeando el tiempo hacia arriba al número entero de períodos. En sentido inverso supongamos un fallo y usemos el récord anterior. Verificamos que en las pendientes seleccionadas en §2 sigue habiendo una señal de altura.

En efecto, (PremioEnBanda) de [objetivo.md](objetivo.md) §60 da constantes $\tau,D,\pi,z>0$ y un desplazamiento $m$ con $|m-c_\rho\tau t|\le D R$. Una lista de cobros en la banda del segmento de radio $D R$ da premio $L$ con $L+\rho m-\tau t v(\rho)\ge zH$ con probabilidad al menos $\pi$. Para $|s-\rho|\le a d$,
$$
   |(s-\rho)m-\tau t(v(s)-v(\rho))|
        \le (Da+C_K\tau a^2) H,\qquad
   |m-c_s\tau t|\le(D+C_K\tau a)R
$$
por (CU) y $t d^2=H$. Tomamos $a>0$ fijo tal que la primera cota sea $\le zH/2$. Toda la selección de §2 queda dentro de esa ventana y el mismo evento sirve para $s$ con $z/2$ y un $D'$ fijo en las cotas de premio y desplazamiento. El tubo donde se consulta el evento no cambia.

Recordamos el paso desde ese premio a un déficit para precisar la uniformidad. Como en [frontera crítica](frontera_critica.md) §§3.2–3.3 concatenamos $J$ puentes altos desde
$$
       i_0=-\lceil (JD'+D'+4)R\rceil.
$$
El éxito conjunto $E_*$ sólo usa marcas en filas $i\le c_s u-2R$ a tiempo $u$ y tiene probabilidad al menos $\pi^J$. A continuación se conecta al sitio $q=\lfloor c_s T\rfloor$ en $T=(J\tau+J^{3/2})t$, con un puente independiente de los primeros. El desplazamiento difiere del característico por $O(JR)=O(R_{J^{3/2}t})$ por (EscBi).
 Para el directo completo ordinario, de altura $h^{\rm ord}$ y pendiente $s$, ponemos
$$
       Y_x=h^{\rm ord}_{q+x}(T)-h^{\rm ord}_x(0)
                                      +s q-Tv(s).
$$
Por (PuBi) la pérdida media positiva del puente final con $H^+$ es $O(B_{J^{3/2}t})=O(J^{3/4}H)$, con constante independiente de $J$. En falta de acceso usamos $Y_0$ de segunda norma $O_J(H)$ por (CarBi) y la cola exponencial del cono, para $J$ fijo y el récord avanzado. La entrada en $i_0$ corregida respecto de cero tiene media cero independiente de todos los relojes usados. Así
$$
   \mathbb E[Y_0\mathbf1_{E_*}]
        \ge\mathbb P(E_*)H(Jz/2-C J^{3/4})-o_J(H).
$$
Se elige $J$ grande y luego fijo para dar minorante $\ge b_* H$ con $b_*>0$. Al cambiar $s$ sólo se usaron estimaciones dentro del margen de (RecBi) y la traslación del sitio inicial puede fijarse con el mismo $D'$.

Tomemos $x$ en múltiplos de $\lceil(2D'+4)R\rceil$. Las traslaciones de $E_*$ por $-x$ son independientes por disjunción de bandas en cada losa. Entonces $\mathbb E[Y_x\mathbf1_{E_*}]$ son las covarianzas de $Y_0$ con esas indicadoras y la suma de sus cuadrados se acota por $\mathbb E Y_0^2=O_J(H^2)$ por ortogonalidad. Algún entero $R\le j\le C_*R$ verifica
$$
 \mathbb E\left[\mathbf1_{E_*}
          \sum_{i=1}^j(\eta^{\rm ord}_{q+i}(T)-s)\right]
       =\mathbb E[(Y_0-Y_j)\mathbf1_{E_*}]\ge b_*H/2 ,
$$
por independencia del perfil ordinario inicial y el evento.

Acoplamos ahora el directo periódico, exigiendo la fase especificada en $T$ y su posición $q$ en ese instante, con ese mismo ordinario. Su pared durante $[0,T]$ está a distancia a lo sumo dos de $c_s u$ y su perfil inicial sólo usa el pasado. Por ello sus gradientes finales son independientes de $E_*$. Además no exceden a los ordinarios. Si $D$ es la diferencia no negativa de las sumas de los primeros $j$ gradientes desde la fila $q$,
$$
   \widehat A_j(s,\lambda,\phi)=\mathbb E D
       \ge\operatorname{Cov}(D,\mathbf1_{E_*})
       \ge b_*H/2 .
$$
Este mismo $j$ sirve para todas las fases y ambas versiones del cobro. Como $H/R^{2/(p+1)}\to\infty$ en el fallo, se contradice (CriterioPeriodo). La prueba directa de esta contradicción funciona incluso a $s=\rho$. En las pendientes de §2, (CambiarReloj) transfiere la misma señal de medias a las paredes con olvidos aleatorios con una pérdida $O(H^{3/4})$.


## 4. Momentos para una fase fija

Si se dispone de la potencia $p$ y $\alpha=2/(p+1)$, la altura $\widehat g$ del semieje periódico cumple, uniformemente en la fase y para ambas $\lambda$,
$$
 \left\|\max_{0\le j\le m}
       |\widehat g_j-\widehat g_0+s j|\right\|_q\le C_{K,q}m^\alpha
            \qquad(m\ge1,\quad 1\le q<\infty).
 \tag{MomentosPeriodo}
$$

### 4.1. Gradiente individual

Primero probamos $\sup_{i\ge1}\|\widehat\eta_i\|_q\le C_{K,q}$. Para la parte positiva basta el orden frente al ordinario. Para la parte negativa fijamos un entero $k\ge1$ y observamos el perfil $k$ períodos antes. En ese corte, en su propia coordenada centrada, situamos en $k$ una pared de Poisson de menor velocidad $b=\beta-a$ y pendiente $r(b)$, con $a>0$ fijo pequeño. Tomamos los mismos relojes físicos y perfiles completos ordenados. Con probabilidad $\ge1-Ce^{-c k}$ esta pared ha permanecido durante todo su pasado a la derecha de la periódica, por la misma desviación de §2.2. Por tanto la coordenada $i+k$ del perfil periódico en ese corte domina la $i$ de esta ley de Poisson. Tal coordenada está en la fila física $i$. Hasta el corte final, su valor puede bajar sólo en marcas de esa misma fila. En una de ellas pasa de $x$ a $\min(x,0)-1$, y otras entradas sólo lo aumentan. Luego en el buen evento
$$
    (\widehat\eta_i)^-\le(\eta_i^{\rm aux})^-+
         \#\{\text{marcas de la fila física }i\text{ en los } k
                                    \text{ períodos finales}\} .
$$
El primer sumando derecho tiene momentos de cada orden uniformes por la ley crítica de Poisson, el segundo es Poisson de media $k/\beta$. Para una cola a altura $x$ se usa $k=\lfloor c_0 x\rfloor$ con $c_0$ suficientemente pequeño según el compacto. Sumando los tres errores la cola decrece más rápido que cualquier potencia inversa de $x$. Esto basta para los momentos, sin simultaneidad de los ensayos en $k$.

### 4.2. Perfil

La parte negativa de la altura centrada en (MomentosPeriodo) está acotada por la del ordinario anclado en cero, por el orden inverso de las alturas. Basta [F] (EspP) y encadenamiento. Para la parte positiva tomamos $a=a_0m^{\alpha-1}$ con $a_0$ fijo pequeño y el mismo tipo de pared auxiliar de Poisson, en el corte actual, desplazada en $h$ filas a la derecha. Salvo probabilidad $\le C e^{-c a h}$, todo su pasado estuvo a la derecha de la periódica. Esta vez el factor $a$ en el exponente se obtiene tomando el parámetro de la martingala exponencial proporcional a $a$.

Tomamos $h$ en la lista de enteros $\lceil 2^k m^{1-\alpha}\rceil$, $k=0,1,\dots$, con $h<m$, y como última opción $h=m$ sin pedir éxito. En un éxito, en las filas $h+1,\ldots,m$ se usa la comparación de gradientes de §4.1. La parte positiva requerida es entonces menor o igual que
$$
    \sum_{i=1}^h |\widehat\eta_i-s|
      +m|s-r(\beta-a)|
      +\max_{0\le j\le m}
           |g_j^{\rm aux}-g_0^{\rm aux}+r(\beta-a)j|.
$$
La última opción sólo requiere el primer sumando. La norma de orden $2q$ de la cota sin condicionar en el éxito es $\le C_q(h+m^\alpha)$ por §4.1, (CU) y (PerfilesContacto) de [objetivo.md](objetivo.md) §55.1 aplicado a la ley auxiliar. Elegimos el primer éxito. Salvo la primera opción, cada término lleva el indicador de un fallo anterior, con probabilidad $\le C\exp(-c 2^{k-1})$ en la etapa $k$. Basta una lista finita de acoplamientos con la misma periódica, que se puede obtener condicionando en ésta y en sus relojes comunes. Cauchy–Schwarz en el momento de orden $q$ y $m^{1-\alpha}\le m^\alpha$ dan (MomentosPeriodo) tras sumar. En particular a exponente $p=3$ no se necesita una pérdida logarítmica.

## 5. Segundo ganador al final del período

Tomamos $\lambda=1$ y el corte de fase $1-$, **inmediatamente anterior** a un olvido, en la versión periódica. Las filas se numeran desde la pared de ese corte. Sea $b_i=\max(a_i,a_{i+1})$ con $a$ ordinario reflejado de pendiente $l=s-\epsilon$, independiente del directo en el corte. Ponemos
$$
    S=\widehat g_0+b_0-\max_{j\ge1}(\widehat g_j+b_j),
     \qquad
    I=\max\mathop{\rm argmax}_{j\ge1}(\widehat g_j+b_j).
$$
Por (MomentosPeriodo) a la potencia previa, estos máximos se alcanzan y $I$ tiene todos los momentos a separación de pendientes fija.

**Teorema bajo (CU).** Para $\gamma=(p+1)/(p-1)$, $2<p\le3$, la potencia $p$ equivale a cada una de las estimaciones
$$
    \boxed{\begin{aligned}
      \mathbb P(S>0,\ I\ge n)&\le C_K n^{-1-1/\gamma}\qquad(n\ge1),\\
      \mathbb E[I^2\mathbf1_{\{S>0\}}]&\le C_K\epsilon^{1-\gamma},
    \end{aligned}}
 \tag{SaltoPeriodo}
$$
uniformemente en $s$ en compactos interiores y $0<\epsilon\le\epsilon_K$. Las hipótesis se refieren a la ley producto de la fase anterior, sin promediar en la fase ni sesgar por una caída.

### 5.1. Desde una potencia

Hacemos uniforme la fase de la pared, independiente de todos los relojes físicos y de la entrada ordinaria del directo. Usamos una máscara como en [objetivo.md](objetivo.md) §57, evolucionada hacia atrás por los mismos relojes físicos. El máximo de la suma se conserva en cada marca física, incluidas las de la pared por el cobro vertical. En cada olvido se retira el candidato del borde. Si $S>0$ con los datos anteriores, entonces el último ganador salta $I$ filas físicas. En caso contrario conserva su posición. Entre caídas sigue el camino de (DesempateMascara) de la referencia, por la misma prueba de §62.1. En todo intervalo acotado basta trabajar con listas finitas por (MomentosPeriodo), aplicando Borel–Cantelli en ambos extremos como en §57.1. La fase uniforme hace estacionarios los datos en las coordenadas móviles. Dada la fase inicial, en cada olvido la ley anterior es la indicada en el teorema, por periodicidad del directo e independencia de los datos posteriores de la máscara. Así la intensidad de saltos de al menos $n$ filas es
$$
                  L_n=\beta\,\mathbb P(S>0,\ I\ge n).
$$

Repetimos (CuentaSaltos) de §59.2 con $\xi=(p+1)/(2p)$ y $T_n=a\min(n^{1/\xi},n/\epsilon)$. Para $n$ suficientemente grande y un intervalo de duración $1\le w\le T_n$ el testigo de la máscara desde $\lfloor n/2\rfloor$ permanece a distancia relativa entre $n/4$ y $3n/4$ salvo probabilidad $\le C_q(w^\xi/n)^q$, por (TuboMascara) a la potencia dada. En efecto el error por la pared es a lo sumo uno respecto de $\beta u$ y la diferencia de velocidades cuesta $\le C_K\epsilon w$, absorbida con $a$ pequeño. Si permanece en la franja, después de un salto largo el ganador queda a su derecha, lo que impide un segundo salto largo en ese intervalo y fuerza distancia final al menos $n/4$. Si $w<1$ hay a lo sumo un olvido. Al contar por subdivisiones diádicas como en la referencia, usando $q\xi>1$, se tiene
$$
       T_n L_n
          \le\mathbb P(J\ge n/4)+C_q(T_n^\xi/n)^q ,
$$
donde $J$ es el índice relativo del último ganador **a fase uniforme**, incluyendo el candidato del borde. En cada corona $[m,2m]$, para ganar se debe superar la deriva $\epsilon m$ con una oscilación de norma de orden $q$ a lo sumo $C_q m^{2/(p+1)}$ por (MomentosPeriodo) y [F] (EspP). Sumando desde $n/4$ por duplicaciones, resulta $\mathbb P(J\ge n/4)\le C_q(1+\epsilon n^{1/\gamma})^{-q}$. Usando $1/\xi=1+1/\gamma$ se deduce
$$
 L_n\le C_{K,D}n^{-1-1/\gamma}(1+\epsilon n^{1/\gamma})^{-D}
$$
para cualquier $D>0$ fijo. Tomar $D$ grande y sumar con pesos $2n-1$ da también la segunda línea de (SaltoPeriodo).

### 5.2. Desde el fallo

Usamos el argumento de [objetivo.md](objetivo.md) §§60–62 con $s=\rho$ y fijamos una fase inicial cero, justo después del olvido. Detallamos las adaptaciones.

Primero, en el proceso periódico límite el incremento medio de la altura del borde corregida por $s(N_T-N_0)-Tv(s)$ es cero para todo número entero de períodos. En efecto el costo $D_m$ de §1 satisface $D_m=o(m)$ a pendiente fija. Para $T=m/\beta$, el camino de (LlegarFrontera) adaptado en §1.1 a la potencia previa y su selección independiente de la entrada ordinaria dan $D_m\le C B_T=C T^{1/p_0}$. Por otra parte $D_m-D_{m+1}$ converge por (PeriodoMedio), pues la media del crecimiento en un período sólo requiere el cobro vertical y el primer gradiente inmediatamente antes del olvido. Ese gradiente converge en primera norma por monotonía y §1.2 en la fase anterior. Es decir, su ley se obtiene desde la entrada ordinaria a un tiempo remoto hasta el lado izquierdo del último olvido. Por Cesàro la diferencia tiene límite cero. Por periodicidad vale la afirmación para cualquier número de períodos. Para duraciones no enteras en períodos el error en media es $O_K(1)$ por los momentos locales de §4.1 y el número acotado de olvidos en un último tramo incompleto.

Para $T\ge t$ en el récord se tiene $A_{\lfloor R_T\rfloor}\le C B_T$ para el déficit de la fase que se elija. En efecto la prueba de §1.1 se mantiene por las razones de (EscBi), las duraciones mínimas $T^{1/3}\ge t^{1/3}$ y las perturbaciones máximas $O(T^{1/100-1/16})$ de pendientes, como en (EntradaCorona) de [energía en una corona](energia_corona.md) §3.1. Se redondea hacia arriba a períodos completos.
 Por lo tanto el déficit hasta $xR$ es $\le C x^{2/3}H$ para $x\ge1$. Para el crecimiento centrado del borde desde cero hasta $T$ el costo en primera media de la parte negativa es $\le C B_T$ por el mismo camino y el orden frente a la altura ordinaria anclada en cero. Aquí el origen $i$ de ese camino tiene $\mathbb E i\le C R_T$ por (DesvioFrontera), válido con el reloj determinista del mismo modo que en §1, y se usa (EspBi) subdividiendo en ventanas de largo $R_T$. La estimación de la media del crecimiento da entonces el costo en primera norma. Así se tienen las dos cotas de (MediasEnRecord) necesarias para (DirectoBueno), con todas las constantes uniformes.

La prueba de (ProteccionDerecha) se conserva con $N_u=\lfloor\beta u\rfloor$ y los cobros verticales. En efecto el orden frente al ordinario y la admisibilidad de los sufijos protegidos se mantienen, y $|N_u-\beta u|\le1$. En la construcción de §61.3, con $J=K_0 L$, el evento de puentes altos anterior al corte final usa sólo relojes estrictamente a la izquierda de la pared. Es independiente en conjunto de (DirectoBueno), (ProteccionDerecha) y (PuenteExterior), este último en una losa previa. La máscara de (MascaraLejana) usa el futuro y el desplazamiento de su sitio queda determinado. La comparación de premios y la protección de la trayectoria después de la última caída en §61.4 no cambian. En particular, existen $L,K_0$ fijos y grandes tales que con probabilidad al menos $\pi^{J+L}/4$ se produce un salto de tamaño al menos $n=\lfloor L^{5/4} R/2\rfloor$ en tiempo $T=(J^{3/2}+J\tau)t$, con $\epsilon=L^{-1/3}H/R$. Se respeta la convención de cortes posteriores si el horizonte coincide con un olvido.

En cada una de las $\lfloor\beta T\rfloor$ épocas de olvido la probabilidad de tal salto es la de (SaltoPeriodo), sin requerir independencia entre ellas. Se obtiene
$$
          \mathbb P(S>0,\ I\ge n)\ge c/t,\qquad
          \mathbb E[I^2\mathbf1_{\{S>0\}}]\ge c' R^2/t=c'H .
$$
Como $R/t^\xi\to\infty$ y $H\epsilon^{\gamma-1}\to\infty$ en el fallo, esto contradice cualquiera de las dos cotas. Se prueba (SaltoPeriodo). Para $p=3$ la vuelta al objetivo de la primera discrepancia es la de [objetivo.md](objetivo.md) §54.1 con [I] (Vacio).

**Pregunta restante.** El reloj del semieje se reduce a un solo olvido por intervalo de duración fija, a fase fija. Se desconoce todavía si la segunda línea de (SaltoPeriodo) puede probarse a orden $O_K(1/\epsilon)$ sin usar la potencia cúbica.

