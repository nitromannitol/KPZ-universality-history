# 112 · La tangente cuadrática antes de la curvatura clásica

15 de diciembre de 2026, versión 1. BD bilateral clásico en $\mathbb Z$ con adhesión lateral y relojes de Poisson de tasa uno. Desarrollamos revisiones/ruta_paisaje.md v1 §§1–3 y 7 con su control independiente. Antecedentes de la escala adaptada en el proyecto del eje y en ../avances/auditoria_kpz/alternativas/tangentes.md §§1–3. Se usan 001 v2 §1, 007 v2 §§1–2, 088 v1 §§1 y 6, 089 v1 §§1–2 y 091 v1 §§1–6. Para la aplicación al equilibrio de BD se añaden 106 v1 §3 y 107 v1 §§1 y 4. En particular se omiten 108–111 y toda información sobre $v''$ como función.

## 1. Qué se va a deducir

Sea $q=q_T$ en un compacto interior con margen y $c=v'(q)$. Usaremos las unidades de (620), $B=B_T(q)=\sigma_T(q)$, $R=B^2$, y el ancho angular $U(q,h)=v'(q+h)-v'(q-h)$, de modo que $T U(q,1/B)=R$. Sean
$$
           Q_T(z)=\frac T B\big[v(q+z/B)-v(q)-cz/B\big].
$$
Suponemos, en una sucesión de tiempos deterministas $T\to\infty$, que el equilibrio de pendiente $q$ independiente de los relojes futuros satisface
$$
   \frac{h_i(0)-h_0(0)+qi}{B}\ \text{en }x=i/R
        \quad\Longrightarrow\quad W_\chi(x),
              \qquad 0<\chi<\infty,
 \tag{817}
$$
por interpolación lineal y convergencia en ley localmente uniforme. Aquí $W_\chi$ es browniano bilateral de varianza $\chi$ por unidad, anclado en cero, con mitades independientes. Sólo se pide (817) para la sucesión indicada.

Entonces se tiene en ella
$$
    Q_T(z)\longrightarrow \frac{z^2}4\quad\text{en }C^1_{\rm loc},
    \qquad
    \frac{B_{tT}(q+z/B)}{B}\longrightarrow t^{1/3}\qquad(t>0),
 \tag{818}
$$
con la segunda convergencia uniforme para $t$ en compactos positivos y $z$ acotado. Además en cualquier límite $P$ de 091 §5, en unidades $B,R$, sea
$$
  P_t(x;y)=P(x,0;y,t),\qquad
             (P_t f)(y)=\sup_x\{f(x)+P_t(x;y)\}.
$$
Para $g_u(x)=W_\chi(x)+ux$ independiente del campo y $f^\circ=f-f(0)$,
$$
    (P_t g_u)^\circ\ \stackrel{\rm ley}=\ g_u,
                \qquad \mathbb E(P_t g_u)(0)=t u^2/4 .
 \tag{819}
$$
No se requiere una ley del campo invariante por cambios de escala.

En BD, (817) vale a lo largo de toda sucesión con $q_T\to q_\infty$ tomando $\chi=\chi(q_\infty)$ de (775). En efecto se usa (779) con $n=\lfloor R\rfloor$ y la continuidad de (776). Como $n/R\to1$, los dos cambios de unidades tienden a la identidad en compactos por el ajuste. Por el mismo razonamiento se puede usar (817) a precios vecinos. Daremos primero la vía breve que emplea esa uniformidad y después la reducción a una sola ley (817).

## 2. Extracción y una vía directa para BD

Por (619),
$$
 Q_T'(z)=\frac{v'(q+z/B)-c}{U(q,1/B)}
