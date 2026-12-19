# Costos cuadráticos de las franjas móviles

**Resultado bajo (CU).** Reforzamos el teorema de [objetivo.md](objetivo.md) §65. La potencia $p$ controla el costo cuadrático completo de las revelaciones, incluso las que dejan la predicción muy negativa. Para el resto del cuadrado de la parte positiva se obtiene además una cota que se mantiene a horizonte arbitrariamente largo. La prueba usa una comparación de trayectorias óptimas con un equilibrio de pendiente intermedia. No se ha estimado ninguno de estos costos a potencia tres sin la hipótesis.

## 1. Enunciado y escalas

Usamos el semieje crítico con cobro vertical, su entrada ordinaria de ley $\rho=\nu_s^{\beta,1}$, $\beta=c_s$, y la máscara ordinaria independiente de pendiente $l=s-\epsilon$. El olvido es $N=N'+N''$, de tasas $\beta-L\epsilon$ y $L\epsilon$, con $L>0$ fijo. Denotamos las alturas físicas directas por $g_x(u)$, $x\ge N_u$, ancladas en $g_0(0)=0$. Son las de [objetivo.md](objetivo.md) §§62 y 65. En particular los relojes físicos de las filas interiores y de la fila de la pared tienen tasa uno y la fila de la pared sólo admite cobros verticales.

En el horizonte determinista $T$ damos de entrada los dos procesos de olvidos y el perfil inicial. Ésta es $\mathcal D_{-1}$. La información $\mathcal D_i$ añade las marcas físicas de todas las franjas $x=N'_u+j$, $0\le j\le i$, $0<u\le T$. Sea $w_i$ la época número $i+1$ de $N''$, cuando existe en ese horizonte, y
$$
 \begin{aligned}
 C_u&=g_{N_u}(u)+V_l(u)+lN_u-u v(l)-V_l(0),\\
 \Pi_i&=\mathbb E[\cdot\mid\mathcal D_i],\qquad Q_i=\Pi_i-\Pi_{i-1},\\
 x_i&=\Pi_{i-1} C_{w_i-},\qquad z_i=Q_i C_{w_i-}.
 \end{aligned}
$$
El potencial $V_l$ integra la máscara en ese corte. Los índices de sumación en revelaciones se limitan a $0\le i<N''_T$. Definimos
$$
 \begin{aligned}
 \gamma&=\frac{p+1}{p-1},\quad \chi=\gamma+1,\qquad
 \xi=\frac{p+1}{2p},\qquad \alpha=\frac2{p+1},\\
 t_0&=\epsilon^{-\chi},\quad
 R_0=t_0^\xi=\epsilon^{-\gamma}=\epsilon t_0,\qquad
 H_0=t_0^{1/p}=R_0^\alpha=\epsilon^2 t_0 .
 \end{aligned}
$$

Para $2<p\le3$ la potencia $p$ implica, para todo $T>0$,
$$
 \boxed{\begin{aligned}
      \mathbb E\sum_i z_i^2
            &\le C_{K,L,p} H_0^2\lceil T/t_0\rceil,\\
      \mathcal R(T,L,\epsilon)
            &\le C_{K,p} H_0^2 .
 \end{aligned}}
 \tag{FranjasCuadradas}
$$
La segunda línea usa $\mathcal R$ de §65.1 de la referencia y vale para toda partición en dos tasas positivas de $\beta$. En ambas líneas las pendientes están en un compacto interior $K$ con margen y $\epsilon$ es suficientemente pequeño. En la primera línea se permite que ese umbral dependa de $L$.

Cada línea por separado, pedida para $T\ge t_0$ y todo $L>0$ fijo, **implica** la potencia $p$. En efecto $0\le\Gamma(x_i,z_i)\le z_i^2$ y $H_0^2/t_0=\epsilon^{3-\gamma}$, así que cada una da (FilaMovil). Para recordar por qué basta esa cota, en el fallo, (RevelarEnFallo) de §65.4 da para algún $L$ fijo y $T/t_0\to\infty$ una cota inferior $c\epsilon^4 T^2$. El cociente entre la cota superior de la primera línea y esa cota tendería a cero como $O(t_0/T)$. Ahí se elige $L$ después de fijar el tramo adicional necesario para revelar toda la banda de prueba.

## 2. Oscilaciones a lo largo de la pared

En lo que sigue suponemos la potencia $p$. Se pueden usar [F] (EspP), [I] (TubDos), y [frontera crítica](frontera_critica.md) §§5 y 7 a esa potencia. Los símbolos $C_q$ permiten dependencia en el compacto ampliado y en $p$.

### 2.1. Desplazar el punto de observación

Definimos para $u\ge0$, $j\ge0$ entero,
$$
            G_j(u)=g_{N_u+j}(u)+s(N_u+j)-u v(s).
$$
Para todo $j,u$ y todo $m\ge1$ entero, $a\ge1$ real,
$$
 \begin{aligned}
    \left\|\max_{0\le i\le m}|G_{j+i}(u)-G_j(u)|\right\|_q
           &\le C_q m^\alpha,\\
    \|G_j(u+a)-G_j(u)\|_q &\le C_q a^{1/p}.
 \end{aligned}
 \tag{TrasladarFila}
$$
La primera línea se deduce de (PerfilesContacto) en [objetivo.md](objetivo.md) §55.1 y del orden
$\nu_s^{\beta,0}\le_{\rm est}\rho\le_{\rm est}\rho U^j\le_{\rm est}\mu_s$
en gradientes, donde $U$ es la restricción al sufijo siguiente. Se usa cada extremo para uno de los signos del máximo. El orden se obtiene desplazando la pared hacia la derecha en el acoplamiento desde el pasado como en [frontera crítica](frontera_critica.md) §§12 y 14. El mismo costo vale en el tramo a izquierda de $j$ mientras no se salga del semieje, tomando como ancla su extremo izquierdo y duplicando la oscilación.

Para la segunda línea partimos en $u=0$ por estación de los gradientes y traslación. El minorante de la altura se obtiene trasladando $j$ filas a la derecha el experimento de (LlegarFrontera) y (DesvioFrontera) de §5 de la nota de frontera. El camino puede recorrerse en el sistema original y parte en $j+I$ con $I\ge0$ de norma de orden $k$ a lo sumo $C_k a^\xi$ para todo $k$ fijo, independiente de la entrada. El costo del premio respecto de $a v(s)-s(N_a-I)$ tiene parte negativa de norma $\le C_q a^{1/p}$, y el de la diferencia de entradas corregidas cuesta lo mismo por la primera línea y $\alpha\xi=1/p$.

