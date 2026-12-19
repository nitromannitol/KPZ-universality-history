# Una sola energía en la pared y una corona de filas

**Resultado bajo (CU).** La segunda desigualdad de (DosCostosPared) de [objetivo.md](objetivo.md) §56 basta por sí sola. En particular la estimación bajo el sesgo de contacto que figura allí se deduce de una cota para las derivadas interiores. Damos también un criterio que usa una sola máscara promediada en una zona espacial lejana, y otro en las paredes paralelas de [frontera crítica](frontera_critica.md) §12. Las estimaciones críticas de estos criterios siguen abiertas.

## 1. Enunciado

Sean $s$ en un compacto interior, $\beta=c_s=v'(s)$ y $l=s-\epsilon$ con $\epsilon>0$ pequeño. Se admiten ampliaciones compactas para las pendientes. Usamos el semieje crítico con gradientes directos en la ley **ordinaria** $\nu_s^\beta$, independiente de una máscara reflejada ordinaria de pendiente $l$. Sean $g$ las alturas directas, $a$ el reflejado con $a_0=0$, $b_i=\max(a_i,a_{i+1})$ y
$$
 \begin{aligned}
 M&=\max_{j\ge0}(g_j+b_j),\quad V_l=\mathbb E_a(M-g_0),\\
 p_i^l&=\mathbb E_a\left[(1+\max(g_i,g_{i-1})+b_i-M)^+\right],
                       \qquad i\ge1 .
 \end{aligned}
$$
El subíndice $a$ integra sólo la máscara a perfil directo fijo. Escribimos $\|w\|^2=\mathbb E\sum_{i\ge1}w_i^2$ sobre la ley directa y $p^l=(p_i^l)_{i\ge1}$. En las diferencias entre pendientes usaremos siempre el mismo perfil directo. Para $2<p\le3$ ponemos
$$
  \theta=\frac{2}{p-1},\qquad \gamma=1+\theta,\qquad
  \sigma=2-\theta=3-\gamma>0 .
$$

**Teorema.** Son equivalentes, localmente uniformemente en $s$,

1. La potencia de presión $\Delta_b(s)\le C_K b^p$ para $b>0$ pequeño.
2. $\|p^{s-\epsilon}-p^{s-2\epsilon}\|^2\le C_K\epsilon^\sigma$.
3. $\|p^{s-\epsilon}\|^2\le C_K\epsilon^\sigma$.
4. Para toda sucesión de pendientes en el compacto, $\epsilon\to0$ y enteros $n\ge1$ con $n\epsilon^\gamma\to\infty$,
$$
    \boxed{\displaystyle
       \mathbb E\sum_{i=n}^{2n}(p_i^{s-\epsilon})^2
                                =o(\epsilon^3 n) .}
 \tag{CoronaPared}
$$

En el extremo cúbico, $\sigma=1$ y $\gamma=2$. El regreso al objetivo es por [I] (Vacio), en particular la suficiencia usa [F] (EspP) en las dos marginales como en [objetivo.md](objetivo.md) §54.1. No se asume una cota de (CoronaPared) para OSBD. Ante el fallo de presión obtendremos la desigualdad contraria en coronas con $n\asymp\sqrt{tH}$ y $\epsilon\asymp\sqrt{H/t}$ en el récord bilateral.

## 2. Telescopar hacia la máscara de la misma pendiente

La implicación $1\Rightarrow2$ es la necesidad de §56.3 de la referencia. Por (DerivaMascara) tenemos $p_i^l\ge0$ y $\sum_i p_i^l\le v(l)$. Mostramos primero que a $s$ fijo,
$$
                       p_i^{s-\epsilon}\to0
             \quad\text{en segunda norma para cada }i\ge1 .
 \tag{EscaparMascara}
$$

**Prueba.** Tomemos en la recta un directo ordinario $h$ de pendiente $s$ y una máscara independiente de la misma pendiente. Con $X_j=h_j+b_j$ se tiene
$$
                         \sup_{j\ge0}X_j=+\infty
                                    \quad\text{casi seguramente}.
$$
En efecto $Y_i=\sup_{j\ge i}X_j-X_i$ es estacionario en $i$ con valores en $[0,\infty]$ por estacionariedad de los incrementos conjuntos. En $\{Y_0<\infty\}$ casi seguramente hay un entero finito $C$ con $Y_i\le C$ para infinitos $i>0$. Basta recurrencia de la traslación en cada evento $\{Y_0\le C\}$. Para tal $i$ esto sólo compara $X_i$ con el supremo **posterior**. Para excluir que ese supremo tienda a $-\infty$ se usa además el balance de incrementos siguiente.

