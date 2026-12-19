# 023 · Dos bloques espaciales y una corriente uniforme

14 de diciembre de 2026, versión 1. BD lateral en equilibrio minimizante a pendiente $r$ de un compacto interior, ley ordinaria. Usamos 001 v2 §§1 y 4, 002 v2 §1, 007 v2 §3, 014 v2, 015 v2 §2, 016 v1, 018 v1 y 022 v1. El paso de dos bloques a la cota de varianza sigue avances/objetivo_2/forma/dos_bloques.md §§2–3 de densidad fija, copia del 14 de diciembre. Aquí restamos directamente los potenciales de dos lecturas y mantenemos explícito el factor de velocidad para llegar a la vertical.

## 1. Restar dos potenciales en el pasado

En la notación de 022 §1, fijemos $N\ge2$ que mayore los diámetros de las coordenadas de observación y sea $|b|\le C_0 N$. Tomemos $t_*=\min t_a$ y $T=(2+N)^{100(p+1)}$. Para dos lecturas cualesquiera $a,d$, incluso si sus tiempos difieren, se tiene
$$
           |K_a(t_*-T)-K_d(t_*-T)|\le C_p .
 \tag{130}
$$
Para probarlo escribimos $A_i^a$ para el incremento de la lectura $a$ insertando en $i$ a tiempo $t_*-T$. Si $t_a\le t_d$, en el corte $t_a$ el destino $d$ tiene un cono retrospectivo de radio $R$ con $\mathbb E R\le C(1+N)$, independiente de los relojes y los perfiles hasta ese corte. La respuesta en $d$ está entre la menor y la mayor respuesta en los sitios de ese cono al corte $t_a$, por composición de máximos. Al compararla con la respuesta en $a$ se puede sumar la variación sobre la envolvente de $y_a$ y la banda de radio $R$ de centro $y_d$. Por (101) y (104),
$$
   \mathbb E\sum_i |A_i^a-A_i^d|
                   \le C (1+N) T^{-1/6}\log^2(2+T).
 \tag{131}
$$
Se pueden intercambiar los dos tiempos si es necesario.

En la diferencia de potenciales el integrando de las capas es el mismo, y se integra sólo entre los dos límites. La suma de los módulos se acota por
$$
      \left(\sum_i|A_i^a-A_i^d|\right)
                     \left(|Y|+C\max_{i,k} A_i^k\right)^{p-1}.
$$
Salvo fallo de probabilidad $\le C_p T^{-10(p+1)}$, el máximo de las respuestas es $\le C'_p\log(2+T)$ y $|Y|\le C'_p N\log^2(2+T)$. Para lo primero se usan los conos de las $m$ lecturas, de radios a lo sumo $4(T+N)$ salvo error exponencial, y la cola exponencial de la actividad en cada sitio del corte. Para lo segundo basta unir cada lectura a la primera mediante segmentos de espacio y tiempo totales $O(N)$, truncar los gradientes en el espacio y en el tiempo los conteos por unidad y las actividades antes de cada marca a $C''_p\log(2+T)$, como en 022 §1. Los incrementos temporales hacia atrás se acotan del mismo modo sobre el intervalo positivo correspondiente. En el fallo, (126), los momentos de $Y$ y Hölder dan coste acotado ya que el mayorante tiene segunda norma $\le C_p(1+T)^p$. En el éxito se usa (131) y la elección de $T$. Esto prueba (130).

## 2. Covarianzas a tiempo fijo

Sean $f_i$ las actividades del modelo, $j=v(r)$ y $T_i=\eta_i-r$. Para $n\ge1$ definimos
$$
 \begin{aligned}
  w_i&=\mathbf1_{\{1\le i\le n\}}-\mathbf1_{\{n<i\le2n\}},\\
  Y&=\sum_i w_i T_i=h_0-2h_n+h_{2n},
                \qquad X=\sum_i w_i(f_i-j).
 \end{aligned}
$$
El tiempo común de las lecturas es cero. Para la prueba de 022 con $p=2$ y esta $Y$ se añaden dos sitios de observación $i,l$ cualesquiera de $[1,2n]$, con coeficiente cero. Por (130) y (125), con $N=2n$ y $U=T+2n$,
$$
       |K_i(0)-K_l(0)|\le C\log^3(2+n).
$$
En el extremo $K_i(0)$ sólo contribuye una inserción en $i$. El coste de reemplazar su integrando por $Y$ es $\le C\mathbb E f_i^2$ aun si coincide con otro sitio de observación, y análogamente para $l$. Por tanto $|\mathbb E[(f_i-f_l)Y]|\le C\log^3(2+n)$. Al restar un mismo sitio en toda la suma de pesos nulos obtenemos
$$
                   |\mathbb E XY|\le C n\log^3(2+n).
 \tag{132}
$$


## 3. Comparación sobre una característica

Sea $c\in\partial v(r)$. Por reflexión basta $0\le c<1$. Las direcciones posibles están en un compacto de $\mathcal I$ por la elección de pendientes y la monotonía de los pares duales. Para $k(t)=\lfloor ct\rfloor$ y $J_i(t)=h_i(t)-h_i(0)$, escribimos
$$
           Z_i(t)=h_i(t)-h_{i-k(t)}(0)-jt+rk(t).
