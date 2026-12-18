# 030 · Franjas disjuntas y comparación a tres pendientes

14 de diciembre de 2026, versión 1. BD clásico lateral a tasa uno en la recta, bajo la ley ordinaria. Se usan 001 v2 §§1–3, 002 v2 §§1–2, 007 v2 §3, 016 v1 §2 y 025 v2 §§1–4. Adaptamos avances/objetivo_2/forma/franja.md y replicas.md §§1–3 del programa de densidad fija, copia del 14 de diciembre. Se trabaja con un mismo centro de velocidad para tres pendientes, sin pedir derivabilidad de $v$ en ellas. La inversión permite pasos en los dos sentidos y los caminos conservan todos sus relojes.

## 1. Escala de un tránsito

Para el equilibrio de pendiente $z$ y $|c|\le1$ escribimos
$$
 \begin{aligned}
     X_z(t,y;c)&=h_y(t)-h_{y-\lfloor ct\rfloor}(0)
                               +z\lfloor ct\rfloor-v(z)t,\\
     U_z(T;c)&=1+\sup_{0\le t\le T}\mathbb E|X_z(t,0;c)| .
 \end{aligned}
$$
La variable $X_z$ es centrada y de ley independiente de $y$. Para la recta se usa $W_t(z;y)$ de 002 §1. Fijemos un compacto $K$ interior de pendientes y supongamos disponible para las pendientes que se utilicen la cota
$$
 \left\|\max_{0\le k\le n}|S_k^z|\right\|_p
          \le C_p\sqrt n\,\ell(n)^{3/2},\qquad
          \ell(n)=\log(2+n),\quad p\ge1.
 \tag{168}
$$
Por (141) es incondicional en compactos separados de cero. Si $c_*>0$ vale incluso en compactos que contienen cero por (140). Las constantes subsiguientes se toman uniformes dados esos controles y el compacto. No se supone que una condición de forma fuerce (168) en la vertical con $c_*=0$.

Para $T\ge2$, $1/T\le h\le1$ y $z,z\pm h$ en el compacto, sea
$$
 \begin{aligned}
   b&=\ell(T)^3/h+
          T\max_{\sigma=\pm1}|v(z+\sigma h)-v(z)-\sigma h c|,\\
   U&=\max\{b,U_z(T;c),U_{z-h}(T;c),U_{z+h}(T;c)\},
                          \qquad R=U/h .
 \end{aligned}
$$
Demostraremos, para cada $\epsilon>0$ y $p\ge1$ fijos,
$$
 \begin{aligned}
 U_z(T;c)&\le C_\epsilon b+
              \epsilon\max_{\sigma=\pm1} U_{z+\sigma h}(T;c),\\
 \sup_{t\le T}\big(\|X_z(t,y;c)\|_p+
               \|W_t(z;y)-tv(z)\|_p\big)&\le C_p U .
 \end{aligned}
 \tag{169}
$$
También se controlará el máximo desvío en una trayectoria óptima. Las leyes de equilibrio para pendientes diferentes se usan sólo marginalmente. Sus gradientes al comenzar cada ensayo son independientes de los relojes posteriores.

## 2. Un máximo en una franja determinista

Sea $w$ una de las pendientes y fijemos una franja de radio $d\ge1$ en $0\le s\le T$, alrededor de una recta de velocidad de módulo a lo sumo uno. Para una ruta $\pi$ de duración $\tau$, premio $H(\pi)$ y desplazamiento **con signo** $\Delta i$ sea
$$
                     Z_w(\pi)=H(\pi)+w\Delta i-v(w)\tau .
$$
El supremo positivo $P$ de $Z_w(\pi)$ sobre rutas en la franja, de tiempo final fijo y tiempo inicial libre, satisface
$$
 \mathbb P\{P>x(U_w(T;c)+\sqrt d\,\ell(d)^{3/2})\}
                       \le C e^{-a x},\qquad x\ge0.
 \tag{170}
$$
También vale con el tiempo inicial fijo y el final libre. Se permiten las dos convenciones de límite en los instantes de marca. En vacío la parte positiva es cero.