Para el mayorante, a tiempo inicial comparamos con dos equilibrios de recta, independientes de los relojes de la losa, anclados en el valor de $g_j(0)$ en $j$. Para $a$ grande tomamos $b=a^{\xi-1}$ y usamos la pendiente $s-b$ para los orígenes $\ge j$ y $s+b$ para los $\le j$. En cada lado el máximo de la ventaja inicial del semieje es de norma $O_q(b^{1-\gamma})=O_q(a^{1/p})$. En efecto la tendencia es $-b$ por unidad de distancia y las oscilaciones sobre $m$ sitios cuestan $O_k(m^\alpha)$ por la primera línea y [F] (EspP). Hasta distancia $m_*=\lceil b^{-\gamma}\rceil$ basta esta cota y en $[m,2m]$, $m=2^k m_*$, se usa
$$
          \|(X-bm)^+\|_q\le C_{D,q} m^\alpha
                          (b m^{1-\alpha})^{-D}
$$
para todo $D$ fijo si $X$ es la suma de las oscilaciones. Se obtiene elevando el orden del momento y la serie es sumable. La comparación de entradas se transporta al destino $N_a+j$ por la fórmula de máximos, pues la recta admite todos los caminos del semieje.

En cada uno de los dos equilibrios de pendiente $r=s\pm b$, el incremento centrado a lo largo del desplazamiento $N_a$ tiene norma a lo sumo $C_q a^{1/p}$. Se aplica la primera línea de [I] (TubDos) para el destino dado $N_a$, independiente de los relojes de la recta y de sus gradientes iniciales. La distancia entre el origen característico de ese destino y $j$ tiene todas las normas fijas $O_q(\sqrt a+ab)=O_q(a^\xi)$, luego el error espacial tiene el costo indicado. Por (CU) el cambio de centrado agrega a lo sumo $C_q(ab^2+b\sqrt a)$. Esto prueba la segunda línea para $a$ grande. En un intervalo de duración acotada los saltos de la fila relativa son propios, de módulo a lo sumo $1+|\eta_j|$ en el interior o uno en el borde, o bien de olvido, de módulo a lo sumo $|\eta_{j+1}|+|s|$. Se usa la notación relativa $\eta_k=g_{N+k-1}-g_{N+k}$. Por la primera línea a $m=1$, estación y compensación, la suma de sus módulos tiene toda norma fija acotada uniformemente en $j$. Por ejemplo se eleva la suma a la potencia $q$ pagando el conteo a la potencia $q-1$, y se usa Hölder en la medida de cuenta y probabilidad con el momento de orden $2q$ de los tamaños y los momentos del conteo. Se cubren así también los intervalos de longitud uno con control del supremo interior.

### 2.2. Máximos sobre una caja

Para $a,m\ge1$, $u\ge0$ y $j\ge0$ entero,
$$
  \left\|\sup_{\substack{0\le v\le a\\0\le i\le m}}
           |G_{j+i}(u+v)-G_j(u)|\right\|_q
                       \le C_q (m^\alpha+a^{1/p}).
 \tag{CajaMovil}
$$
En este supremo y los análogos, los índices espaciales son enteros y se permiten también los valores previos dentro de la caja.

En la malla del tiempo entero relativo, se amplían $m,a$ a las potencias de dos inmediatamente superiores. En el nivel $k$ se divide cada uno de los dos intervalos en $2^k$ partes, deteniendo las divisiones de un lado al alcanzar la unidad. Cada nodo tiene un padre en la malla anterior y se lo une a él en un paso horizontal y uno vertical. Los pasos no nulos tienen largo a lo sumo $C m 2^{-k}$ y $C a2^{-k}$ respectivamente. Para $Q>\max(q,2p)$, por (TrasladarFila) el costo máximo en norma $Q$ entre los $O(4^k)$ enlaces es a lo sumo
$$
       C_Q 2^{2k/Q}(m^\alpha 2^{-\alpha k}+a^{1/p}2^{-k/p}).
$$
El nivel inicial tiene un número acotado de enlaces y la suma converge. Las oscilaciones en las unidades terminales de tiempo tienen costo máximo a lo sumo $C_Q(ma)^{1/Q}$ por el control local anterior, absorbible por el mismo mayorante. Si hace falta, se extiende la realización por relojes independientes más allá del horizonte del experimento.

Usaremos también la versión para una recta ordinaria $h^r$ a pendiente $r$ próxima a $s$, con sus gradientes iniciales y relojes independientes de $N$. Sea
$$
           D_j(u)=h^r_{N_u+j}(u)+r(N_u+j)-u v(r).
$$
Entonces
$$
  \left\|\sup_{\substack{0\le v\le a\\0\le i\le m}}
           |D_{j+i}(u+v)-D_j(u)|\right\|_q
            \le C_q \{m^\alpha+a^{1/p}+(|r-s|a)^\alpha\}.
 \tag{CajaRecta}
$$
En efecto para el incremento de duración $w\ge1$ en $j$ fijo la comparación por [I] (TubDos) deja ahora una distancia inicial al ancla de norma $\le C_q(\sqrt w+|r-s|w)$, por (CU), y se usa [F] (EspP). El encadenamiento es idéntico, con un sumando temporal adicional de exponente $\alpha$. El control en las últimas unidades usa los saltos propios y los de traslación de la posición relativa. La recta puede compartir todos los relojes físicos con el sistema de semieje.

### 2.3. El potencial y las dos fases de una trayectoria

Para toda duración $0<a\le t_0$ se obtiene
$$
    \left\|\sup_{0\le v\le a} V_l(u+v)\right\|_q
                      \le C_q H_0 .
 \tag{PotencialMovil}
$$
En particular el máximo del módulo de la diferencia de $V_l$ entre dos fases arbitrarias del intervalo tiene la misma cota. El candidato propio asegura $V_l\ge0$. Al integrar sólo la máscara, por [F] (EspP) y la suma en coronas de §2.1 a separación $\epsilon/2$,
$$
   V_l(w)\le C H_0+
          \sup_{j\ge0}\big(G_j(w)-G_0(w)-\epsilon j/2\big).