$$
está acotada en $|z|\le D$ fijo y tiene módulo $C_D h^\alpha$ a distancias $h\le1$. Para la primera cota basta incluir el intervalo correspondiente en una ampliación centrada en $q$, y para la segunda se aplica (619) en el precio trasladado antes de esa inclusión. Asimismo $U(q+z/B,1/B)\asymp_D U(q,1/B)$ por inclusión en ambos sentidos y duplicación. Por la ecuación monótona de escala,
$$
    B_T(q+z/B)\asymp_D B,\qquad
     B_{tT}(q+z/B)\asymp_{D,t} B \quad(t>0).
$$
La segunda comparación es (654), con techo $C_D t^\Theta B$ si $t\ge1$. Extraemos un límite del campo como en 091 y simultáneamente $Q_T\to Q$ en $C^1_{\rm loc}$, con
$$
            Q(0)=Q'(0)=0,\qquad Q'(1)-Q'(-1)=1.
 \tag{820}
$$

Para $t>0,k>0$ fijos se tiene sobre cualquier compacto de destinos
$$
                P_t(x;y)\le V-k|x-y|\qquad(x\in\mathbb R)
 \tag{821}
$$
con $V$ de normas de todo orden. En efecto en las filas redondeadas $i\simeq Rx$, $j\simeq ctT+Ry$ usamos los precios $q'=q\pm k/B$. Los techos de (655) a precio $q'$ en unidades de $tT$ sirven uniformemente para todas las filas iniciales, pues la punta final se mueve en un compacto y la deriva de la característica es $tR Q_T'(\pm k)$. Al volver al centro $q$ se suma al premio en unidades de $B$
$$
                    tQ_T(\pm k)\mp k(y-x)+O(k/R).
$$
Se escoge el signo según $y-x$. El techo pasa al límite primero en compactos por (657) y después en toda la recta agotando los orígenes, con las mismas constantes. Para un solo $y$ las normas pueden tomarse uniformes en $y$ por estacionariedad espacial. En la diagonal hay piso con todos los momentos por (622). En particular (821) asegura máximos finitos que dependen continuamente del destino para datos continuos de crecimiento a lo sumo lineal, recortando los orígenes en cada compacto de destinos.

Supongamos por ahora (817) con el mismo $\chi$, a escala $R$, también a precio $p=q-u/B$ en lugar de $q$ para cada $u$ fijo. Ésta es la versión dada por (779). Anclando $h_0(0)=0$, se usa
$$
 \frac{h_j(tT)+qj-tTv(q)}B
   =\max_i\left\{\frac{h_i(0)+qi}B+
              \frac{H_{0,tT}(i,j)+q(j-i)-tTv(q)}B\right\}
$$
con el equilibrio a precio $p$. El primer perfil del lado derecho converge a $g_u$. El segundo campo converge al núcleo $P_t$, independiente por el uso de lecturas crudas antes de interpolar. Por (609) a precio $p$ con paso $1/B_{tT}(p)$ se recortan los orígenes para cualquier lista finita de destinos. En efecto respecto del eje de $p$ las desviaciones cuestan $O_{p_0}(B_{tT}(p)^2)$ en toda norma fija $p_0$ y el eje se ha desplazado $O_{t,u}(R)$. En compactos el máximo pasa al límite por continuidad y (657), y (821) permite quitar el recorte.

Los incrementos en la salida tienen la ley de los de entrada por estacionariedad del equilibrio y traslación. Una diferencia de redondeo de una fila desaparece por (607). La media de la lectura a $j=\lfloor ctT+Ry\rfloor$ es, por el flujo exacto de 007,
$$
          tQ_T(-u)+u(j-ctT)/R .
$$
Hay integrabilidad uniforme por (622) para el tránsito de precio $p$ y (607) para el desplazamiento del ancla a distancia $O_{t,u,y}(R)$. Obtenemos así
$$
       (P_t g_u)^\circ\ \stackrel{\rm ley}=\ g_u,\qquad
       M_t(u):=\mathbb E(P_t g_u)(0)=tQ(-u).
 \tag{822}
$$
En particular para la aplicación a BD se puede continuar directamente en §4.