Sea $A$ una lista de precios con soporte finito no vacío de diámetro $\le 2d+8$. Propaguémosla hacia atrás sin restricción durante $s$ obteniendo $A_s$ y escribamos $V(A)=\mathbb E\max_i(A_i+h_i(0))$ con la entrada estacionaria anclada en cero. Por 016 §2,
$$
                  M_s=V(A_s)-V(A)-v(w)s
$$
es una martingala de saltos de tamaño a lo sumo $v(w)$. La justificación por parada e isometría allí se aplica a una lista cualquiera, pues la suma de los saltos posibles por unidad de tiempo es la misma constante. Para $s\le T$,
$$
                 \mathbb E|M_s|\le C(U_w(T;c)+\sqrt d\,\ell(d)^{3/2}).
$$
En efecto $V(A_s)$ promedia la lectura final sobre la entrada independiente. Para $m=\lfloor cs\rfloor$, $V(A)+wm$ es la media del máximo de $A_i+h_{i-m}(0)$. Se resta y se acota por la media del máximo de $|X_w(s,i;c)|$ sobre el soporte. Basta una lectura de referencia y las dos oscilaciones espaciales a los extremos temporales, con (168). No se estima una altura condicionando en que el sitio sea ganador.

Comencemos la propagación inversa con precios $wi$ en la sección terminal ampliada a radio $d+2$. Recortamos las listas a esa franja ampliada a lo largo de la lectura, pasando a $-\infty$ los precios que salgan. Una fila nueva entra con precio $-\infty$ hasta tener conexión. La convención continua por la derecha de las secciones en la exploración retrospectiva conserva todos los caminos de la franja original. Los cambios deterministas de sección ocurren fuera de las marcas casi seguramente. Al perder todo el soporte se termina en $-\infty$.


Con $\widehat A_s$ la lista recortada, el proceso $V(\widehat A_s)-v(w)s$ tiene valor inicial a lo sumo $C\sqrt d\,\ell(d)^{3/2}$ por (168), y sólo puede subir por saltos de tamaño a lo sumo $v(w)$ por comparación con la aplicación de una marca sin recorte. Desde cualquier parada antes de perder el soporte, el incremento posterior está dominado por el proceso de martingala sin recorte iniciado en la lista actual, por monotonía y la propiedad de Markov de los relojes no explorados. Esta propiedad se puede verificar aproximando por paradas en mallas y truncando al cono finito. La desigualdad maximal de la submartingala parte positiva, con la última cota de primera media, da probabilidad condicional $\le1/2$ de subir alguna vez en lo que resta en $C'(U_w(T;c)+\sqrt d\,\ell(d)^{3/2})$ con $C'$ grande. Se reinicia al alcanzar esa subida, pagando el exceso de salto acotado, y se obtiene una cola geométrica para el número de subidas. Como por Jensen $V(\widehat A_s)\ge\max_i(\widehat A_s(i)-wi)$, esto prueba (170).

Para el inicio fijo reflejamos el espacio y el tiempo. Una ruta no vacía con salida $i_0$ y marcas en $i_1,\ldots,i_n$ termina en $i_n$. Se empieza en $-i_n$ y se usan las marcas reflejadas en orden inverso, cobrando una permanencia inicial en la primera de ellas. Se mantienen los premios de las demás parejas y el premio total no disminuye. El desplazamiento nuevo es $i_n-i_1$, que difiere en a lo sumo uno de $i_n-i_0$. En los intervalos entre marcas la columna reflejada puede corresponder al siguiente sitio en vez del anterior, con diferencia a lo sumo uno. La franja reflejada de radio $d+1$ basta y la pérdida en el precio es a lo sumo $|w|$. La lista vacía se refleja sin cambio de premio. Así se obtiene la misma cola para la otra orientación. Para cortes en instantes de marca se pueden tomar límites por el lado que permita el cobro correspondiente, usando la holgura de la franja ampliada.

## 3. Salida de un tubo y cola positiva

