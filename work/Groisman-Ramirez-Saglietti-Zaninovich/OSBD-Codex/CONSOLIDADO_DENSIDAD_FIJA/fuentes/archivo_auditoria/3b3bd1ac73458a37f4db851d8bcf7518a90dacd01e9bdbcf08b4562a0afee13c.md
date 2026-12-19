# Separación de perfiles por dos huecos de las líneas invertidas

## 1. Resultado

Conservamos las hipótesis de [N326 §2](../lecturas/separacion_airy.md). Se eligen $V\ge2$, $0<q\le V^{-B_0}$ con $B_0$ suficientemente grande absoluto y $\log(1/q)\le V$. Escribimos $e_V$ para una probabilidad a lo sumo $C_m V^{-m}$ para cada $m$, uniforme en estos parámetros. Las duraciones $s,w$ están en $[V^{-1},1]$. En el paisaje dirigido $R$ tomamos
$$
   H_i(u)=R(x_i,0;u,s),\quad H_j(u)=R(x_j,0;u,s),\quad
   G(u)=R(u,s;y,s+w),
$$
con $x_i<x_j$ y $|x_i|,|x_j|,|y|,|z|\le V$. Escribimos $\Delta_J$ para el incremento de derecha menos izquierda en un intervalo cerrado $J$. Ponemos
$$
 \begin{gathered}
  I=[z,z+q],\quad \alpha=q^{0.49},\quad
  R_*=V^{-30},\quad \delta=q^{0.24},\\
  E=\{\Delta_I(H_j-H_i)>0\},\\
  C_z=\left\{\sup_{|u-z|\le R_*}
       (H_i(u)-H_i(z)+G(u)-G(z))\le c_0\alpha\right\}.
 \end{gathered}
$$
La elección auxiliar de $\delta$ cambia respecto de N326. Tomamos $4\delta<R_*$. Para cada $c_0>0$ fijo se tiene
$$
                   \mathbb P(E\cap C_z)\le C V^C q^{1.59}+e_V .
                   \tag{Separación por huecos}
$$


Esto da (Celda-Airy) con margen y sustituye las dos ramas de N326 §§3–5. No se usa una estimación de tres geodésicas disjuntas, una representación bilateral de la hoja o el horizonte de dos parámetros. El precio de dos aumentos de máximos corridos se cobra en una sola sección determinista de tiempo. El dato adicional es una propiedad de las líneas de esa sección leídas en orden inverso.

## 2. Dos huecos en tiempos posiblemente distintos

Sean $\mathcal A_1>\mathcal A_2>\mathcal A_3>\cdots$ las líneas parabólicas de Airy y $g_i=\mathcal A_i-\mathcal A_{i+1}$. Para un intervalo compacto $J$ de longitud $L$ y $b_1,b_2>0$,
$$
  \mathbb P\left\{\min_J g_1\le b_1,\ \min_J g_2\le b_2\right\}
                 \le C(1+L)^2 b_1 b_2 .
       \tag{Dos huecos}
$$
Probamos el producto incluso si uno de los umbrales es mucho menor que el otro.

**Movimientos libres.** En tres brownianos independientes de varianza dos, iniciados en orden, sean $d_1,d_2$ los dos huecos vecinos. La probabilidad de mantener el orden una unidad desde cualquier posición ordenada es a lo sumo $C d_1 d_2$ con los huecos iniciales. Condicionamos en el movimiento intermedio. Al subirlo disminuye la probabilidad de orden con el superior y aumenta la de orden con el inferior. Las dos pruebas son condicionalmente independientes. La asociación de los valores del movimiento intermedio por incrementos independientes y aproximación por mallas da un mayorante por el producto de las dos probabilidades sin condicionar. Cada una se acota por $C d_i$ por reflexión.


Pedimos que los dos huecos alcancen los umbrales respectivos antes de la última unidad de un horizonte fijo, sobreviviendo en orden hasta el final. En el caso en que el primero lo haga antes o simultáneamente con el segundo, paramos en su primera entrada, incluyendo el tiempo inicial. Paramos luego cuando el segundo alcanza su umbral desde ese instante, en colisión o al final del plazo de entrada, lo que suceda antes. Si se completan ambas entradas, la supervivencia posterior cuesta a lo sumo $C b_2$ por el valor del primer hueco en la segunda parada, es decir, el producto de ambos factores. El valor esperado del primer hueco en esa parada, incluyendo todos los modos de terminar, es a lo sumo $b_1$ dada la primera entrada en orden, por muestreo opcional de la diferencia sin deriva y no negatividad hasta la colisión. Así el costo es $C b_1 b_2$. El otro orden es simétrico. Para una sola prueba se obtiene $C b_i$.

