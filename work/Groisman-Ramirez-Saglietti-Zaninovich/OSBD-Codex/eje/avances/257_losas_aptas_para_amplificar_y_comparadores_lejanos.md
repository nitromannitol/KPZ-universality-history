# Losas aptas para amplificar y comparadores de semilla lejanos

**14 de diciembre de 2026. Objetivo B.** Se trabaja bajo la ley ordinaria y con la medida de aristas de [255, (1)]. La condición de [256] se comprueba para déficits pequeños frente a la pendiente. Conservamos un error aditivo con su dependencia del horizonte.

## 1. Enunciado

Sean $M=c^{-1/2}$, $\rho=r(c)$ de [208], $d\ge1$ fijo y $w,A$ los de [255, (3)] con
$$
         0<\beta<\min(\beta_0,1/10000).
$$
Fijamos un entero $r$ suficientemente grande tal que $r\le M^{1/10}$. Se trata de un parámetro de recorte, distinto de la pendiente $\rho$. Tomamos
$$
               S=r^{200},\qquad \epsilon=1/r.
$$
Para todo $q,H>0$ fijos, $M$ bastante grande y todo $z\ge0$ entero,
$$
 \boxed{\displaystyle
 \mu_z({\bf1}_{V_i(S,\epsilon)^c})
       \le C_{q,H} r^{-q} w(z) A
                    + C(1+N)^2 e^{-M^H}.}                          \tag{1}
$$
Las constantes admiten la dependencia de [255] en $d,\beta$, y son uniformes en $n,N,z$ y en $\lambda_0\in[0,1]$. Se puede usar en particular $H=1$. El segundo término se controla por la ley ordinaria, sin la medida relativa. Para edades arbitrarias se precisaría una mejora.

## 2. Estimación terminal ordinaria

Para cada $H>0$ existe $B_H$ fijo suficientemente grande tal que para $m\ge M^{B_H}$ entero y $M$ suficientemente grande,
$$
   \Pr\big\{|h_m-h_0+\rho m|> M m/8\big\}
                         \le \exp(-3M^H).                           \tag{2}
$$
Todas las alturas de un incremento están a un mismo tiempo. Esta es una variante de [223, §§2–4] con número de pasos que puede crecer. Verificamos las dependencias.

Denotamos $\ell=M^2$, elegimos $A_0=10(H+2)$, y tomamos $B_H$ mayor que $400(A_0+2)$ y que $100(H+2)$. En la prueba de [223, (4)] para $m\ge M^{B_H}$, $m\le T\le m^{8/5}$, $c/2\le j/T\le 2c$, usamos el parámetro $m^{1/20}$ en [223, (3)] y una tolerancia constante por $M m^{9/10}$ en [223, (2)]. Se obtiene
$$
   \Pr\{|H(T,j)-T G(j/T)|>M m^{9/10}\}\le C e^{-b m^{1/20}} .       \tag{3}
$$
En esta fórmula $H(T,j)$ es la semilla con $j$ avances. La erosión temporal es $\le C\sqrt{T}m^{1/40}=o(m^{9/10})$ y su cociente por $T$ es $o(c)$. Para la dirección erosionada basta un apoyo de módulo $\le C M$ por [208, (4)]. La cola superior en la escala de (2) de [223] tiene exponente al menos de orden $m^{1/5}$. Las únicas entradas superiores para esta parte son las de [223, §2], (Gauss) para rectas a pendientes arbitrarias y (Erosion) antes de restringir a un compacto interior, en las versiones y con el alcance de revisión allí señalados.

