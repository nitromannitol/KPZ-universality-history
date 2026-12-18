# Curvas de acción casi máxima en el paisaje

**13 de diciembre de 2026.** Para pasar de la convergencia de valores a la de las trayectorias, probamos una cota sobre el diámetro de la familia de curvas casi óptimas. La única ley de referencia será la del directed landscape del primer tomo. Usamos la invariancia de [166] y un cálculo de segundas diferencias de un máximo con inclinación.

## 1. Acción y trayectorias

Sea $\mathcal L$ un directed landscape con las convenciones de [87, §6]. Para $z=(x,s;y,t)$, $s<t$, y $\gamma:[s,t]\to\mathbb R$ continua con extremos $x,y$, definimos
$$
 \begin{split}
        W(\gamma)&=\inf_{\pi}
                \sum_{j=1}^m \mathcal L(\gamma(t_{j-1}),t_{j-1};
                                                        \gamma(t_j),t_j),\\
       \mathcal C_z(a)&=\{\gamma:\ W(\gamma)\ge\mathcal L(z)-a\}
                                   \qquad(a\ge0),
 \end{split}
$$
donde $\pi$ recorre las particiones $s=t_0<\cdots<t_m=t$. Por composición los refinamientos disminuyen débilmente la suma y $W$ puede valer $-\infty$. Las geodésicas son las curvas de $\mathcal C_z(0)$. Denotemos el diámetro de $\mathcal C_z(a)$ en norma uniforme por $D_z(a)$.

Casi seguramente, simultáneamente para todas las puntas, estas familias son compactas no vacías. Para cada $B\ge2$ y $a\le1$ daremos un módulo de continuidad común cuando $z\in\mathcal D_B=[-B,B]^4\cap\{t-s\ge1/B\}$. Para **cada $z$ determinista** en ese dominio la geodésica es única casi seguramente y para $0<a\le1/2$, $0<r\le1$,
$$
     \Pr\{D_z(a)\ge r\}
               \le C_B\min(1,a\,r^{-7/2}\log(2/a)).
                                                                    \tag{1}
$$
La constante es uniforme en la elección determinista. No se afirma unicidad en todas las puntas de una realización. Se puede extender la conclusión por condicionamiento a una pareja aleatoria de extremos si la pareja completa es independiente del paisaje.

## 2. Un módulo común

Por [87, §6] podemos trabajar en el evento de probabilidad uno de continuidad y composición con todos los tiempos, con una variable $M\ge1$ de cola $\Pr\{M>u\}\le C e^{-c u^{3/2}}$ tal que para toda $p=(x',s';y',t')$ y $h=t'-s'>0$,
$$
    |J(p)|=\left|\mathcal L(p)+\frac{(x'-y')^2}{h}\right|
      \le M h^{1/3}\left(\log(2+\|p\|)
                              +\log\frac{2(2+\|p\|)}h\right)^{2/3}.
                                                                    \tag{2}
$$
Usamos aquí directamente la suma de logaritmos demostrada al final de esa sección.

En una lista finita de puntos entre las puntas de $z$ supongamos que la suma de valores en los tramos es $\ge\mathcal L(z)-a$. Entonces toda sublista con las mismas puntas verifica la misma cota. Además toda porción contigua de la lista tiene suma a distancia $\le a$ del máximo entre sus propios extremos, pues sustituir su suma por ese máximo no puede llevar el total por encima de $\mathcal L(z)$.

Sea $l$ la interpolación lineal entre las posiciones $x,y$ de $z$. Para cualquier punto interior $(w,u)$ de la lista se cumple
$$
    \left(\frac1{u-s}+\frac1{t-u}\right)(w-l(u))^2
          \le a+|J(z)|+|J(x,s;w,u)|+|J(w,u;y,t)|.
                                                                    \tag{3}
$$
Es la identidad de las tres parábolas junto con la cota para la sublista. Por (2) el lado derecho es a lo sumo $a+C_B M(1+\log(2+|w|))^{2/3}$, pues $h^{1/3}|\log h|^{2/3}$ está acotado cuando $0<h\le2B$. Por tanto
$$
            |w|\le C_B(1+M+\sqrt a).                              \tag{4}
$$
Por ejemplo se puede mayorar el factor del logaritmo por $C(1+|w|)$ y resolver la desigualdad cuadrática. En particular los máximos por composición a tiempos fijos se alcanzan, también por coercividad en (2).

Apliquemos ahora (3) en cualquier tramo de longitud $h$ de la lista a su punto medio si pertenece a la lista, usando (4) en los tres puntos. La diferencia de su posición con el promedio de las otras dos tiene módulo a lo sumo
$$
     C_B\left(\sqrt a\,h^{1/2}
          +\sqrt M\, h^{2/3}
             \log^{1/3}\!\left(\frac{C_B(2+M+\sqrt a)}h\right)\right).
                                                                    \tag{5}
$$
Se fija la constante dentro del logaritmo para que éste sea $\ge2$ en $0<h\le2B$.

Para construir una geodésica, en cada tramo entre las puntas se elige un máximo en el tiempo medio por composición y se reitera. Las listas en todos los niveles alcanzan la igualdad de pesos. Con $a=0$ la diferencia entre interpolantes lineales de dos niveles consecutivos es sumable en norma uniforme por (5). El límite es continuo y da la igualdad de pesos para toda partición diádica relativa al intervalo y para toda sublista de aquélla. Se aproxima cualquier partición pasando al límite por continuidad. Se obtienen así geodésicas para todos los $z$ en el mismo evento.