**Derivas.** Cuando las derivas están acotadas en módulo por $A\ge1$, una diferencia de altura inicial $d$ sobrevive hasta $t$ con probabilidad a lo sumo $C d(t^{-1/2}+A)$. Basta sobrevivir hasta $\min(t,A^{-2})$ y reescalar a la unidad con deriva acotada. Se usa la primera cuenta de [72, apartado de separación](../prueba/72_unicidad.md) para dos líneas, por reflexión y cociente de densidades. La misma asociación da $C A^2 d_1 d_2$ para las dos pruebas a duración al menos $1/2$. Si el horizonte está acotado por una constante fija, el tiempo medio hasta la segunda parada desde la primera entrada es a lo sumo $C A b_1$ por integración de la cola de supervivencia del primer hueco. En consecuencia, aun con la deriva, la esperanza del primer hueco en la segunda parada es a lo sumo $b_1+2A\cdot C A b_1$. La cota de las dos entradas es por tanto $C A^4 b_1 b_2$ si se reserva al menos media unidad al final.

**Puentes ordenados de Airy.** Para los instantes de las dos entradas elegimos los dos intervalos unitarios de extremos enteros que los contienen, entre $O((1+L)^2)$ opciones. Las ventanas de tres unidades con margen uno y su eventual fusión se toman como en [N328 §6](../lecturas/disjuntas.md). Se obtiene una o dos ventanas deterministas $I'$ de longitud entre tres y una constante, con las búsquedas al menos a una unidad de las puntas. Suponiendo fijados los exteriores de las primeras tres líneas en esas ventanas, se quita el condicionamiento de orden sobre la cuarta en el numerador, conservando el orden entre las tres primeras, y se divide por las probabilidades de aceptación $Z_{I'}$ de la prueba completa.

Para una ventana de longitud $T$ se puede quitar la misma función afín en los tres puentes para hacer horizontal la primera cuerda. Las pendientes de las restantes quedan acotadas por
$$
       A_{I'}=1+\sum_{x\in\partial I'}
                       (\mathcal A_1(x)-\mathcal A_3(x)).
