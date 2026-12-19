# 142 · Bernstein por rectas, antes de la semilla y de la curvatura

15 de diciembre de 2026, versión 1. BD bilateral clásico en la recta, ley ordinaria de Poisson de tasa uno en cada sitio, con los mismos relojes en los retornos. Fuentes originales en revisiones/137.md adenda B.1–B.6 y revisiones/control_bernstein_previo.md adenda A–B. Tomamos 129 v1 §§1–3 sólo como antecedente de la inducción. Usamos 001 y 002 v2, 007 v2 §§1–3, 008 v1 §2, 085 v1 §6 con 086 v1, 088 v1 §6 para las escalas y 138 v1 §§1,5 con 135 v1 §§1–4. No se requiere 137, el piso de semilla, el control de tiempos variables, la curvatura ni el límite browniano.

## 1. Resultado e insumos

Para $q$ en un compacto interior $K$, el perfil $h$ a cualquier edad determinista $T$ desde la recta $h_i(0)=-qi$ o en equilibrio minimizante y todo $z\in\mathbb Z$, $n\ge1$ entero y $x>0$,
$$
      \mathbb P\left\{\max_{|i|\le n}|h_{z+i}-h_z+qi|\ge x\right\}
                       \le C\exp\{-d\min(x^2/n,x)\}.
 \tag{1024}
$$
Esto recupera (941) y por integración el control $C(\sqrt{np}+p)$ de la norma de orden $p\ge1$. La uniformidad en tiempo y precio es de constantes. Se promedia sobre toda la historia hasta la edad prescrita. Por traslación se puede tomar $z=0$.

Fijemos ampliaciones compactas con margen. Para $c=v'(q)$ y $U(q,a)=v'(q+a)-v'(q-a)$ recordemos
$$
     t(q,a)=1/(a^2 U(q,a)),\qquad
     B_s(q)=\sigma_s(q),\qquad R_s(q)=B_s(q)^2.
$$
Por (619)–(620), para $0<a\le a_0\le1$ pequeño fijo y $0<\delta\le1$,
$$
 \begin{aligned}
 d \delta^\kappa U(q,a)&\le U(q,\delta a)\le C\delta^\alpha U(q,a),\\
 v(q\pm\delta a)-v(q)\mp\delta a c&\asymp\delta a U(q,\delta a),\\
 d(s/r)^\theta&\le B_s/B_r\le C(s/r)^\Theta\quad(s\ge r\ge s_0).
 \end{aligned}
 \tag{1025}
$$
Aquí $0<\theta\le\Theta<1/2$. Tenemos $B_{t(q,a)}(q)=1/a$. Si $|p-q|\le1/B_s(q)$ entonces $B_s(p)\asymp B_s(q)$ por inclusiones de intervalos y (1025) en ambos centros. Las estimaciones de rectas hasta §3 se usan en un compacto mayor con margen adicional para desplazar el precio.

## 2. De momentos fijos a una exponencial

Sea $Z_s(i,j)=H_{0,s}(i,j)+q(j-i)-s v(q)$ con $-\infty$ cuando no hay acceso, $W_s(q;j)=\max_i Z_s(i,j)+s v(q)$ y sea $I$ un intervalo determinista de largo $R_s$ de sitios de llegada. Para $s\ge s_0$, $y$ fijo, ponemos
$$
 Q_s(I)=\sup_{j\in I\cap\mathbb Z,\ i\in\mathbb Z}
    \left\{\frac{Z_s(i,j)}{B_s}+\frac{|j-i-cs|}{R_s}\right\},
       \qquad N_s(y)=\frac{(s v(q)-W_s(q;y))^+}{B_s}.
$$
Por (1004) tenemos $\|N_s(y)\|_p\le C_p$ a cada orden fijo usando el paso $h=1/B_s$. Para $Q_s$ se aumenta o disminuye el precio en $h$ según el signo de $j-i-cs$. La expresión del supremo es a lo sumo
$$
      \frac{W_s(q\pm h;j)-s v(q\pm h)}{B_s}
            +\frac{s}{B_s}\big(v(q\pm h)-v(q)\mp hc\big).