## 3. Cómo basta una ley de equilibrio

Con sólo (817), §2 demuestra (822) a $u=0$. Para $t>0$ fijo escribimos $g=W_\chi$, $Y=P_t g$, $X(y)=Y(y)-g(y)$. Bajo la ley original consideramos dos densidades de esperanza uno
$$
  A_L(f)=\exp\{u[f(L)-f(-L)]/\chi-u^2 L/\chi\},
       \qquad f=g,\ Y .
$$
La primera conserva el núcleo independiente e inclina el browniano de entrada añadiendo $u d_L(x)$ con $d_L(x)=\max(-L,\min(x,L))$. La segunda inclina de la misma forma la ley de $Y^\circ$. Ambas afirmaciones se verifican en particiones finitas que incluyan $-L,0,L$, completando cuadrados en las densidades de los incrementos normales. La segunda emplea sólo la ley de $Y^\circ$.

Bajo la primera ley $X(\pm L)$ son ajustadas uniformemente en $L$. Para el piso de $X(y)$ se usa $P_t(y;y)$ y para el techo (821) con $k>|u|$, restando la deriva de Lipschitz $|u|$ y usando los incrementos estacionarios del browniano. El supremo de éstos con descuento lineal tiene todos los momentos, por ejemplo por la desigualdad maximal browniana en los intervalos diádicos. En $|X(\pm L)|\le D$ la razón $A_L(g)/A_L(Y)$ está acotada por $\exp(2|u|D/\chi)$. En consecuencia para toda prueba continua local $0\le F\le1$ de perfiles anclados,
$$
       \mathbb E F((P_tg_u)^\circ)
          \le e^{2|u|D/\chi}\mathbb E F(g_u)+\epsilon(D),
               \qquad \epsilon(D)\to0.
 \tag{823}
$$
Se compara primero la integral de $F(Y^\circ)$ bajo ambas densidades y después se manda $L\to\infty$. Bajo la primera ley se realiza $g+u d_L$ con una sola muestra y los máximos para los destinos del compacto acaban por coincidir con los de deriva plena por (821). Bajo la segunda basta la convergencia local de la deriva. El error $\epsilon(D)$ sólo usa las dos corrientes bajo la primera ley.

Los incrementos del perfil de la izquierda de (823) son estacionarios por traslación conjunta del núcleo y reanclaje del dato independiente. Reemplacemos $F$ en (823) por $|F_n-\mathbb E F(g_u)|$ donde $F_n$ es la media de $n$ copias de $F$ trasladadas y reancladas en intervalos disjuntos, incluyendo el punto de anclaje de cada copia. En el browniano son independientes y el lado derecho es $\le e^{2|u|D/\chi}/\sqrt n+\epsilon(D)$. Por Jensen el de la izquierda domina $|\mathbb E F((P_tg_u)^\circ)-\mathbb E F(g_u)|$. Tomando primero $n\to\infty$ y después $D\to\infty$ se obtiene la primera mitad de (822).

Por (658) e independencia en losas, $M_t(u)$ es aditiva en $t$. La altura en cero de la primera salida se saca del máximo siguiente, en el que sólo se requiere la ley reanclada e independencia del futuro. Para identificar la media, sea $F_t(u)=(P_t(u\,{\rm id}))(0)$. A $t\ge1$ y $|u|\le D$ tenemos
$$
             \|F_t(u)-tQ(-u)\|_p\le C_{p,D}t^\Theta .
$$
En efecto en la lectura discreta a $j=\lfloor ctT\rfloor$, el máximo con entrada $ui/R$ en unidades normalizadas es
$$
    \frac{W_{tT}(q-u/B;j)-tT v(q-u/B)}B
                  +tQ_T(-u)+u(j-ctT)/R ,
$$
con $W$ el máximo afín. El primer término tiene esas normas por (609), (620) y (654). El máximo converge en ley a $F_t(u)$ para cada $t,u$ fijo por la misma localización de §2 a precio $q-u/B$. Se pasa la cota por truncación.