$$
Para el máximo de la derecha, hasta $\lceil R_0\rceil$ basta (CajaMovil) con $a=t_0$. En cada corona $[m,2m]$ con $m\ge R_0$ el costo de las oscilaciones antes de restar la deriva, en cualquier norma fija, es $O(m^\alpha)$ incluso para el máximo en tiempo. Se repite la misma suma. Para la medibilidad basta trabajar en tiempos racionales, incluidos los extremos, y pasar a los valores laterales. Más explícitamente, la cola de los excesos sobre la posición propia al truncar $V_l$ en $j\le M$ tiende a cero en norma del supremo al crecer $M$, por esas mismas series de coronas, separando la parte de la máscara con deriva $\epsilon/2$ y la directa con la otra mitad. Los potenciales truncados tienen trayectorias con finitos saltos en el intervalo. Se obtiene la versión con límites laterales por aproximación uniforme sobre una subsucesión.

## 3. El resto de la parte positiva a todo horizonte

Usamos (CargaRevelada) y (MartingalaFisica) de [objetivo.md](objetivo.md) §65.2,
$$
  C_u=\mathcal L_u-\mathcal A_u,\qquad
  \mathcal A_u=\sum_{w\in N\cap(0,u]} P_l(w-) .
$$
Aquí $\mathcal L$ integra sólo en los relojes físicos compensados, con coeficientes $p_j^l$ de la máscara promediada. $\mathcal A$ no decrece. En un intervalo determinista $[b,d]$ de largo a lo sumo $t_0$ se tiene
$$
    \|\mathcal L_d-\mathcal L_b\|_2+
    \|\mathcal A_d-\mathcal A_b\|_2\le C H_0 .
 \tag{CostoBloque}
$$
Para el primer término es la isometría y la segunda línea de (UnaEnergia) de §63, que se obtiene bajo la potencia $p$ sin usar (FilaMovil), con $t_0\epsilon^{3-\gamma}=H_0^2$. Para el segundo se resta el incremento de $C$, de segunda norma $\le C H_0$ por (CajaMovil), (PotencialMovil) y
$$
    C_u=G_0(u)-\epsilon(N_u-\beta u)
          +V_l(u)-V_l(0) - (F_\beta(l)-F_\beta(s))u,
    \qquad F_\beta(r)=v(r)-\beta r .
$$
En efecto $\epsilon\sqrt{t_0}\le H_0$ y la deriva descontada tiene tasa comparable con $\epsilon^2$ por (CU).

En $I_k=[kt_0,(k+1)t_0]$ el supremo del módulo de $C_u+(F_\beta(l)-F_\beta(s))u$ tiene norma de orden $q$ a lo sumo $C_q H_0\sqrt{1+k}$ por (CajaMovil) desde cero, (PotencialMovil) en el bloque y Doob para el Poisson compensado. Para $k\ge1$ la deriva descontada es al menos $c k H_0$. Por truncación con $q$ arbitrariamente grande,
$$
         \left\|\sup_{u\in I_k} C_u^+\right\|_2
                      \le C_M H_0 (1+k)^{-M}
 \tag{BloqueTardio}
$$
para todo $M>0$. Se pueden cortar los intervalos al llegar a $T$.

En (CargaRevelada), en cada olvido $w$ se usan $h_w$ y $d_w$, proyecciones de $C_{w-}$ y $P_l(w-)$ en la información tras la eventual revelación. En el bloque el máximo de los $h_w^+$ tiene cota (BloqueTardio) con un factor dos por Doob aplicado a las proyecciones del mismo supremo positivo. El conteo de olvidos y las épocas son conocidos desde $\mathcal D_{-1}$. La pérdida de cuadrado en $w$ es a lo sumo $2h_w^+ d_w$, y en su media se puede reemplazar $d_w$ por $P_l(w-)$. Al sumar sobre el bloque se aplican Cauchy–Schwarz, (BloqueTardio) y (CostoBloque), con costo total $C_M H_0^2(1+k)^{-M}$. La suma en $k$ converge para $M>1$ y el término terminal en (CargaRevelada) cuesta a lo sumo $C H_0^2$ por Jensen. Esto da la segunda línea de (FranjasCuadradas). Las constantes son independientes de la partición de $N$.

## 4. Dónde pueden estar los ganadores a edades grandes

Recuperamos $L>0$ fijo y trabajamos a un tiempo determinista $b\le T$. En $b$ realizamos la máscara ordinaria independiente con $a_{N_b}(b)=0$. En particular sus gradientes son independientes de los relojes y de la entrada del semieje. El máximo sin promediar es
$$
   M_b=\max_{k\ge0}\{g_{N_b+k}(b)+b_{N_b+k}(b)\},
           \qquad b_i(b)=\max(a_i(b),a_{i+1}(b)).
$$
Por (PerfilesContacto) y las sumas en coronas,
$$
   0\le M_b-g_{N_b}(b),\qquad
   \|M_b-g_{N_b}(b)\|_q\le C_q H_0 .
 \tag{ExtremoFranja}
$$
Para un destino ganador elegimos un óptimo directo hacia él desde el inicio del experimento. En cada tramo utiliza únicamente los cobros autorizados, incluyendo los cobros propios en la pared. Usamos las posiciones de esos caminos a lo largo del tiempo, admitiendo sus dos lados en las marcas físicas. Los máximos se alcanzan y todos esos caminos se pueden estudiar simultáneamente, pues los destinos ganadores son finitos casi seguramente y cada uno sólo requiere un número finito de marcas en ese horizonte.

**Lema de localización.** Para $a\ge t_0$ y $a\le b$ sea $\mathcal B_a$ el suceso de que, para algún ganador y alguna edad $u\in[a,2a]\cap[0,b]$, el camino a tiempo $w=b-u$ esté en una posición relativa
$$
                       j\ge L\epsilon a/2 .
$$
Se mide $j$ desde $N_w$. En un olvido se usa el valor posterior y en una marca física se admiten ambos. Para todo $M>0$ fijo,
$$
            \mathbb P(\mathcal B_a)
                    \le C_{K,L,p,M}(a/t_0)^{-M}.
 \tag{ViejaFranja}
$$
También se obtiene la cota incluyendo el instante inicial en el último bloque.

**Prueba.** Elegimos $\eta\in(0,1/2)$ pequeña según $K,L$ y usamos $r=s-\eta\epsilon$. Construimos un perfil ordinario $h^r$ en la recta con entrada independiente de los olvidos y de los relojes, y **los mismos** relojes físicos. Cada uno de los caminos del semieje es un candidato autorizado para el cobro desde su punto en $w$ en ese sistema ordinario. Si se espera sin cobrar en alguna marca, la altura de la recta sólo mejora. Sea
$$
     Y_b^r=\max_{k\ge0}
          (h^r_{N_b+k}(b)-h^r_{N_b}(b)+b_{N_b+k}(b)).
