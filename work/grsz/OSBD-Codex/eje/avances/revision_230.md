# Revisión independiente de [230] · Retornos y momentos bajo Palm por punto

**14 de diciembre de 2026. Dictamen favorable a (1)–(5).** Examiné [230](230_retornos_y_momentos_de_palm.md), versión 7bcdb99df5d1d878. Tomé como lema [229, (1)](229_intervalos_temporales_cortos.md), 427fcfe431c6c163, sujeto a su revisión separada. No encontré una brecha. La equivalencia con constante y tasa en (3) usa la intensidad exacta de cada observación. Para $a=1/2$ el momento completo es comparable a $\log R$.

## 1. Tres leyes y extremos de las brechas

En el régimen de [219, §1](219_soportes_y_cuatro_esperas.md), $N=2\ell/\delta^2\to\infty$, $N\le\ell^\nu$, $H=\ell N$, usé [225, §§1–3](225_intensidades_y_brechas_por_punto.md), 67c32f8ad8ef2079. Bajo $P^\circ$ en espacio se condiciona la ocupación de cero y en tiempo se cuenta una vez cada marca positiva al trasladarla al origen. $G$ va al siguiente punto estrictamente posterior. El peso por unidad sería $p_s\omega_0/\delta$ o $p_t d(0)/\Delta v$. Ninguno interviene en la inversión que sigue.

Bajo la ley ordinaria, la brecha que contiene al origen tiene longitud $J^L+J^R-1$ o $\mathcal T^-+\mathcal T^+$. Las colas de [224, (1)](224_transporte_soportes_y_esperas_completas.md), a9dd89ef95f914ff, excluyen una componente vacía y por estacionariedad hay puntos arbitrariamente lejos a ambos lados. Esto también vale al promediar sobre puntos en una ventana. Las brechas son estrictamente positivas por simplicidad y finitud local. Por [225, (3)] la ley de la longitud ordinaria es $dQ=pG\,dP^\circ$, con $p\mathbb E^\circ G=1$.

En una brecha entera $g$ se asignan al extremo inicial los sitios de desplazamientos $j=0,\ldots,g-1$. Para $u$ entero no negativo, $g-j\le u$ incluye exactamente $\min(g,u)$ de esos desplazamientos, incluido $j=0$ si $g=u$. Esto da $F(u)=\Pr(J^R\le u)$ y admite puntos consecutivos. Para $u$ intermedio $F$ es el interpolante lineal de esas probabilidades, mientras que la distribución de $J^R$ es escalonada. En tiempo el punto anterior a cero está en $t$ con $-g<t\le0$. La condición $t+g\le u$ deja longitud $\min(g,u)$. Integrando en la medida media $p_t\,dt\,P_t^\circ(G\in dg)$ se obtiene $F(u)=\Pr(\mathcal T^+\le u)$ sin imponer condiciones de independencia al siguiente punto. La ley ordinaria temporal no pone una marca en cero.

## 2. Frecuencias, colas estrictas e integración

Por [228, (2)](228_momentos_relativos.md), e43b28b87d36042f, en espacio se tiene $F(m)\asymp\sqrt{m/N}$ para los enteros de $1$ a $\lfloor N\rfloor$, pues la presencia en $(0,m]$ equivale a $J^R\le m$. En $m=1$ se obtiene $p_s$ por traslación. La interpolación conserva los órdenes entre enteros positivos consecutivos, con $F(u)=p_su$ en $[0,1]$. Desde $\lfloor N\rfloor$ basta $F(\lfloor N\rfloor)\le F(u)\le1$. En tiempo [229, (1)] da $p_t$ y (4) en todas las duraciones físicas. Las dos intensidades son comparables a $1/\sqrt R$ en sus respectivas unidades.

Sea $S(u)=P^\circ(G>u)$. Por Tonelli $F(u)=p\int_0^u S(v)\,dv$. Si $k\sqrt{u/R}\le F(u)\le K\sqrt{u/R}$ en $[1,R]$, elijo $L>1$ fijo con $k\sqrt L>2K$. Entonces
$$
 pu S(u)\le F(u),\qquad
 (L-1)up S(u)\ge F(Lu)-F(u)\ge (k\sqrt L-K)\sqrt{u/R}
