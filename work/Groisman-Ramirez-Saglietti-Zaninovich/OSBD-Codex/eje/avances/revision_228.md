# Revisión independiente de [228] · Momentos relativos en espacio y tiempo

**14 de diciembre de 2026. Dictamen favorable a (1)–(4).** Revisé [228](228_momentos_relativos.md), versión e43b28b87d36042f. Tomé como lema [227, (1)](227_bloque_corto_en_el_eje.md), db5e91ab9f4a92f9, con [dictamen favorable separado](revision_227.md). Confirmé el mismo enunciado en cf15b28e0d68f1c8. No encontré una brecha en los signos, los tamaños acotados ni la conservación del factor $\sqrt{m/N}$. La cota de (1) es de intersección en la ley ordinaria para puntos deterministas. No exige que $\Pr(V)$ sea comparable a dicho factor para puntos arbitrarios.

## 1. Localización ampliada y suceso del pasado

En [226, §§2–3](226_puentes_y_localizacion_condicionada.md), 31a8734cf948851f, se puede tomar $m_0=1$ y $A_0\le C_\nu$ por [227], que cubre también bloques mayores que $N$. Para $1\le z\le\ell^{\nu+1}$ las identidades de §2 dan
$$
 \frac{DW}{K}=2^{3/2}B^{-3/8}m^{-1/2},\qquad
 \frac{C_0\ell m}{T}=2^{3/2}C_0 B^{-3/2}m^{-1/2}.
$$
Por tanto basta un $B_0$ fijo grande según $C_0$, incluso para $m=z=1$. Se tiene $W=2K^{2/3}$ y $K\le C\ell^{(9\nu+3)/4}$, por lo que sirve $P=3\nu+2$ para $K$ y un grado mayor fijo para los tamaños hasta $C KN$ de [226]. Para $\rho=r+\delta$ se usa [218, (3)](218_transporte_en_la_escala_de_euler.md) con $n=\lfloor N\rfloor$, $\xi=-\sqrt{n/N}$, luego $c_\rho/c=1+O_\nu(N^{-1/2})$ y $\ell_\rho=1/c_\rho\sim\ell$.