$$

El último término es acotado porque $s U(q,h)=R_s$. El primero a destino fijo cuesta una constante en norma $p$ por (1004) y $B_s(q\pm h)\asymp B_s$. Maximizar en $I$ cuesta también una constante por (559) a ese precio. Así $\|Q_s(I)^+\|_p\le C_p$.

Probaremos que para un parámetro fijo $\lambda>0$,
$$
          \mathbb E e^{\lambda Q_s(I)^+}\le 2,\qquad
          \mathbb E e^{\lambda N_s(y)}\le 2\quad(s\ge s_0).
 \tag{1026}
$$
Por (1025) se puede fijar $k\ge2$ tan grande que, para $r=s/k\ge s_0$, $\rho=B_r/B_s$ satisfaga $d_k\le\rho\le1/4$ con $d_k>0$. Suponemos (1026) para $r$. En $k$ losas de duración $r$ tomamos en el corte $lr$ las celdas $I_{l,b}=clr+[bR_r,(b+1)R_r)$, $b\in\mathbb Z$. Una ruta con índices de celda $b_0,\ldots,b_k$ y posiciones $i_0,\ldots,i_k$ satisface $D_l=|i_l-i_{l-1}-cr|/R_r\ge |b_l-b_{l-1}|-1$. Su contribución al supremo de $Q_s$ es a lo sumo
$$
          \rho\sum_{l=1}^k
              \left\{Q^{(l)}_r(I_{l,b_l})^+
                            +(1-\rho)(1-|b_l-b_{l-1}|)\right\},
$$
pues en cada losa se resta $\rho D_l$ y en el desvío total se repone a lo sumo $\rho^2\sum_l D_l$. Hay $\le2+\rho^{-2}$ celdas finales que tocan $I$. Para $0<\lambda\le1$ elevamos a exponencial con parámetro $4\lambda$ y sumamos sobre itinerarios fijos desde $b_0$, usando independencia a itinerario fijo y $4\lambda\rho\le\lambda$. Así
$$
 \begin{aligned}
 \mathbb E e^{4\lambda Q_s(I)^+}
    &\le 1+(2+\rho^{-2})
       \left(2e^{4\lambda\rho(1-\rho)}
              \sum_{b\in\mathbb Z}e^{-4\lambda\rho(1-\rho)|b|}\right)^k\\
    &\le C_k\lambda^{-k}.
 \end{aligned}
$$

Para $N_s(y)$ se eligen hacia atrás los menores orígenes ganadores de las rectas frescas en cada losa, empezando por la llegada $y$. La suma de los déficits positivos multiplicada por $\rho$ domina $N_s(y)$ por concatenación. Al fijar las losas posteriores, la llegada ya está determinada y el déficit de la losa actual conserva su ley por traslación. Así $\mathbb E e^{4\lambda N_s(y)}\le2^k$.

Para $Y=Q_s(I)^+$ o $N_s(y)$, en $\lambda Y\le1$ usamos $e^{\lambda Y}\le1+\mathrm e\lambda Y$. En $\lambda Y>1$, por Cauchy, las cotas anteriores y la de orden fijo $p>k$,
$$
         \mathbb E(e^{\lambda Y}\mathbf1_{\lambda Y>1})
                       \le C_{k,p}\lambda^{(p-k)/2}.
$$
Por tanto $\mathbb E e^{\lambda Y}\le1+C\lambda+C_{k,p}\lambda^{(p-k)/2}\le2$ para $\lambda$ pequeño. En $s\in[s_0,ks_0]$ se reduce $\lambda$ una última vez por el cono de listas hacia los sitios de $I$, de cardinal acotado, y la espera para $N_s$. Esto da la base de la inducción multiplicativa y prueba (1026).