Consideremos ahora $t\le T$, destino $y$, duración completa y centro de la franja a distancia retrospectiva $u$ dado por $y-cu$. Sea
$$
 \begin{aligned}
  D(\pi)&=\sup_{0\le u\le t}|i(t-u)-y+cu|,\\
  S(x)&=h_x(0)-h_{y-m}(0)+z(x-y+m),\qquad m=\lfloor ct\rfloor .
 \end{aligned}
$$
Se incluyen los dos lados de los saltos en $D(\pi)$. Por composición
$$
         X_z(t,y;c)=\max_\pi\{Z_z(\pi)+S(i(0))\}.
$$
Sin el sumando $S$ el máximo es $W_t(z;y)-tv(z)$. Usamos $S=0$ para denotar también esa segunda opción. Para cualquier $q\ge1$ y $a\ge1$, con un $C_0$ fijo grande,
$$
 \begin{aligned}
 &\mathbb P\{\exists\pi:\ D(\pi)\ge C_0 a R,\
                      Z_z(\pi)+S(i(0))\ge-aU\}\le C_q a^{-q},\\
 &\mathbb P\{\max_\pi(Z_z(\pi)+S(i(0)))>aU\}\le C_q a^{-q}.
 \end{aligned}
 \tag{171}
$$
En efecto si $sR\le D(\pi)\le2sR$, $s\ge C_0a$, se corta en un punto de máximo desvío. En el sufijo se cambia el precio de $z$ a $z+\sigma h$ con el signo del exceso del desplazamiento sobre $c$ por la duración del sufijo. Para los premios centrados se obtiene
$$
                     Z_z(\pi)\le P_1+P_2-sU+b,
$$
donde $P_1$ es el máximo positivo de los prefijos a precio $z$ y $P_2$ el mayor de ambos máximos positivos de sufijos con los precios cambiados, todos en la franja de radio $2sR$. Se usó $hR=U$ y la definición del segundo sumando de $b$. La cuenta admite duración cero con los puntos de corte por ambos lados de las marcas.


Por la cota cruda de momentos a duración $T$, la compacidad y $h\ge1/T$, se tiene $R\le C T^2\ell(T)^3$, mientras que $\sqrt R\,\ell(T)^{3/2}\le U$ por $U\ge\ell(T)^3/h$. Para $s\ge1$,
$$
       \sqrt{sR}\,\ell(sR)^{3/2}
          \le C s^{3/4}\sqrt R\,\ell(T)^{3/2}
          \le C s^{3/4}U .
 \tag{172}
$$
Se absorbió la potencia de $1+\log s$ en $s^{1/4}$. Por (170) y (168), $P_1,P_2$ y el máximo de $|S(x)|$ en los orígenes de la franja tienen todas sus normas fijas acotadas por $C_p s^{3/4}U$. Para contrarrestar la pérdida uno de los términos debe superar $sU/8$ para $C_0$ suficientemente grande. Se usa Markov con orden arbitrariamente alto y se suma en $s=C_0 a\,2^k$, $k\ge0$. Esto prueba la primera línea de (171). Para la segunda, en la franja central de radio $C_0 a R$ basta (170) y el mismo argumento con (168) y (172). Para su exterior ya se probó la estimación.

## 4. Cola negativa por copias de una franja

Sea $W_y(a)$ el máximo de $Z_z$ sin $S$ sobre los caminos en la franja de radio $C_0 aR$, con duración completa y destino $y$, con $-\infty$ si no hay camino. Afirmamos que
$$
 \mathbb P(W_y(a)<-aU/2)\le C/a,\qquad
 \mathbb P(X_z(t,y;c)<-aU)\le C_q a^{-q}.
 \tag{173}
$$
Para la primera, por definición de $U$ hay probabilidad a lo sumo $4/a$ de que $X_z<-aU/4$. Fuera de ese evento, salvo error de (171), el óptimo estacionario queda en la franja. La oscilación de la entrada allí supera $aU/4$ con probabilidad $\le C_q a^{-q}$ por (168) y (172). Se obtiene la cota para $W_y(a)$.