$$
Por estacionariedad y la media de gradientes, $\mathbb E Z_i(t)=0$. Se tiene
$$
                    \mathbb E|Z_i(t)|\le C\sqrt{1+t}.
 \tag{133}
$$
Basta la parte negativa. En acceso se minora el incremento por el premio puntual desde el sitio indicado. Éste se aparta en primera media de $jt-rk(t)$ en $O(\sqrt t)$ para $t$ grande, por el sesgo (84), la fluctuación (74), $g(c)=j-rc$ y la regularidad Lipschitz de $g$ en un compacto ampliado. Se usa $H^+$ en esa estimación. En la falta de acceso el coste es acotado por Cauchy, la segunda norma $O(1+t)$ de $Z_i(t)$ y la probabilidad exponencial de (10). Tiempos acotados se cubren con la misma segunda norma.

Sea $D(t)=\int_0^t(X(s)-cY(s))\,ds$, trasladando las definiciones de §2 al tiempo $s$. Afirmamos que
$$
       \sup_{0\le t\le n}\mathbb E|D(t)|\le C n^{3/2},\qquad
       \sup_{0\le t\le n}\|D(t)\|_2\le C n^2 .
 \tag{134}
$$
La segunda afirmación sigue de los momentos locales. Para la primera se usan las identidades
$$
 \begin{aligned}
 J_i(t)-jt&=\sum_{l=0}^{k(t)-1}T_{i-l}(0)+Z_i(t),\\
 T_i(t)&=T_{i-k(t)}(0)+Z_{i-1}(t)-Z_i(t).
 \end{aligned}
$$
En la integral de $X$ sustituir las actividades por las corrientes cuesta $O(\sqrt{nt})$ en segunda norma por isometría de la suma de las integrales de $w_i f_i$ contra los relojes compensados. La primera identidad deja un coste de $O(n\sqrt{1+t})$ en primera norma por (133). En la integral de $cY$ la segunda identidad y una suma por partes dejan coste $O(t\sqrt{1+t})$ por los $Z$, ya que la variación total de los pesos es cuatro. La parte restante es la misma suma ponderada de gradientes iniciales que en las corrientes, salvo una fracción del paso final de primera norma $O(n)$. Esto vale también para $c=0$ con sumas vacías. Se sigue (134).

El producto de $D$ y $Y$ hasta tiempo $n$, seguido de estacionariedad, da
$$
 n\mathbb E[(X-cY)Y]
   =\mathbb E[D(n)Y(n)]-\int_0^n\mathbb E[D(s)\mathcal L Y(s)]\,ds,
 \qquad
 \mathcal L Y=\sum_i(w_{i+1}-w_i)(f_i-j).
$$
En efecto $D$ es continuo de variación acotada en intervalos finitos y la integral del término compensado de $Y$ es de media nula por los momentos de todos los órdenes a $n$ fijo. Por (24) y Jensen, $Y/n$ y $\mathcal L Y$ tienen colas exponenciales uniformes. Se truncan a $C'\log(2+n)$ y se usa (134) en primera norma en el éxito y en segunda norma en el fallo, con $C'$ suficientemente grande. Resulta
$$
              |\mathbb E[(X-cY)Y]|\le C n^{3/2}\log(2+n).
$$

## 4. Dos conclusiones con distinta dependencia de la velocidad

Sea $S_n=\sum_{i=1}^n T_i$. Por (132) y la cota anterior, usando $\log^2(2+n)\le C\sqrt n$,
$$
          |c|\,\operatorname{Var}S_n\le C n^{3/2}\log(2+n).
 \tag{135}
$$
En efecto primero se obtiene la cota para $|c|\,\mathbb E Y^2$. Por traslación $\mathbb E Y^2=4V_n-V_{2n}$, con $V_n=\mathbb E S_n^2$. Como $V_m/m^2\to0$ por ergodicidad de 007 §3 y momentos uniformes, se puede telescopar
$$
       V_n/n^2=\sum_{l=0}^\infty
              \frac{4V_{2^l n}-V_{2^{l+1}n}}{4(2^l n)^2}.
$$
Se multiplica por $|c|$ y se suma la mayorante. El límite de las medias ergódicas sólo es necesario para cada pendiente. La cota es uniforme.

En particular, con cualquier dirección de apoyo, incluso si la única es cero,
$$
           \mathbb E|J_i(t)-jt|
                  \le C(1+t)^{3/4}\sqrt{\log(2+t)} .
 \tag{136}
$$
Para $c\ge0$ basta la primera identidad de §3. Cuando $k(t)>0$, por (135) la primera norma de la suma de $k(t)$ gradientes centrados es a lo sumo
$$
 C c^{-1/2} k(t)^{3/4}\sqrt{\log(2+k(t))}
                  \le C c^{1/4}t^{3/4}\sqrt{\log(2+t)} .
$$
Cuando $k(t)=0$ sólo queda (133). Las pendientes negativas se tratan por reflexión. Así (136) sirve para promediar la corriente de referencia en horizontes polinómicos, sin exigir una estimación de mezcla de potencia en la vertical.