El evento de finitud $A$ es invariante por traslación. En $A$,
$$
        0\le \sup_{j\ge i}X_j-\sup_{j\ge i+1}X_j
                     =X_i-X_{i+1}+Y_i-Y_{i+1}
                     \le (X_i-X_{i+1})^+ .
$$
El primer incremento $X_i-X_{i+1}$ tiene esperanza nula incluso multiplicado por $\mathbf1_A$. En efecto se promedia desde $i=0$ hasta $n-1$ y $(X_0-X_n)/n\to0$ en primera norma por [F] (EspP) a la potencia previa, cancelando las pendientes. La diferencia de los $Y$ es integrable en $A$ por las cotas de la fórmula. Su media sobre $A$ es cero por truncamiento común de ambos, dominación por el módulo de la diferencia y estacionariedad. Así en $A$ el supremo de cola es constante, para todos los índices simultáneamente. Las posiciones recurrentes de arriba verifican pues $X_i\ge\sup_{j\ge0}X_j-C$.

Ahora se hace evolucionar sólo el directo durante una unidad de tiempo con relojes frescos, manteniendo las constantes de las alturas. En esos infinitos sitios cada aumento domina el número de marcas de su fila. Los conteos son independientes Poisson de media uno dados los dos perfiles iniciales. Por tanto en $A$ el nuevo supremo es infinito casi seguramente. Fuera de $A$ lo sigue siendo por monotonía. La ley de los incrementos se conserva y la ancla cambia en una cantidad finita, de modo que $\mathbb P(A)=0$.

Con ancla común cero el directo $g$ de semieje domina en alturas al $h$ anterior en $j\ge0$, por el orden inverso de los gradientes de [frontera crítica](frontera_critica.md) §2. Acoplamos los perfiles directos por separado de la máscara. Así el supremo es infinito para $g$ también. Las máscaras de pendiente $l\uparrow s$ se pueden comparar con la de $s$ en cualquier prefijo fijo por el orden de [A]. El número esperado de unidades de diferencia en los primeros $m$ enlaces es $m(s-l)$, de modo que los valores anclados en ese prefijo coinciden con probabilidad tendiente a uno. Luego $M-g_0\to\infty$ en probabilidad al acercarse las pendientes. Para cada $i$ fijo el candidato posterior relativo a la ancla está ajustado y la ganancia está dominada por $f(\eta_i)$, con $\eta_i=g_{i-1}-g_i$ de momentos locales finitos. Esto prueba (EscaparMascara) por integrabilidad uniforme y Jensen.

Bajo 2, la desigualdad triangular aplicada a $\epsilon,\epsilon/2,\epsilon/4,\ldots$ da una serie sumable de normas de diferencias, de suma $\le C_K \epsilon^{\sigma/2}$. Por (EscaparMascara) el límite en cada coordenada es cero. Esto prueba 3 sin requerir uniformidad en (EscaparMascara). La implicación $3\Rightarrow4$ es inmediata por $\epsilon^\sigma/(\epsilon^3 n)=(n\epsilon^\gamma)^{-1}$.

## 3. Una cota de entrada en el récord de fallo

Suponemos que falla la potencia $p$ y elegimos el récord de [I] (RecBi), (EscBi), con pendiente $s$, $H\to\infty$, $c_0 H^{p_0}\le t=o(H^p)$ para una potencia previa $p_0>2$, $R=\sqrt{tH}$, $d=H/R=R/t$. Se usa la ampliación compacta para cubrir las pendientes del récord y sus perturbaciones.

### 3.1. Perfil inicial de la pared

Para los gradientes de ley $\nu_s^\beta$ escribimos
$$
       A_j=\mathbb E(g_j-g_0+sj)
            =\sum_{i=1}^j(s-\mathbb E\eta_i)\ge0 .
$$
La función $j\mapsto A_j$ es no decreciente por el orden respecto del equilibrio ordinario. Se tiene
$$
       A_{\lceil xR\rceil}\le C x^{2/3}H
                       \qquad(x\ge1)
 \tag{EntradaCorona}
$$
uniformemente para los índices avanzados del récord.

**Prueba.** Para $T\ge t$ se cumplen
$$
                         A_{\lfloor R_T\rfloor}\le C B_T