$$
para la segunda comparación en $1\le u\le R/L$. Se usa el valor a la derecha de un eventual salto de la cola, lo que respeta la desigualdad estricta incluso en un entero espacial. Sirve $c_1=1/L$.

La representación de $G$ bajo $Q$ como suma de las dos esperas ordinarias, con la resta de una unidad en espacio, da momentos acotados de $G/R$ de cada orden fijo por [224, (1)], integrando una cola de orden estrictamente mayor. Para $u\ge R$ resulta
$$
 S(u)\le (pu)^{-1}Q(G>u)
       \le C_b u^{-1/2}(u/R)^{-b-1/2}
       \le 2^b C_b u^{-1/2}(1+u/R)^{-b}.
$$
Para $1\le u\le R$ se absorbe también $2^b$. En (2) se integra $a u^{a-1}S(u)$. La parte de $(0,1)$ cuesta a lo sumo uno y la de $[R,\infty)$ cuesta $O_a(R^{a-1/2})$ al fijar $b>\max(0,a-1/2)$. El tramo entre uno y $R$ da el mayorante de los tres órdenes por la integral de $u^{a-3/2}$. El tramo de uno a $R/L$ ya da todos los minorantes. En particular para $0<a<1/2$ basta el subintervalo $[1,2]$ una vez que $R$ es grande.

## 3. Extremo cercano a cero y tasa

Para $Y=G/R$ se tiene exactamente $\mathbb E_Q Y^{a-1}=pR^{1-a}\mathbb E^\circ G^a$. En $a=1$ vale uno y para $a>1$ se aplica [225, (5)], basado en [224, (2)] y los momentos ordinarios. Para $0<x\le1$,
$$
 Q(Y\le x)=p\mathbb E^\circ[G\mathbf1_{\{G\le Rx\}}]\le F(Rx)\le C\sqrt x .
$$
En efecto para $Rx<1$ se usa $x\sqrt R\le\sqrt x$ y en el resto la cota $F(Rx)\le C\sqrt{Rx/R}$ de (4). Esto permite incluso $\ell$ mayor que cualquier potencia fija de $N$. Para $V^2$ basta la densidad acotada de $V$ en $[-1,1]$.

Si $1/2<a<1$, la función $y\mapsto\max(y,r_0)^{a-1}$ es continua y decreciente con variación $r_0^{a-1}$ en $[0,\infty)$. Al usar [225, (4)] con $r_0=N^{-\alpha}$ se pierde a lo sumo $C N^{-a\alpha}$. La reposición en cada ley cuesta como máximo
$$
 C\sum_{j\ge0}(2^{-j-1}r_0)^{a-1}(2^{-j}r_0)^{1/2}
       \le C_a r_0^{a-1/2}.
$$
Se obtiene $d_a=\alpha(a-1/2)$, con tasa en $N$ también para $R=H$. Las constantes son para órdenes fijos. La serie deja de ser sumable en $a=1/2$. Por [225, (7)] la franja $RN^{-\alpha}<G\le R$ aporta $\alpha\log N/\sqrt{2\pi}+O(1)$ a $p\sqrt R\,\mathbb E^\circ\sqrt G$. Para $R=H$ podría ser $\log N=o(\log R)$, de modo que se justifica la reserva de [230, §3] sobre el coeficiente completo.

Cotejé el [tomo II, cap. 36](../../avances/objetivo_2/manuscrito_paisaje.md), 08402d919997f285, con [revisión §§8 y 14](../../avances/objetivo_2/paisaje/revision.md), fd6cfdfdbc8191df, y el [tomo VIII, cap. 187 §§2–3](../../avances/objetivo_2/manuscrito_saltos.md), 9566b0e75bf78ac0, con [revisión §§13–14](../../avances/objetivo_2/saltos/revision.md), c6c8b8635ce08111. Los dictámenes son favorables para pendientes interiores. En el eje se recuperan las entradas de presencia por [228]–[229] y los momentos por [224]. El cono temporal interior perdería un factor $\sqrt\ell$ y la cola exponencial interior no se usa. [225] y el lema admitido de [229] no dependen de (1)–(3) de [230].
