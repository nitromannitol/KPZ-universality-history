# Potencia uniforme en las dos alas de un precio antes de activar

2026-12-15 06:25:51 -0300, Santiago. **Propuesta para control independiente.** Generaliza la segunda adenda de [135.md](135.md) de esta carpeta, §§V.2–V.9, SHA-256 `fb44b5008ce0712ecf9dc0150ee7adea281b38140be56b5d650d202d1bf4044d`. Las etiquetas (V1)–(V17) remiten a esa adenda. No modifico esa copia. Los insumos son los mismos uniformes sobre un compacto ampliado. En particular (931) de [128 v1](../avances/128_terminal.md), (524) de [082 v1 §7](../avances/082_hueco.md), la martingala de [03 v2 §§4–5](../prueba_kpz/capitulos/03_equilibrio.md) y [132 v1 §§2–4](../avances/132_reserva.md). Para la salida temporal, (976) de [134 v1](../avances/134_recorte.md) y (979), (987) de [135 v1](../avances/135_origenes.md). La prueba de las bandas no presupone (966) ni (990).

**Resultado candidato.** En BD clásico bilateral, ley ordinaria de los relojes unitarios en toda la recta, para cada compacto de precios interiores hay $\alpha>0$ y una constante $C$ tales que
$$
         U_p(\beta)=|\{x\in(-1,1):|R(x)-p|\le\beta\}|
                          \le C\beta^\alpha
                          \qquad(0<\beta\le1).
 \tag{B1}
$$
Aquí el argumento de $U$ es el radio de precio en sus unidades originales, no su logaritmo. La notación de $R=-g'$ y de la forma dual es la de [135]. 
Se obtiene la consecuencia temporal para toda recta interior a precio determinista, con las mismas constantes en el compacto, incluida la horizontal. No se prueba aquí la duplicación de la medida de curvatura ni el resultado para todas las entradas.

## 1. Un centro común que no tiene que ser el del intervalo de precios

Si (B1) falla, existen enteros $K\to\infty$ y precios $p$ variables en el compacto con $U_p(2^{-K-1})\ge2^{-o(K)}$. Basta comparar con radios diádicos. Sea $d$ el punto medio del intervalo de velocidades de ese radio y sea $q=R(d)$. Vale $|p-q|\le2^{-K-1}$ y $d\in\partial v(q)$. **Desde este paso se fijan tanto $q$ como $d$ al variar la escala.** Para $\beta_k=2^{-k}$ y $K/4\le k\le K$ escribamos
$$
 [d-A_k^-,d+A_k^+]=\{x\in(-1,1):|R(x)-q|\le\beta_k\},
           \qquad a_k=\min(A_k^-,A_k^+).
 \tag{B2}
$$
Los dos números $A_k^\sigma$ son no crecientes en $k$. Todos los intervalos contienen al del fallo inicial y $a_K\ge2^{-o(K)}$. Los extremos son apoyos de $q\pm\beta_k$ por continuidad y orden de $R$. Las velocidades pertinentes están en un compacto de $(-1,1)$ por (931) y los márgenes. Esto admite apoyos no únicos. Si $y$ está en el intervalo se tiene
$$
        0\le v(q)-qy-g(y)\le\beta_k|y-d|
$$
integrando la pendiente desde $d$. La misma estimación rige en el segmento entre $d$ y cada extremo. Nada exige que $A_k^+/A_k^-$ sea acotado.

## 2. Defecto, cruce y récord

Abreviamos $a=a_k$, $\beta=\beta_k$. En V.2 sustituimos las bandas y el defecto por
$$
 \begin{aligned}
       |n-ds|&\le as/2+2,\qquad |X(u)-du|\le100as+5,\\
       D_k(s,n)&=(sv(q)-qn-H_k^+(s,n))^+ .
 \end{aligned}
$$
Conservamos $F_k$, $\widehat F_k$, $\gamma=1/4$, $t_k$, $s_*$, el récord $t,n$ y $Q$ de esa adenda. Se cumplen (V2)–(V9) con las siguientes verificaciones.