$$
con las escalas de (EscBi). Se usa (CotaCorriente) de [frontera crítica](frontera_critica.md) §§5–6 con el mismo reloj crítico $\beta=c_s$ en los dos lugares de esa fórmula. En detalle, sobre un intervalo $[0,T]$ iniciado en $\nu_s^\beta$ con ancla cero, la media de la altura en el borde final $N_T$ más $sN_T-Tv(s)$ es cero por estacionariedad de los gradientes y compensación del olvido. En (LlegarFrontera) se elige un camino sin consultar la entrada, con origen $j\ge0$ y premio $L$. Al usarlo en la entrada aleatoria obtenemos
$$
                \mathbb E A_j
         \le \mathbb E(Tv(s)-s(N_T-j)-L)^+\le C B_T.
$$
Por (OrigenFrontera), en el éxito del primer ensayo de parámetro fijo $D$ suficientemente grande, $j\ge D R_T/2$. La probabilidad de éxito es al menos $1/2$, con lo que se concluye la cota a duración $T$.

Verificamos la extensión a $T\ge t$, pues el segundo régimen de §5 de esa nota se enuncia para $T\le t$. Para **toda** $T\ge t$, (EscBi) da $T^{1/3}\le B_T\le\sqrt T$ y $R_u/R_T\le (u/T)^{2/3}$ para $u\le T$. Por tanto se conservan las dos desigualdades de (MargenFrontera), las cotas del Poisson y la conexión final con $U\in[B_T,2B_T)$. En las losas de edad $u$ entre $2U$ y $T$, las perturbaciones de pendiente están acotadas por $C T^{1/100-1/16}$ y las duraciones por debajo por $B_T\ge T^{1/3}$. Esas pendientes y duraciones están dentro de la ventana de [I] §7.1 uniformemente, pues $T\ge t\ge c_0 H^{p_0}$, el margen de pendiente es al menos un múltiplo fijo de $H^{-1/10^8}$ y la duración mínima pedida allí es $H^{1/1000}$. El umbral relativo de tubo es al menos un múltiplo de $D(T/u)^{1/24}$. Así (TubBi) da el mismo fallo sumable en las losas. Los costos con (CarBi) y (EspBi) suman como antes por $d_u^2/u=D^2 B_T(u/T)^{1/4}$, con $d_u=D R_T(u/T)^{5/8}$. Se repiten los ensayos hasta $D\le T^{1/100}$, pagando cada uno tras el primero por Cauchy–Schwarz con el fallo anterior, y en el fallo total el camino vertical cuesta $O(T)$ con probabilidad menor que toda potencia negativa de $T$. No se usa control de presión a la potencia que falla. Para deducir (EntradaCorona) se escoge $T\ge t$ con $R_T=2xR$ y se usa $B_T\le (2x)^{2/3} H$.

### 3.2. El máximo promediado al comenzar

Para toda $\lambda>0$ fija ponemos $\epsilon=\lambda d$, $l=s-\epsilon$. Entonces
$$
                            V_l=O_{\mathbb P,\lambda}(H)
 \tag{InicialCorona}
$$
en $\nu_s^\beta$, es decir que $V_l/H$ se mantiene ajustada al avanzar en el récord. Además para $x\ge1$ y $0\le j\le xR$,
$$
         \mathbb E(g_j-g_0+sj)^-\le C x^{2/3}H .
 \tag{InferiorCorona}
$$

En efecto acoplamos con el directo ordinario $h$ a pendiente $s$ con la misma ancla como en §2. Entonces $g_j-h_j$ es no negativo, no decreciente y de media $A_j$. Los máximos de las oscilaciones corregidas de $h$ y de $a$ (también de $b$ respecto de $a_0$) hasta $xR$ tienen norma de orden $q$ a lo sumo $C_q x^{2/3}H$ por (EspBi) con $R_T=2xR$, incluyendo el vecino de la máscara. Esto prueba (InferiorCorona). Además
$$
 V_l\le
 \sup_{j\ge0}(g_j-g_0+sj-\epsilon j/2)+
 \mathbb E_a\sup_{j\ge0}(b_j-lj-\epsilon j/2).
$$
El primer supremo es ajustado en escala $H$. Hasta $R$ basta la primera norma y en $xR\le j\le2xR$ con $x\ge1$ la probabilidad de contribución positiva es a lo sumo $C\lambda^{-1} x^{-1/3}$ por (EntradaCorona) y Markov. Se suman los $x$ diádicos desde un valor grande. 
Para el segundo supremo el costo en media en cada corona es $\le C_q H x^{2/3}(\lambda x^{1/3})^{1-q}$ usando momentos del máximo de la máscara, y se suma con $q>3$. Queda demostrado (InicialCorona).