## 3. Variar el número de losas

Para todo entero $P\ge1$ con $r=s/P\ge s_0$ y llegada determinista $y$,
$$
          \mathbb P\left\{|W_s(q;y)-s v(q)|\ge C P B_r(q)\right\}
                                  \le C e^{-d P}.
 \tag{1027}
$$
Para el déficit se usan los orígenes sucesivos de §2 en $P$ tramos. La exponencial del déficit positivo en unidades de $B_r$ a parámetro $\lambda$ tiene media $\le2^P$. Para el exceso se suman los itinerarios de celdas como en §2, ahora con $b_P$ fijado por $y$, sin término de desvío final. En cada losa se suma como máximo $Q^{(l)}_r(I_{l,b_l})^++1-|b_l-b_{l-1}|$ en esas mismas unidades. La exponencial tiene entonces media a lo sumo
$$
             \left(2 e^\lambda\sum_{b\in\mathbb Z}e^{-\lambda |b|}\right)^P .
$$
Se concluye por Markov.

Nos será útil reforzar el techo, lo que permite usar tres precios. Con los mismos datos,
$$
 \mathbb P\left\{\sup_{i\in\mathbb Z}\left(
         Z_s(i,y)+\frac{|y-i-cs|}{2 B_r}\right)>C P B_r\right\}
                                         \le C e^{-d P}.
 \tag{1028}
$$
En efecto el desvío reintroducido cuesta a lo sumo la mitad de la suma de los $D_l$ de §2 en unidades de $B_r$. Basta cambiar en la serie anterior $|b|$ por $|b|/2$.

## 4. De un par al máximo en una misma edad

Sea $X_{z,i}=h_{z+i}-h_z+qi$. Si para todos los sitios $z$, $|i|\le n$, $n\ge1$, $x>0$,
$$
    \mathbb P\{|X_{z,i}|\ge x\}\le A e^{-d m},
                  \qquad m=\min(x^2/n,x),\qquad A\ge1 ,
$$
entonces en esa misma edad con $c_*>0$ absoluto y $C_d$ dependiente sólo de $d$,
$$
       \mathbb P\{\max_{|i|\le n}|X_{z,i}|\ge x\}
                                      \le C_d A e^{-c_* d m}.
 \tag{1029}
$$
Si $m<1$ se aumenta $C_d$. Si $m\ge1$ tenemos $n\le x^2$ y para $n\le x$ basta unión sobre los pares. Para $n>x$ sea $N$ la mínima potencia de dos mayor o igual a $n$ y $k$ el primer índice con $l_k=N2^{-k}\le x$. En cada lado del ancla probamos los bloques diádicos alineados de longitudes $l_j$ con $j<k$ a umbrales $x_j=c_0 x2^{-j/4}$, $c_0=(1-2^{-1/4})/4$. En el último nivel probamos todos los prefijos de cada bloque de largo $l_k$ a umbral $x/2$. Cada prefijo completo desde el ancla se descompone en a lo sumo un bloque por nivel previo y un prefijo final, con suma de umbrales $\le3x/4$.

Como $x_j\le x<l_j$ para $j<k$, el fallo en esos niveles es a lo sumo
$$
       A\sum_{j<k}2^{j+1}
          \exp\{-d c_0^2 m 2^{j/2}/2\}
                                \le C_d A e^{-d c_0^2 m/4}.
$$
En el último nivel los $2N$ prefijos no vacíos cuestan a lo sumo $2NAe^{-d x/4}$, que se absorbe pues $N\le2x^2$ y $m\le x$. Esto prueba (1029).

## 5. Una losa final y tres rectas

Para un par fijo de destinos $0,y$, $|y|\le n$, queremos probar por inducción sobre $\lfloor T\rfloor$, con constantes $d,A>0$,
$$
       \mathbb P\{|X_{0,y}|\ge an\}\le A e^{-d m},
                \qquad 0<a\le a_0,\qquad m=a^2 n .
 \tag{1030}
