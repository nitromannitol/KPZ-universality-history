# Tasa de distribución con una punta fija

**13 de diciembre de 2026.** Sustituimos sucesivamente franjas, dejando hasta la última comparación una banda browniana que llega a una punta fija. La longitud de esta banda se divide por dos en cada paso. Trabajamos en sus unidades para aplicar [73, (3)] sin una pérdida de potencia en la distancia entre leyes.

## 1. Enunciados

Fijemos $\nu\ge1$ y $0<\gamma<1/2$. Si $1\le k\le\ell^\nu$, $\ell=t/k$ suficientemente grande, para la altura de OSBD con $S\le G\le F$ y $Z$ de ley GUE de Tracy–Widom,
$$
  \sup_{z\in\mathbb R}
    \left|\Pr\!\left\{\frac{h_G(t,k)-k g(\ell)}{\sqrt\ell\,k^{1/3}}
                          \le z\right\}-\Pr\{Z\le z\}\right|
                   \le C_{\nu,\gamma}(\ell^{-\gamma}+k^{-2/3}).
                                                                    \tag{1}
$$
Se permite selección medible del perfil según los relojes y el valor crudo $-\infty$ en inviabilidad. Con piso cero en crudo para la altura, si $X_G$ es la variable normalizada de [66, §1] con $d=k$ y $\lambda=\ell$, se tiene para todo $p\ge1$ fijo
$$
 \begin{split}
   W_p^p(\operatorname{Ley}(X_G),\operatorname{Ley}(Z))
   +\sum_{\pm}|\mathbb E(\pm X_G)_+^p-\mathbb E(\pm Z)_+^p|
              \le C_{\nu,\gamma,p}(\ell^{-\gamma}+k^{-2/3}).
 \end{split}                                                       \tag{2}
$$
En particular si $k=t^{a+o(1)}$ con $0<a<1$ fijo, los errores de (1) y (2) son $O(t^{-\delta})$ para todo
$$
                  0<\delta<\min\{(1-a)/2,\ 2a/3\}.
$$
Se toma primero $\nu>a/(1-a)$ al menos uno y luego $\gamma$ cercano a $1/2$.

Más generalmente, en [66, §2] sea $m$ la altura que allí se llama $d$ y supongamos que una de las dos puntas es fija. Se conserva la definición de $M_Q,M_P$ y el mismo rango de $m$, con $m\ge m_R$ suficientemente grande según $R$ salvo en el par $(0,0)$ donde $m\ge1$. Una punta fija significa que uno de los dos perfiles de prueba vale $-\infty$ fuera de un solo punto. Entonces
$$
    \sup_z|\Pr(M_Q\le z)-\Pr(M_P\le z)|
                          \le C_{\nu,\gamma,R,B}\ell^{-\gamma}.  \tag{3}
$$
Se incluyen el piso cero y la versión cruda, las perturbaciones de tiempos de módulo $\le B\log(2+\ell)$ y todas las selecciones de [66, §2]. La constante es uniforme en los perfiles de prueba deterministas y los umbrales. Se puede condicionar en datos externos que mantengan las leyes de los procesos. También vale (3) para visitas completas y para el libre de Poisson sin perturbaciones, usando para el libre $a,b$ en vez de $g,b_\lambda$. Para pruebas en que ambas puntas varían arbitrariamente, [72, §1] da el exponente $\gamma/2$. La condición de punta fija en (3) se impone en el máximo que se prueba y no a cada trayectoria por separado.

## 2. Comparaciones en unidades de una banda

Usamos primero como ley real cruda una de las dos de Poisson de [74, §1], con su centro correspondiente. Mantenemos $\lambda/\ell\in[0.95,1.05]$. Escribimos $s_j=\sqrt\lambda j^{1/3}$ y $w_j=2\lambda j^{2/3}$. En altura $j$ denotemos por $Q_j$ el núcleo en $(w_j x,j\lambda+w_j y)$ centrado como en [74, §1], dividido por $s_j$, con piso cero antes de centrar. Se admiten traslaciones temporales deterministas. La referencia en las mismas unidades, con su centro, es $P_j$ de [28, (1)].

Fijemos un entero $J\ge2$ tan grande que
$$
          \gamma_J=1/2-(1/4+1/2000)/J>\gamma .
$$
Usamos [72, §§2–5] para alturas de observación hasta $\ell^\nu$, incluidos los aumentos de grado al tomar [60, (1)] y [67, (4)]. En particular $m_b=\lfloor\ell^{1/(20J)}\rfloor$, $p_0=10^6J$ es el exponente de [72, (4)] y $R_e=\ell^{1/(10000J)}$. Fijemos
$$
 \kappa=1/(30J),\qquad 0<\eta<\kappa/100,\qquad
  9\eta<1/(10000J),\qquad
      10(p_0+2)\eta<\gamma_J-\gamma .