* En las particiones, la posición en cada corte intermedio difiere de la línea de velocidad $d$ en $\le as/2+3$. La velocidad de cada pieza es $d+O(a/2)$ con el margen de los compactos, más un error por redondeo de a lo sumo dos unidades de desplazamiento. En la primera partición de V.2 se tiene por tanto acceso en cada pieza de largo $u$ salvo coste $Ce^{-cu}$ y el radio de cono desde su posición inicial se aumenta de $20u$ a $21u$ para descontar $d$. Sigue cabiendo en el recinto. El precio $q$ por el desplazamiento se suma exactamente al concatenar. Por (B2), redondeo y (10), el defecto medio en una pieza vale a lo sumo $C\sqrt{u\log(2+u)}+\beta a u+C$. El coste crudo en fallo del total es $\le C(1+s)$.
* El competidor para (V3) parte a edad $it$ de cero en la evolución de la recta $-qx$. En cada sitio $n$ más próximo a $(d\pm a/2)t$ se considera $h_n((i+1)t)-h_0(it)+qn-tv(q)$. La media en cada caso es $\le1$ por la misma telescopía de [136 v1 §3](../avances/136_casi_potencia.md) y la independencia en el fallo de acceso da la misma cota de la parte negativa. La diferencia de lecturas es el incremento corregido a distancia $at+O(1)$, por lo que se aplica (524). Sigue (V4) y la selección del récord (V5).
* Para $k'<k$ son concéntricas las bandas de desplazamientos de prueba tras dividir por la duración. Al dividir un desplazamiento $n$ en $J$ incrementos redondeados, cada diferencia respecto de $ds/J$ se acota por $as/(2J)+2/J+1$. La posición media corregida en un corte cuesta $\le as/2+3$ y los radios de reserva desde cada corte se miden con igual velocidad $d$. En (V6)–(V9) se usa $G=a_{k'}/a_k$. Es $\le\max_\sigma A_{k'}^\sigma/A_k^\sigma$. Todos estos cocientes son $2^{o(K)}$. Por consiguiente no hay que cambiar los costes de transferencia ni el orden de las elecciones.

## 3. Techos para un ensayo de duración propia $s$

Anotemos las dos modificaciones esenciales en V.4–V.5, el uso de $d$ en cada conector y la reducción de las escalas temporales si una de las velocidades es muy lejana en unidades de $a$.

Para los precios $r$ del ensayo y del seguimiento ponemos
$$
 D_*=\max_r\{v(r)-v(q)-(r-q)d+|r-q|a\}.
$$
La martingala con equilibrio de precio $r$ se prueba a desplazamiento entero más próximo a $du$ para cada duración restante $u$. Su incremento desde cualquier lista en esas edades hasta $b$ tiene primera norma condicional $\le C(F_k(b)+bD_*)$. En (933) y la estimación que le sigue, el déficit del desplazamiento $n$ redondeado a precio $r$ está bajo el de precio $q$ más
$$
        u\{v(r)-v(q)-(r-q)d\}+|r-q|.
$$
Se usa el acceso ordinario con fallo exponencial para $u$ grande, pues $d$ es interior. El coste para $u$ acotado es uniforme por la cota de los saltos y el perfil de referencia de la martingala. La misma demostración por reinicio en la lista corriente da la norma exponencial condicional de V.4.

Para un ensayo de duración $s\le t$ y entero $M=2^{o(K)}$ usamos ahora $E\ge s^\gamma$ tal que
$$
       \sqrt M F_k(u/M)+(u/\sqrt M)D_*
                         \le E(u/s)^\gamma\qquad(1\le u\le s).
 \tag{B3}
$$
Esto sustituye (V10). A destino fijo en duración $u$ la media exponencial para $Z_r$ a parámetro $c/[E(u/s)^\gamma]$ es acotada por las mismas $M$ secciones y Taylor. Para cubrir destinos en radio $a u/(16M)$ el extremo de la prolongación fresca de duración $b=u/M$ queda en el entero más próximo al centro más $db$. Si el radio es $\ge1$ se tiene $b\ge16/a$, por lo que el desplazamiento difiere de $db$ en $\le ab/8$.
 Por (B2) su velocidad está en un mismo compacto interior. El acceso ordinario tiene probabilidad separada de cero y el coste en la parte negativa de $Z_r$ en acceso es $\le F_k(b)+CbD_*$. Se reduce el parámetro según el margen del compacto y se usan $M+1$ secciones. Si el radio es menor que uno bastan dos sitios.

Seguimos registrando los desvíos en unidades de $at$, **incluso si $s$ es mucho menor que $t$**. Con $e\in\partial v(r)$ y módulos de desvío $D_i^\pi$ respecto de la línea desde el inicio de cada pieza de duración $s$, (V11) y (V12) quedan literalmente iguales. Para la malla por bisecciones, el número de ventanas de radio $au/(16M)$ por pieza sigue siendo $O((b'+2)Mt/u)$ si $b'=\lfloor D_i^\pi/(at)\rfloor$. Al sumar el nuevo coste $(u/s)^\gamma$ en los niveles se conserva la suma geométrica. No se pierde una potencia de $t/s$.

Para la comparación con $r+\sigma\kappa$ basta ahora el parámetro
$$
       \epsilon_e=\frac{v(r+\sigma\kappa)-v(r)-\sigma\kappa e}
                           {\kappa}\ge0 .
$$
A lo largo de la ruta hacia $eNs$ redondeado de V.5, con $N=\lceil t^3\rceil$ y fallo $o(1)$, resulta
$$
 \frac{\sum_i D_i^\pi}{Nat}
 \le C\left[\frac{\epsilon_e s}{at}
               +\frac{E}{\kappa at}(1+\log(Mt/s))\right]+2^{-c K}
 \tag{B4}
$$
si $E/(\kappa at)=o(1)$ y $\kappa at=2^{k+o(K)}$. En efecto el término determinista en la suma antes de absorber es $2N\epsilon_e s$. Importa mantener $s$ en ese término.

## 4. Dos duraciones de ensayo distintas y reserva variable

Para $m,\delta,\tau,w$ de V.6 y $G_0\ge1$ con $G_0=2^{o(K)}$ escribimos $H_i\ge1$ para el parámetro propio del ensayo $i$, $H_i\le2^{o(K)}$. En lugar de (V14) imponemos
$$
 \begin{aligned}
 &\sum_i s_i=(1-3\delta)t,\qquad
       \left|\sum_i(e_i-d)s_i-(n-dt)\right|\le\delta at/10,\\
 &\sum_i|e_i-d|s_i\le4at,\qquad
       |e_i-d|\le G_0 H_i a,\qquad
       \frac{\delta t}{100 G_0 H_i}\le s_i\le\frac{4t}{H_i}.
 \end{aligned}
 \tag{B5}
$$
Se permite uno o dos ensayos, con $m$ copias cada uno. La línea de referencia sigue $d$ en los conectores de V.6. Los errores de posición se calculan tras restar la recta de velocidad $d$. En éxito la concatenación se hace como allí. Cada conector de duración $u=\delta t$ o $2\delta t$ tiene diferencia de desplazamiento frente a $du$ a lo sumo $au/2+2$. Los recintos caben globalmente. Se pide $Z_q\ge-\tau Q$ por lista, con la misma posible pérdida adicional de suma $\le C\beta at$.

La reserva se divide ahora usando los límites temporales de ensayos y conectores. En cada duración de ensayo $s_i$ hay $J_*=\lceil C_1G_0m/\delta\rceil$ tramos iguales. Cada intervalo de conector se reserva entero. Para todos los tiempos de división se redondea la posición a la más cercana a la recta desde cero hasta $n$. Los incrementos redondeados de duración $b$ están en la banda pues $b/t\le1/2$ y el error respecto de $db$ es $\le ab/2+2b/t+1$.
 La duración de cada tramo es $2^{2k+o(K)}$ y los fallos de acceso restringido se absorben como antes. La única posibilidad de tocar una franja en un intervalo de tiempo no nulo es que el tramo esté dentro del ensayo correspondiente. El diámetro del recinto de la reserva más el barrido de la franja respecto de $d$ en ese tramo cuesta
$$
       200 a s_i/J_*+10+|e_i-d|s_i/J_*
                    \le (200+4G_0)at/J_*+10<2w .
$$
Basta tomar $C_1$ absoluto grande antes de escoger $\delta$. Así cada tramo es independiente de por lo menos $m-1$ pruebas prefijadas de cada ensayo. Las fechas de división son deterministas. Por concavidad la suma de los costes $4Q(b/t)^\gamma$ de los tramos es $\le4Q(2J_*+3)^{1-\gamma}$. El argumento de V.6 da
$$
     1/3\le 2\tau+C/\Lambda+12(2\delta)^\gamma
                        +8(2J_*+3)^{1-\gamma}p_*^{m-1}+o(1).
 \tag{B6}
$$
El número $J_*$ no aumenta por $H_i$. Éste puede ser muy grande incluso en una escala estable.


## 5. Límite de los saltos de los cruces

La sustitución de (V16) es
$$
 \log_+(t_k/t_{k-1})\le C(1+\log G_0),\qquad
                   G_0=\max_{\sigma=\pm} A_{k-1}^\sigma/A_k^\sigma .
 \tag{B7}
$$
Si falla elegimos $P$ como en V.7 de modo que $P\to\infty$, $P=2^{o(K)}$, $G_0=P^{o(1)}$ y $t_k/t_{k-1}$ supera toda potencia fija de $P$. Por §2, (V8)–(V9) valen con $k'=k-1$, $H=2a_{k-1}/a\le2G_0$, $t_0=\lceil8a_{k-1}/a\rceil t_{k-1}$ y
$$
          Q/(\beta at)\le C\Lambda G_0,\qquad
                   (t/t_0)/P^A\to\infty\quad(A>0).
$$

**Tres velocidades.** Con $\kappa=\beta P^{-12}$, para cada signo $\sigma$ elegimos $r_\sigma=q+\sigma z$ en $\beta<z<3\beta/2$ de modo que los apoyos de todos los precios del intervalo de radio $\kappa$ en él estén en una zona de diámetro $\le CG_0 A_k^\sigma P^{-12}$. Como en V.7 basta elegir precios con ventanas disjuntas, contenidas en $\beta<z<2\beta$. Así $e_\sigma\in\partial v(r_\sigma)$ cumple
$$
           A_k^\sigma\le\sigma(e_\sigma-d)\le G_0 A_k^\sigma .
$$
Para $r_0$ escogemos un signo $\sigma_0$ con $A_k^{\sigma_0}=a$.
 En $r_0=q+\sigma_0 z$, $\beta/4<z<\beta/2$, elegimos de nuevo una ventana de radio $\kappa$ con variación de los apoyos $\le C a P^{-12}$, quedando $|e_0-d|\le a$. Basta usar esa mitad del intervalo para que no influya la otra ala. Definimos $H_0=1$, $H_\sigma=A_k^\sigma/a$. Al precio de cada ensayo y a sus dos vecinos de seguimiento se tiene
$$
          D_*\le C\beta G_0 H_i a,\qquad
                    \epsilon_{e_i}\le C G_0 H_i a P^{-12}.
$$
La primera desigualdad se obtiene evaluando en un apoyo del precio inclinado y descartando la pérdida de forma a $q$.

Interpolamos el valor $x=(n-dt)/((1-3\delta)t)$, de módulo $\le0.6a$, entre $e_0-d$ y el extremo $e_\sigma-d$ del lado de $x$ respecto de $e_0-d$. La suma de desplazamientos absolutos en estas unidades es $\le 3at$ como en V.7. La duración de la pieza del centro es $\ge(1-3\delta)t/5$, ya que $|e_\sigma-d|\ge a$ y $|e_0-d|\le a$. La del extremo es $\le 3t/H_\sigma$. Si ésta es menor que $\delta t/(100G_0H_\sigma)$ se añade a la del centro, con cambio total $\le\delta at/50$ en el desplazamiento. Se cumplen todas las condiciones de (B5).

**Coste de una pieza de ensayo.** Para no confundir con el $H$ de (V9), meramente $\le2G_0$, escribamos $H'=H_i$, $s=s_i$. Usamos
$$
          M=\lceil P^{100} (H')^{1/4}\rceil,\qquad
                     E=Q P^{-40}(H')^{-1/8}.
$$
Comprobamos (B3) aunque $M$ pueda ser mayor que $t/t_0$. Para $1\le u\le s$ se tiene
$$
 \frac{\sqrt M F_k(u/M)}{Q(u/s)^\gamma}
 \le C G_0\left[
     (t_0/t)^{1-\gamma}M^{1/2-\gamma}(s/t)^\gamma+
          \frac{s/t}{\sqrt M}\right].
 \tag{B8}
$$
Son las dos alternativas de (V9), permitida la edad $u/M<1$ pues $M=2^{o(K)}$. En el primer término la potencia de $H'$ es $1/16-1/4=-3/16$ y el factor $P^{25}$ se absorbe por $(t_0/t)^{1-\gamma}$. El segundo cuesta a lo sumo $C P^{-50}(H')^{-9/8}$ dentro del corchete. Además $sD_*/Q\le C G_0$ por $s\le4t/H'$. El término de inclinación relativo a $Q(u/s)^\gamma$ es $\le C G_0 P^{-50}(H')^{-1/8}$. Esto da (B3), donde $E\ge s^\gamma$ por la escala exponencial en $K$ del récord.

En (B4) se tiene $\epsilon_{e_i}s/(at)\le C G_0 P^{-12}$ y el otro término cuesta
$$
  C\Lambda G_0 P^{-28}(H')^{-1/8}
                    \big(1+\log(PG_0H'/\delta)\big)
                 \le P^{-27}
$$
para $K$ suficientemente grande, porque $x^{-1/8}\log x$ es acotada para $x\ge1$. También (V12) da $\sum_j(Z_r^{(j)})^+\le NQ P^{-30}$. Por lo tanto se obtienen exactamente los dos presupuestos de V.7, en particular $\sum_j D_j^\pi\le Nat P^{-10}$, para cada ensayo.

Por la cuenta de códigos de V.7 el fallo de obtener en cada franja individual $Z_r\ge-\tau Q$ es $\le P^{-7}$. Se vuelve a $q$ mediante
$$
 Z_q= Z_r+s\{v(r)-v(q)-(r-q)d\}-(r-q)(\Delta X-ds)
                 \ge Z_r-|r-q|(|e_i-d|s+8w).
$$
El coste total al sumar los dos ensayos es $\le C\beta at$ por (B5), sin dependencia de la asimetría. En (B6) tenemos $p_*\le P^{-7}$ y $J_*=P^{o(1)}$. Se contradice la desigualdad con las elecciones fijas de V.8 y queda (B7).

## 6. Una escala estable en las dos alas

El argumento de (V17) se aplica a la suma de las dos variaciones
$$
 g_i=\log_2(A_{i-1}^+/A_i^+)+\log_2(A_{i-1}^-/A_i^-)\ge0 .
$$
Su suma desde $K/3$ hasta $K$ es $o(K)$ por (B2) y (B7) usa $\log_2 G_0\le g_k$. En consecuencia para un entero fijo $L$ grande hay índices $k$ del último medio y $J_K\to\infty$, $J_K=o(K)$ con
$$
      t_k/t_{k-L}\ge2^{7L/4},\qquad
        A_{k-J_K}^\sigma/A_k^\sigma=1+o(1)\quad(\sigma=\pm).
$$
Con $k'=k-L$ en V.3 resulta $\Lambda/2\le Q/(\beta at)\le C_L\Lambda$.

Tomemos ahora $G_0=1$, $r_\sigma=q+\sigma\beta$, $e_\sigma=d+\sigma A_k^\sigma$ y $H_\sigma=A_k^\sigma/a$. Interpolamos exactamente $x=(n-dt)/((1-3\delta)t)$ entre los dos $e_\sigma-d$.
 En particular $s_+=(1-3\delta)t(A_k^-+x)/(A_k^++A_k^-)$ y análogamente para el otro signo. Como $|x|\le0.6a$ y uno de los dos $H_\sigma$ vale uno, se tiene
$$
         t/(10H_\sigma)\le s_\sigma\le 2t/H_\sigma
$$
y la suma de desplazamientos en módulo tras centrar es $\le4at$. Esto prueba (B5).

Con $P\to\infty$ elegido para que $P^{10}+1\le 2^{J_K}$ tomemos $\kappa=P^{10}\beta$ y el precio adicional $r_\sigma+\sigma\kappa$ de (B4). La estabilidad de esa ala da $\epsilon_{e_\sigma}=o(H_\sigma a)$, y $D_*\le C P^{10}\beta H_\sigma a$. Para el ensayo correspondiente, con $H'=H_\sigma$ y $s=s_\sigma$, tomamos
$$
        M=\lceil P^{10}(H')^{1/4}\rceil,\qquad
                    E=C Q P^5 (H')^{-1/8}.
$$
Basta la cota de (V5) para verificar (B3). En efecto
$$
 \frac{\sqrt M F_k(u/M)}{Q(u/s)^\gamma}
           \le C M^{1/2-\gamma}(s/t)^\gamma
           \le C P^{5/2}(H')^{-3/16},\qquad
 \frac{sD_*}{Q\sqrt M}\le C P^5(H')^{-1/8}.
$$
De nuevo $E\ge s^\gamma$ y el logaritmo adicional $\log H'$ en (B4) se absorbe mediante $(H')^{-1/8}$. Se obtiene $\sum_i D_i^\pi=o(Nat)$ y en las $N$ losas elegidas de duración $s$
$$
          Z_q(\pi)\ge-\beta A_k^\sigma N s
                     -C\sqrt{Ns\log(Ns)}-C
                    \ge -5 N Q/\Lambda
$$
con fallo $o(1)$, por (10), (B2) y (V5).

Aplicamos los últimos párrafos de V.8 y (960)–(962) a precio $q$. En el control de (960) se ensaya el desplazamiento redondeado de velocidad $d$. En (961) se conecta en tiempo $\delta t$ hasta el sitio más próximo al centro terminal de la primera franja desplazado además por $d\delta t$. Los desplazamientos respecto de $d$ están dentro de la banda de los defectos y basta el acceso ordinario. Para una pieza excepcional en (962) sólo se requiere la ventana de destino al final de la losa, y se paga a ese mismo precio por (961). Ninguna de estas tres estimaciones usa un mínimo de $s/t$ separado de cero. En (960) sólo hace falta $s+\delta t\le t$, para (961) el margen espacial lo da $\delta at$ cualquiera que sea $s$, y la cuenta en (962) sólo exige $\sum D_i^\pi=o(Nw)$, lo cual ya vale. En particular no se usa como caja negra el enunciado de [132] que pedía $s\ge t/10$.

Se sigue como allí $p_*\le C_\tau(\lambda+\delta^\gamma+\Lambda^{-1})+o(1)$, ahora con la constante de $5/\Lambda$ en el error de premio de la ruta larga. En (B6) queda $J_*\le C m/\delta$ independientemente de las razones $H_\sigma$. Basta elegir $m=8,\lambda=\delta^\gamma,\Lambda=\delta^{-1}$ y $\delta$ suficientemente pequeña desde el comienzo, igual que en V.8. Es la contradicción final y se obtiene (B1).

## 7. Salida temporal y cuestiones de auditoría

De (B1), $v'$ existe y es localmente Hölder de exponente $\alpha$ por inversión y orden de los apoyos. En (979) y (987) con $c=v'(q)$ y $h=T^{-1/(2+\alpha)}$ se usa $D\le C h^{1+\alpha}$. Así para todo orden fijo $p\ge1$ y $T\ge2$, aumentando la constante en tiempos acotados,
$$
 \|W_T(q;0)-Tv(q)\|_p\le C_p T^{1/(2+\alpha)}\log^2(2+T).
$$
Con $p=2$ se obtiene $\operatorname{Var}(W_T(q;0))\le C_\eta T^{1-\eta}$ para $0<\eta<\alpha/(2+\alpha)$, uniformemente en el compacto. Ni esta consecuencia ni (B1) presuponen un equilibrio de rugosidad difusiva sin pérdidas.

Son críticos para la revisión los siguientes puntos.

* La razón usada al sumar los saltos de umbral es $G_0$ y no $H_i$. Se controla por el total de las variaciones logarítmicas de las dos alas por separado. La primera puede ser pequeña mientras la segunda sea extremadamente grande.
* Para una velocidad lejana, en la prueba de prefijos se conserva la unidad espacial $at$ pero se usa el tiempo propio $s_i$ para la malla y la martingala. Se paga un factor $1+\log(Mt/s_i)$, absorbible por la potencia negativa de $H_i$ en la estimación de $E$. En (B8) no se pidió $M\le t/t_0$.
* La reserva variable se divide a las fechas de cada ensayo y no se prolonga un tramo de reserva más allá de un ensayo muy corto. El coste de ese tramo se consulta en la definición de $F_k$ en su duración efectiva y con su tubo propio.
* Esta propuesta depende de la adenda de [135] para los detalles no repetidos, en particular el uso de la media de un déficit de lista antes de revelar la losa y los dos recuentos sucesivos de códigos de V.5 y V.7.