Usamos los comparadores de [223, §4] con $u\in[\ell^{-A_0},1/8]$, $m'=\lceil m^{3/2}\rceil$ y $T=\ell\lceil128 m'/u\rceil$. Están en los rangos de (3), con $m^{9/10}\le um/32$. La cota de secantes de esa prueba usa [208, (7)] con $P>A_0+2$ fijo en todo el argumento. Por tanto, para $p(m,u)=\Pr\{|h_m-h_0+\rho m|>u M m\}$,
$$
              p(m,u)\le C e^{-b m^{1/20}}+p(m',u/4).              \tag{4}
$$
Se suman las desigualdades de los dos signos con sus fallos. El $u$ terminal por debajo aún debe verificarse para usar [223, (5)].

Tomamos $s=\lceil(H+1)\log M/\log(3/2)\rceil$ pasos desde $u=1/8$. Todos los umbrales, incluido el de salida, son $\ge \ell^{-A_0}$ por elección de $A_0$. La distancia final $m_s$ satisface $\log m_s\ge M^{H+1}\log m$. Por [223, (5)] la probabilidad terminal es $\le C_{A_0}m_s^{-1/12}$. La suma de los $s$ errores de (4) es $\le C s e^{-b m^{1/20}}$. Esto da (2) sin aplicar una constante de momentos de orden creciente.

## 3. Incrementos de entrada que inclinan poco

Sea $D_0$ entero con $S/r^4\le D_0\le4S$. En la entrada a $u-S$ queremos excluir
$$
                  h_i-h_{i-D_0}<r^3 D_0.                          \tag{5}
$$
Escribimos $D_{j+1}=\lceil D_j^{6/5}\rceil$, $b_j=4^{j+1}r^3$ y paramos en el primer $J$ con $D_J\ge M^{B_H}$. La estimación $\log D_j\ge(6/5)^j\log D_0$ da $J=O_H(1+\log\log M)$ y
$$
      b_j\le M^{1/2},\qquad b_j\le D_j^{1/40}\qquad (0\le j\le J).
$$
La segunda se verifica en el primer paso por $D_0\ge r^{196}$ y después por inducción pues $D_j^{1/200}\ge4$ al aumentar el inicio de $r$. La primera usa $r\le M^{1/10}$ y que $4^J$ crece a lo sumo como una potencia de $\log M$.

En el nivel $j<J$ escribimos $m=D_j$, $m'=D_{j+1}$ y $b=b_j$. Trasladamos la pareja a $(0,m)$ (se mantiene su orden) en el corte $u-S$. Ponemos
$$
             k=100m',\qquad a=-k,\qquad T=k b^2.
$$
Probamos las tres semillas desde $a$ a los extremos $-m',0,m$ a duración $T$, terminando en ese corte. La razón de avances a duración se halla entre $0.99 b^{-2}$ y $1.01 b^{-2}$. El centro $T G((y-a)/T)$ tiene todas las secantes en $y$ en $[0.8b,1.2b]$ en este intervalo, por [208, (3)–(4)]. Se pide acceso y error $\le bm/10$ en cada extremo. El fallo cuesta
$$
                      C\exp(-b' m^{1/20})                          \tag{6}
$$
con $b'>0$ absoluto. En efecto $m\le T\le m^{13/10}$ para $r$ grande. La erosión de [223, (3)] con parámetro $m^{1/20}$ es $\le C\sqrt T m^{1/40}=o(m)$, así que la dirección erosionada sigue siendo comparable con $b^{-2}$ y la pérdida es $o(bm)$. Por arriba se usa el máximo afín con apoyo de módulo $\le C b$ y [223, (2)]. No se invoca aquí (3) para un parámetro $b$ fuera de su rango.

En el acierto, si $h_m-h_0<bm/2$, todo origen ganador hacia cero en ese horizonte está a la izquierda de $a$. De haber uno a la derecha o igual, el intercambio con la semilla desde $a$ hacia $m$ daría $h_m-h_0\ge 0.6bm$. El origen a la izquierda, intercambiado con la semilla a $-m'$, obliga a
$$
             h_0-h_{-m'}\le 1.2b m'+bm/5< b_{j+1}m'/2 .
$$
Así se fija la pareja siguiente como el intervalo de longitud $m'$ que termina en el sitio izquierdo anterior. Todas las parejas resultan deterministas dado $i,u$. Los intercambios son los de [216, §3] sobre semilla física, con los relojes de la misma losa para todos los sitios de ese ensayo. No se requiere independencia entre niveles.

La condición (5) inicia la iteración. Cada fallo (6) sólo usa relojes de duración $S+T\le C m^2$ desde el corte original, con $S\le D_0^{200/196}$. Por [255, (4)], para su costo bajo $\mu_z$ basta multiplicar $C w(z) A$ por
$$
                    \exp(C m^{4\beta}-b'm^{1/20}/2).
$$
La suma en los niveles es $\le C e^{-b''D_0^{1/20}}$ en ese factor, pues $4\beta<1/20$ y las distancias crecen al menos geométricamente. Si llegamos al nivel terminal con la desigualdad de incremento, (2) la excluye salvo probabilidad ordinaria $\le e^{-3M^H}$, pues $b_J\le M^{1/2}$ y $-\rho\sim M$. Esto vale también condicionalmente en el futuro de $u$. Olvidando en el candidato todo salvo el acceso $P_i>-\infty$, la integral de este último error es $\le (N+N^2/2)e^{-3M^H}$. Tras sumar sobre $D_0$ hay a lo sumo $4S\le4M^{20}$ términos y se obtiene el costo del lado derecho de (1) para la unión de (5).

## 4. Conteos en la losa

Damos las pruebas adicionales que sólo requieren relojes en $[u-S,u]$. Sus probabilidades ordinarias, a futuro y entrada anterior fijos, son en total $\le C e^{-b r^{1/2}}$. Los techos y pisos se absorben para $r$ suficientemente grande.

1. El cono de acceso inverso de $i$ se limita a desplazamientos $\le4S$ por la cola de Poisson. La vertical de $i$ da al menos $S-S/(4r)$ marcas, salvo fallo de coste $\le e^{-bS/r^2}$.
2. Para $S/r^4\le D_0\le4S$ no hay un camino hacia $i$ con $D_0$ avances y $S+r^3D_0/2$ o más marcas. Para $D_0<S/r^4$ exigimos en su lugar que no alcance más de $S(1+1/r)$ marcas.
3. En todas las filas entre $i-4S$ e $i$ los huecos sin marcas en la losa, incluidos los terminales, tienen duración $\le r^{1/2}$. En caso contrario alguna celda entera de una malla de paso $r^{1/2}/3$ estaría vacía. Se paga $C(1+S)^2 e^{-r^{1/2}/3}$.

Para el segundo punto, si un camino tiene al menos $p$ marcas, leemos las últimas $p$ hacia atrás desde $i$. Para una palabra fija de $p$ pasos (vertical o retroceso) el tiempo mínimo requerido es suma de $p$ exponenciales de media uno, buscando siempre la última marca disponible. Esto vale al repetir fila por incrementos independientes y al cambiarla porque la nueva fila no fue usada. Su probabilidad de caber es $\Pr(\mathrm{Pois}(S)\ge p)$. Para $p\ge S$ se acota por $\exp(-b\min((p-S)^2/S,p-S))$. Si se admiten a lo sumo $D$ retrocesos, $1\le D\le p/2$, la cantidad de palabras es a lo sumo $(e p/D)^D$.

En la primera clase usamos $p=\lceil S+r^3D_0/2\rceil$, $D=D_0$. El logaritmo de la cuenta es $\le C D_0\log r$ y el exponente negativo tiene módulo $\ge b r^2 D_0$, ya que $r^6 D_0^2/S\ge r^2 D_0$. En la segunda clase tomamos $p=\lfloor S(1+1/r)\rfloor+1$ y $D=S/r^4$, con costo logarítmico $\le C S r^{-4}\log r$ frente a $b S/r^2$. Esto incluye la vertical. La unión en la losa satisface la cota anunciada y por [255, (4)] cuesta $\le C_q r^{-q}w(z)A$, pues $S^{2\beta}=r^{400\beta}$ y $400\beta<1/2$.

Fuera de los fallos de §§3–4 un camino de desplazamiento $D_0\ge S/r^4$ da, incluyendo la entrada, menos que
$$
             h_i(u-S)+S-r^3 D_0/2\le h_i(u-S)+S-S/(2r),
$$
inferior al premio de la vertical. Todo óptimo tiene entonces menos de $S/r^4$ avances y longitud $\le S(1+1/r)$. Los intervalos entre marcas que terminan con cobro sin avance son admisibles por la observación final de [256], incluido el inicial si corresponde. La longitud perdida en los demás, contando el terminal, es a lo sumo $(1+S/r^4)r^{1/2}\le(S-1)/r$. Al restringir a $(u-S,u-1)$ tampoco se pierde más que esa cantidad dentro de dicho intervalo. Esto prueba $V_i(S,1/r)$ y concluye (1). $\square$
