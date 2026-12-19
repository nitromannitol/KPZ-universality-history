# 019 · Anticoncentración en intervalos arbitrarios

14 de diciembre de 2026, versión 1. BD bilateral lateral en la recta a tasa uno. Se usan 001 v2 §§1–3, 002 v2 §§1–3, 007 v2 §§2–3, 008 v1 §3, 010 v2 §2, 013 v2 §1 y 014 v2. La cota de intervalo no supone momentos de la lectura y el centro puede variar con el horizonte. Escribamos
$$
 \mathcal Q(F)=\sup_{z\in\mathbb R,\ h\ge0}
              \frac{\mathbb P(F\in[z,z+h])}{1+h}.
$$

## 1. Leyes de entrada y precios arbitrarios

Sea $F$ el máximo de altura más precio en un conjunto finito no vacío de destinos, de diámetro $m$, a edad $T$. Los precios en esos sitios son reales y las alturas iniciales pertenecen a $\mathbb R\cup\{-\infty\}$. Entradas y precios se fijan antes de muestrear los relojes. Por el cono finito el máximo es real cuando hay acceso desde algún sitio de altura inicial finita, evento que denotamos por $G$. En la falta de acceso se permite una lectura constante cualquiera, como cero. Entonces, con constante numérica,
$$
        \mathcal Q(F)\le
          \mathbb P(G^c)+\frac{C}{\sqrt{1+\log(1+T/(1+m))}} .
 \tag{105}
$$
También se puede condicionar en entradas y precios aleatorios independientes de los relojes. Si se usa el piso en cero de semilla, el premio en caso de acceso ya es no negativo.

Sea $I=[z,z+h]$ y usemos la función $f(x)=\min\{1+h,(x-z)^+\}$. En caso de falta de acceso **definimos el observable de prueba como cero**, con independencia de la convención de lectura. Así $Y=\mathbf1_G f(F)$ es creciente en la inclusión de marcas y $0\le Y\le1+h$. Si $G$ ocurre y $F\in I$, en cada corte sin anillo, añadir una marca en el sitio ocupado por un camino óptimo gana al menos uno, pues se cobra por esperar. Así $D_{i,s}Y\ge1$ en ese sitio, incluso si hay empates.

Para un peso determinista $w_i(s)$ de soporte espacial finito, acotado y no negativo, escribimos
$$
   Z_w=\sum_i\int_0^T w_i(s)(dN_i(s)-ds),\qquad
   V_w=\sum_i\int_0^T w_i(s)^2\,ds .
$$
Por la fórmula de adición de un punto, que se obtiene condicionando en el conteo del soporte como en 001, y la varianza de la integral compensada,
$$
 \int_0^T\sum_i w_i(s)\mathbb E D_{i,s}Y\,ds
   =\mathbb E[Y Z_w]\le(1+h)\mathbb E Z_w^+
   \le (1+h)\sqrt{V_w}/2.
 \tag{106}
$$
La última desigualdad usa la media nula.

Sean $a,b$ los extremos del conjunto de destinos y $u=T-s$. Tomamos $w_i(s)=(1+m+u)^{-1}$ para $a-2u\le i\le b+2u$ y cero fuera. Un camino que en el corte esté fuera de esa banda y llegue al intervalo de destinos permite llegar a $a$ o a $b$ desde el mismo sitio, esperando al entrar. Por los alcances de Poisson de 001 §1, la probabilidad de que haya tal camino es $\le Ce^{-du}$ para $d>0$. Con $L=\log(1+T/(1+m))$ se tiene $V_w\le4L$, mientras que el lado izquierdo de (106) es al menos $L\,\mathbb P(G,F\in I)-C$. Para $L\ge1$ esto da (105), y para $L<1$ basta la cota uno.

## 2. Direcciones de apoyo

Sea $r$ interior en $(-r_*,r_*)$, $[\alpha,\beta]=\partial v(r)$ y $D=\beta-\alpha$. Para las siguientes lecturas se tiene
$$
            \limsup_{T\to\infty}\sqrt{\log T}\,\mathcal Q(F_T)
                      \le\sqrt{\frac{D}{2\pi k}}.
 \tag{107}
$$
Se admiten los casos siguientes, en todos ellos con relojes ordinarios.

- $k=1$ para una recta de pendiente $r$, en particular el plano para $r=0$, o para la entrada estacionaria minimizante de pendiente $r$ con ancla fijada al inicio. El destino es determinista.
- $k=2$ para $H^+_{0,T}(x,y)$ con $(y-x)/T\to c\in\mathcal I$ y $r=R(c)$.

Recordamos el control de la masa de respuesta que será útil también para otras funciones de prueba. Si $u$ denota la distancia temporal al extremo de interés, tomemos como velocidad $d_i=(y-i)/u$ en el extremo final y $d_i=(i-x)/u$ en el inicial. Para $\zeta>0$ fijo, con algún $0<\theta<1/2$, en $1\le u\le\theta T$ se tiene
$$
    \sum_{i:\ d_i\notin[\alpha-\zeta,\beta+\zeta]}
               \mathbb E D_{i,s} F_T\le C e^{-b u}.
 \tag{108}
