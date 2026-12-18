# Revisión independiente de [300] · Retorno uniforme y derivada del núcleo alto

**15 de diciembre de 2026 UTC. Dictamen favorable a (1)–(7).** Revisé [300](300_retorno_uniforme_desde_cualquier_longitud_de_cola.md), SHA-256 3b962bc9fdf0ccb363595a773fbbac465c647c8fdd6ee707d8ffad65bbfbb514. No encontré una brecha. La dependencia lineal del §3 se conserva en las dos alternativas del conteo. La expansión (7) vale por la derecha en la norma de filas ponderadas con suma de valores absolutos, incluso tomando el supremo sobre todo el estado inicial.

Usé las reglas y la transformación de [294, §2](294_estados_en_el_corte_y_leyes_separadas_de_los_signos.md), 86ac90d916ae0b6e, la parte combinatoria de [69, §2](69_bordes_colas_superiores.md), ebda35bf0b91e533, la reflexión y el cociente $S$ de [297, §3](297_puentes_entre_los_ejes_de_la_pareja.md), debf8022a71c7599, el argumento del sufijo de [295, §3](295_retorno_con_una_cola_vacia_en_el_vertice.md), dec58afa9c8645c6, y las definiciones de [299, §§2–4](299_excursiones_bajas_y_defectos_en_cada_cara.md), 705084350ae9db72. Los códigos breves son prefijos SHA-256. En todo el dictamen $\mu=1+x$, $0\le x\le1$, $q=1/\mu$.

## 1. Inversión y restricción a las últimas letras

Antes de matar la trayectoria, el número de servicios $E$ que excedieron la cola hasta $u$ es $\max_{v\le u}(E(v)-N(v)-m)_+$. Sumándolo a $N(u)$ se obtiene la pérdida en $j$, igual a $\max(N(u),L_{E,N}(u)-m)$. Además $i+j=m+P-E$. Para $c=P(t)$,
$$
 \begin{aligned}
 L_{N,P}(t)-c &= \max_{u\le t}(N(u)-P(u)),\\
 L_{E,N,P}(t)-c &= \max_{u\le t}(L_{E,N}(u)-P(u)).
 \end{aligned}
$$
Se admiten bloques vacíos. Así la primera diferencia debe ser cero y la segunda estar en $[0,m]$. Estas dos condiciones bastan para la supervivencia en todos los prefijos.

Invertir el orden temporal y el del alfabeto preserva las longitudes consideradas. En $P,N,E$ la restricción a los dos primeros símbolos permite aplicar directamente [69, §2]. Las formas son $(c),(c,w),(c+a,b,h)$ y el dominio de [300, §1] es exactamente el de entrelazamiento con $a\le m$. Para la restricción a $N,E$ hace falta además la justificación de [300]. Verifiqué ambos movimientos locales. En el primero, sustituir $X,Z$ por $X,Y$ disminuye el extremo derecho. En el segundo, sustituir $X,Z$ por $Y,Z$ aumenta el izquierdo. Se conservan las compatibilidades externas y en el sentido inverso todos los pares crecientes siguen disponibles. Al borrar una sección inferior del alfabeto, si desaparece alguna letra desaparece $X$ y el orden de las demás coincide. Esto cubre también las igualdades permitidas de letras. Para $uZvX$ el desplazamiento de $X$ sobre $v$ usa el símbolo precedente, al menos $Z>X$, hasta llegar a $uZXv$. Desplazar $Z$ hacia la izquierda usa primero $X$ y después las letras sucesivas de $u$ como apoyo, todas $\le X$. Iterando sobre las filas queda la lectura de abajo hacia arriba.

Tras borrar $P$ se lee $E^hN^wE^{b-w+a}$, cuya longitud máxima creciente en sentido débil es $\max(h,w)+b-w+a=b+a$. Así $L_{E,N}(t)=a+b$ en la palabra directa. Los totales reales de $P,N,E$ son $c,w,a+b+h-w$, respectivamente. La reflexión y la suma de coordenadas dan las dos igualdades de (1). Cada cadena de formas determina un único tableau de inserción y todos los registros de su forma final son admisibles. Poniendo $u=c+a$ y $R=u+b+h$, el número de registros es
$$
 \frac{R!(u-b+1)(u-h+2)(b-h+1)}{(u+2)!(b+1)!h!}.