Para toda curva de $\mathcal C_z(a)$ y $h=|u-v|>0$, usando (5) en cada nivel resulta
$$
    |\gamma(u)-\gamma(v)|
       \le C_B\left(\sqrt a\,h^{1/2}
          +\sqrt M\, h^{2/3}
             \log^{1/3}\!\left(\frac{C_B(2+M+\sqrt a)}h\right)\right).
                                                                    \tag{6}
$$
En efecto la interpolación inicial tiene pendiente acotada según $B$. La contribución del cambio de interpolantes para un nivel de longitud de tramo $d$ al incremento es a lo sumo dos veces el límite de (5) a escala $d$ por $\min(1,h/d)$. Si $d\ge h$ se suma una serie geométrica creciente hasta la escala más cercana a $h$, acotando el logaritmo por el de $h$. Si $d<h$ la serie decrece geométricamente salvo un factor a lo sumo polinómico en el número de pasos. La continuidad de la curva da el paso al límite.

La familia es cerrada por las condiciones para cada partición y compacta por (4) y (6). Los resultados para $z$ en todo el dominio se obtienen por agotamiento. Toda lista de déficit a lo sumo $a$ se puede completar a una curva de $\mathcal C_z(a)$ concatenando geodésicas de sus tramos. En efecto cualquier partición de esa curva admite un refinamiento que incluye las junturas y tiene la suma de la lista original.

## 3. Dos posiciones en un corte

Sea ahora $z$ fijo y $s<u<t$ determinista. Pongamos
$$
         A=\frac1{u-s}+\frac1{t-u},\qquad
         P(w)=J(x,s;w,u)+J(w,u;y,t).
$$
Como proceso en $w$, $P$ es estacionario. En efecto las dos partes son independientes por [87, §6] y cada una es estacionaria. Para la primera usamos el cambio de coordenadas de [166, (1)] con $r=1$, $d=0$ y desplazamiento espacial afín nulo en tiempo $s$ y prescrito en tiempo $u$. Tras sumar la parábola no queda ningún término adicional. Esa transformación conserva la ley por [166, §4]. Se realiza allí fijando escalas iguales y modificando el origen y la pendiente según [165, (1)] con parámetros acotados. Para la segunda se usa un desplazamiento nulo en $t$. La independencia permite aplicar los dos argumentos por separado.

Sea
$$
            N(b)=\max_{w\in\mathbb R}
                    \{P(w)-A(w-l(u))^2+b(w-l(u))\}.
$$
Por (2) el máximo existe y es integrable para cada $b\in\mathbb R$. Para una cota superior se absorben los términos lineal y de crecimiento logarítmico con parte del cuadrado, quedando una función polinómica de $M$ a parámetros fijos. Para una inferior basta $w=l(u)$. Completando cuadrados y usando estacionariedad,
$$
               \mathbb E[N(b)+N(-b)-2N(0)]=b^2/(2A).             \tag{7}
$$
El integrando es no negativo por convexidad.

Si dos curvas de $\mathcal C_z(a)$ están a distancia al menos $r$ en tiempo $u$, por composición sus posiciones dan en $N(0)$ valores a lo sumo $a$ por debajo del máximo. Usando la mayor posición en $N(b)$ y la menor en $N(-b)$ con $b>0$, se obtiene $N(b)+N(-b)-2N(0)\ge b r-2a$.
Por tanto para $a>0$, con $b=4a/r$,
$$
     \Pr\{\operatorname{diam}\{\gamma(u):\gamma\in\mathcal C_z(a)\}
                                      \ge r\}\le\frac{4a}{A r^2}. \tag{8}
$$
Esta cota usa sólo la ley en un corte fijo. Por inclusión de las familias cuando $a\downarrow0$ y por continuidad en una intersección numerable de tiempos densos, se deduce unicidad de la geodésica para ese par fijo de puntas.

Las variables aquí consideradas son medibles en la completación. Por ejemplo se representan las curvas en $[0,1]$ mediante el cambio afín de tiempos y basta imponer la definición de la familia en las particiones de parámetros racionales, por continuidad. La existencia de dos curvas que alcanzan la separación es una proyección de condiciones borelianas, y el diámetro se alcanza por compacidad. La geodésica única para puntas deterministas se puede elegir mediblemente tomando en la construcción diádica el menor maximizador en cada paso, que es medible por continuidad y coercividad.

## 4. De un corte a todos los tiempos

Es suficiente probar (1) para $r\ge a^{2/7}$, pues en otro caso el mínimo es uno. Pongamos $L=\log(2/a)$ y pidamos $M\le C_* L^{2/3}$ con fallo $O(a^2)$ por su cola, eligiendo $C_*$ suficientemente grande. Tomamos una malla determinista de $[s,t]$ con puntos extremos incluidos, paso a lo sumo $h_0=c_B r^{3/2}/L$ y a lo sumo $2+(t-s)/h_0$ puntos.
Por (6) en ese acierto toda curva de $\mathcal C_z(a)$ tiene oscilación a lo sumo $r/4$ a distancias $\le h_0$ eligiendo $c_B$ pequeño. Para el primer término se usa $\sqrt a\, r^{3/4}\le r$. En el segundo, el logaritmo en $h_0$ es $\le C_B'(L+|\log c_B|)$ y $h^{2/3}\log^{1/3}(C/h)$ crece en el rango usado. Así se absorbe también ese término al hacer pequeño $c_B$.

Si $D_z(a)\ge r$, algún punto de la malla tiene diámetro de las posiciones $\ge r/2$. Se aplica (8) con $1/A\le(t-s)/4$ y unión sobre esa malla. Sumando el fallo $O(a^2)$ resulta (1).
