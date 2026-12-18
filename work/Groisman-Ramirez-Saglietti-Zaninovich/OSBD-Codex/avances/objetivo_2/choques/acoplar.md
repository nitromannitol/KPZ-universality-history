# Aproximación fuerte de las dos ramas entrantes

## 1. Una pareja de semiejes independientes hasta un centro finito

En las condiciones de [exterior](exterior.md), existe un acoplamiento de $\Pi_I$ con dos equilibrios ordinarios **independientes** de las pendientes respectivas, de modo que para todo $d\ge1$,
$$
      \mathbb P\{\text{algún gradiente de }F_d
                       \text{ difiere del gradiente de su copia}\}
                        \le C(1+\delta^2 d)^{-1/2}.
 \tag{CopiasChoque}
$$
Es un solo acoplamiento para todos los radios y la afirmación en $\Pi_I$ conserva la unidad numerada en su sitio.

Sean $P,Q$ las leyes completas en los dos espacios y $F_1,F_2,\ldots$ los pares de lecturas con el mismo espacio de llegada para las dos leyes. Se tiene $F_{d+1}$ proyección de $F_d$. Partimos de dos residuos de masa uno, $P,Q$. En el paso $d$ tomamos la máxima medida común debajo de las imágenes por $F_d$ de los dos residuos, es decir el mínimo de las densidades respecto de la suma. Integramos contra esa medida las leyes condicionales de los dos residuos dadas sus lecturas, en producto en cada fibra. Añadimos esta medida conjunta al acoplamiento y restamos de cada residuo la marginal correspondiente.

Las medidas quitadas anteriormente coinciden por todas las lecturas posteriores en sus respectivas parejas. Así la diferencia de las imágenes actuales de los residuos es en cada paso **la diferencia original** de imágenes por $F_d$. Después del paso, las nuevas imágenes son mutuamente singulares, y por consiguiente la masa residual común es la distancia de variación total original para el radio $d$ en la convención de [exterior](exterior.md). Tiende a cero por (ExteriorChoque) ya que $\delta>0$. La suma numerable de las medidas quitadas conjuntamente es un acoplamiento completo y da (CopiasChoque). Las desintegraciones existen en estos espacios de Borel estándar.

## 2. Acoplar los precios de entrada

Denotemos por $A^\pm_i(0)=h^\pm_i(0)-h^\pm_0(0)+\rho_\pm i$ las alturas bajo $\Pi_I$ centradas en sus pendientes, con interpolación lineal. En una misma construcción hay dos brownianos estándar independientes $B_+,B_-$ en la semirrecta tales que para $p\ge1$ y $m\ge1$
$$
  \left\|\sup_{0\le u\le m}
       \left(|A^+_{-u}(0)-\sqrt{\chi_+} B_+(u)|
             +|A^-_u(0)-\sqrt{\chi_-} B_-(u)|\right)\right\|_p
      \le C_p\sqrt m\,(1+\delta^2m)^{-a_p}
 \tag{RamasChoque}
$$
para algún $a_p>0$ local uniforme. Se puede conservar además el futuro independiente de los tres objetos iniciales, la muestra sesgada, las copias y los brownianos.

En efecto completamos en cada copia la construcción condicional de (IBFuerte) de [aproximación fuerte](../campo/fuerte.md) de manera independiente en las dos, y tomamos las mitades indicadas. Por (MomentoFuerte) los errores de las copias respecto de sus brownianos son de norma $p$ a lo sumo $C_p m^{1/2-b_p}$ con $b_p>0$. Como $\delta$ está acotada superiormente estos términos admiten la cota de (RamasChoque).

Queda comparar perfiles y copias, todos cuidadosamente reanclados en cero. Basta $\delta^2m$ grande. Tomamos $d=\lceil m(\delta^2m)^{-1/2}\rceil$. En el éxito de (CopiasChoque) la diferencia en las dos ramas es constante fuera del radio $d$, porque los incrementos coinciden allí. Así se paga a lo sumo la suma de los máximos de las cuatro alturas centradas en radio $d+1$, de norma $p$ a lo sumo $C_p\sqrt d$ por (ColaUnidad) de [colas](../microscopico/colas.md) y (EspP) con máximo diádico. En el fallo usamos Cauchy–Schwarz en el momento de orden $p$, con la misma cota en radio $\lceil m\rceil+1$ a orden $2p$, pagando
$$
             C_p\sqrt m\,(1+\delta^2d)^{-1/(4p)}.
$$
Esto da la cota pedida con $a_p=\min(b_p,1/(8p))$, ajustando la constante para los radios pequeños. En particular, para cada separación fija, la corrección entre las dos muestras y sus respectivas copias al acumular alturas por cualquiera de los dos semiejes es casi seguramente acotada sobre todo el semieje.
