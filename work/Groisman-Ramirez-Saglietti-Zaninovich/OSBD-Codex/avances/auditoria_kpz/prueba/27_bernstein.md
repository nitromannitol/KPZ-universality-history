# Gradientes y corrientes con cola de Bernstein

Continuamos sin (CU). En la ley ordinaria del equilibrio se cumplen, para $n\ge1$, $x\ge0$ y constantes locales,
$$
 \begin{aligned}
      \mathbb P\{|S_n-rn|>x\}&\le C e^{-d\min(x^2/n,x)},\\
      \log\mathbb E e^{u(S_n-rn)}&\le Cnu^2\qquad(|u|\le d').
 \end{aligned}
 \tag{Bernstein}
$$
El orden de la presión aún no interviene.

## El déficit del máximo libre

Para una pendiente $z$ de la ampliación, sea $W_t^i(z)$ el máximo de $H+z\Delta i$ con origen libre y destino $i$ dado, en duración $t$. Sea $D_t=(t v(z)-W_t^0(z))^+$. Entonces para $d_0>0$ suficientemente pequeño
$$
                   \mathbb E\exp(d_0 D_t/B_t(z))\le 2,\qquad t\ge1 .
 \tag{Piso-libre}
$$
Por (Tránsito-propio) la media de $D_t/B_t(z)$ es acotada. Eligiendo sucesivamente hacia atrás un ganador del máximo libre en cada una de $m$ losas iguales, resulta $D_t\le\sum_{k=1}^m D_{t/m}^{(k)}$ con copias independientes. En efecto el extremo en cada búsqueda está determinado por los relojes posteriores y el máximo tiene la misma ley para cualquier traslación de ese extremo.

Fijemos $m$ con $B_t(z)\ge2B_{t/m}(z)$ para $t\ge m$ por (Reloj). Si vale (Piso-libre) a duración $t/m$, entonces la esperanza a duración $t$ con exponente doble es $\le2^m$. Separando en $D_t/B_t(z)\le A$ y su complemento, por Cauchy–Schwarz la esperanza al exponente pedido es a lo sumo $e^{d_0 A}+2^{m/2}\sqrt{C/A}$. Elegimos $A$ grande y luego $d_0$ suficientemente pequeño para obtener la cota y la base $1\le t\le m$, donde $D_t\le t v(z)$ por permanencia. Esto cierra la inducción.


## Óptimos desde una recta

Tomemos $0<a\le a_0$ pequeño, $w=w_a(r)$, $|z-r|\le a$, $s\le T\le Ls$, $L\ge1$ fijo y $N=s a^2 w$. Para una fila terminal $i$ dada a tiempo cero y cualquier $\varepsilon>0$, salvo probabilidad $\le C_{L,\varepsilon} e^{-d_{L,\varepsilon}N}$ se tiene
$$
 \begin{aligned}
              |W_T^i(z)-T v(z)|&\le\varepsilon s a w ,\\
       \sup_{0\le u\le T}|i(-u)-i+u v'(z)|&\le\varepsilon s w
                     \qquad\text{para todos sus óptimos}.
 \end{aligned}
 \tag{Óptimo-afín}
$$

Para probarlo fijemos $M$ grande, $b=M/a$ y $t'=t_z(b)$. Por (Radios) y comparación de centros a radio $a$,
$$
     d M^{-\beta} w\le w_{a/M}(z)\le C M^{-\alpha} w,\qquad
      d N M^{-2-\beta}\le T/t'\le C L N M^{-2-\alpha}.
$$
Basta el rango $N$ grande según $M$, con $T/t'\ge2$. Para los caminos que llegan a $i$, por (Multiescala) a $z$ y con la celda de esa llegada prescrita,
$$
          \frac{Z_z}{b}+k\frac{\operatorname{osc}(i(u)-v'(z)u)}{b^2}
                        \le C T/t'
$$
salvo probabilidad $\le C e^{-d T/t'}$, tomando el tiempo de la trayectoria en $[-T,0]$. Para el minorante subdividimos en $\lfloor T/t'\rfloor$ trozos como en (Piso-libre). El $B$ a precio $z$ para la duración de un trozo es $\le C b$ por (Reloj). Por Markov exponencial y (Piso-libre) en cada copia, $W_T^i(z)-T v(z)\ge-C b T/t'$ salvo una excepción del mismo orden.


Al sustituir el óptimo en la primera cota, los errores de precio y posición quedan acotados por $C L M^{-1-\alpha}s a w$ y $C L M^{-\alpha}s w$, respectivamente. Fijar $M$ grande según $L,\varepsilon$ prueba (Óptimo-afín). El costo de probabilidad tiene exponente proporcional a $N$ una vez fijado $M$.

## Una comparación de horizontes infinitos

Usamos $Y_s^z(n)$ de (Desde-recta). Sean $a_l=2^{-l}a$, $w_l=w_{a_l}(r)$ y $s_l=L^l s$, con $L$ constante tan grande que $N_l=s_l a_l^2 w_l$ cumple $N_{l+1}\ge2N_l$ por (Duplicación). Entre $r+a_l$ y $r+a_{l+1}$ la diferencia de velocidades es al menos $d_2 w_l$ por la comparación de intervalos adyacentes, y lo mismo vale con el signo negativo. Supongamos $n\le d_2 s w/4$, condición que entonces vale a cada escala, y $N\ge1$.

A cada índice $l$ aplicamos (Óptimo-afín) con $a_l,s_l$ a los dos horizontes $s_l,s_{l+1}$, las pendientes de cada signo y las salidas $0,n$, tomando $\varepsilon<d_2/8$. El costo de todos los fallos es $\le C e^{-dN}$ por suma geométrica. En el corte a edad $s_l$ el camino de la pendiente mayor hacia $n$ está estrictamente a la izquierda del de la menor hacia cero en cada comparación. En efecto los centros se separan en el sentido requerido al menos en $d_2 s_l w_l-n$. Para el horizonte largo se usa aquí el control en un instante **interior** de la trayectoria entera. El intercambio da por tanto
$$
       Y_{s_l}^{r-a_l}(n)\le Y_{s_{l+1}}^{r-a_{l+1}}(n),\qquad
       Y_{s_l}^{r+a_l}(n)\ge Y_{s_{l+1}}^{r+a_{l+1}}(n).
$$


Al ser $n$ fijo en este paso, ambas sucesiones de edades crecientes y precios tendientes a $r$ convergen en primera norma a $S_n$ en los mismos relojes por (Desde-recta). Tomando una subsucesión común de convergencia casi segura obtenemos
$$
  \mathbb P\{S_n\notin[Y_s^{r-a}(n),Y_s^{r+a}(n)]\}\le C e^{-dN}.
 \tag{Encaje-exponencial}
$$
Para $x>0$ tomamos $a=\min(a_0,x/(4n))$, $s=C_3 x/(a w)$ con $C_3$ suficientemente grande para la condición sobre $n$. Entonces $N=C_3 x a\asymp\min(x^2/n,x)$. Para $N\ge1$ aplicamos (Óptimo-afín) en las dos puntas de cada una de estas rectas, ahora con $\varepsilon\le1/(4C_3)$. Como
$$
      Y_s^z(n)=zn+W_s^0(z)-W_s^n(z),
$$
sus errores respecto de $rn$ son a lo sumo $x/4+x/2$. Esto prueba la primera afirmación de (Bernstein), incluyendo $N<1$ y $x=0$ con una constante mayor.

Para $Y=S_n-rn$ y $|u|\sqrt n$ suficientemente pequeño se tiene $\mathbb E Y^2 e^{|uY|}\le C n$ por integración de la cola. Usamos Taylor con $\mathbb E Y=0$. Para $|u|\le d/4$ en el resto del rango se integra hasta $n$ completando el cuadrado y después se usa la cola exponencial. Se obtiene $\mathbb E e^{uY}\le C(1+|u|\sqrt n)e^{Cnu^2}$. Al estar $|u|\sqrt n$ separado de cero se absorbe el prefactor en la exponencial. Resulta la segunda línea de (Bernstein).


## Máximos y observación ordinaria

Por integración de (Bernstein) y encadenamiento,
$$
     \left\|\max_{0\le i\le n}|S_i-ri|\right\|_p
                           \le C(\sqrt{np}+p),\qquad p\ge1 .
 \tag{Bernstein-máximo}
$$
Para $p\ge\log(2+n)$ se toma la unión en norma $p$ tras integrar la cola para cada sitio. Para $p<\log(2+n)$ se amplía $n$ a la potencia de dos siguiente. Al nivel $l$ se acota el máximo de los $2^l$ incrementos por la unión en norma $p+l$. Sumando porque basta un intervalo al nivel en cada prefijo, el costo es
$$
        C\sum_{l=0}^{\log_2 n}
               (\sqrt{2^{-l}n(p+l)}+p+l)
                 \le C'(\sqrt{np}+\log^2(2+n))\le C''\sqrt{np}.
$$
Vale también considerando sufijos en la misma partición. Markov con $p$ una constante pequeña por $\min(x^2/n,x)$ cuando este mínimo es grande da la misma forma de cola.

La corriente ordinaria cumple
$$
      \mathbb P\{|J_0(t)-jt|>x\}
                      \le C e^{-d\min(x^2/t,x)},\qquad t\ge1 .
 \tag{Bernstein-tiempo}
$$
En efecto, para el máximo libre $W_t(r)-jt$ la cola superior se sigue de (Techo) y Markov a parámetro proporcional a $\min(x/t,1)$. En la inferior basta $x\le jt$. Por (Reloj) y (Piso-libre) se tiene $\mathbb E e^{d_1 D_s/\sqrt s}\le2$ para $s\ge1$. Si $x^2/t\ge2/\epsilon$, cortamos en $m'=\lfloor\epsilon x^2/t\rfloor$ partes con $\epsilon\sup j^2\le1$, cada una de duración al menos uno. El mismo procedimiento con copias independientes da
$$
       \mathbb P\{D_t>x\}
          \le \exp(m'\log 2-d_1 x\sqrt{m'/t})
          \le e^{-d_2 x^2/t}
$$
para $\epsilon$ suficientemente pequeño.


Con entrada ordinaria a precio $r$, el cono de orígenes viables hacia cero está en $[-m,0]$, $m=\lceil4(t+x)\rceil$, salvo probabilidad $\le C e^{-d(t+x)}$. En ese intervalo el cambio entre el máximo libre y la corriente se domina por el máximo del error de la entrada respecto de la recta, controlado con (Bernstein-máximo) para los sufijos. Basta $\min(x^2/m,x)\ge d'\min(x^2/t,x)$, cambiando las constantes al repartir el umbral.

En el acoplamiento ordenado ordinario de precios $r,r+\delta$ en el compacto, $0<\delta\le1$, escribamos $J_\delta$ para la primera discrepancia de los gradientes desde la fila uno a tiempo cero y $\mathcal T_\delta$ para la espera desde tiempo cero de la primera marca de la fila cero con distinta actividad en ambos perfiles. En cada vacío coinciden las dos sumas espaciales o las dos corrientes. Sus medias en duración o longitud $n$ se separan por $n\delta$ y al menos $d n\delta$ respectivamente, porque $v'$ es positiva en el casco convexo del compacto. Aplicando las dos cotas en cada marginal a un tercio de esa separación se tiene
$$
       \mathbb P\{J_\delta>n\}
        +\mathbb P\{\mathcal T_\delta>n\}
                         \le C e^{-d n\delta^2},\qquad n\ge1 .
 \tag{Vacío}
$$
En particular se ha obtenido a ambos lados la potencia dos del primer desacuerdo sin usar presión ni hipótesis de renovación.