$$
Tiene norma $O_q(H_0)$ por la separación $r-l\ge\epsilon/2$, [F] (EspP) y la suma en coronas. La ley de los gradientes de la recta en $N_b$ es ordinaria, pues la recta completa es independiente del olvido en su construcción.

Si un óptimo pasa por $x=N_w+j$ entonces
$$
    g_{N_b}(b)\le M_b
        \le g_x(w)-h^r_x(w)+h^r_{N_b}(b)+Y_b^r .
$$
Para el lado anterior a la marca se toman $w-$ en ambos perfiles de la derecha. Se conserva la cota porque a partir de ese corte se incluye la marca en la prolongación. Con los centros de §2 esto da
$$
 \begin{aligned}
  0\le {}& (F_\beta(r)-F_\beta(s))u-\eta\epsilon j
         +\eta\epsilon (N_b-N_w-\beta u)\\
         &+G_j(w)-G_0(b)+D_0(b)-D_j(w)+Y_b^r .
 \end{aligned}
 \tag{CompararFranja}
$$
Se elige $\eta$ de modo que $2C_K\eta^2\epsilon^2 a\le\eta L\epsilon^2 a/8$, usando $F_\beta(r)-F_\beta(s)\le C_K\eta^2\epsilon^2$. En la corona $m\le j\le2m$ con $m=2^k L\epsilon a/2$, $k\ge0$, los dos primeros términos suman a lo sumo $-\eta\epsilon m/2$. Se toma $\epsilon$ pequeño para que $m\ge1$. El supremo del módulo de la suma restante tiene norma de orden $q$ a lo sumo
$$
     C_{K,L,p,q}\big(\epsilon\sqrt a+a^{1/p}
                       +m^\alpha+(\epsilon a)^\alpha+H_0\big)
       \le C'_{K,L,p,q} H_0
                      \big(2^k a/t_0\big)^\alpha .
$$
Para el conteo se usa el proceso de incrementos hacia atrás desde $b$. En los dos perfiles se usa (CajaMovil) o (CajaRecta) desde $\max(0,b-2a)$, duplicando el costo para anclar en $b$. En la última desigualdad se usó $\alpha\ge1/2$, $\alpha>1/p$ y $a/t_0\ge1$. La penalización domina $c_{K,L} H_0 2^k a/t_0$. Por Markov y suma en $k$ resulta (ViejaFranja) tomando $q(1-\alpha)>M$.

El cambio de pendiente en esta prueba puede ser mucho menor que el de la máscara. Con esto se trata también $L$ fijo arbitrariamente pequeño.

## 5. La parte antigua de la predicción

A tiempo $b$ fijamos $n=N''_b$. Mostramos que
$$
           \|(I-\Pi_{n-1}) C_b\|_2\le C_{K,L,p} H_0 .
 \tag{HistoriaFranja}
$$
El índice de proyección es conocido de entrada. El costo no crece con la antigüedad $b$. En particular aquí no se podría usar solamente la cota $O(b^{1/p})$ para la altura centrada.

Condicionalmente en lo revelado, tomamos dos copias independientes de todas las franjas que quedan. El perfil inicial y los olvidos son comunes. Para las dos copias usamos **la misma máscara** adicional de §4, independiente de ambas, con los máximos $M_b^{(1)},M_b^{(2)}$. Como $g_{N_b}(b)+V_l(b)$ es la media de $M_b$ al fijar todos los datos físicos,
$$
          2\|(I-\Pi_{n-1}) C_b\|_2^2
                   \le\mathbb E(M_b^{(1)}-M_b^{(2)})^2 .
$$
La ley de cada realización es la ordinaria del experimento, pues la partición en franjas es determinista dados los olvidos. En $w\le b$, las filas que pueden diferir satisfacen
$$
                 x-N_w\ge N''_b-N''_w .
$$

Usamos los cortes $a=t_0,2t_0,4t_0,\ldots$ estrictamente menores que $b$, y añadimos $a=b$ como último corte. Si $0<b\le t_0$ sólo usamos ese último. Para $a<b$ llamamos bueno al corte si, en **cada** bloque de edades $[d,2d]\cap[0,b]$ con $d=2^k a\le b$, se cumplen
$$
  N''_b-N''_{b-d}\ge L\epsilon d/2
     \quad\text{y}\quad
  \text{no ocurre }\mathcal B_d\text{ en ninguna copia}.
$$
Por (ViejaFranja), Chernoff para Poisson y suma en $k$,
$$
          \mathbb P(\text{corte }a\text{ malo})
                      \le C_M(a/t_0)^{-M}
$$
para todo $M$. Aquí $\epsilon d=(d/t_0) R_0$. Declaramos bueno el último corte por convenio. Sea $a$ el primer corte bueno. En las estimaciones de momentos en cada alternativa de la lista se usa el valor determinista que le corresponde, sin condicionar en el éxito.

Para $a<b$ tomamos $w=b-a$. Hasta $w$, el prefijo de cada uno de los dos caminos ganadores puede realizarse también en la otra copia. En efecto en cada instante de edad $u\in[d,2d]$ su posición está en una franja ya revelada, por las dos condiciones de corte bueno. Las marcas que cobra están por tanto presentes en ambos ambientes y las paredes son iguales. A tiempo $w$ su posición relativa $j$ es menor que $L\epsilon a/2$. El prefijo es óptimo hasta su punto de corte, pues si pudiera mejorarse se mejoraría el premio completo. De ahí que en el punto de corte del primer camino la altura de la primera copia no supere a la de la segunda. Para el punto del segundo camino se tiene la comparación opuesta. En particular
$$
 |g^{(1)}_{N_w}(w)-g^{(2)}_{N_w}(w)|
     \le\sum_{e=1,2}\max_{0\le j\le\lceil L\epsilon a/2\rceil}
                         |G_j^{(e)}(w)-G_0^{(e)}(w)|.
$$
Si $a=b$ la diferencia inicial es cero y no se necesita la comparación. No hay que suponer igualdad de los dos perfiles en las franjas reveladas.

Para pasar a $M_b^{(1)}-M_b^{(2)}$ se suman los módulos de los dos incrementos de $G_0$ desde $w$ a $b$ y los dos excesos de (ExtremoFranja). Los términos de centrado de las alturas en la pared son comunes. Para cada valor de $a$ el mayorante así obtenido tiene norma cuatro, antes de imponer que sea el primer éxito, a lo sumo
$$
      C_L\big((1+\epsilon a)^\alpha+1+a^{1/p}+H_0\big)
                     \le C'_L H_0(1+a/t_0)^\alpha
