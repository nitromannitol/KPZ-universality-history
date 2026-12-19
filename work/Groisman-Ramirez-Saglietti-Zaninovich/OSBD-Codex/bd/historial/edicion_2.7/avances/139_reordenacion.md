# 139 · El sesgo de dos ofertas y el piso de semilla por reordenación

15 de diciembre de 2026, versión 1. BD bilateral clásico de tasa uno en $\mathbb Z$, con adhesión lateral y retornos a los mismos relojes, bajo su ley ordinaria. La fuente es prueba_kpz/fuentes/cruce.md v1 §§5–6 y su control en prueba_kpz/controles/cruce.md. Se puede recuperar el piso de 089 sin la hipótesis de rectángulo de (628), sin separar orígenes con penalizaciones y sin emplear (640).

## 1. Datos y primer piso

Usamos 001 y 002 v2, 007 v2 §§1–3, 085 v1 §6, 087 v1 §4, las escalas de (619)–(621) de 088 v1 §6, 089 v1 §§1–2 sólo para los techos y §5 sólo para la asociación. Sirven también 135 v1 §§1–5 y 138 v1. Los precios $q$ varían en compactos interiores junto con ampliaciones y reflexiones. Ponemos $c=v'(q)$, $h=h_T(q)$, $B=\sigma_T(q)=1/h$ y $L=B^2=T U(q,h)$. Las direcciones de las semillas cumplen $|y-x-cT|\le A_0 L$ para $A_0<\infty$ fijo. Ley de muestreo a puntas y edades deterministas. Escribimos
$$
       Z(x,y)=H^+_{0,T}(x,y)+q(y-x),\qquad
                             f(l)=\mathbb E Z(0,l).
$$
En la composición el núcleo conserva $-\infty$ sin acceso. Utilizamos (625) y $\|Z(x,y)-Tv(q)\|_p\le C_{A_0,p}B$ de 089 §2, ya demostrados allí antes de la fijación. En esa demostración todos los usos de (609) para la recta pueden suplirse con (1004), pues se refieren a la lectura a tiempo fijo y a sus orígenes. El piso $B\ge d T^{1/4}$ que allí permite usar $b\le T^{1/10}$ se obtiene también por la aplicación sin logaritmos de 135 §6.

Para $m=y-x$ probaremos
$$
 \begin{aligned}
            d B&\le Tv(q)-f(m)\le C B,\\
       \inf_b\mathbb E|Z(x,y)-b|&\ge d B .
 \end{aligned}
 \tag{1008}
$$
Las constantes pueden depender de $A_0$. La segunda línea implica $\operatorname{Var}(Z(x,y))\ge d^2 B^2$.


## 2. El coste de obligar a salir de un sitio

Sin cambiar $q$ trasladamos $x$ a cero. En $|l-m|\le L$, $|f(l)-Tv(q)|\le C B$ por el techo con margen $A_0+1$. En el interior,
$$
                    2 f(l)\ge f(l-1)+f(l+1)-\epsilon_T,
                 \qquad \epsilon_T=C e^{-dT}.
$$
Basta tomar las filas $0,1$ y las columnas $l,l+1$ en Monge, con todos los accesos, y trasladar. La probabilidad de fallo es exponencial por (10) pues $L=o(T)$, y las segundas normas con piso son $O(T)$ por el cono. Se usa Cauchy disminuyendo $d$. Por tanto $f(l)-\epsilon_T(l-m)^2/2$ es cóncava discreta. En la mitad central las diferencias adyacentes se acotan por las secantes a los extremos enteros, en módulo por $C B/L$. Tras reponer el error,
$$
                   |f(m+s)-f(m)|\le C |s|/B\qquad (|s|\le L/4).
 \tag{1009}
$$

Sea $e$ el equilibrio de pendiente $q$ anclado en cero al inicio, independiente de los relojes venideros, y sea $S_n=e_n(0)+qn$. Tomemos $n=\lfloor\delta L\rfloor$ con $\delta\in(0,1/4)$ fijo. La lectura $e_m(T)+qm$ tiene media $Tv(q)$ y en acceso desde $0,n$ domina
$$
                     \max\{Z(0,m),Z(n,m)+S_n\}.
$$
La desigualdad de medias al retirar el acceso cuesta $C e^{-dT}$ por Cauchy y (986) con (559) al anclar en cero. En efecto se puede tomar velocidad auxiliar $m/T$ en (986), pues el defecto de apoyo a paso $h$ es entonces $\le(1+A_0)hU(q,h)$ y el ancla es cero. Condicionando en la entrada, la esperanza del máximo domina el máximo de las esperanzas. Por (606), la media nula del incremento y (1009),
$$
 \begin{aligned}
 Tv(q)-f(m)&\ge\mathbb E\big(S_n+f(m-n)-f(m)\big)^+-Ce^{-dT}\\
            &\ge d_0\sqrt n-C n/B-Ce^{-dT}\ge d_1 B .
 \end{aligned}
$$
Se fija primero $\delta$ suficientemente pequeña y después $T$ grande. Así se obtiene la primera línea de (1008).

## 3. De varias losas a una

