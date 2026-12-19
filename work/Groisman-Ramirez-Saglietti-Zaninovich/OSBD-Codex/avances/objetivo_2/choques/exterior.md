# Dos semiejes exteriores a pendientes distintas

## 1. Cuáles semiejes se comparan

Sea $I=(\rho_-,\rho_+]$ de longitud $\delta>0$ en un intervalo compacto interior bajo (CU). Denotamos $c_\pm=v'(\rho_\pm)$, $v_\pm=v(\rho_\pm)$, $\chi_\pm=\chi(\rho_\pm)$. En los equilibrios conjuntos a tiempo cero ponemos
$$
           F_d=((\eta_i^+)_{i\le-d},(\eta_i^-)_{i\ge d}),
                            \qquad d\in\mathbb N,\quad d\ge1 .
$$
La pendiente mayor se lee a la izquierda. Sea $\nu_d$ la ley del mismo observable en **dos equilibrios ordinarios independientes**. Con la ley conjunta ordinaria y la sesgada por unidad [de muestreo](../microscopico/muestreo.md), respectivamente, tenemos para todo $q>0$ fijo
$$
 \begin{aligned}
  d_{\rm TV}(\operatorname{Ley}(F_d),\nu_d)
                    &\le C_q (1+\delta^2 d)^{-q},\\
  d_{\rm TV}(\operatorname{Ley}_{\Pi_I}(F_d),\nu_d)
                    &\le C (1+\delta^2 d)^{-1/2}.
 \end{aligned}
 \tag{ExteriorChoque}
$$
La distancia se toma como supremo sobre sucesos de las dos listas completas. En la segunda línea se trata de los gradientes del entorno de una partícula de [una unidad](../microscopico/una.md) fuera del intervalo central. La uniformidad es en ambos extremos del intervalo de pendientes.

## 2. Separación en la ley ordinaria

Sea $b=(c_++c_-)/2$. Separa los dos ambientes independientes usando en tiempo $-u$, $u\ge0$, los relojes originales en $i\le-bu$ para la primera copia, en $i>-bu$ para la segunda. El complemento de cada una se rellena con una muestra fresca independiente de todo lo anterior y de la otra muestra. En la primera copia se lee el equilibrio de pendiente $\rho_+$, en la segunda el de pendiente $\rho_-$. Por la construcción desde el pasado son independientes.

Comparamos primero en la izquierda. Además de $\rho_+$ en su copia usamos los equilibrios ordinarios originales de pendientes $\rho_+\pm h$ con $0<h<\epsilon\delta$ suficientemente chico. Por (CU) se pueden elegir $\epsilon,a>0$ fijos con $c'-b\ge a\delta$ para cada una de las tres velocidades $c'$. Las pendientes se toman en un compacto ampliado. En el extremo $j=-d$ de la lista izquierda cada trayectoria estacionaria hacia $j$ permanece en la región común de sus relojes a todas las profundidades, salvo costo $\le C_q(1+\delta^2d)^{-q}$. En efecto basta $\delta^2d$ grande y
$$
                    |i-j+c'u|\le(d+a\delta u)/2 .
$$
Ponemos $u_0=d/(a\delta)$. Para $0\le u\le u_0$ usamos (TubM) de [G, §12.1](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) con duración $u_0$ y radio $d/2$. La razón a la escala $u_0^{2/3}$ es comparable a $(\delta^2d)^{1/3}$. Para $2^{k-1}u_0\le u\le2^ku_0$ con $k\ge1$ usamos duración $2^ku_0$ y radio $2^{k-2}d$. La razón es comparable a $(2^k\delta^2d)^{1/3}$. Sumamos con potencia arbitraria. Cada restricción terminal de un óptimo desde más atrás es óptima con la entrada de equilibrio al comienzo de esa restricción. Usando los óptimos inferiores consistentes y orden hacia los destinos se obtiene el confinamiento en el semiplano de **todos** los destinos a la izquierda de $-d$, con margen para ambos lados de cada marca.

Para una lista finita de esos gradientes fijamos $h$ y comenzamos las comparaciones en $-L$ con $L=2^k u_0\to\infty$. Con probabilidad tendiente a uno, los orígenes de la pendiente $\rho_++h$ quedan a la izquierda de los de la copia a $\rho_+$, y éstos a la izquierda de los de $\rho_+-h$, para todos los destinos de alturas necesarios. Se usa (TubM) a duración $L$ y las separaciones de orden $hL$. Intercambiando sufijos en los cruces de caminos confinados en los relojes comunes, como en [mezcla §1](../mezcla.md), en el éxito cada gradiente de la copia está entre los dos comparadores originales. El original a $\rho_+$ ya está entre ellos. La probabilidad de discrepancia en la lista finita de $m$ sitios se acota, al mandar $L$ a infinito, por $C_q(1+\delta^2d)^{-q}+2mh$ usando orden, integralidad y medias en los comparadores. Mandamos $h$ a cero **antes** de agotar la lista, conservando las mismas dos copias de interés. A la derecha se usan $j=d-1$, la región $i>-bu$, la pendiente $\rho_-$ y sus comparadores a distancia $h$, con $b-c'\ge a\delta$ y margen $d-1$ en vez de $d$. Para $\delta^2d$ grande $d-1\ge d/2$. Esto prueba la primera línea de (ExteriorChoque).