Por independencia y convexidad del máximo se tiene $\mathbb E F_t(u)\le M_t(u)$. Para la cota opuesta,
$$
  M_t(u)\le\mathbb E\max_\pm F_t(u\pm t^{-1/2})
            +\mathbb E\sup_x\{W_\chi(x)-|x|/\sqrt t\}.
$$
El último término cuesta $C_\chi\sqrt t$ por escala. Como $Q$ es localmente Lipschitz y $\Theta<1/2$, resulta $|M_t(u)-tQ(-u)|\le C_u\sqrt t$ para $t\ge1$. Aplicado en los múltiplos enteros de cualquier duración positiva, por aditividad da la segunda mitad de (822).

## 4. Respuesta en losas cortas

Para $t=2^{-j}$, $j\ge0$, extraemos simultáneamente $\ell_t=\lim B_{tT}(q)/B$. Por (654) se tiene $\ell_1=1$, $0<\ell_t\le C t^\theta$. Definimos
$$
   K_t(x)=\ell_t^{-1}P_t(\ell_t^2x;0),\qquad
   \phi_t(z)=\mathbb E\sup_x\{K_t(x)+W_\chi(x)+zx\}.
$$
El núcleo $K_t$ es el límite de la sección en las unidades propias de $tT$, por los cocientes y (657). Por (655) anclado en el destino y (622), existen $k>0$ fijo y controles $V_t$ tales que
$$
    K_t(x)\le V_t-k|x|,\qquad
    \|V_t\|_p+\sum_{x\in\{-1,0,1\}}\|K_t(x)\|_p\le C_p .
 \tag{824}
$$
Las constantes son independientes del diádico. Se pasa primero en conjuntos finitos y se agota por un denso. Por escala browniana y (822),
$$
                     tQ(-u)=\ell_t\,\phi_t(\ell_t u).
 \tag{825}
$$
Probaremos
$$
       \|\phi_t\|_{C^3([-k/4,k/4])}\le C,
               \qquad \phi_t''(0)\ge c_0>0 .
 \tag{826}
$$

Para la primera cota reemplacemos $zx$ por $z d_L(x)$, $L\ge1$, y llamemos $\phi_{t,L}$ a la nueva función. Por (824), el piso en cero y la envolvente de crecimiento $3/4$ del browniano, todos los máximos en valor absoluto y todos los radios de ganadores están acotados por una variable de normas uniformes de todo orden para $|z|\le k/4$. En efecto los términos lineales dejan un descuento $\ge3k|x|/4$ y el coeficiente en la envolvente tiene todas las normas por suma diádica.

La función $\phi_{t,L}$ se obtiene multiplicando el máximo sin deriva por $A_L(W_\chi)$ de §3 a parámetro $z$ y tomando esperanza. Es suave a $L$ fijo por integrabilidad de la exponencial gaussiana y los momentos del máximo. Al comparar $L$ y $2L$ restamos antes de la multiplicación el máximo sin deriva sobre $[-L,L]$, de igual esperanza inclinada en ambas expresiones para todo $z$. En cada ley inclinada el resto se anula salvo probabilidad $\le C_r L^{-r}$ para todo $r$ y tiene todas las normas acotadas. Las primeras tres derivadas de la densidad, divididas por ella, son
$$
  N_L,\qquad N_L^2-2L/\chi,\qquad N_L^3-6LN_L/\chi,\qquad
  N_L=(W_\chi(L)-W_\chi(-L)-2zL)/\chi ,
$$
usando $2L$ en vez de $L$ en la segunda ley. Allí la normal correspondiente es centrada de varianza $4L/\chi$, y en la primera $N_L$ es de varianza $2L/\chi$. Por Hölder, $\|\phi_{t,2L}-\phi_{t,L}\|_{C^3}\le C_r L^{-r}$ para todo $r$. La suma diádica da la primera cota de (826), pues en $L=1$ las derivadas están acotadas y los valores convergen al máximo de deriva plena.