$$
El peso por palabra lleva $\mu^{u+b+h-w}$, con lo que al extraer las masas de (1) queda $\mu^{h-w}=q^{w-h}$ junto a $S(a+\beta,b,h)$. Para $i=l=0$ se fuerza $a=m$, $\beta=0$, $h=w$, como en [297, (4)]. Para $m=0$ se fuerza $a=0$, $\beta=l$, $i=w-h$, como en [295, (3)].

Como controles finitos, comparé en memoria la restricción a $N,E$ antes y después de leer por filas para las 265 720 palabras de longitud hasta 11. En las 76 362 que cumplen $L_{N,P}=P$ comprobé además la fórmula $a+b$. En un cálculo separado propagué las multiplicidades de los pasos vivos por $(P,E,N,i,j)$ y cotejé con la suma de las dimensiones anteriores. Coincidieron todas las 136 005 celdas positivas a longitud hasta 32 para $m=0,\ldots,32,100,10^6$, con 15 379 201 180 350 093 palabras contadas con multiplicidad de estado inicial. La identidad general proviene de la biyección.

## 2. Pérdidas en el nivel y en el estado inicial

Pongo $T=\sqrt t$, $\lambda=1+m$, $A=1+a+\beta$, $B=1+D$ y $U=T+|b-\mu t|$. En este apartado las esperanzas usan $b,h$ independientes de leyes Poisson de medias $\mu t,t$, con las restricciones indicadas. En $b\ge t/2$ se tiene $S\le CT^{-6}A(A+B)B$. Para $p_a=p_{\mu t}(b+\beta+a)$ se cumplen uniformemente en $\beta$
$$
 \sup_{a\ge0} A^j p_a\le C U^j/T\quad(j=0,1),\qquad
 \sum_{a\ge0} A^j p_a\le C U^j\quad(j=0,1,2).
$$
En efecto $A\le1+|b+\beta+a-\mu t|+|b-\mu t|$. Para el supremo bastan la cota local y la del primer desvío multiplicado por la masa, y para la suma se extiende el índice trasladado a toda la ley de Poisson. En $b<t/2$ basta $S\le1$ y $(1+i)/\lambda\le1+b$. A cada $\beta$ hay a lo sumo $b+1$ opciones en la primera alternativa y en la segunda se suma $p_a$ por uno. El costo es $C(1+t)^2e^{-dt}$ por $\beta$.

Para $r=l-\beta$ hay que tener $0\le r\le m$. En la primera alternativa $a=m-r$ e $i=w-h\le D-r$. Su costo por $\beta$ con $i\le s$ está acotado por
$$
 C T^{-7}(1+l/\lambda)
 \mathbb E\left[{\bf1}_{D\ge r}(U+B)B
      \sum_{i=0}^{\min(s,D)}(1+i)q^i\right].
$$
Sin la suma en $i$ la esperanza cuesta $CT^2(1+z)^2$, $z=xT$. Para la segunda alternativa $w=b-r$, $a=m+D-2r-i$, de modo que hay a lo sumo $1+s$ opciones de $a$. Con $1+i\le1+s$, $A/\lambda\le1+l/\lambda$ y $q^{D-r}\le1$ queda la misma cota parcial, sustituyendo la suma interior por $(1+s)^2$. Resulta el orden $T^{-5}(1+s)^2(1+z^2)$ salvo los factores de nivel. Para todos los $i$ de la primera alternativa, si $z\le1$ se usa $B^2$ en la suma y la esperanza cuesta $CT^4$. Si $z>1$ se usa $(1-q)^{-2}\le4/x^2$ y se obtiene otra vez $CT^4$.