$$
por (TrasladarFila) y los momentos locales para tiempos pequeños. A partir del segundo valor de $a$ se requiere que haya fallado la prueba en el corte anterior, de edad al menos $a/2$. Aplicando Cauchy–Schwarz a la segunda media con esa indicadora y sumando las cotas con $M>4\alpha$ se obtiene (HistoriaFranja). El caso $b=0$ es inmediato.

## 6. Suma de los cuadrados completos

Fijamos un bloque determinista $(b,d]$ de largo a lo sumo $t_0$ y escribimos $I=\{i:b<w_i\le d\}$. Es una lista de índices consecutivos conocida en $\mathcal D_{-1}$. Para $i\in I$,
$$
    z_i=Q_i C_b+
          Q_i(\mathcal L_{w_i-}-\mathcal L_b)
                    - Q_i(\mathcal A_{w_i-}-\mathcal A_b).
$$
Se estiman las tres sumas de cuadrados por separado.

1. Por ortogonalidad de las proyecciones y (HistoriaFranja),
$$
          \mathbb E\sum_{i\in I}|Q_i C_b|^2
               \le \|(I-\Pi_{N''_b-1}) C_b\|_2^2\le C_L H_0^2 .
$$
La ortogonalidad con índices aleatorios se verifica insertando las indicadoras de pertenencia a $I$, conocidas desde el inicio.

2. Se tiene $\Pi_i(\mathcal L_d-\mathcal L_{w_i-})=0$ para $i\in I$. En efecto no hay simultaneidad con una marca física en $w_i$, y después de esa época las franjas reveladas hasta $i$ están enteramente fuera del sistema. Dados los olvidos, la entrada y las franjas visibles, los relojes restantes son independientes y con sus compensadores originales. Se aplica primero la compensación de integrandos simples y se pasa por isometría como en (MartingalaFisica). Vale también con $\Pi_{i-1}$. Así el segundo sumando se reemplaza por $Q_i(\mathcal L_d-\mathcal L_b)$. La suma de sus segundas medias es a lo sumo $C H_0^2$ por ortogonalidad y (CostoBloque).

3. Para $i\in I$ sea $A_i=\mathcal A_{w_i-}-\mathcal A_b$, $d_i=Q_i A_i$ y $S_j=\sum_{i\in I,i\le j}d_i$. Fuera de la lista se toman $d_i=0$. Las sumas parciales son una martingala en $\mathcal D_j$. La lista de los $A_i$ es no negativa y no decreciente, acotada por $A_*=\mathcal A_d-\mathcal A_b$. Por proyección, suma por partes y Doob,
$$
 \begin{aligned}
       \mathbb E\sum_{i\in I}d_i^2
         &=\mathbb E\sum_{i\in I}d_i A_i
          \le 2\mathbb E[A_*\max_j|S_j|]\\
         &\le 4\|A_*\|_2\left(\mathbb E\sum_{i\in I}d_i^2\right)^{1/2}.
 \end{aligned}
$$
Se puede empezar con una lista cortada en un índice determinista y pasar por convergencia monótona en la cota para la suma de cuadrados. Por (CostoBloque) esto cuesta también $C H_0^2$. No se requiere que los $A_i$ sean conocidos al revelar la franja $i$.

La suma de las tres estimaciones, pagando el factor tres en el cuadrado, da $C_L H_0^2$ por bloque. Partiendo $(0,T]$ en $\lceil T/t_0\rceil$ de ellos se obtiene la primera línea de (FranjasCuadradas).

**Alcance.** En $p=3$ el criterio se puede formular con la media cuadrática completa por franja, sin descartar efectos por el signo de la predicción. La prueba de necesidad usa las estimaciones de oscilación de los perfiles a la potencia pedida y (UnaEnergia). Por eso no da la potencia crítica si sólo se conoce la potencia previa de [G].

## 7. Basta una franja que termina en la pared

En este apartado se **omite la entrada directa** de los datos revelados. En particular desaparecen los índices de las sucesivas revelaciones del criterio final. El reloj que mueve la franja se sigue viendo entero. Mostramos una equivalencia con una pregunta de segunda norma para un único instante ordinario.

### 7.1. Experimento de horizonte $u$

Iniciamos el semieje en su ley estacionaria en $-u$ y fijamos la posición final de la pared en cero. En el tiempo $w\in[-u,0]$ su posición es $N_w=-N((w,0])$. La posición de la franja es
$$
          X_w=-N'((w,0])=N_w+N''((w,0]).
$$
Las dos informaciones $\mathcal H_u^-,\mathcal H_u^+$ contienen las dos listas de olvidos de la losa. La primera añade los relojes físicos de las posiciones $x<X_w$, la segunda los de $x\le X_w$, siempre en el tiempo $w$ y durante toda la losa. Por convención se incluyen también las posiciones suprimidas. **No se dan** ni el perfil de entrada ni el resultado de una máscara auxiliar. Los incrementos de altura usan una sola elección de la constante aditiva. Definimos
$$
 \begin{aligned}
 B(w)&=g_{N_w}(w)+V_l(w)+l N_w-w v(l),\\
 \mathcal Z_u
       &=\mathbb E[B(0)-B(-u)\mid\mathcal H_u^+]
            -\mathbb E[B(0)-B(-u)\mid\mathcal H_u^-].
 \end{aligned}
 \tag{UnaFranja}
$$
El incremento tiene exactamente la ley de $C_u$ del experimento iniciado en cero, incluido su acoplamiento con las marcas tras trasladar las posiciones. La elección de la altura inicial en la pared como cero hace que $B(-u)$ sólo dependa de la entrada y de los olvidos. En esa convención su contribución a la diferencia de proyecciones es cero.

**Teorema.** Para $2<p\le3$ la potencia $p$ equivale a
$$
       \boxed{\displaystyle
          \sup_{u>0}\mathbb E\mathcal Z_u^2
                    \le C_{K,p,L}\epsilon^{2-\gamma}}
 \tag{CostoFranja}
$$
para todo $L>0$ fijo y $\epsilon$ suficientemente pequeño, localmente en $s$. En el extremo el lado derecho es una constante. A parámetros fijos la segunda media es no decreciente en $u$ y el supremo es la segunda media de un límite $\mathcal Z_\infty$ en segunda norma.