## 4. Una martingala y una excursión a la derecha de la pared

### 4.1. Compensación

En coordenadas físicas sea $N$ el conteo de olvidos de tasa $\beta$ desde tiempo cero. Sea $G(u)=g_{N_u}(u)$ la altura del borde, y evaluemos $V_l(u)$ y las demás funciones de gradientes en el perfil relativo a esa pared. En las fórmulas dinámicas la máscara está promediada. Con $S=g_0+b_0-\max_{j\ge1}(g_j+b_j)$ en coordenadas relativas y $P_l=\mathbb E_a S^+$, $q_l=\mathbb P_a(S\ge0)+\beta P_l$, se cumple
$$
 \begin{aligned}
     &G(T)+V_l(T)-G(0)-V_l(0)+lN_T-Tv(l)\\
     &\qquad=L_T+K_T-\int_0^T q_l(u)\,du ,\\
 L_T&=\sum_{x\in\mathbb Z}\int_0^T\mathbf1_{\{x>N_{u-}\}}
                   p_{x-N_{u-}}^l(u-)\,(d\Pi_x(u)-du),\\
 K_T&=-\int_0^T P_l(u-)(dN_u-\beta\,du),
 \end{aligned}
 \tag{CorrienteCorona}
$$
donde $\Pi_x$ es el conteo del reloj de fila física $x$. La entrada es ordinaria estacionaria del semieje, independiente de los futuros.


En efecto en un olvido $G$ cambia en $-\eta_1$ y $V_l$ en $\eta_1-l-P_l$. En los otros relojes se aplica (DerivaMascara) de §56 de la referencia, en particular la suma de aumentos es $v(l)-\mathbb P_a(S\ge0)$. Estas identidades se compensan primero con los máximos en prefijos finitos. Las mismas dominaciones de §§56.1–2 permiten pasar al límite en segunda norma para los extremos, la deriva integrada y las integrales compensadas por isometría y estacionariedad. Esto da también versiones previsibles de los integrandos como límites de los de prefijos. A separación fija positiva no se necesita uniformidad en las constantes del truncamiento.

A tiempo ordinario $\beta\mathbb E P_l\le C_K\epsilon^2$ por (ContactoPared). Como $P_l$ tiene momentos locales uniformes de todo orden por $S^+\le(\eta_1+b_0-b_1)^+$, para cualquier $0<\alpha<1$ fijo
$$
             \mathbb E K_T^2\le C_{K,\alpha}T\epsilon^{2-\alpha}.
$$
En la elección $\epsilon=\lambda d$ con $\lambda$ fija y $T=O(t)$ esto es $o(H^2)$, pues
$$
       t d^{2-\alpha}/H^2=H^{-1}(t/H)^{\alpha/2}
                          =o(H^{\alpha-1})
$$
por $t=o(H^3)$. La parte no martingala en (CorrienteCorona) tiene signo favorable para detectar fluctuaciones positivas.

### 4.2. Trayectorias de premio alto

Usamos la excursión de [auditoría de vacío](auditoria_vacio.md) §3 con el confinamiento de [multilineas.md](multilineas.md) §24.3, como en [frontera crítica](frontera_critica.md) §3.2. En duración $\tau t$ existe un desplazamiento entero $m$ con $|m-\beta\tau t|\le D R$ tal que con probabilidad $\ge\pi$ se alcanza entre dos extremos deterministas con ese desplazamiento un premio $\ge\tau t v(s)-s m+zH$ dentro de una banda de radio $D R$ alrededor del segmento que los une. Aquí $\tau,D,\pi,z>0$ son fijos. La existencia de ese camino usa sólo los relojes en la banda. La orientación espacial es ahora hacia la derecha **respecto de la pared**, por lo que los caminos no usarán las marcas suprimidas.

Para un entero $J$ fijo grande, pongamos
$$
        T=J\tau t,\qquad n=\left\lceil8(D+1)JR\right\rceil,\qquad
        i_0=\lfloor3n/2\rfloor,\qquad i_J=i_0+Jm.
$$
El evento $E$ de éxito en cada una de $J$ bandas consecutivas concatenadas desde $i_0$ hasta $i_J$ tiene probabilidad al menos $\pi^J$ por independencia. Toda la prueba usa relojes del conjunto determinista
$$
       \mathcal B=\{(x,u):0<u\le T,\quad n+R\le x-\beta u\le 2n-R\},