Para la segunda, tomemos $m_0>q$ destinos incluida la lectura original, a separaciones sucesivas $\lceil 4 C_0 a R\rceil$. Los máximos $W_{y'}(a)$ de las franjas son independientes por disjunción espacial a cada tiempo. Usando un solo equilibrio para todos los destinos, las correspondientes variables $X_z$ difieren de la original en a lo sumo $aU/8$ excepto con probabilidad $C_q a^{-q}$. Se usa la suma de las oscilaciones en ambos extremos a distancia $O_{m_0}(a R)$, con (168) y (172) a orden alto. Análogamente en cada franja la oscilación de la entrada respecto de su referencia es a lo sumo $aU/8$ salvo esas excepciones. Por tanto si $X_z<-aU$ en el destino original, todos los máximos $W_{y'}(a)$ deben ser menores que $-aU/2$ fuera de las excepciones, con coste adicional a lo sumo $(C/a)^{m_0}$. Esto prueba (173). Para la cola negativa de $W_t(z;y)-tv(z)$ se usa ahora la segunda cota para $X_z$, la localización de su óptimo por (171) y la oscilación de la entrada como para la primera cota de (173). Queda válido el control $C_q a^{-q}$ para ese máximo sin restricción a nivel $-aU$. Integrando las colas se obtiene la segunda línea de (169).

En particular para cualquiera de las dos entradas, recta o equilibrio, se tiene
$$
   \mathbb P\{\text{algún óptimo a }(y,t)
                         \text{ tiene }D(\pi)>C_0 aR\}\le C_q a^{-q}.
 \tag{174}
$$
La prueba sólo usa la cola negativa del máximo y (171), por lo que se incluyen todos los empates.


## 5. Comparar dos copias completas

Fijamos $a\ge1$ y dos destinos $y_1,y_2$ separados por $\lceil4C_0 aR\rceil$. Construimos dos ambientes completos. Cada uno coincide con el original en su propia franja y fuera de ella usa relojes frescos, independientes entre sí y del original. Las franjas son deterministas y disjuntas en espacio y tiempo, por lo que los dos ambientes así completados son independientes. Sean $\widetilde W_i$ los premios afines centrados por $tv(z)$ en esos ambientes y $X_i=X_z(t,y_i;c)$ para una única entrada estacionaria en el ambiente original.

Por (174) con probabilidad $\ge1-C_q a^{-q}$ hay óptimos interiores en las cuatro lecturas, entendiendo por interior la franja cerrada. En ese evento cada diferencia $\widetilde W_i-X_i$ en módulo está acotada por la oscilación inicial en su franja, pues ambos máximos se realizan con los mismos relojes interiores. Fuera se usa Hölder con la segunda línea de (169) ya probada. Para $X_1-X_2$ bastan las oscilaciones espaciales inicial y final. En conjunto, para cada $p,q$ fijos y aumentando el orden del fallo de (174),
$$
       \sum_i\|\widetilde W_i-X_i\|_p+\|X_1-X_2\|_p
       \le C_p a^{3/4}\sqrt R\,\ell(T)^{3/2}+C_{p,q}a^{-q}U .
$$
Se usó la primera desigualdad de (172), con constantes también para radios multiplicados por factores fijos. Por independencia, igualdad en ley y Jensen,
$$
 \|\widetilde W_1-\mathbb E\widetilde W_1\|_p
                           \le\|\widetilde W_1-\widetilde W_2\|_p .
$$
Además $|\mathbb E\widetilde W_1|\le\|\widetilde W_1-X_1\|_1$ por el centrado exacto del tránsito. Así ambas normas de (169) se acotan por la misma expresión, salvo constantes. En particular
$$
   U_z(T;c)\le 1+C a^{3/4}\sqrt{U\,\ell(T)^3/h}
                               +C' a^{-1}U .
$$
Dado un factor $\delta\in(0,1)$ elegimos primero $a$ grande y después usamos la desigualdad aritmético-geométrica en el término de raíz. Se obtiene $U_z\le C_\delta b+\delta U$. Absorbiendo la posibilidad de que $U$ sea el propio $U_z$ y eligiendo $\delta$ suficientemente pequeño se prueba la primera línea de (169). Las copias independientes se emplearon sólo en las comparaciones que cuentan explícitamente el fallo de localización.