Para la monotonía se inicia una realización bilateral de los gradientes con las listas de olvidos, como en [frontera crítica](frontera_critica.md) §12.1. Se pueden trasladar los índices a la posición terminal indicada porque, dados los olvidos, se permutan filas de relojes independientes en cada intervalo entre olvidos. Si $0<u<U$, dentro de la losa menor la franja es la misma. Los datos añadidos en $\mathcal H_u^+$ respecto de $\mathcal H_u^-$, es decir el reloj de la propia franja en la losa menor, son independientes de $\mathcal H_U^-$ condicionalmente en $\mathcal H_u^-$. En efecto, dados todos los olvidos, son un Poisson de tasa uno independiente de los otros relojes y su ley no depende de los olvidos. Por tanto proyectar primero en $\mathcal H_U^-$ y después en $\mathcal H_u^+$ equivale a proyectar en $\mathcal H_u^-$. Para $B(-u)-B(-U)$ las dos proyecciones en la losa menor coinciden. Esa diferencia, en coordenadas relativas, sólo usa información hasta $-u$, y el reloj físico adicional en la losa menor es independiente. Por la regla de la torre se obtiene
$$
              \mathbb E[\mathcal Z_U\mid\mathcal H_u^+]
                             =\mathcal Z_u .
$$
Queda la monotonía. La acotación en segunda norma para cada $\epsilon$ fijo suficientemente pequeño se deduce de la necesidad que probaremos con la potencia previa de [G] (Pol). El límite resulta entonces de la identidad de Pitágoras para la diferencia de dos términos de esta martingala.

### 7.2. Identidad de integración

Volvemos al experimento de §1 en $(0,T]$. Sea $\mathcal D_i^\circ$ la información de los dos olvidos y las franjas de índices $j\le i$, ahora también para $i=-1$, **sin dar la entrada directa**. Escribimos $\Pi_i^\circ$ para sus proyecciones y $z_i^\circ=(\Pi_i^\circ-\Pi_{i-1}^\circ)C_{w_i-}$. Entonces
$$
       \boxed{\displaystyle
        \mathbb E\sum_i (z_i^\circ)^2
                   = L\epsilon\int_0^T\mathbb E\mathcal Z_u^2\,du
                   \le \mathbb E\sum_i z_i^2 .}
 \tag{IntegrarFranja}
$$
Para la desigualdad, ampliar toda la lista inicial de §1 dando las franjas de índices negativos no altera sus proyecciones, porque están fuera del dominio e independientes dadas las listas de olvidos. En la comparación con $\mathcal D_i^\circ$ se quita entonces sólo el perfil inicial. Se cumple $z_i^\circ=\mathbb E[z_i\mid\mathcal D_i^\circ]$. En efecto la franja $i$ es independiente del perfil inicial y de las anteriores dados los olvidos. Luego al proyectar en $\mathcal D_i^\circ$ la predicción hecha antes de revelar $i$ se obtiene la predicción en $\mathcal D_{i-1}^\circ$. Se aplica Jensen.

Para la igualdad usamos Mecke en $N''$. Al insertar un olvido en $u$, éste determina el índice $i=N''_{u-}$, y los datos anteriores al olvido son los del ambiente original. Las proyecciones necesarias se pueden calcular integrando el perfil de entrada y los relojes físicos ocultos con sus leyes independientes dadas las dos listas de olvidos. Esto proporciona versiones medibles también en las listas que contienen una época insertada, sin invocar la ley condicional en un suceso de probabilidad cero. Los relojes y olvidos posteriores al corte no intervienen en esas integraciones. Después de trasladar el extremo terminal de la pared **anterior** al olvido a cero, la franja $i$ a tiempo $w<u$ tiene posición
$$
          N'_w+i-N_{u-}=-N'((w,u)).
$$
Es precisamente la posición de (UnaFranja) en el tiempo trasladado. Las franjas menores dan todas las filas a su izquierda. La ley del perfil relativo inicial es la estacionaria y la de los relojes físicos es invariante por esta traslación determinada por los olvidos. De ahí la igualdad por integración en $u$. La monotonía, la primera línea de (FranjasCuadradas) y $T\to\infty$ dan
$$
        \sup_{u>0}\mathbb E\mathcal Z_u^2
                    \le C_{K,L,p}\frac{H_0^2}{\epsilon t_0}
                    =C_{K,L,p}\epsilon^{2-\gamma}.
$$

### 7.3. Eliminar la condición inicial del suceso de fallo

Damos la recíproca sin suponer la potencia pedida. Para la información $\mathcal D_i^\circ$ sigue valiendo (CargaRevelada) de [objetivo.md](objetivo.md) §65.2 con sus predicciones en la lista nueva. En efecto, omitir la entrada no altera la condición inicial $C_0=0$, ni la compensación de las franjas ocultas. Entre olvidos las integrales físicas usan sólo relojes todavía ocultos, cuyos incrementos futuros son independientes incluso si se da la entrada y se integra después. En cada olvido la pérdida proyectada sigue siendo no negativa. Por la cota del resto por el cuadrado se obtiene
$$
       \mathbb E\sum_i (z_i^\circ)^2
            \ge \mathbb E\big[((\Pi_{N''_T-1}^\circ C_T)^+)^2\big].
 \tag{TerminalFranja}
$$

En un fallo tomamos exactamente la selección, los sucesos $A,E,F$ y las duraciones de §65.4 de la referencia. $A$ sólo usa la entrada, $E$ pide los $J$ puentes altos en la banda determinista $\mathcal B$, y $F$ sólo usa los olvidos. Se tiene $\epsilon=\lambda_* H/R$, $T=(J\tau+r)t$ con $J\tau\ge1$ y $0<r\le1$, $R^2=tH$, $T/t_0\to\infty$. El suceso $E\cap F$ es medible en $\mathcal D^\circ_{N''_T-1}$ porque en $F$ todas las filas de la banda se revelaron. El suceso $A$ puede quedar oculto.

La prueba de §65.4, antes de reemplazar $C_T$ por la proyección, da
$$
 \mathbb E[\mathbf1_{A\cap E\cap F} C_T]
      \ge \mathbb P(A)\mathbb P(E)\mathbb P(F)\,JzH/2
                - C B_{rt}-C_{J,q}H(R_{rt}/n)^{q/2} .
$$
Aquí $z,\pi,\tau>0$ son constantes del puente, $\mathbb P(A)\ge1/2$, $\mathbb P(F)\to1$, $\mathbb P(E)\ge\pi^J$, $n\ge JR$, $B_{rt}\le r^{1/3}H$ y $R_{rt}\le r^{2/3}R$ para cada $r$ fijo y el récord avanzado. Estas cotas son para la versión de cobro vertical en uso. Se conserva la construcción con $E$ creciente en las marcas físicas, pues es la existencia de puentes que alcanzan un umbral dentro de bandas fijas. Una marca adicional no impide cobrar una lista anterior.