$$
pues la desviación respecto de la recta desde $i_0$ es a lo sumo $(J+1)D R$. Cuando
$$
                      F=\{\sup_{0\le u\le T}|N_u-\beta u|\le R\}
$$
se cumple, los sitios de $\mathcal B$ tienen índice relativo a la pared entre $n$ y $2n$ y los caminos de la prueba son admisibles para el semieje. 
Además $\mathbb P(F)\to1$ por $T/R^2=J\tau/H$.

En $E\cap F$, evaluando la máscara promediada en el sitio final $i_J$ y usando que la media del reflejado anclado en la pared vale $l(i_J-N_T)$ allí, tenemos
$$
 \begin{aligned}
 G(T)+V_l(T)+lN_T
    &\ge g_{i_J}(T)+li_J\\
    &\ge g_{i_0}(0)+Tv(s)-s Jm+JzH+li_J .
 \end{aligned}
$$
En consecuencia el lado izquierdo de (CorrienteCorona) es al menos
$$
 g_{i_0}(0)-G(0)+s i_0-V_l(0)+JzH
              -\epsilon i_0+T(v(s)-v(l))-\epsilon Jm .
$$
El costo de los tres últimos términos tras $JzH$ es a lo sumo $C(\lambda+\lambda^2)JH$ usando (CU), $T=J\tau t$ y $\epsilon=\lambda H/R$. Fijamos $\lambda>0$ pequeño para que sea $\le JzH/4$. Después elegimos $J$ suficientemente grande para que el evento de entrada
$$
        A=\{ V_l(0)+(g_{i_0}(0)-G(0)+s i_0)^-\le JzH/4\}
$$
tenga probabilidad $\ge1/2$ para los índices avanzados. Esto se puede hacer por (InicialCorona) ya con $\lambda$ fijada y por (InferiorCorona) a $x=O_D(J)$ con costo a lo sumo $C_D J^{2/3}H$. En suma, sobre $A\cap E\cap F$,
$$
                          L_T+K_T\ge JzH/2 .
$$

### 4.3. Localización en la corona

Los tres eventos son independientes. Como $\|K_T\|_2=o(H)$, eventualmente
$$
                  \mathbb E[\mathbf1_{A\cap E\cap F}L_T]\ge c_1 H
$$
para una constante $c_1>0$. En $L_T$ sólo contribuye en esta media la integral en $\mathcal B$. En efecto se pueden revelar de entrada todos los olvidos y los relojes de $\mathcal B$ en el intervalo completo además de la configuración inicial. Los relojes fuera de $\mathcal B$ conservan la compensación respecto del tiempo al revelar el exterior hasta la época corriente, y los integrandos originales siguen siendo previsibles en esa filtración. Las aproximaciones para la integral de segunda norma siguen siendo válidas por isometría. El indicador completo es medible en los datos iniciales de esa revelación.

En la integral restante podemos poner además el indicador de rango relativo $n\le x-N_{u-}\le2n$ porque en $F$ se cumple en toda la banda. Esta igualdad vale por ejemplo condicionando primero en los olvidos. Volvemos a la filtración ordinaria sin revelar los relojes de la banda y aplicamos Cauchy–Schwarz e isometría a esa integral restringida. Queda
$$
 \begin{aligned}
       c_1^2 H^2
        &\le \mathbb E\int_0^T \sum_{i=n}^{2n}(p_i^l(u-))^2\,du\\
        &=T\,\mathbb E\sum_{i=n}^{2n}(p_i^l)^2 .
 \end{aligned}
$$
Como $n\asymp R$, $\epsilon^\gamma n\to\infty$ por $H/R^{2/(p+1)}\to\infty$, y $\epsilon^3 n\asymp H^2/t$. Esto contradice (CoronaPared). Las constantes pueden ser pequeñas pero $\lambda,J$ y la anchura relativa se fijaron antes de avanzar en el récord. Se ha probado $4\Rightarrow1$, completando el teorema.


## 5. La variante con cobros verticales en la pared

En los dos apartados finales tomamos **todos** los cobros verticales unitarios en la fila física de la pared, con la notación $\lambda=1$ de [frontera crítica](frontera_critica.md) §14. El parámetro de pendiente $\epsilon/d$ usado en §4 puede seguir siendo cualquier constante pequeña, independiente de esta elección. En lo sucesivo el perfil directo tiene ley $\nu_s^{\beta,1}$ de esa nota y se mantienen $\beta=c_s$, $l=s-\epsilon$. El vector de respuestas contiene ahora la coordenada de la marca propia,
$$
         p^l_0=\mathbb P_a(S\ge0),\qquad
         S=g_0+b_0-\max_{j\ge1}(g_j+b_j).