$$
En cualquier edad en que valga, se extiende a todo umbral $x$ y radio $n$ con exponente $(a_0d/2)\min(x^2/n,x)$. Para $x>a_0 n$ se usa el mismo umbral a radio $\lceil x/a_0\rceil$ con $x^2/\lceil x/a_0\rceil\ge a_0 x/2$. En consecuencia en esa edad se puede aplicar (1029).

Trabajaremos con $m\ge m_0$ grande. Fijemos $\eta=1/8$ y una duración
$$
              L=\frac{HJ n}{U(q,a)}=HJ m\,t(q,a)
$$
con $H$ fijo grande y $J\ge4$ entero grande. Para cualquier $0<\epsilon<\eta/32$ fijo y duración fija $\eta_0 an\le s\le L$ con $\eta_0>0$ pequeño, salvo fallo $\le C e^{-d_1 m}$,
$$
          |W_s(p;y')-s v(p)|\le\epsilon an
              \quad(p=q,q\pm\eta a,\quad y'=0,y).
 \tag{1031}
$$
Las rectas se inician en la propia losa. En efecto se usa (1027) con $P=\lfloor\rho_0 m\rfloor\ge\rho_0 m/2$. Elegimos $\rho_0$ tan pequeño según las constantes ya fijadas que $s/P\ge\eta_0/\rho_0\ge s_0$ y
$$
        C P B_{s/P}(p)\le C'(2HJ)^\Theta\rho_0^{1-\Theta}an
                                                    \le\epsilon an .
$$

Usamos $s/P\le(2HJ/\rho_0)t(q,a)$ y $B_{t(q,a)}(p)\asymp1/a$. Para $T<L$ basta aplicar (1031) con $s=T$ si $T\ge\eta_0 an$. Para $T<\eta_0 an$, $0\le W_T(q;y')$ y su techo es el largo máximo de listas hacia $y'$ multiplicado por $1+\sup_K|q|$. Por el cono a nivel proporcional a $an$, con $\eta_0$ pequeño, el fallo cuesta $\le C e^{-d_1m}$ pues $an\ge m$.

Para $T\ge L$ tomamos (1031) en la losa final de duración $L$. Sea $x_0$ un entero más próximo a $-cL$. Escribimos
$$
 \begin{aligned}
 X_i&=h_{x_0+i}(T-L)-h_{x_0}(T-L)+qi,\\
 K(i,y')&=H_{T-L,T}(x_0+i,y')+q(y'-x_0-i)-L v(q),\\
 Y_{y'}&=\max_i\{X_i+K(i,y')\}.
 \end{aligned}
$$
La diferencia $Y_y-Y_0$ es $X_{0,y}$ a edad $T$.

**Comparar en los orígenes centrales.** Si $x_0+i$ gana hacia $y'$ en la recta de precio $p=q+\sigma\eta a$, $\sigma=\pm1$, al usar ese origen a precio $q$ se obtiene por (1031) y (1025)
$$
 \begin{aligned}
     \sigma(y'-x_0-i-cL)
      &\ge\frac{W_L(p;y')-W_L(q;y')-\sigma\eta a cL}{\eta a}\\
      &\ge d_2 L U(q,\eta a)-2\epsilon n/\eta
                    \ge d_3\eta^\kappa HJ n-2\epsilon n/\eta .
 \end{aligned}
$$
Elegimos $H$ con $d_3\eta^\kappa H\ge4$. Así todos los orígenes a $q+\eta a$ quedan a la izquierda de $x_0-Jn$ y todos los de $q-\eta a$ a la derecha de $x_0+Jn$. Hay acceso desde todo $x_0+i$ con $|i|\le Jn$ hacia ambos destinos. En efecto las rutas desde los dos lados sólo saltan una unidad, así que una de ellas visita la posición intermedia y basta esperar allí hasta esa visita.

Para $y'<y''$ en los dos destinos, intercambiamos por Monge la lista ganadora de $p=q+\eta a$ hacia $y''$ con una óptima desde $x_0+i$ hacia $y'$. Resulta
$$
      K(i,y')-K(i,y'')\le W_L(p;y')-W_L(p;y'')+\eta a|y'-y''|.
$$
Para $y'>y''$ se usa $q-\eta a$. Por (1031),
$$
                   |K(i,y)-K(i,0)|\le(2\epsilon+\eta)an
                                        \qquad(|i|\le Jn).
 \tag{1032}
$$

**Excluir orígenes lejanos.** Ahora usamos (1028) a $q$ y $s=L$, con $P=\lfloor\rho_1 Jm\rfloor$ para un $\rho_1>0$ pequeño que depende de $H$ pero no de $J$. Sea $r=L/P$. Entonces $r\ge s_0$ y, con $P\ge\rho_1 Jm/2$,
$$
      B_r\le C_H \rho_1^{-\Theta}/a,\qquad
       C P B_r^2\le C'_H\rho_1^{1-2\Theta}Jn\le Jn/8 .
$$
Se elige $\rho_1$ usando $2\Theta<1$. Por (1028), salvo fallo $\le C e^{-d_1m}$ reduciendo $d_1$, para $|i|>Jn$ y $y'=0,y$ se tiene
$$
       K(i,y')\le C P B_r-\frac{|i|-n-1}{2B_r}
                  \le-\frac{|i|}{8B_r}\le-\beta a |i|
 \tag{1033}
$$
con $\beta=\min(1,\rho_1^\Theta/(8C_H))$. Aquí el número de losas para el control de posiciones es distinto del que dará la precisión de (1031).

## 6. Cerrar la inducción

Sea $\lambda_*=\beta/8$ y fijemos $J$ con $c_*(a_0/2) J\lambda_*^2\ge4$, usando la constante de (1029). Finalmente fijemos $\epsilon<\min(\eta/32,\lambda_*)$, $\eta_0$, $\rho_0$ y luego $m_0$ grande. La cota (1031) a $q$ da $\max_i K(i,y')\ge-\epsilon an$, de modo que sus ganadoras están en $|i|\le Jn$ por (1033). Si además para cada $j\ge0$,
$$
           \max_{|i|\le N_j}|X_i|<\lambda_* a N_j,
                            \qquad N_j=2^j Jn ,
$$
entonces $Y_{y'}\ge-(\epsilon+\lambda_* J)an$. En $N_j<|i|\le N_{j+1}$ se tiene $X_i<2\lambda_*a|i|$ y por (1033) la oferta es $\le-(\beta-2\lambda_*)a |i|$, estrictamente inferior. Ambos máximos se toman en $|i|\le Jn$, donde (1032) prueba $|Y_y-Y_0|<an$.

La fecha $T-L$ y el ancla $x_0$ son deterministas a $q,n,a$ fijos y $L\ge1$. Por inducción, extensión del umbral en §5 y (1029), el fallo en el perfil anterior es a lo sumo
$$
                C_{a_0 d/2} A \sum_{j\ge0} e^{-4d\,2^j m}.
$$
Tomamos $0<d\le d_1$ tras fijar los parámetros de la losa, $m_0$ tan grande que el último coste sea $\le A e^{-d m}/2$ y $A\ge\max(2C,e^{d m_0})$ con $C$ cubriendo los fallos de la losa y edades cortas. Así se cierra (1030), incluido el rango trivial $m<m_0$. Un último uso de la extensión y de (1029) da (1024) a todas las edades. Se pasa al equilibrio por la atracción promediada de las rectas en el abierto de exceso de $x/2$ a radio fijo.

Sólo se requieren órdenes fijos suficientemente grandes de los controles previos. Las probabilidades en (1031) y (1033) son sobre las mismas marcas, sin separarlas por independencia. Se evita por completo el precio de una unión sobre los $2n+1$ sitios al revelar la última losa.