En cada corte $-T_k=-2^kT$ se exige $G_k$ para los dos destinos de $V$ y para $(0,0),(j,0),(j,a)$ de la pendiente de prueba. Para cualquier origen $i$ de $r+\delta$ hacia $(x,s)$ y $i'$ de $r$ hacia $(y,t)$ desde ese corte, en $V$ vale
$$
 Z_i(-T_k)\le Z_x(s)<Z_y(t)\le Z_{i'}(-T_k).
$$
Se conserva el ancla de cada altura entre consultas. La masa obligatoria en $(i,i']$ sólo usa gradientes del corte. En $V\cap G_k$ se la busca en el intervalo determinista de [226, (4)] para esos dos destinos. No se aumenta ese intervalo al agregar las otras consultas. El evento $U_k$ de masa allí tiene costo $\le C 2^{k/2}\sqrt{L/N}$.

Para $k\ge1$, si $G_k$ se cumple y $G_{k-1}$ falla en cualquiera de las consultas, la prolongación del infractor da una semilla con inicio en el radio $a_k=DW2^{3k/4}$. Para su tiempo final $v_0\in[0,T/10]$ la fracción transcurrida hasta el corte siguiente es $u=(T_k/2)/(T_k+v_0)\in[10/21,1/2]$. La recta nominal pasa por el centro de ese corte y $(1-u)a_k\le(11/21)2^{3/4}a_{k-1}<0.89a_{k-1}$. El ancho de [226, (1)] es de orden $2^{2k/3}W$. Por unión sobre la lista fija la excepción de los relojes posteriores a $-T_k$ cuesta $\le C_h D^{-h}2^{-kh/12}$ a todo orden fijo $h$. Se multiplica por $\Pr(U_k)$ por independencia, sin condicionar en los éxitos de localización. Para $J=\lceil\log_2 N\rceil$, la excepción final cuesta $\le C_h D^{-h}N^{-h/12}$ por [217, (1)](217_origen_corriente_y_varianza_en_ventanas.md).

Sumando desde $k=1$, con $h\ge12(q+2)$ y $L\ge1$, resulta $\Pr(V\cap G_0^c)\le C_q D^{-q}\sqrt{L/N}$. Como $|y-x-c(t-s)|\le3 C_0m$ y $K/\sqrt N\le C B^{3/2}m$, se tiene $L\le C B^{3/2}m$. Esto prueba (3) y al agregar $U_0$ con $z=1$, $\Pr(V)\le C\sqrt{m/N}$.

## 2. Comparaciones de Monge

Para los tres destinos auxiliares $(j',a')$ la distancia del centro a $-c_\rho T$ es $|j'-c_\rho a'|\le C m$. Se elige $B_0$ para que $1+Cm\le DW$. Por tanto en $G_0$ las dos semillas de inicio $i_L,i_R$ encierran todos los orígenes. Escribo $H_i(b,u)=H_{-T,u}(i,b)$ y omito $\rho$ en la altura. En el evento de acceso, con $j_1=\min(0,j)$ y $j_2=\max(0,j)$,
$$
 H_{i_L}(j_2,0)-H_{i_L}(j_1,0)
 \le h_{j_2}(0)-h_{j_1}(0)
 \le H_{i_R}(j_2,0)-H_{i_R}(j_1,0).
$$
La cota superior cruza el ganador hacia $j_2$ con la semilla derecha hacia $j_1$. La inferior cruza el ganador hacia $j_1$ con la semilla izquierda hacia $j_2$. Al volver a $j<0$ se invierte el signo del incremento ordenado.

En tiempo, el ganador hacia $(j,a)$ empieza a la derecha en sentido amplio de $i_L$ y a tiempo cero está en una columna $\le j$. Por ello encuentra a la semilla izquierda hacia $(j,0)$. El intercambio da
$$
 h_j(a)+H_{i_L}(j,0)\le h_j(0)+H_{i_L}(j,a).
$$
El ganador hacia $(j,0)$ empieza a la izquierda en sentido amplio de $i_R$ y la semilla desde éste hacia $(j,a)$ está a tiempo cero en una columna $\le j$. Resulta
$$
 h_j(0)+H_{i_R}(j,a)\le h_j(a)+H_{i_R}(j,0).
$$
Así la semilla izquierda da la cota superior temporal y la derecha la inferior. Los avances unitarios y la ausencia de marcas simultáneas garantizan las juntas. Se admiten origen común, contacto en cero y $a=0$. En una marca basta cortar después, imputando el cobro al prefijo correspondiente. Se conservan en suma las alturas de partida y los pagos. El centrado agrega $\rho(j_2-j_1)$ en espacio o resta $a v(\rho)$ en tiempo a los tres miembros.

## 3. Tamaño de los premios y suma de probabilidades

Con $\tau=T+a'$, $k'=c_\rho\tau$ y $d=j'-i$, el redondeo deja $|d-k'|\le3DW$ y $k'/2\le d\le 2k'$. [217, (3)] admite $k'$ real y cubre explícitamente $d$ acotado. Para la parte de forma se usa [208, (6)](208_forma_dual_y_curvatura_media.md) con parámetro pequeño $\max(c_\rho,d/\tau)\asymp\ell^{-1}$. El término principal después de multiplicar por $\tau$ es
$$
 \frac{(\sqrt d-\sqrt{k'})^2}{\sqrt{c_\rho}}
 \le C M (DW)^2/K .
$$
Con exponente $P_*>P+2$ el error aditivo es $O(MK\ell^{-2P_*-\gamma})=O(MK^{1/3})$. Las dos escalas $K^{1/3}=2^{-1/2}\sqrt{Bm}$ y $(DW)^2/K=2^{3/2} B^{3/4}\sqrt m$ verifican (4). Se usa $H^+$ para estas normas. Con acceso coincide con $H$ y la falta de acceso cuesta $O(e^{-c_1T})$ por $d/\tau=O(1/\ell)$ y el cono de [208, §1].

En $G_0$, si $|R^\rho(j,a)|>z M\sqrt m$, falta acceso o algún **módulo** de las diferencias centradas de semillas supera $zM\sqrt m/2$, por las dos comparaciones y la desigualdad triangular. Son pruebas de los relojes posteriores a $-T$ con sitios deterministas. En $V\cap G_0$ se retiene sólo $U_0$ para multiplicar sus probabilidades. El ancla absoluta en $(0,0)$ nunca se incluye en el pasado de la prueba. Tras quitar el factor $\sqrt{m/N}$, las dos pérdidas de potencia son
$$
 B^{3/4}D^{-q}=C_q z^{3/8-q/16},\qquad
 B^{3/4}(B^{3/4}/z)^q=C_q' z^{3/8-5q/8}.
$$
Sirve $q\ge16p+8$. El exponencial absorbe $z^{p+3/8}$ en el rango polinómico.

Para $z>\ell^{\nu+1}$ basta Markov a orden $p+1$ porque $z^{-1}\le N^{-1/2}$. La norma ordinaria es $O(M\sqrt m)$ por [216, (2)](216_momentos_uniformes_del_equilibrio.md) y [217, (1)] con avance $c_\rho a\le C m$, restando el incremento espacial a la salida. Si $c_\rho a<1$ se usa [218, (5)] en duración $\le\ell_\rho$ centrando por $v(\rho)$. El argumento de esa cota usa un avance y el conteo compensado, también para duraciones diminutas. La integración de (1) usa exponente de cola mayor que el momento y $\Pr(V)$ hasta el umbral uno.

## 4. Presencia y momentos de masa

En espacio la masa es $m\delta+R^r(m,0)-R^{r+\delta}(m,0)$. En tiempo es $\ell m\Delta v+R^{r+\delta}(0,\ell m)-R^r(0,\ell m)$ y se toma $(x,s)=(0,\ell m)$, $(y,t)=(0,0)$. Por [225, §1](225_intensidades_y_brechas_por_punto.md) sólo se usan las medias. Para $Y=B_m/(M\sqrt m)$ y $w=\sqrt{m/N}$ se obtiene $\mathbb E Y\asymp w$ y $\mathbb E Y^a\le C_a w$ para $a\ge1$ usando (1) en $V=\{Y>0\}$. Para $0<a<1$ sirve $(\mathbb E Y)^a\Pr(V)^{1-a}$. Cauchy–Schwarz da $\Pr(V)\ge c w$. Fuera de $b<Y\le d$ la contribución a la media es $\le C(b+1/d)w$. Al fijar $b$ pequeño y luego $d$ grande queda probabilidad $\ge c' w$ en ese intervalo, suficiente para todos los minorantes. En $m=1$ espacial se lee $p_s$ por traslación. El caso temporal de (2) empieza en duración física $\ell$.

Cotejé el [tomo II, cap. 35 §4](../../avances/objetivo_2/manuscrito_paisaje.md), 08402d919997f285, y el [dictamen global §14](../../avances/objetivo_2/paisaje/revision.md), fd6cfdfdbc8191df, favorable bajo las hipótesis interiores. Aquí el costo de los relojes se deduce de las dos semillas y la extensión de [226]. No se extrapolan las constantes interiores ni se usa la intensidad espacial que se deduce después.