Para el piso, escribamos $g(x)=K_t(x)+W_\chi(x)$ y
$$
 J(s,w)=\sup_x\{g(x)+s d_1(x)+w(d_L(x)-d_1(x))\}.
$$
Ambos coeficientes son no decrecientes, así que
$$
               J(z,z)+J(0,0)\ge J(z,0)+J(0,z)
$$
para los dos signos de $z$. Se asigna al primer máximo de la izquierda el mayor de los dos ganadores de la derecha si $z\ge0$, y el menor si $z<0$. Sumando para los dos signos y usando convexidad de $J(0,\cdot)$, la diferencia segunda centrada de $\phi_{t,L}$ en cero domina la de $\phi_{t,1}$. Por tanto $\phi_t''(0)\ge\phi_{t,1}''(0)$ pasando primero a derivadas y luego al límite.

Para $N=(W_\chi(1)-W_\chi(-1))/2$, normal de varianza $\chi/2$, la covarianza con $W_\chi(x)$ es $(\chi/2)d_1(x)$. Escribimos $W_\chi=N d_1+W_*$ con $(W_*,K_t)$ independiente de $N$. Sea
$$
     F(w)=\sup_x\{K_t(x)+W_*(x)+w d_1(x)\}.
$$
Es convexa y de Lipschitz uno. Con probabilidad al menos $1/2$ uniforme se tiene $F(0)\le C_0$ y las dos ofertas de $x=\pm1$ en $w=0$ son $\ge-C_0$ por (824) y la envolvente browniana. En este suceso $F(\pm D)\ge D-C_0$, por lo que para $D>4C_0+1$ fijo la segunda derivada en sentido de medidas tiene masa al menos $2-4C_0/D>1$ en $[-D,D]$ por las pendientes secantes. En $\phi_{t,1}(z)=\mathbb E F(N+z)$ se integra esa medida contra la densidad normal para calcular la segunda derivada en cero. Esto se justifica por su masa total $\le2$ y convolución. El mínimo de la densidad en el intervalo es positivo y da el piso de (826).

## 5. Identificación de la tangente

En $t=1$ las ecuaciones (825) y (826) dan $Q\in C^3$ cerca de cero y $Q''(0)>0$. Para cada diádico se tiene $\phi_t(0)=\phi_t'(0)=0$ por (820), y
$$
       t Q''(0)=\ell_t^3\phi_t''(0),\qquad \ell_t^3\asymp t.
$$
Para $|u|\le D$ fijo tomamos $t$ suficientemente pequeño y aplicamos Taylor en (825) con resto uniforme por (826),
$$
          Q(-u)=\tfrac12 Q''(0)u^2+O_D(\ell_t^4/t).
$$
El error tiende a cero. Se obtiene una sola cuadrática en toda la recta y (820) fija $Q''(0)=1/2$. Toda extracción da la misma tangente. Esto prueba la primera parte de (818) y (819) en virtud de (822).

Para la segunda parte de (818), el cociente $\lambda=B_{tT}(q+z/B)/B$ satisface exactamente
$$
          t\lambda^{-2}
        \big[Q_T'(z+1/\lambda)-Q_T'(z-1/\lambda)\big]=1 .
$$
El lado izquierdo decrece con $\lambda$ y converge a $t/\lambda^3$ uniformemente para $\lambda,t$ en compactos positivos y $z$ acotado. Se encierran las raíces probando $(1\pm\epsilon)t^{1/3}$. Esto da el cociente anunciado. Las extracciones aplicadas a (779) muestran que (818) es uniforme en todo compacto interior de precios de BD. El resultado se refiere a la forma reescalada. El valor absoluto del factor $B/T^{1/3}$ exige aún un argumento como el de 108.