En la segunda alternativa escribo $W={\bf1}_{D\ge r}q^{D-r}$, tomado cero fuera del dominio. La cota $\mathbb E W(U+B)^v\le C T^v$ para $0\le v\le4$ vale cuando $l\le T$. En efecto si $r\ge xt/4$ se tiene $z\le4r/T\le4$. Si $r<xt/4$, en $D\ge xt/2$ se gana $e^{-z^2/8}$ por $\log(1+x)\ge x/2$. En $D<xt/2$ una de las dos cuentas se desvía al menos $xt/4$ en el sentido desfavorable, de probabilidad $\le Ce^{-dz^2}$. Cauchy–Schwarz y momentos bastan. Para $l>T$ se admite un factor polinómico en $1+l$ por el primer caso.

* Si $m>T$, al sumar en $a$ el costo para todos los $i$ a cada $\beta$ es a lo sumo $CT^{-6}\mathbb E W(1+B/T)(U+B)^3$, de orden $T^{-3}$ cuando $l\le T$.
* Si $m\le T$, usamos $A\le\lambda(1+l/\lambda)$, $A+B\le2T+l+B$, $p_a\le C/T$ y $(1+i)/\lambda\le1+B/\lambda$. Al sumar las $\le\lambda$ opciones queda, para $l\le T$,
$$
 CT^{-7}\lambda^2(1+l/\lambda) T^2(1+T/\lambda)
 \le C T^{-3}(1+l/\lambda).
$$

Para $l>T$ los mismos pasos admiten pérdidas polinómicas. Para $l\le T$ se cuentan sólo $1+\min(m,l)$ valores de $\beta$ y se usa $(1+\min(m,l))(1+l/\lambda)\le2(1+l)$. Esto prueba el refinamiento requerido. Una cota por $1+l$ para cada $\beta$ antes de contar sus opciones habría cobrado dos veces el nivel.

## 3. Ley en el corte del sufijo

Con $s=\min(t^{1/4},x^{-1/2})$ y $x^{-1/2}=+\infty$ si $x=0$, la contribución de $i(t)\le\lceil12s\rceil$ usa $s^2(t^{-1}+x^2)\le t^{-1/2}+x$. Para $t\ge4$ pongo $u=t-s\ge t/2$. Si $\nu_{a,b}$ es la ley condicional de $y(u)$ dadas las primeras dos coordenadas $a,b$ y la supervivencia, la probabilidad transformada de un evento del estado de corte y del sufijo es
$$
 \sum_{a,b\ge0}\frac{d_u^{(m)}(a,b)}{1+m}
 \int\nu_{a,b}(dy)\,
 \mathbb E^{\rm ord}_{a,b,y}
 \left[{\bf1}_{\rm vivo}{\bf1}_{\rm evento} H_q(i(t),j(t))\right].
$$
La densidad en el corte se cancela. No se requiere independencia de $y(u)$ respecto de $a,b$. Para $M=P_s+E_s+N_s>10s$ en el sufijo, usamos $b\le k+M$ y $1+i(t)\le(1+a)(1+M)$. Por (2) el costo es $C(1+k)^Ct^{-3/2}$ por un momento polinómico de $1+M$ restringido a esa cola, acotado por $Ce^{-ds}$ pues la media ordinaria es $\le5s$.

En el resto $i(t)>12s$ implica $i>0$ en todo el sufijo y $a\ge i(t)/6$. Al fijar $j(t)=l$ hay un solo $b=l+N_s-P_s$. La supervivencia y el vaciado final de $y$ obligan a $P_v\le N_v+l$ y $N'_v\le P_v$ en todos los sufijos de duración $v\le s$. Estas condiciones ya permiten integrar $\nu_{a,b}$ por uno. Para aplicar §3 se conserva todavía $M\le10s$. Si $k+10t^{1/4}>\sqrt{u}$, entonces $t\le C(1+k)^2$ y la cota uno basta en (6) con un polinomio suficientemente grande. De otro modo $b\le\sqrt u$. Aplicado el factor lineal $1+b\le1+l+|N_s-P_s|$ se puede quitar el recorte de $M$.