$$
Para $i\ge1$ se usa la misma fórmula de §1 en la nueva ley. Por (DerivaMascara) y (SoloOlvidos),
$$
    \sum_{i\ge0}p_i^l=v(l),\qquad
    \beta\mathbb E P_l=F_\beta(l)-F_\beta(s)\asymp_K\epsilon^2,
    \qquad F_\beta(x)=v(x)-\beta x ,
$$
con $P_l=\mathbb E_a S^+$. En efecto la marca propia aumenta sólo $g_0$ en uno y la ganancia media del máximo es $p_0^l$ por integralidad.

**Proposición.** El teorema de §1 sigue valiendo para esta ley, con las normas de 2 y 3 que incluyen la fila cero. En 4 las filas siguen siendo $n,\ldots,2n$.

**Prueba.** La ley está entre la de supresión completa y el equilibrio ordinario en orden estocástico de gradientes, por §14.1 de la nota citada. Esto conserva las cotas de perfil en (PerfilesContacto), las comparaciones de §2 y las de §3.2. Para (EntradaCorona) el déficit medio sólo disminuye. Si se tiene la potencia $p$, de (PerfilesContacto) resulta $\mathbb E V_l\le C_K\epsilon^{-\theta}$ por §55.3 de [objetivo.md](objetivo.md). Sean $l_1=s-2\epsilon,l_2=s-\epsilon$, $Z=V_{l_2}-V_{l_1}\ge0$, $B=P_{l_1}-P_{l_2}\ge0$ y $b=F_\beta(l_1)-F_\beta(l_2)$. El orden de estas dos variables usa el de máscaras, como en §56 de esa referencia. En el generador de esta versión la deriva de $Z$ es $-b+\beta B$, ya que su incremento en la marca propia es $p^{l_2}_0-p^{l_1}_0$ y en un olvido es $B-\epsilon$. Por tanto
$$
   b\,\mathbb E Z=\beta\mathbb E[ZB]+
              \tfrac12\|p^{l_2}-p^{l_1}\|^2+
              \tfrac\beta2\mathbb E(B-\epsilon)^2 .
$$
Esto implica 2. Se justifican las compensaciones por los mismos recortes de §56, con el ingreso propio adicional de módulo acotado. La desaparición en segunda norma a pendiente idéntica de la coordenada cero sigue de (EscaparMascara), usando $S\ge0$ como evento en lugar de una ganancia interior. Por tanto 2 implica 3 y 4 también para esta ley.

Finalmente en (CorrienteCorona) la suma en la integral directa incluye $x=N_{u-}$ y ahora $q_l=\beta P_l$. El integrando de $K_T$ es el mismo en forma y conserva el costo $o(H^2)$ en segundo momento por la media de $P_l$ y los momentos locales uniformes. La señal de §4.2 está enteramente en el interior cuando se cumple $F$, de modo que funciona en el proceso con el nuevo cobro. La proyección de §4.3 sigue sin utilizar las marcas propias, pues el sitio de la pared está fuera de la banda en $F$. Así también en esta versión la condición 4 implica la potencia. No se usó que el sobrepaso controle directamente la probabilidad del empate.

## 6. Asimetría en dos experimentos con paredes paralelas

Usamos la construcción estacionaria de [frontera crítica](frontera_critica.md) §§12 y 14.6 en esta misma variante. La pared $i\in\mathbb Z$ está a tiempo $u$ en $N_u+i$ y comparte todos los relojes físicos y olvidos con las demás. A tiempo cero la pared cero está en el origen. Sea $g^{(i)}$ su perfil en filas físicas, con las constantes de alturas relativas provistas por esa construcción y una única ancla arbitraria. Fijamos los datos directos conjuntos. La máscara $a$ a tiempo ordinario es independiente de ellos y común a todas las paredes, con $b_j=\max(a_j,a_{j+1})$. Definimos
$$
 \begin{aligned}
 M_i&=\max_{x\ge i}(g_x^{(i)}+b_x),&
 P_i&=\left(g_i^{(i)}+b_i-\max_{x>i}(g_x^{(i)}+b_x)\right)^+,\\
 B_i&=M_i-M_{i+1},&
 S_n&=M_0-M_n=\sum_{j=0}^{n-1}B_j,\qquad n\ge1 .
 \end{aligned}