## 3. El sesgo de la unidad y el exterior

Para $\rho\in\{\rho_-,\rho_+\}$ y $|\phi|\le1$ medible sobre las listas se tiene en la ley conjunta ordinaria
$$
             |\mathbb E[(\eta_0^\rho-\rho)\phi(F_d)]|\le C d^{-1/2}.
 \tag{CentroChoque}
$$
Se adapta el telescopio de [mezcla §§1–3](../mezcla.md), con control de diferencias **en valor absoluto** de los gradientes en el centro. Sea $M$ la mayor potencia de dos $\le d/16$ suponiendo $d\ge16$. Con $c=v'(\rho)$ tomemos los relojes $\mathcal A_R$ para $0\le u\le R^{3/2}$, $|i+cu|\le4M$ a tiempo $-u$, para $R$ diádico de uno a $M$, y la trivial para $R=0$. Escribamos
$$
  P_{x,R}=\mathbb E[\eta^\rho_x\mid\mathcal A_R],\qquad
             B_R=M^{-1}\sum_{x=1}^M|\eta^\rho_x-P_{x,R}|.
$$
Tenemos
$$
                           \|B_R\|_2\le C(1+R)^{-1/2}.
$$
En efecto basta por Jensen usar una copia independiente fuera de los relojes compartidos y las diferencias entre ambas realizaciones. Para $R=0$ basta el segundo momento. Para $R\ge1$ detallamos el cambio de costo en la prueba de (Copia) de [mezcla](../mezcla.md). En cada grupo de $R$ sitios utilizamos sus ensayos con parámetro $u=u_*,2u_*,\ldots$ hasta $\min(h_0\sqrt R,R)$, omitiendo términos por encima. La variable $u$ en estos ensayos es el parámetro adimensional de esa prueba. En cada éxito los gradientes de la original y su copia quedan entre los dos comparadores a pendientes $\rho\pm u/\sqrt R$ en todos los sitios del grupo. El fallo individual tiene costo $\le C_p u^{-p}$ para todo $p$ por (TubM) y la unión sobre los $O(u)$ subgrupos de la prueba citada. La suma de las diferencias absolutas dentro del grupo se domina en éxito por la masa entre comparadores, de norma cuatro a lo sumo $C(1+u)\sqrt R$ por (EspP) y sus medias. El primer éxito se paga con esta cota para $u=u_*$, y en los otros se gana el factor $C u^{-p/4}$ en segunda norma por el fallo del ensayo anterior y Hölder. En ausencia de éxitos usamos la cota $C R$ en cuarta norma por marginales y el factor $C R^{-p/8}$ por el último fallo, para $R$ suficientemente grande. Al sumar con $p$ grande, dividir por $R$ y promediar los grupos se obtiene la cota indicada. Para $R$ acotado se aumenta la constante.

Tomemos como exterior común $Y=F_{8M}$. Remuestreando independientemente sólo $\mathcal A_R$ se obtiene un $Y_R$ independiente de $\mathcal A_R$, con
$$
                       \mathbb P(Y\ne Y_R)\le C_p (R/M)^p.
$$
Como en (Exterior) de [mezcla](../mezcla.md), se usan (TubM) a duración $R^{3/2}$ y radio $2M$ en los dos ambientes hacia los dos destinos $-8M,8M-1$. Aquí se aplica a la izquierda a velocidad $c_+\ge c$ y a la derecha a velocidad $c_-\le c$, de modo que la separación respecto del tubo remuestreado sólo aumenta hacia el pasado. Los destinos más exteriores se controlan por orden. Como las entradas eran idénticas antes del remuestreo, conservando un óptimo en cada ambiente se conservan los valores de las alturas con la misma ancla.

Por traslación la esperanza a estimar es la media sobre $1\le x\le M$ de
$\mathbb E[(\eta^\rho_x-\rho)\phi_x(Y)]$, con $\phi_x$ la correspondiente lectura trasladada, contenida en $Y$. El término con $\eta^\rho_x-P_{x,M}$ cuesta $\mathbb E B_M$. Para cada diferencia $P_{x,R}-P_{x,R'}$ con $R'=R/2$ o $R'=0$ al final, se puede restar $\phi_x(Y_R)$ por independencia y centrado. El costo del promedio es
$$
         \le 2\mathbb E[(B_R+B_{R'})\mathbf1_{\{Y\ne Y_R\}}]
         \le C_p R^{-1/2}(R/M)^p
$$
usando la probabilidad a orden $2p$. La suma para $p>1/2$ da (CentroChoque).

Finalmente, la diferencia de esperanzas entre la ley sesgada y la ordinaria conjunta para $\phi(F_d)$ es exactamente
$$
        \frac1\delta\mathbb E\left[
               (\eta^+_0-\rho_+ -\eta^-_0+\rho_-)\phi(F_d)\right].
$$
Usamos (CentroChoque) dos veces y la primera línea de (ExteriorChoque), o la cota trivial para $\delta^2d$ acotado. Se preserva así la potencia $1/2$ en el parámetro $\delta^2d$, sin aplicar un segundo momento al peso singular $\omega_0/\delta$ en un solo sitio.