Condicionalmente en la entrada y los olvidos, $C_T$ también es creciente en las marcas físicas. En efecto el término terminal $g_{N_T}(T)+V_l(T)$ es la media de un máximo de alturas físicas con primas independientes. Las actualizaciones preservan el orden y cada marca eleva una altura. El centrado y el valor inicial son fijos en este condicionamiento. La asociación de las marcas da
$$
 \begin{aligned}
 \mathbb E[\mathbf1_{A^c\cap E\cap F} C_T]
    &\ge \mathbb P(E)\mathbb E[\mathbf1_{A^c\cap F} C_T]\\
    &\ge \mathbb P(E)\mathbb E C_T\\
    &=-\mathbb P(E)(F_\beta(l)-F_\beta(s))T .
 \end{aligned}
 \tag{AsociarFranja}
$$
Para precisar la asociación, agotamos el espacio de filas y tiempos por particiones finitas cada vez más finas en cajas crecientes. Condicional en los conteos, los puntos de cada celda son independientes uniformes dentro de ella. Por adición de puntos las predicciones de las dos funciones crecientes son crecientes en esos conteos. Para conteos independientes la desigualdad de covarianza sigue por inducción desde la de una variable, que se obtiene multiplicando las diferencias en dos copias. Se pasa por convergencia de las proyecciones en segunda norma, a parámetros fijos. La probabilidad condicional de $E$ es su probabilidad ordinaria, pues la banda no depende de esos datos. Para la segunda línea se usa $\mathbb E[C_T\mid\text{entrada y olvidos}]\le0$ por (MartingalaFisica). La última línea es la media de las pérdidas de olvido por (SoloOlvidos), estación y compensación.

Se elige $\lambda_*$ al comienzo suficientemente pequeño para que, además del requisito de §65.4,
$$
       (F_\beta(l)-F_\beta(s))T
                \le C_K\lambda_*^2 (J\tau+1)H\le JzH/32 .
$$
Es posible independientemente de $J\ge1$. Se elige luego $J$ como en esa prueba y después $r$ pequeño para que los dos errores juntos no superen $\pi^J JzH/32$, fijando finalmente $L$ para la revelación de la banda. Para el récord avanzado se obtiene
$$
                \mathbb E[\mathbf1_{E\cap F} C_T]\ge c H .
$$
Se ha retenido el factor $\mathbb P(E)$ en la pérdida de (AsociarFranja). No se necesita que un error de orden $\lambda_*^2$ sea menor que $\pi^J$ después de elegir $J$. Por la medibilidad terminal, (TerminalFranja) e (IntegrarFranja),
$$
     c^2 H^2\le L\epsilon\int_0^T\mathbb E\mathcal Z_u^2\,du .
$$
Bajo (CostoFranja) el segundo miembro es $O(T\epsilon^{3-\gamma})=o(H^2)$, pues $\epsilon^4T^2\asymp H^2$ y $T/t_0\to\infty$. Esto prueba la suficiencia.

**Lectura del criterio.** A $p=3$ basta controlar en segunda norma la diferencia de dos pronósticos que sólo se distinguen por el reloj de una franja de ancho uno, vista hacia atrás desde un instante ordinario. La posición de esa franja respecto de la pared se conoce antes de revelar su propio reloj. La representación por una martingala en la edad no acota por sí sola su segunda norma al hacer $\epsilon\downarrow0$.

## 8. Se puede fijar $L$ de antemano

**Refinamiento.** En cualquiera de las implicaciones suficientes de §1, §7 y [objetivo.md](objetivo.md) §65 basta **un solo** $L>0$ fijo, por ejemplo $L=1$. Se conserva asimismo la suficiencia con un $L$ variable entre dos constantes estrictamente positivas fijas. Esto permite, por ejemplo, una tasa de la franja igual a $c_l$, con $L=(c_s-c_l)/\epsilon$ acotado por (CU).

Sólo hay que verificar la señal en el fallo de potencia. Detallamos el cambio en §7.3. Para $0<L_-\le L\le L_+$ prefijados se eligen las constantes $\tau,z,D,\pi$ de (PremioEnBanda), que no dependen de $L$. Conservamos $T_1=J\tau t$, $n=\lceil8(D+1)JR\rceil$, $\epsilon=\lambda_* H/R$ y las filas $i_0,i_J$ de §65.4 de la referencia. Esta vez fijamos
$$
      B_*=64(D+1),\qquad
      r=\frac{B_* J}{L_-\lambda_*},\qquad
      T=T_1+r t .
$$
Elegimos $0<\lambda_*<1$ pequeño, luego $J$ entero grande, ambos antes de avanzar en el récord. En particular $r\ge1$ para $J$ grande, $T/t_0\to\infty$ y $\epsilon^4T^2\asymp H^2$ para estos parámetros fijos.

Usamos $A,E$ de §65.4 y el evento $F$ de esa sección con la nueva duración. Se mantienen $\mathbb P(A)\ge1/2$ para $J$ grande por (InicialCorona) e (InferiorCorona), y $\mathbb P(E)\ge\pi^J$. Los dos son independientes y no usan las listas de olvidos. La probabilidad de $F$ tiende a uno, pues $T/R^2=(J\tau+r)/H$ y los olvidos de tipo doble en el tramo nuevo tienen media $L\lambda_* rR\ge B_*JR$. Queda por ello $E\cap F$ medible en la información terminal de §7.3, como en §65.4. Sigue valiendo (BandaAntes) en $A\cap E\cap F$, pues sólo involucra el tramo hasta $T_1$.

### 8.1. Prolongación a velocidad $c_s$

Para la construcción de un camino usamos en el intervalo adicional una máscara auxiliar de pendiente **$s$**, con gradientes terminales ordinarios independientes, y la propagamos hacia atrás con los relojes físicos libres de ese intervalo. Escribimos $a^s,b^s$ para esta máscara y fijamos
$$
                 k=i_J+\lfloor \beta r t\rfloor,\qquad a_k^s(T)=0 .
$$
Desde $i_J$ usamos el camino $x(w)$ de (TuboMascara) para $T_1\le w\le T$. Es un óptimo libre desde esa fila y cobra
$$
                    b^s_{i_J}(T_1)-b^s_{x(T)}(T)