$$
Basta mirar las trayectorias hasta media unidad antes del final. Respecto de movimientos libres con las derivas de las cuerdas, la densidad en esa duración es a lo sumo $(2T)^{3/2}$ por cociente de densidades. En una única ventana se aplica la estimación de dos entradas. Para ventanas separadas se multiplican las cotas de una entrada con una supervivencia posterior de media unidad en cada una. Así en ambos casos el costo está acotado por
$$
             C b_1 b_2\prod_{I'} A_{I'}^4/Z_{I'} .
$$


El producto tiene media acotada uniformemente. Detallamos la extensión de (Ventanas) de N328 a ese peso. En cada intervalo ampliado $J'$ de N328 §6.1 la media condicionada en el exterior de $J'$ del factor es
$$
                   \frac{\mu(A_{I'}^4)}{\mu(N)} .
$$
Aquí $\mu$ condiciona sólo en el orden sobre la cuarta línea fuera de $I'$ dentro de $J'$, y $N$ pide además el orden dentro. La identidad se obtiene por la misma desintegración de (Aceptación), pues $A_{I'}$ usa sólo las puntas. Usamos las coordenadas compensadas por la recta tangente de §6.1 y escribimos $f$ para la cuarta línea. En cada punta la tercera línea es mayor que $f$. El primer puente bajo $\mu$ se domina al aumentar sus extremos y los de los otros dos en $M+(4-i)\sqrt S$ para la línea $i$, como en (Empuje). Con esos extremos la aceptación exterior está acotada por debajo. La cuarta potencia del exceso positivo de la primera línea sobre $f$ en cualquiera de las dos puntas tiene entonces media a lo sumo
$$
              C(1+M+y_1-f(S))^4 ,
$$
por los momentos del puente libre y la definición de $M$ que incluye la oscilación de $f$ y los desplazamientos de las cuerdas. El miembro derecho tiene momentos de todo orden para $S$ en el rango fijo. El inverso $1/\mu(N)$ tiene tercera norma acotada por (A3). Hölder da la segunda norma de la media condicional. La independencia condicional en las ampliaciones separadas y Cauchy–Schwarz al retirar el condicionamiento dan la cota de la media del producto. Esto prueba (Dos huecos). No se exige que los $Z_{I'}^{-1}$ tengan segunda norma.


## 3. Dos aumentos en la representación finita

Trasladamos el origen inicial a $x_i$ y escalamos a tiempo uno. Así
$$
 X=(x_j-x_i)s^{-2/3}>0,\qquad u'=(u-x_i)s^{-2/3},\qquad
 \bar X=2X n^{-1/3},\qquad \hat r=1+2r n^{-1/3}.
$$
En este apartado las curvas se leen en la variable $r=u'$. Para $n>3$ suficientemente grande a parámetros fijos, sea $W$ el transformado en líneas de $n$ movimientos brownianos estándar independientes desde cero de [N361 §2](trasladar_hoja.md). En los intervalos utilizados tenemos $\hat r>\bar X>0$. Definimos para $l=1,2,3$
$$
 \begin{aligned}
   A_l^n(r)&=n^{1/6}\big(W_l(\hat r)-2\sqrt n-2r n^{1/6}\big),\\
   Y_l^n(r)&=n^{1/6}\big(W[(\bar X,n)\to(\hat r,l)]-2\sqrt n
                                                -2(r-X)n^{1/6}\big),\\
   F_l(r)&=Y_l^n(r)-A_l^n(r).
 \end{aligned}
$$
En particular
$$
   (H_i^n(u),H_j^n(u))
       =s^{1/3}(A_1^n(u'),Y_1^n(u'))\ \Rightarrow\ (H_i(u),H_j(u)).
$$
La convergencia de las parejas es uniforme en ley en la ventana fija. Se usan el teorema 1.3, la proposición 4.1 y el lema 5.1 de [DOV v7](https://arxiv.org/pdf/1812.00309v7). El paso desde cero a la primera línea es el valor de ésta. Podemos tomar $G$ directamente en su ley límite, independiente.


Todos los $F_l$ son continuos y no decrecientes por prolongación en la última línea. Para $l=1,2$,
$$
   F_l(r)=\sup_{v\le r,\ \hat v\ge\bar X}
              \big(F_{l+1}(v)+A_{l+1}^n(v)-A_l^n(v)\big).
           \tag{Último salto}
$$
Se fija el instante del salto de $l+1$ a $l$, permitiendo coincidencias entre saltos. Si $F_l$ aumenta en el intervalo $[a,r]$, el máximo se realiza en un $v\in(a,r]$. Como $F_{l+1}$ no decrece,
$$
    0\le D_l(r):=Y_l^n(r)-Y_{l+1}^n(r)
              \le\operatorname{osc}_{[a,r]}(A_l^n-A_{l+1}^n).
           \tag{Exceso final}
$$
La desigualdad izquierda vale siempre por el salto instantáneo.

**Representación de los dos excesos.** Para $r$ determinista fijo se construye *un solo* ensamble invertido $W^*$ en $\hat r$ como en [DOV (26)](https://arxiv.org/pdf/1812.00309v7#page=26). Tiene la misma ley que $W$ hasta $\hat r$ por la inversión de los movimientos originales y de los índices, con el cambio de signo y reanclaje. En la misma realización se tiene
$$
                   W_l^*(\hat r)=W_l(\hat r),\qquad 1\le l\le n .
$$
En efecto, las sumas de las primeras $l$ alturas en ambos ordenamientos son los pasos de $l$ caminos desde el extremo cero al extremo $\hat r$, iguales por inversión. Se usan los lemas 5.1 y 5.2 y la proposición 4.1 de DOV, como en la cuenta después de (31). Se resta la identidad para $l-1$.


Para $v\in[r-X,r]$ pongamos $g_l^*(v)=n^{1/6}(W_l^*(\hat v)-W_{l+1}^*(\hat v))$ y
$$
    B_0^*=0,\qquad
    B_l^*=\min_{r-X\le v_1\le\cdots\le v_l\le r}
                           \sum_{a=1}^l g_a^*(v_a),
                       \qquad l=1,2 .
$$
Entonces
$$
               D_l(r)=B_l^*-B_{l-1}^*\ \ge\
                     \min_{[r-X,r]}g_l^*,\qquad l=1,2 .
               \tag{Huecos inversos}
$$
En efecto, por [DOV, lema 5.3 y (27)](https://arxiv.org/pdf/1812.00309v7#page=27), el premio en $W$ hasta la línea $l$ es $W_l(\hat r)$ menos el primer paso de índices crecientes de $1$ a $l$ en $W^*$ en $[\hat r-\bar X,\hat r]$. Para saltos en $\hat v_1,\ldots,\hat v_{l-1}$ el valor que se minimiza es
$$
     W_l^*(\hat r)-W_1^*(\hat r-\bar X)+
                   n^{-1/6}\sum_{a=1}^{l-1}g_a^*(v_a).
$$
Se obtiene sumando los incrementos en orden. Usando la igualdad de extremos, $Y_l^n(r)$ queda como un término común menos $B_{l-1}^*$. Esto vale hasta $l=3$. Al restar, la desigualdad se sigue reteniendo el último costo y minorando los anteriores por su mínimo. El mismo ensamble en las dos restas es esencial.


Regresamos a $u$ físico y escribimos $A_l(u)=s^{1/3}A_l^n(u')$, $\widetilde F_l(u)=s^{1/3}F_l(u')$. En particular $A_1=H_i^n$ aquí. Definamos con $J=[z-\delta,z+q]$
$$
       E_n=\{\Delta_I\widetilde F_1>0\},\qquad
       B_n=\{\Delta_J\widetilde F_2>0\}.
$$
Por (Exceso final) aplicado al mismo $r=(z+q)'$,
$$
                  \limsup_n\mathbb P(E_n\cap B_n)
                            \le C V^C\alpha\sqrt\delta+e_V .
              \tag{Dos aumentos}
$$
En detalle, con error de límite superior $e_V$ las oscilaciones de $A_1,A_2$ en $I$ no superan $\alpha$ y las de $A_2,A_3$ en $J$ no superan $C V^C\sqrt\delta$. Se usa [DOV, teorema 2.1](https://arxiv.org/pdf/1812.00309v7#page=15), Portmanteau en los cerrados de mala oscilación y el control browniano para cada línea compensada de (Incrementos libres) de [N371 §2](trasladar_paisaje.md). Para un intervalo de longitud $h$, en unidades físicas la raíz de la longitud sigue siendo $\sqrt h$. Las mallas de paso $h2^{-j}$ con umbrales $C\sqrt{h2^{-j}}(V+\sqrt j)$ y unión sobre $O(2^j)$ aristas dan la cota $C V\sqrt h$ salvo $e_V$. La parábola tiene en la caja pendiente $O(V^2)$, y $\alpha/\sqrt q=q^{-0.01}$ domina las constantes necesarias eligiendo $B_0$ grande.


Detrás de (Huecos inversos) quedan dos mínimos sobre el mismo intervalo de longitud $X\le C V^{5/3}$, con umbrales $2\alpha s^{-1/3}$ y $C V^C\sqrt\delta\,s^{-1/3}$. Los mínimos de huecos en el ensamble invertido convergen conjuntamente en ley a los de Airy por su ley marginal de ensamble completo en el intervalo. Se puede extender ese ensamble por movimientos independientes después de $\hat r$ para aplicar la convergencia. Portmanteau en las dos condiciones cerradas y (Dos huecos) dan (Dos aumentos). En este argumento de límite superior ya se reemplazaron las oscilaciones de partida por cotas deterministas. No se requiere independencia de los dos sentidos de lectura.

## 4. Ausencia del segundo aumento

Sea $C_z^n$ la prueba de $C_z$ usando $A_1=H_i^n$ y **desigualdad estricta** con umbral $2 c_0\alpha$. Por Portmanteau en abiertos
$$
                 \mathbb P(E\cap C_z)
                        \le\liminf_n\mathbb P(E_n\cap C_z^n).
$$
En $E_n\setminus B_n$, por (Último salto), el valor de $A_2-A_1$ en todo $[z-\delta,z]$ está dominado por su máximo en $I$, ya que $\widetilde F_2$ es constante en $J$. Con el corte de oscilación anterior, $E_n\cap C_z^n\setminus B_n$ exige

$$
 \begin{aligned}
     A_2(u)-A_2(z)&\le A_1(u)-A_1(z)+2\alpha
                            &&(z-\delta\le u\le z),\\
     A_1(u)-A_1(z)&\le -G(u)+G(z)+2 c_0\alpha
                            &&(z-\delta\le u\le z+R_*).
 \end{aligned}
 \tag{Tres movimientos}
$$
En el mayorante sólo quedan las primeras dos curvas en la primera losa y la columna independiente. Por convergencia y Portmanteau en el cerrado puede estimarse su probabilidad en los ensambles límite.

Para explicitar los costos, levantamos $G$ a la primera línea de otro ensamble, invirtiendo su coordenada y usando las unidades de duración $w$. En cada ensamble tomamos una ventana de longitud cuatro en sus coordenadas naturales, centrada en la imagen de $z$. Los intervalos de prueba caben en la mitad central ya que $s,w\ge V^{-1}$. Condicionamos en los exteriores de las tres primeras líneas de cada ensamble. Por (Aceptación) y (A3) de [N328 §6.1](../lecturas/disjuntas.md), el inverso de la aceptación de orden completo tiene media acotada en cada ventana. El producto también por independencia. En los numeradores podemos quitar el orden y la barrera inferior para acotar (Tres movimientos). Las pendientes físicas de las cuerdas en ambas ventanas son de módulo a lo sumo $C V^4$ salvo probabilidad $e_V$ en la ley original. En efecto la variación parabólica por unidad es $O(V^2)$ y las desviaciones compensadas de los incrementos tienen colas gaussianas a la escala raíz de la longitud. Esta buena condición de pendientes está fijada por las puntas.


En las curvas libres, los incrementos en cualquier subintervalo de longitud a lo sumo la mitad de la ventana tienen densidad acotada por $\sqrt2$ por línea respecto de incrementos brownianos independientes de deriva dada por la cuerda y varianza dos por unidad. En efecto, en el browniano con esa deriva se pide el valor final a la media, quedando al menos la mitad de la longitud para los incrementos exteriores. El cociente entre densidad final condicional y densidad final original tiene la cota indicada. Podemos por tanto comparar los incrementos hacia la izquierda y hacia la derecha desde $z$ con ramas libres independientes en el mayorante, con las derivas de los signos correspondientes.

A izquierda se necesita el orden de tres brownianos a distancia inicial a lo sumo $C\alpha$, durante $\delta$. A derecha se exige el orden de dos durante $R_*$. Tras reescalar a duración uno, las derivas están acotadas, pues $V^4\sqrt{R_*}\le1$. Aplicamos el determinante de reflexión del apartado de separación de [72](../prueba/72_unicidad.md), usando distancias iguales agrandadas para incluir desigualdades no estrictas. Después de reintegrar,
$$
 \begin{aligned}
   \limsup_n\mathbb P(E_n\cap B_n^c\cap C_z^n)
      &\le C(\alpha/\sqrt\delta)^3(\alpha/\sqrt{R_*})+e_V\\
      &\le C V^C q^{1.60}+e_V .
 \end{aligned}
$$
Aquí $4(0.49)-3(0.24)/2=1.60$.


## 5. Segundo aumento y costo del contacto

En esta rama mantenemos la primera losa **finita** hasta después de aplicar asociación. Restringimos las curvas de Dyson a un intervalo físico positivo en la variable de los movimientos, que comience en $\bar X$ y cubra la caja consultada hasta $\widehat{(z+R_*)'}$. En las variables $u$ se fijan en ambos ensambles todas las líneas salvo la primera, y la primera salvo en
$$
                (z-R_*,z)\ \cup\ (z+q,z+R_*).
$$
En particular la primera está fijada en $I$. Denotemos por $\mathcal F$ estos datos. En la losa finita rige (Orden de Dyson) de [N361 §2](trasladar_hoja.md), y los factores de Vandermonde son fijos. Dadas las demás curvas y las puntas, la primera en los dos intervalos es un par de puentes independientes condicionados a mantenerse sobre la segunda. La sustracción de una función afín conserva la descripción y los cambios de unidades dejan la varianza dos. Para $G$ lo mismo se deduce de la propiedad de Gibbs de Airy, como en [72, (Columna)](../prueba/72_unicidad.md). Podemos condicionar en sus datos independientemente de la primera losa.

El evento $B_n$ está fijado, pues sólo depende de las líneas a partir de la segunda. La condición $E_n$ es creciente en la primera libre. En efecto por (Último salto), equivale a que el máximo de $Y_2^n-A_1^n$ en la imagen de $I$ exceda el máximo hasta su extremo izquierdo. El primero queda fijo y el segundo sólo puede disminuir al aumentar los valores libres. Por otro lado $C_z^n$ es decreciente en las dos curvas libres porque ambas alturas centrales se han fijado.


Aplicamos asociación de puentes condicionados y después dominación de los puentes libres para la prueba decreciente, como en [N326 §5](../lecturas/separacion_airy.md). En ese argumento sólo intervienen barreras inferiores continuas, un número finito de ramas y extremos admisibles. Sirve también en el primer ensamble a $n$ finito. En particular
$$
   \mathbb P(E_n\cap B_n\cap C_z^n\mid\mathcal F)
       \le\mathbb P(E_n\cap B_n\mid\mathcal F)\,
                            \mathbb P_{\rm libre}(C_z^n\mid\mathcal F).
$$
No se condiciona la cota de (Dos aumentos) por haber un contacto.

Salvo un evento de límite superior $e_V$, exigimos a las puntas las condiciones
$$
    |(A_1+G)(u)-(A_1+G)(z)|\le
    \begin{cases}
       C V^C\alpha & u=z+q,\\
       C V^C\sqrt{R_*}&u=z-R_*,z+R_* .
    \end{cases}
$$
Estas condiciones están en $\mathcal F$ y su excepción se paga en la ley original por el mismo control de incrementos que en §3. En los dos tramos la suma libre es un puente de varianza cuatro. Si ambas distancias al techo son no negativas y valen $a,b$, la probabilidad de respeto en longitud $l$ es a lo sumo $ab/(2l)$ por reflexión. Si una es negativa, es cero. La longitud de cada tramo es al menos $R_*/2$. La distancia interior es a lo sumo $C V^C\alpha$ y la exterior a lo sumo $C V^C\sqrt{R_*}$ cuando ambas son no negativas. La independencia en el mayorante da el costo conjunto $C V^C\alpha^2$.


Finalmente (Dos aumentos) implica
$$
 \begin{aligned}
      \limsup_n\mathbb P(E_n\cap B_n\cap C_z^n)
             &\le C V^C\alpha^2(\alpha\sqrt\delta)+e_V\\
             &= C V^C q^{1.59}+e_V ,
 \end{aligned}
$$
pues $3(0.49)+0.24/2=1.59$. La suma de ambas ramas prueba (Separación por huecos). Los límites en $n$ se hicieron a $V,q$ y posiciones fijas. La estimación final es uniforme porque las constantes de cada mayorante límite lo son. El caso de orígenes repetidos es inmediato y el de la variación por el lado opuesto se obtiene reflejando espacialmente las dos losas, con la variación ahora respecto de la curva que parte del otro extremo. En esa segunda orientación se usa el extremo derecho como centro de la prueba de contacto en el intervalo original. Así, para $[z-q,z]$ con $|z|\le V$, la imagen reflejada es $[-z,-z+q]$ con el centro en $-z$. Es la convención de N340 §4.2. Si en cambio el contacto viene centrado en la otra punta de un intervalo de longitud $q$, se pasa a la punta indicada usando la oscilación de $H_i$ y $G$ a esa distancia, de costo a lo sumo $2\alpha$ salvo $e_V$. Basta aplicar la estimación con $V'=2V$, el radio $(V')^{-30}$ y umbral $(c_0+2)\alpha$, pues $q+(V')^{-30}\le R_*$ y se puede aumentar previamente la exigencia sobre $B_0$ para ese corolario. Para esta última simetría sirve la [proposición 14.1 de Dauvergne y Virág v4](https://arxiv.org/pdf/2104.08210v4#page=108).

Este argumento conserva la exigencia de independencia de la columna futura. En la aplicación a las tasas de OSBD se sustituye primero esa columna en la estimación de contacto por la de la referencia como en [N340 §4](../lecturas/potencia_matriz.md) o la ruta de una sola entrada de [N350 §1](../lecturas/revisar_potencia_campo.md). No se aplica directamente el remuestreo de la curva de Airy a una columna de premios de Poisson.