$$
En cualquier intervalo centrado en cero de longitud $1\le R'\le R_e$, para $m_b/3\le j\le\ell^\nu$, por [55, (1)] en la versión de [72],
$$
       \|\operatorname{Ley}(Q_j)-\operatorname{Ley}(P_j)\|_{\rm max}
                            \le C\ell^{-\gamma_J}(R')^{p_0}.     \tag{4}
$$
En efecto $m_b/3>m_0$ al crecer $\ell$. El cambio de centro desde los dos coeficientes de [55] cuesta $\le C\ell^{-\gamma_J}(1+R')$ en la norma uniforme por [72, §5]. El cambio de piso desde el negativo cuesta menos que cualquier potencia inversa fijada en esperanza de la misma norma por [44, §2], ya que $R' j^{-1/3}=o(1)$. Las dos operaciones se pagan directamente por Lipschitz en la prueba de [29, (1)].

Para $1\le j\le m_b$ y una ventana de longitud $1\le R'\le R_e$ centrada en cero, restringida a los pares de duración entre $j\lambda/2$ y $2j\lambda$, tenemos en un acoplamiento, con fallo $O_A(\ell^{-A})$,
$$
          \sup |Q_j-P_j|\le C_A \ell^{-\gamma_J}(1+R') .         \tag{5}
$$
En efecto [71, (4)–(5)] cuesta a lo sumo $C_A\ell^{-1/2+1/(12J)}\log^{11}(2+\ell)$, absorbido por la cota indicada. Se suma el mismo cambio de centro de [72, §5] porque hasta $m_b$ los coeficientes son los brownianos en la inducción. El acoplamiento se puede tomar independiente de los procesos de las demás bandas.
## 3. Sustitución hasta la base

Por traslación diagonal fijamos la salida en $m\lambda$ y tomamos entradas $u=w_m x$ con $|x|\le R_0=2R$, sumando al valor **antes** de dividir por $s_m$ el término $s_m f(x)$, con $f$ semicontinua superior de máximo real. El valor finito del otro perfil se puede incluir en $f$. Para el caso inverso se invierten tiempo y orden de las filas de los dos núcleos puros. Este paso es para las visitas y el libre, antes de incorporar los perfiles de OSBD.

Si $m\le m_b$ aplicamos (5) en el compacto fijo de las puntas consideradas, o en el punto. Por [63, (1)] la referencia maximizada tiene densidad acotada uniformemente según $R$. En los tamaños menores del dominio puntual basta la proyección gaussiana de [66, §3]. Por tanto los valores de las funciones de distribución difieren en $O(\ell^{-\gamma_J})$, pagando además el fallo de potencia arbitraria. En esta prueba y las que siguen, si $|X-Y|\le h$ salvo fallo de probabilidad $p_1$ y $Y$ tiene densidad $\le D$, la diferencia uniforme es $\le p_1+D h$ por inclusión de sucesos.

Para $m>m_b$ consideremos, para cada $l$ entre cero y $m$, el máximo $M(l)$ con las primeras $m-l$ filas de ley real y las últimas $l$ brownianas. Las familias son independientes y se usan los centros de [74, §1] para cada parte, con $\lambda$ y los apoyos fijos. Se maximiza la suma de las partes crudas centradas y $s_m f(x)$ en $x$ y en el tiempo de corte entre $u$ y $m\lambda$. Se divide el resultado por $s_m$. Las partes vacías sólo identifican las puntas a sus lados. Se admite $-\infty$ si no hay trayectoria. Así $M(m)$ es el máximo browniano que buscamos y $M(0)$ el de la ley real sin piso. El uso de distintos centros en las dos piezas no pretende que la ley de la suma sea estacionaria en $l$.

Comenzamos en $l=m$. Mientras $l>m_b$ tomamos
$$
                  n=m-l,\qquad d=\lfloor l/2\rfloor,\qquad q=l-d
$$
y comparamos $M(l)$ con $M(d)$, procediendo después con $l=d$. Tenemos $d\ge m_b/3\ge\ell^\kappa$, $d\le q\le2d$ y $n=0$ o $n\ge l$. En ambas leyes escribimos la composición con tres bandas de alturas $n,q,d$. El corte $t_1$ entre la primera y la segunda y el $t_2$ entre la segunda y la tercera se restringen a
$$
             t_1=n\lambda+w_q z_1,\qquad
             t_2=(n+q)\lambda+w_q z_2,\qquad
                 |z_1|,|z_2|\le U=\ell^{8\eta} .
$$
Por [74, (8)] el máximo restringido da el mismo valor que el completo salvo fallo de potencia arbitraria. Si $n=0$, $t_1=u$ siempre cae en la ventana. De otro modo cada duración del prefijo es comparable con $n\lambda$ porque $m\le2n$ y $U q^{-1/3}=o(1)$. Las otras dos duraciones son también comparables con las nominales. Usamos entonces piso cero en cada pieza real por [44, §2] pagando un fallo de potencia arbitraria. Desde aquí trabajamos con las leyes **sin condicionar** de estas piezas restringidas.

Antes de la división por $s_m$ dividamos en cambio por $s_q$, ajustando el umbral por $s_m/s_q$. La primera pieza maximizada con $s_m f$ da un perfil $F$ semicontinuo superior en $z_1$ de máximo real, independiente de las otras. Para $n=0$ es $s_m f(w_q z_1/w_m)/s_q$, extendido por $-\infty$ fuera de su intervalo. La última pieza da
$$
             H_0(z_2)=\frac{s_d}{s_q}
                     P_d\big((q/d)^{2/3}z_2,0\big).
$$
Por [73, (1)] su ley satisface la hipótesis de [73, (3)] con $D\le C U$ porque $2^{2/3}U+1\le d^{1/3}/8$ para $\ell$ grande. La pieza intermedia tiene ley $P_q$ o $Q_q$. En particular el cambio de pendiente lineal al variar el corte ya está incluido en cada núcleo y no hay que desplazar aleatoriamente $H_0$. Usando (4) con $R'=2U\le R_e$ y después [73, (3)], obtenemos
$$
 \sup_z|\Pr(M(l)\le z)-\Pr(M(d)\le z)|
              \le C\ell^{-\gamma_J} U^{p_0+1}+O_A(\ell^{-A}).   \tag{6}
$$
El umbral puede ser arbitrario tras el cambio de unidades, por lo que no aparece la razón $s_m/s_q$ en esta cota.
## 4. Última banda y transferencia

Al detener la serie se tiene $m_b/3\le l\le m_b$ y $m-l\ge l$. Para comparar $M(l)$ con $M(0)$ conservamos un mismo prefijo y restringimos el corte a $(m-l)\lambda+w_l z_1$ con $|z_1|\le U$. Sirve [74, (7)] en ambos casos, pues el segundo admite la composición con dos bandas reales del mismo tipo. Los pisos de las piezas se cambian como en §3. Dividimos ahora por $s_l$ y acoplamos las dos opciones de última banda por (5), independientemente del prefijo. Al maximizar con el perfil producido por éste, la diferencia en valor es a lo sumo $C_A\ell^{-\gamma_J}U$ salvo fallo de potencia arbitraria. El valor con última banda browniana tiene densidad $\le C U$ por [73, (4)] condicionalmente al prefijo. Luego el costo en funciones de distribución es
$$
                     C_A\ell^{-\gamma_J} U^2+O_A(\ell^{-A}) .
$$
No se impone independencia entre la diferencia acoplada y el valor con última banda browniana.

Hay $O_\nu(\log(2+\ell))$ comparaciones en (6). La condición $10(p_0+2)\eta<\gamma_J-\gamma$ absorbe el costo de todas ellas y de la última en $O(\ell^{-\gamma})$. Se obtiene (3) para los núcleos puros, también con el piso cero por viabilidad simultánea. El enunciado para OSBD se deduce de [61, (1)] como en [66, §3]. En la ventana fija de los datos originales la diferencia con las visitas es a lo sumo $C_A\log(2+\ell)/s_m$ en norma uniforme salvo fallo de potencia arbitraria, con todas las selecciones admitidas. Se trasladan los dos umbrales y se usa la densidad acotada de la referencia maximizada por [63, (1)] o la proyección en tamaños chicos. Así se paga $O(\ell^{-\gamma})$ también en este último paso. La identidad por inversión que usamos para los núcleos de visitas con puntas cerradas no se requiere para el perfil de OSBD.

## 5. Ley puntual y centros

Aplicando (3) en el punto y [65, (1)] obtenemos (1). Para (2) basta el argumento de cuantiles de [66, §4]. En detalle, para $Y_k=P_k(0,0)$ usamos (3) con $\gamma<\gamma'<1/2$ y momentos de todos los órdenes de $X_G,Y_k$ uniformes por [66, §4]. Para las funciones de distribución $F_X,F_Y$ resulta
$$
   \int_{\mathbb R}|v|^{p-1}|F_X(v)-F_Y(v)|\,dv
          \le C\ell^{p\beta-\gamma'}+C_h\ell^{(p-h)\beta}
          =O(\ell^{-\gamma}),
$$
cortando en $\ell^\beta$ con $0<p\beta<\gamma'-\gamma$ y $h>p+\gamma/\beta$. La misma integral entre $Y_k,Z$ es $O(k^{-2/3})$ por [65, (1)]. La suma de ambas controla el costo en (2) por [66, §4] e integración de las dos colas.

Para OSBD y las visitas se pueden usar los centros de medias del plano de [66, §5] en (1)–(3), por [72, §5] y el mismo cambio de umbrales. Para el libre en (3) se conservan $a,b$, o se usan las medias de la propia ley libre por [67, (4)–(5)] y [72, §5]. En (2) el cambio determinista es $O(\ell^{-\gamma})$ en la variable normalizada y se usan momentos de orden superior para las dos potencias. Reemplazar en el centro de una sola caja la media $m_k$ de la referencia por $\mathbb E Z$ mantiene (1)–(2) por [65, (1)] y la densidad acotada de $Z$. Los errores en (1)–(3) son de leyes de valores escalares. No dan una tasa del error uniforme entre todo el campo y el paisaje en un acoplamiento.