$$
por (TranspuestaLibre). Sea $U$ el siguiente suceso, medible sólo en la prolongación física y la entrada de la máscara auxiliar,
$$
 \begin{aligned}
  &\sup_{T_1\le w\le T}|x(w)-i_J-\beta(w-T_1)|\le n/4,\\
  &b^s_{i_J}(T_1)+s(k-i_J)-rt v(s)\ge -zJH/16,\\
  &\sup_{|y-k|\le n/4+1}|b^s_y(T)-s(y-k)|\le zJH/16 .
 \end{aligned}
$$
Entonces
$$
             \lim_{J\to\infty}\limsup_{\rm récord}\mathbb P(U^c)=0 .
 \tag{ExtenderFranja}
$$
En efecto, por (EscBi) $R_{rt}/n\le C r^{3/4}/J$ y $B_{rt}\le \sqrt r H$. Luego (TuboMascara) en la versión del récord y (CarBi) para el reflejado, usando $b^s\ge a^s$, dan las dos primeras exigencias con probabilidad tendiente a uno en ese orden de límites. Para la tercera, (EspBi) a una escala con radio $2n$ da primera norma $O(J^{2/3}H)$ en ambos sentidos desde $k$, incluyendo el vecino de la máscara. Las constantes de estos controles son uniformes en los múltiplos fijos de $t$ porque [I] §7.1 cubre todas las duraciones grandes en las dos ramas. El límite en el récord se toma primero con $J,\lambda_*,L_-$ fijos.

En $F\cap U$ el camino está estrictamente en el interior, pues parte con $i_J-\beta T_1\ge n+R$. Su desplazamiento $d_x=x(T)-i_J$ satisface $|d_x-\beta rt|\le n/4$ y su premio es al menos $rt v(s)-s d_x-zJH/8$. A tiempo $T$ el potencial verdadero usa la máscara de pendiente $l$. Para cualquier fila $y\ge N_T$ vale
$$
              g_{N_T}(T)+V_l(T)+l N_T \ \ge\ g_y(T)+l y ,
$$
al evaluar en $y$ y promediar la prima. La desigualdad se cumple para todas las filas simultáneamente. Por ello se puede elegir $x(T)$ aunque se haya usado una máscara auxiliar distinta para construir el camino. Sumando a (BandaAntes) queda
$$
 \begin{aligned}
 C_T&\ge JzH/2-zJH/8
            -rt(F_\beta(l)-F_\beta(s))-\epsilon n/4
       \ge JzH/4
       \qquad\text{en }A\cap E\cap F\cap U .
 \end{aligned}
 \tag{SenalFranja}
$$
En la última desigualdad se tomó al comienzo $\lambda_*$ suficientemente pequeño para que
$$
   T(F_\beta(l)-F_\beta(s))+\epsilon n/4\le J zH/64 .
 \tag{PrecioProlongacion}
$$
Es posible porque al dividir por $JH$ el miembro izquierdo es a lo sumo $C_{K,D,\tau}(\lambda_*^2+\lambda_*/L_-+\lambda_*)$ para $H$ grande. Esta elección se conjuga con la de (BandaAntes).

### 8.2. Retirar la condición de prolongación

No es necesario que el fallo de $U$ tenga probabilidad menor que $\pi^J$. En efecto, damos la entrada directa, los olvidos, los relojes físicos en la prolongación y la máscara auxiliar terminal. En las marcas físicas hasta $T_1$, el evento $E$ es creciente y $(C_T)^-$ es decreciente. La asociación que se justificó en §7.3 da
$$
 \mathbb E[\mathbf1_{A\cap E\cap F\cap U^c}(C_T)^-]
      \le\mathbb P(E)\,\mathbb E[\mathbf1_{A\cap U^c}(C_T)^-].
$$
Para estimar el último miembro, usando $V_l(T)\ge0$ y la condición sobre $V_l(0)$ en $A$,
$$
 \mathbb E[\mathbf1_{A\cap U^c}(C_T)^-]
 \le \mathbb E(G_0(T))^-
       +\epsilon\,\mathbb E|N_T-\beta T|
       +(JzH/4+T(F_\beta(l)-F_\beta(s)))\mathbb P(U^c).
$$
Recordemos que $G_0(0)=0$. En el fallo no se usa (TrasladarFila) a la potencia buscada. Aquí $\mathbb E(G_0(T))^-\le C B_T$ por (LlegarFrontera) y (DesvioFrontera) con la extensión al récord $T\ge t$ verificada en [objetivo.md](objetivo.md) §61.1. En detalle el origen $I$ del candidato es independiente de la entrada y tiene primera norma $O(R_T)$. Para la parte negativa de la altura inicial corregida en $I$ se usa el orden en alturas con el equilibrio ordinario de pendiente $s$, y dado $I$ se subdivide en a lo sumo $C(1+I/R_T)$ ventanas de costo medio $O(B_T)$ por (EspBi). La parte negativa del premio corregido cuesta $O(B_T)$ por la propia construcción. Por (EscBi), $B_T\le\sqrt{J\tau+r}\,H$. El costo del conteo dividido por $JH$ tiende a cero en el récord a $J$ fijo. Por (ExtenderFranja) y (PrecioProlongacion) resulta
$$
       \lim_{J\to\infty}\limsup_{\rm récord}
        \frac{\mathbb E[\mathbf1_{A\cap U^c}(C_T)^-]}{JH}=0 .
$$

Dado $\lambda_*$ se puede fijar así $J$ grande con $\mathbb P(A)\ge1/2$, $\mathbb P(F)\ge3/4$, $\mathbb P(U)\ge3/4$ y el error anterior menor que $z/64$ para el récord avanzado. Los cuatro eventos de (SenalFranja) son independientes. Sumando (SenalFranja) en su intersección, el error sobre $U^c$ y (AsociarFranja) sobre $A^c$, obtenemos
$$
             \mathbb E[\mathbf1_{E\cap F} C_T]
                         \ge \mathbb P(E) JzH/32 .
$$
Se termina por (TerminalFranja), o por (CargaRevelada) con la entrada conocida en la versión de §65. La cota inferior se mantiene uniformemente en los $L$ del intervalo al tomar primero las constantes con $L_-$. Esto prueba el refinamiento.

**Alcance de la elección.** La franja puede seguir la velocidad característica de la máscara verdadera, aun cuando sea necesaria una prolongación larga para revelar los datos de la banda. La construcción usa la característica de la pendiente directa exclusivamente para conseguir un candidato en esa prolongación.