$$
Aquí $P_i$ es el sobrepaso sin promediar y $B_i$ la masa entre paredes, sin relación con las escalas de §3. Usamos barras para integrar sólo en la máscara. Por (Paralelas), (MarcadoresParalelos) y (SoloOlvidos),
$$
      B_i\ge P_i\ge0,\qquad \mathbb E B_i=\epsilon,\qquad
      \mathbb E P_i=f_\epsilon:=(F_\beta(l)-F_\beta(s))/\beta
                                   \asymp_K\epsilon^2.
$$
Usaremos que $B_i$ tiene un momento uniforme de orden estrictamente mayor que uno. En efecto $P_i$ está dominado por la parte positiva de la diferencia de dos puntajes vecinos, con todos los momentos locales uniformes. Además
$$
       B_i\le P_i+g^{(i)}_{i+1}-g^{(i+1)}_{i+1}.
$$
La última diferencia es la masa total de las discrepancias entre el sufijo y la pared siguiente. En efecto las diferencias de alturas en el dominio común son no negativas, no crecientes y su media a distancia $j\ge1$ de la pared $i$ es precisamente el déficit de gradiente $e_j^1(s)$ por §12.1 y §14.6 de la referencia. Este déficit es $\le C_K j^{-\omega}$ para algún $\omega>0$ por comparación con $e_j^0$ y la potencia previa. Por ello la masa restante después de las primeras $m$ coordenadas tiene media $\le C_K m^{-\omega}$. Las primeras $m$ tienen masa de norma de orden $q$ a lo sumo $C_q m$ por los momentos locales de gradientes en ambas leyes. Tomando $m=\lfloor x^{1/2}\rfloor$ para $x\ge4$, la cola de la masa total en $x$ es $\le C_q x^{-q/2}+C x^{-1-\omega/2}$. Así se tiene el momento anunciado, suficiente para integrar productos con sobrepasos.

### 6.1. Dos fórmulas exactas

Escribimos $\mathbf p_i$ para el vector de respuestas de la pared $i$ con la máscara promediada, **en índices físicos**. A tiempo cero su componente $x$ vale cero para $x<i$, y para $x\ge i$ es $p^l_{x-i}$ en el perfil visto desde dicha pared, incluyendo la fila propia como en §5. Por estacionariedad espacial cada $\mathbf p_i$ tiene la misma norma $\|p^l\|$. Se cumplen
$$
 \boxed{\begin{aligned}
    2\beta\mathbb E[\overline S_n(\overline P_0-\overline P_n)]
       &=\|\mathbf p_0-\mathbf p_n\|^2
                       +\beta\mathbb E(\overline P_0-\overline P_n)^2,\\
             2\mathbb E[S_n(P_0-P_n)]
       &=\mathbb E(P_0-P_n)^2 .
 \end{aligned}}
 \tag{DosMascarasPared}
$$
La primera usa una máscara nueva para medir las masas y la segunda usa la misma que para los sobrepasos.

**Prueba de la primera identidad.** Seguimos $\overline S_n$ en coordenadas móviles, imponiendo la ley ordinaria de una máscara independiente al promediar en cada estado directo. Se tiene
$$
 \overline S_n=G_0-G_n-ln+V_l^{(0)}-V_l^{(n)}
$$
con $G_i$ la altura directa del borde $i$ y $V_l^{(i)}$ el potencial en sus propios gradientes. La deriva de la diferencia es $-\beta(\overline P_0-\overline P_n)$ por (CorrienteCorona) en la versión de §5. En efecto en una marca de fila la variación es la diferencia de las respuestas en la fila y suma cero sobre las filas. En cada olvido la variación es $-\overline P_0+\overline P_n$.

Para la compensación sin presuponer un segundo momento del propio $\overline S_n$ usamos en $[0,\infty)$ la función $f_L(x)$ igual a $x^2$ hasta $L$ y continuada por su recta tangente. Es integrable por la primera norma de $\overline S_n$. En un salto $d$ la diferencia respecto de $2(x\wedge L)d$ es no negativa, está dominada por $d^2$ y tiende a $d^2$ al crecer $L$. Se puede sumar la regla de los saltos trayectoria a trayectoria. En efecto en un intervalo acotado la suma de los módulos de los incrementos de marca de cada máximo promediado es integrable por $\sum_x(\mathbf p_i)_x=v(l)$ y compensación. Estos incrementos y los de olvido representan todos los cambios por la versión sin compensar de (CorrienteCorona), con las convergencias de §4.1. Así los recortes lineales tienen la misma regla de suma por aproximación con saltos finitos. Al aplicar estacionariedad y compensar se pasa luego $L\to\infty$ por dominación. Los productos entre $\overline S_n$ y los sobrepasos son integrables por el momento anterior y Hölder, y las sumas de los cuadrados de saltos son integrables por la cota de masa de las respuestas y los momentos de los sobrepasos. Esto prueba la primera línea.