Para el piso de fluctuación cambiamos el precio a $q'=R(m/T)$ de modo que $c(q')=m/T$. Por (619)–(621), al avanzar $Ch$ en cualquiera de los dos sentidos la velocidad cambia al menos $d C^\alpha U(q,h)$, para $C$ fijo grande y $h$ pequeño. Así $|q'-q|\le C_{A_0} h$. Por inclusión de intervalos y duplicación en ambos centros, $U(q',h)\asymp U(q,h)$ y $\sigma_T(q')\asymp\sigma_T(q)$ por el factor cuadrático en (620). Como el cambio de precio sólo añade una constante a la lectura, en lo que sigue renombramos $q'$ como $q$, con $B,L,f$ en este precio. Tenemos $m=cT$ entero y vale §2 con $A_0=0$.

Sean $X_1,\ldots,X_k$ funciones crecientes integrables de las marcas de una losa. La suma tiene mayor esperanza de toda parte positiva sobre un umbral que la suma de copias independientes de las mismas marginales. En efecto, escribiendo $C_*=\sum_{j<k} X_j$ y tomando $\widetilde X_k$ independiente de la losa con ley de $X_k$, por asociación,
$$
 \begin{aligned}
    \mathbb E(C_*+X_k-a)^+
       &=\int_{\mathbb R}\mathbb P(C_*>a-t,\ X_k>t)\,dt\\
       &\ge\int_{\mathbb R}\mathbb P(C_*>a-t)\mathbb P(X_k>t)\,dt
        =\mathbb E(C_*+\widetilde X_k-a)^+ .
 \end{aligned}
$$
La identidad mide la longitud del intervalo abierto $(a-C_*,X_k)$. Condicionando en $\widetilde X_k$ se repite a umbral $a-\widetilde X_k$ hasta independizar todos los sumandos.

Fijemos $k\ge2$ y un itinerario determinista de enteros $x_0=x_k=0$, $|x_j|\le A L$. En las losas sucesivas de duración $T$ sea
$$
 \begin{aligned}
  Z_j(u,v)&=H^+_{(j-1)T,jT}((j-1)m+u,jm+v)+q(m+v-u),\\
  S(\mathbf x)&=\sum_{j=1}^k Z_j(x_{j-1},x_j),\qquad
  D_0=\mathbb E|Z(0,m)-f(m)|.
 \end{aligned}
$$
Se cumple
$$
           \mathbb E(S(\mathbf x)-k f(m))^+\le kD_0+C_{k,A}e^{-dT}.
 \tag{1010}
$$
En efecto los sumandos son independientes con las respectivas leyes de $X_j=Z(x_{j-1},m+x_j)$ de la misma losa. Añadir marcas sólo aumenta estas variables pues siempre se pueden omitir. Por la comparación recién probada basta estimar la parte positiva con la suma de $X_j$. Ordenemos las filas y eliminemos las inversiones de columnas. Cada intercambio aumenta en sentido amplio la suma por Monge, con igualdad para empates de fila o columna. Los dos multiconjuntos difieren sólo en la traslación $m$. Por ello
$$
               \sum_j X_j\le\sum_j Z(x_{j-1},m+x_{j-1})
$$
si hay acceso en los $k^2$ pares. El fallo cuesta $C_{k,A}e^{-dT}$ como en §2 pues $2A L=o(T)$. Las diagonales tienen la misma ley que $Z(0,m)$ y se concluye por triangularidad.

## 4. Reducir la elección a una malla fija

Por el techo de la semilla y la comparación posterior a (620), con probabilidad $\ge7/8$ hay una ruta de cero a $km$ de duración $kT$ cuyo premio aumentado en $qkm$ es al menos
$$
                       kTv(q)-C k^\Theta B,\qquad
                       \Theta=1/(2+\alpha)<1/2 .
$$
Se usa acceso y $\sigma_{kT}(q)\le C' k^\Theta B$. Fijemos $k$ grande con $Ck^\Theta\le d_1 k/4$. En cada uno de los $k-1$ cortes $jT$ aplicamos (985) a duración $kT$ desde la recta con paso $h_{kT}(q)$. El centro es $jm$ y la ruta considerada es también oferta de la recta. Por Markov y unión, salvo probabilidad $\le1/8$, todas las rutas con ese premio verifican $|X(jT)-jm|\le A L$ para $A$ fijo grande según $k$. Cortando y usando §2 existe con probabilidad $\ge3/4$ un itinerario en la caja con
$$
                         S(\mathbf x)\ge kf(m)+3d_1 kB/4 .
$$

Partimos los enteros de $[-A L,A L]$ en a lo sumo $C_A/\eta$ intervalos de diámetro $\le\eta L$ para $0<\eta<1/2$ fijo y $T$ grande. Sea $\Pi$ la proyección sobre un representante por intervalo con $\Pi0=0$. Por (625), para $p>4$,
$$
   \left\|\max_{|u|,|v|\le A L}|Z_j(u,v)-Z_j(\Pi u,\Pi v)|\right\|_p
                     \le C_{A,p}\eta^{1/2-2/p}B .
$$
En efecto en cada rectángulo de intervalos dividimos en mitades ambas coordenadas hasta unidades, escogiendo representantes en cada subrectángulo. En el nivel $a$ hay a lo sumo $C4^a$ incrementos de una coordenada de longitud $\le C2^{-a}\eta L$, incluidos los pasos entre representantes mediante un punto intermedio. Su máximo cuesta $C_{A,p}2^{(2/p-1/2)a}\sqrt\eta B$. Se suma en $a$ y se toma el máximo sobre los $O_A(\eta^{-2})$ rectángulos.

Fijamos $\eta$ tan pequeño que la suma de los $k$ errores no supere $d_1 kB/4$ salvo probabilidad $\le1/4$. Redondeamos con la misma proyección en ambas puntas de cada corte. Así la esperanza del máximo sobre la malla de las partes positivas en (1010) es $\ge d_1 kB/4$. No se requiere acceso para las rutas redondeadas. Por (1010) esa esperanza es a lo sumo
$$
                   (C_A/\eta)^{k-1}\big(kD_0+C_{k,A}e^{-dT}\big).
$$
Resulta $D_0\ge d' B$ uniformemente para $T$ grande. El ínfimo de la primera norma frente a toda constante es al menos $D_0/2$ por triangularidad. Deshaciendo el cambio de precio se completa (1008).