$$
En la semilla vale para ambos extremos por (80) y (82). En el primer caso vale para el final. En efecto para las entradas recta y estacionaria el buen pasado (81) con alturas en la banda $|i-y|\le2u+2$ se sigue directamente de (72), para cualquier edad del corte. El argumento del buen futuro de 014 §3 usa un punto de apoyo de $r$, que se puede elegir interior. En el mal pasado la suma condicional es la media condicional de la actividad terminal por la prueba de (43), con segundo momento uniforme por (24), 010 §2 y el límite de equilibrio. En el mal futuro basta el cono y el primer momento de la actividad en el corte, independiente del futuro. Para la identidad en entradas no acotadas se pasa por cajas a horizonte fijo como en 001 §3. En cualquier caja, alturas iniciales respecto de un ancla se acotan en el cono por sumas de módulos de gradientes de momentos uniformes, independientes de los relojes, y las ganancias posteriores por longitudes de listas. Esto da la dominación requerida también con una inserción, sumando sólo sobre el cono de alcance terminal.

En (106) usemos en cada una de las $k$ ventanas disjuntas el peso $1/u$ en los sitios de la banda de (108) y cero fuera. El fallo de acceso inicial de la semilla cuesta $Ce^{-bT}$ por (10). Si algún óptimo está fuera de la banda en ese corte con acceso, al insertar allí se gana al menos uno en $F_T$. Por (108), la integral de esta excepción contra $du/u$ es acotada. Se sigue que
$$
  k\log(\theta T)\,\mathbb P(F_T\in I)-O(1)
                        \le(1+h)\mathbb E Z_w^+,\qquad
  V_w=k(D+2\zeta)\log T+O(1).
$$
Aquí y en (105) los errores son uniformes en $z,h$. Se tiene $Z_w/\sqrt{V_w}\Rightarrow N(0,1)$, pues el logaritmo de la función característica con argumento $\tau$ es la integral de $e^{\mathrm i\tau w/\sqrt{V_w}}-1-\mathrm i\tau w/\sqrt{V_w}$, que vale $-\tau^2/2+O_\tau(\sup|w|/\sqrt{V_w})$. La segunda norma unitaria asegura convergencia de las primeras medias positivas. Dividir por $(1+h)\sqrt{\log T}$ y después enviar $\zeta$ a cero prueba (107).

La prueba vale a lo largo de cualquier sucesión de direcciones de semilla convergente como arriba. En las rectas y los equilibrios se permite también $r_T\to r$ interior usando la banda del límite. Para justificarlo en (108), se conservan las dos pendientes de comparación del buen futuro de 014 §3 con pérdida menor que la mitad del margen al variar $r$, en la banda de alcance $|i-y|\le2u$ y en el punto de apoyo elegido. Se usa (72) uniforme con pendiente $r_T$. En particular, sobre compactos sin direcciones de apoyo compartidas se tiene uniformemente $\mathcal Q(F_T)=o(1/\sqrt{\log T})$.

## 3. Diferencias espaciales

Hay una versión con dos ventanas finales. Con entrada estacionaria minimizante, pongamos $S_n=\sum_{i=1}^n(\eta_i-r)$ bajo su ley invariante. Entonces
$$
                \limsup_{n\to\infty}\sqrt{\log n}\,\mathcal Q(S_n)
                        \le\sqrt{\frac{D}{4\pi}} .
 \tag{109}
$$
En particular para cada $p\ge1$ fijo, $\inf_z\|S_n-z\|_p\ge c\sqrt{\log n}$ para $n$ grande y, si $D=0$, ese cociente diverge. Esto sigue eligiendo intervalos de longitud una pequeña constante por $\sqrt{\log n}$, o cualquier múltiplo fijo si $D=0$.

Para probar (109), realizamos $S_n$ como $h_0(n)-h_n(n)-nr$. Usamos dos bandas finales de (108), con $\theta$ suficientemente pequeño, y el peso negativo en la segunda. En (106) la identidad y la cota superior siguen valiendo para pesos de cualquier signo y $Y=f(S_n)$. En un corte a distancia $u$ del final, llamemos $A(u),B(u)$ a las sumas de $\mathbb E D_{i,s}Y$ en la primera y la segunda banda, respectivamente. Entonces
$$
 A(u)\ge\mathbb P(S_n\in I)-C e^{-bu},\qquad
                  |A(u)+B(u)|\le C e^{-bu}.
$$
En efecto, en la primera banda la respuesta de $Y$ si se modifica sólo el destino cero es no negativa y gana al menos uno sobre el intervalo cuando se inserta sobre su ruta óptima. La pérdida por modificar también el destino $n$ está acotada por la respuesta de altura en $n$ por la propiedad Lipschitz de $f$. La suma de esas medias y la probabilidad de que un óptimo de cero se salga de su banda se acotan por (108).

Para la segunda desigualdad, la suma de las medias de respuesta de $Y$ en toda la recta es exactamente cero en cada corte. La identidad de generador de (43), aplicada ahora a la función de la diferencia de alturas, da la derivada en el horizonte con $n$ fijo como distancia espacial. La esperanza es constante por estacionariedad de los gradientes. Alternativamente, una evolución extra de duración $\epsilon$ insertada inmediatamente después del corte conserva la ley de todos los gradientes, y derivar en cero da la suma. Se justifica la derivación por las dos listas de conos y el mismo paso por cajas que para (108), pues $Y$ es acotada y la variación es a lo sumo la suma de las respuestas de las dos alturas. Fuera de ambas bandas el valor absoluto de la suma es así $\le Ce^{-bu}$ de nuevo por (108). Por lo tanto el integrando con signo cuesta $A(u)-B(u)\ge2\mathbb P(S_n\in I)-Ce^{-bu}$. Se concluye como en §2 con $k=2$, sin duplicar el precio de un átomo.