**Prueba de la segunda.** Ahora se construye la máscara hacia atrás en los propios relojes físicos de un tramo acotado, con ley terminal ordinaria independiente. La diferencia sin promediar se conserva en todas las marcas físicas por trasposición y cobro vertical propio. En cada olvido cambia en $-(P_0-P_n)$ en los datos anteriores. Al insertar el olvido se pueden usar los directos anteriores y la máscara física posterior. Esta última no consulta los olvidos y conserva su ley independiente de los directos anteriores en diferencias, por traslación y estacionariedad. No se pide que los sobrepasos sean previsibles en la filtración directa. 
Se aplica Mecke en el reloj de olvidos y la misma función $f_L$ usando estacionariedad en ambos extremos. El paso al límite por dominación es el mismo y se cancela la tasa $\beta$. Queda (DosMascarasPared).

### 6.2. Criterio de una diferencia de masas

Pongamos
$$
                 Z_n=\sum_{j=0}^{n-1}(B_j-B_{-1-j}).
$$
Sesgamos por el sobrepaso $P_0/f_\epsilon$ en una pared fija y un instante ordinario. En $\mathbb E^*_{\rm com}$ conservamos para $Z_n$ la máscara de ese sesgo. En $\mathbb E^*_{\rm ind}$ mantenemos las paredes directas completas y tomamos una máscara nueva independiente al calcular $Z_n$. Se tiene, para todo $\alpha>0$ pequeño,
$$
 \begin{aligned}
  2\beta f_\epsilon\,\mathbb E^*_{\rm ind} Z_n
       &=\|\mathbf p_0-\mathbf p_n\|^2
                     +\beta\mathbb E(\overline P_0-\overline P_n)^2,\\
  2 f_\epsilon\,\mathbb E^*_{\rm com} Z_n
       &=\mathbb E(P_0-P_n)^2=O_{K,\alpha}(\epsilon^{2-\alpha}).
 \end{aligned}
 \tag{AsimetriaPared}
$$
En efecto se trasladan los términos con $P_n$ de (DosMascarasPared) en $-n$ etiquetas y se usan los momentos locales del sobrepaso, interpolando con su primera norma. Ambas medias sesgadas son no negativas aunque la variable $Z_n$ tenga signo. La segunda ya cumple $o(\epsilon n)$ uniformemente para $n\epsilon^\gamma\to\infty$ al tomar $0<\alpha<1$.

**Corolario.** En los mismos compactos y rangos que en §1, la potencia $p$ equivale a cada una de
$$
 \boxed{\begin{aligned}
      &\sup_{n\ge1}\mathbb E^*_{\rm ind} Z_n\le C_K\epsilon^{1-\gamma},\\
      &\mathbb E^*_{\rm ind} Z_n=o(\epsilon n)
                 \qquad(\epsilon\to0,\ n\epsilon^\gamma\to\infty).
 \end{aligned}}
 \tag{CompararParedes}
$$
Para verlo, la potencia da $\|p^l\|^2\le C_K\epsilon^{3-\gamma}$ por §5. Se aplica la primera línea de (AsimetriaPared), usando Jensen para los sobrepasos y la cota de la segunda línea con $\alpha<1$. Esto prueba la primera exigencia, que implica la segunda. A la inversa, bajo la segunda exigencia $\|\mathbf p_0-\mathbf p_{2n+1}\|^2=o(\epsilon^3 n)$ en ese régimen. Pero en las filas $n,\ldots,2n$ el segundo vector es cero. Aplicamos (CoronaPared) en §5 y se recupera la potencia.

Equivale por tanto también a la última exigencia para la diferencia de las dos medias sesgadas. En términos de la covarianza sobre la máscara condicional en todos los directos, esta diferencia es
$$
            -f_\epsilon^{-1}\mathbb E
                       \operatorname{Cov}_a(P_0,Z_n).
$$
El cálculo por conservación de masa para una misma máscara no se transfiere a dos independientes sin controlar esa covarianza. El problema pendiente en el extremo es hacerla $o(\epsilon^3 n)$ en el régimen $n\epsilon^2\to\infty$.