En la ley ordinaria restante las probabilidades de las dos barreras dadas las marcas de $P$ tienen monotonías opuestas y usan $N,N'$ independientes. La desigualdad de producto se aplica al evento sin el factor lineal, por incrementos en una malla y luego por densidad. Comparando $P$ con tasa uno y usando reflexión, las dos probabilidades marginales son a lo sumo $C(1+l)/\sqrt{s}$ y $C/\sqrt s+xs$, respectivamente. Se tiene $xs\le1/s$. La cuarta norma del factor lineal es $\le C(1+l)\sqrt s$. Hölder da $C(1+l)^{7/4}s^{-1/4}$. Tras sumar en $l$ resulta (6), con $s^{-1/4}=\max(t^{-1/16},x^{1/8})$, uniformemente en las dos colas iniciales.

## 4. Convergencia de (7) en norma

Al trasladar la barrera alta a cero, la fila ponderada de $K$ es exactamente la probabilidad transformada de (6) a $k=0$, porque $H_q(i,0)=1+i=h(i,y)$ y el origen figura una sola vez en $\mathcal S$. La trayectoria puede salir de $\mathcal S$ en los tiempos intermedios. La traslación se hace sobre el núcleo ordinario. El peso $h$ es independiente de $x$.

Para detallar la diferenciación uniforme, cada palabra de las cuatro letras de longitud $r$ da una matriz fija con a lo sumo una entrada uno por fila, de norma $\le1+r$. Su coeficiente es $e^{-(2\mu+2)t}t^r\mu^a/r!$ con $a$ el total de $P,E$. En $0\le t\le R$ la suma de las normas a longitud $r$, incluso para las dos derivadas, se domina por $C_R(1+r)^3(8R)^r/r!$. Esto da continuidad en norma y justifica integrar en compactos en el espacio completo de matrices con esa norma, isométrico tras cambiar pesos a $\ell^\infty(\mathcal S,\ell^1(\mathcal S))$.

A tiempo fijo las dos derivadas de la masa llevan los factores
$$
 D_1=a/\mu-2t,\qquad D_2=D_1^2-a/\mu^2 .
$$
Sea $F$ el evento de retorno alto con extremo en $\mathcal S$ y $J=h(z')/h(z)$ en ese evento. Tras tomar valores absolutos antes de agrupar por destino, la norma de una fila derivada de orden $b=1,2$ está acotada por
$$
 (\mathbb E^{\rm ord} {\bf1}_F J)^{1-1/p}
 \left(\mathbb E^{\rm ord}(1+N(t))|D_b|^p\right)^{1/p}.
$$
Se usó Hölder para la medida ponderada y $J\le1+N(t)$. La esperanza dentro del segundo paréntesis cuesta $C_p t^{bp/2+1}$ para $t\ge1$ por independencia ordinaria de $a,N(t)$. Para $x\sqrt t\le1$ el primer paréntesis cuesta $Ct^{-25/16}$. A $p=256$ el exponente total es $b/2-6359/4096\le b/2-49/32$.

La cola de la integral de la primera derivada a cero queda dominada por $Ct^{-33/32}$ en el integrando. Para $0<x\le1$ fijo, poniendo $A=x^{-2}$, el resto integrado de Taylor hasta $A$ es $\le Cx^2(1+A^{15/32})$ por la cota de la segunda derivada sobre $0\le x'\le x$. Después de $A$ las integrales de $K(t,x)$ y $K(t,0)$ suman en norma a lo sumo $C(A^{-9/16}+x^{1/8}A^{-1/2})$, y la de $x\partial_x K(t,0)$ cuesta $CxA^{-1/32}$. Son cotas de órdenes $x^{17/16}$, $x^{9/8}$ y $x^{17/16}$ respectivamente. Esto da (7) con convergencia absoluta de la integral de la derivada en norma. La restricción a filas y columnas de cualquier bloque conserva la estimación con los pesos de partida y llegada correspondientes. La conclusión se refiere al operador alto con peso $h$. Una suma posterior sobre todos los estados iniciales con pesos que dependan de $x$ requiere su propio control.
