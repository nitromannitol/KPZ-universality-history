# OSBD a densidad fija · XI. Dos escalas de un choque

En el entorno estacionario de una partícula de segunda clase, los datos de entrada de las dos ramas determinan el desplazamiento principal. Al descontarlos reaparecen las fluctuaciones de las corrientes características.

## Resultados del undécimo tomo

Para pendientes $\rho_-<\rho_+$, separación $\delta$ y velocidades $c_\pm=v'(\rho_\pm)$, una unidad típica de la discrepancia se mueve a velocidad media
$$
                         b=\frac{v(\rho_+)-v(\rho_-)}{\delta}.
$$
Si $X$ indica su posición, en un intervalo fijo de pendientes se tiene
$$
          \lim_{T\to\infty}\frac{\operatorname{Var}X(T)}{T}
               =\frac{\chi_+(c_+-b)+\chi_-(b-c_-)}{\delta^2}.
$$
La aproximación por dos brownianos independientes de las ramas entrantes es válida en todo el régimen $\delta^3T\to\infty$. Para $V=\delta(X-bt)$ e $Y=h^-_X+\bar\rho X-\bar vt$ se analizan las combinaciones $Y\pm V/2$. Después de restar a cada una el valor centrado de la rama inicial correspondiente, sus fluctuaciones a tiempo $T$ en unidades de $\sigma_\pm T^{1/3}$ tienen límite de Baik–Rains. Se determina también su dependencia dentro de ventanas temporales de tamaño $T^{2/3}/\delta$.

Para $\delta^3T$ acotado, posición y altura se describen por la interfaz del paisaje dirigido y el precio común a ambos lados del encuentro. En el continuo se obtienen de nuevo los dos órdenes del choque cuando la deriva tiende a infinito.

## Modelo y dependencias

**Entorno.** En el reloj de tasa uno independiente de cada fila $i$ se actualiza $h_i\gets1+\max(h_i,h_{i-1})$. Acoplamos en la recta los equilibrios de gradientes $\eta_i^\pm=h^\pm_{i-1}-h^\pm_i$ con las pendientes de los signos respectivos. Usamos (CU) o el [tomo III](manuscrito_forma.md#capitulo-103) y constantes uniformes en compactos interiores.

**Partícula.** La ley $\Pi_I$ sesga la pareja ordinaria por $(\eta_0^+-\eta_0^-)/\delta$ y toma una unidad uniforme de esa diferencia de gradientes. Para $\delta=0$ se usa el [límite microscópico](manuscrito_microscopico.md#capitulo-213). Las alturas se anclan a tiempo cero en la posición inicial de la unidad y se siguen en los mismos relojes independientes del pasado. Desde la partícula el entorno conserva su ley. En [Una unidad](manuscrito_microscopico.md#capitulo-218) se da la representación con una sola discrepancia y se precisa la regla de los empates.

**Dos escalas.** En la posición $X(t)$ se lee la altura inferior en pendiente, $h^-_{X(t)}(t)$. Al centrarla se suma $\bar\rho X(t)-\bar v t$ con las medias aritméticas de pendientes y valores de $v$. Llamamos $Y$ al resultado y $V(t)=\delta(X(t)-bt)$. Las combinaciones $Y\pm V/2$ recuperan a error acotado en norma las dos contribuciones. Se usan la [mezcla](manuscrito_paisaje.md#capitulo-38) en la recta, la [aproximación fuerte del perfil](manuscrito_campo.md#capitulo-159) y el [acoplamiento de la segunda clase](manuscrito_microscopico.md#capitulo-222). Véanse los [dictámenes](choques/revision.md).

## Ruta de la prueba

**1. Dos ramas entrantes.** Los capítulos 229–231 separan los semiejes lejanos a los dos lados de la partícula. El dato de mayor pendiente se observa a la izquierda y el de menor a la derecha. Se aproxima la pareja observada en la partícula por los valores de entrada en los orígenes deterministas dados por las características.

**2. El cambio de escala.** Los capítulos 232–234 tratan los momentos de la posición y el precio para tiempos cortos respecto de $\delta^{-3}$. Para tiempos largos, acoplan toda la trayectoria con una aproximación gaussiana. En la región de transición sitúan juntos la posición y el precio en la interfaz continua.

**3. Segundo orden.** Los capítulos 235–237 aíslan los perfiles de entrada cerca de cada origen y separan los relojes de las evoluciones salvo un tramo final. La corrección del precio incluye las oscilaciones en la ventana de cada origen. El proceso resultante se compara con las corrientes de campos estacionarios independientes entre sí y de la pareja gaussiana macroscópica.

**4. En el paisaje.** El capítulo 238 da una construcción browniana directamente en el paisaje con una estimación del error en todos los tiempos. El capítulo 239 transfiere a la interfaz continua el resultado de segundo orden usando la uniformidad de la aproximación discreta cuando las pendientes se acercan.

## Índice de la demostración

### I. Los orígenes del choque

- [229 · Dos semiejes exteriores a pendientes distintas](#capitulo-229)
- [230 · Aproximación fuerte de las dos ramas entrantes](#capitulo-230)
- [231 · Dos características a la entrada de un choque](#capitulo-231)

### II. Transición entre regímenes

- [232 · Precio en la escala característica](#capitulo-232)
- [233 · Escala difusiva por encima de la ventana característica](#capitulo-233)
- [234 · La ventana de transición de la posición y el precio](#capitulo-234)

### III. Las corrientes después de sustraer la entrada

- [235 · Separar el perfil macroscópico y los bloques de los dos orígenes](#capitulo-235)
- [236 · Salidas simultáneas de los dos orígenes](#capitulo-236)
- [237 · El segundo orden del choque y las corrientes estacionarias](#capitulo-237)

### IV. La interfaz a deriva grande

- [238 · Un acoplamiento browniano explícito de la interfaz a deriva positiva](#capitulo-238)
- [239 · Los dos órdenes simultáneos en el paisaje](#capitulo-239)

---

<a id="capitulo-229"></a>

## 229 · Dos semiejes exteriores a pendientes distintas

[Nota original](choques/exterior.md) · [Índice](#índice-de-la-demostración)

### 1. Cuáles semiejes se comparan

Sea $I=(\rho_-,\rho_+]$ de longitud $\delta>0$ en un intervalo compacto interior bajo (CU). Denotamos $c_\pm=v'(\rho_\pm)$, $v_\pm=v(\rho_\pm)$, $\chi_\pm=\chi(\rho_\pm)$. En los equilibrios conjuntos a tiempo cero ponemos
$$
           F_d=((\eta_i^+)_{i\le-d},(\eta_i^-)_{i\ge d}),
                            \qquad d\in\mathbb N,\quad d\ge1 .
$$
La pendiente mayor se lee a la izquierda. Sea $\nu_d$ la ley del mismo observable en **dos equilibrios ordinarios independientes**. Con la ley conjunta ordinaria y la sesgada por unidad [de muestreo](manuscrito_microscopico.md#capitulo-205), respectivamente, tenemos para todo $q>0$ fijo
$$
 \begin{aligned}
  d_{\rm TV}(\operatorname{Ley}(F_d),\nu_d)
                    &\le C_q (1+\delta^2 d)^{-q},\\
  d_{\rm TV}(\operatorname{Ley}_{\Pi_I}(F_d),\nu_d)
                    &\le C (1+\delta^2 d)^{-1/2}.
 \end{aligned}
 \tag{ExteriorChoque}
$$
La distancia se toma como supremo sobre sucesos de las dos listas completas. En la segunda línea se trata de los gradientes del entorno de una partícula de [una unidad](manuscrito_microscopico.md#capitulo-218) fuera del intervalo central. La uniformidad es en ambos extremos del intervalo de pendientes.

### 2. Separación en la ley ordinaria

Sea $b=(c_++c_-)/2$. Separa los dos ambientes independientes usando en tiempo $-u$, $u\ge0$, los relojes originales en $i\le-bu$ para la primera copia, en $i>-bu$ para la segunda. El complemento de cada una se rellena con una muestra fresca independiente de todo lo anterior y de la otra muestra. En la primera copia se lee el equilibrio de pendiente $\rho_+$, en la segunda el de pendiente $\rho_-$. Por la construcción desde el pasado son independientes.

Comparamos primero en la izquierda. Además de $\rho_+$ en su copia usamos los equilibrios ordinarios originales de pendientes $\rho_+\pm h$ con $0<h<\epsilon\delta$ suficientemente chico. Por (CU) se pueden elegir $\epsilon,a>0$ fijos con $c'-b\ge a\delta$ para cada una de las tres velocidades $c'$. Las pendientes se toman en un compacto ampliado. En el extremo $j=-d$ de la lista izquierda cada trayectoria estacionaria hacia $j$ permanece en la región común de sus relojes a todas las profundidades, salvo costo $\le C_q(1+\delta^2d)^{-q}$. En efecto basta $\delta^2d$ grande y
$$
                    |i-j+c'u|\le(d+a\delta u)/2 .
$$
Ponemos $u_0=d/(a\delta)$. Para $0\le u\le u_0$ usamos (TubM) de [G, §12.1](../../notas/G/OSBD_RepQ_mejora_polinomica.md) con duración $u_0$ y radio $d/2$. La razón a la escala $u_0^{2/3}$ es comparable a $(\delta^2d)^{1/3}$. Para $2^{k-1}u_0\le u\le2^ku_0$ con $k\ge1$ usamos duración $2^ku_0$ y radio $2^{k-2}d$. La razón es comparable a $(2^k\delta^2d)^{1/3}$. Sumamos con potencia arbitraria. Cada restricción terminal de un óptimo desde más atrás es óptima con la entrada de equilibrio al comienzo de esa restricción. Usando los óptimos inferiores consistentes y orden hacia los destinos se obtiene el confinamiento en el semiplano de **todos** los destinos a la izquierda de $-d$, con margen para ambos lados de cada marca.

Para una lista finita de esos gradientes fijamos $h$ y comenzamos las comparaciones en $-L$ con $L=2^k u_0\to\infty$. Con probabilidad tendiente a uno, los orígenes de la pendiente $\rho_++h$ quedan a la izquierda de los de la copia a $\rho_+$, y éstos a la izquierda de los de $\rho_+-h$, para todos los destinos de alturas necesarios. Se usa (TubM) a duración $L$ y las separaciones de orden $hL$. Intercambiando sufijos en los cruces de caminos confinados en los relojes comunes, como en [mezcla §1](manuscrito_paisaje.md#capitulo-38), en el éxito cada gradiente de la copia está entre los dos comparadores originales. El original a $\rho_+$ ya está entre ellos. La probabilidad de discrepancia en la lista finita de $m$ sitios se acota, al mandar $L$ a infinito, por $C_q(1+\delta^2d)^{-q}+2mh$ usando orden, integralidad y medias en los comparadores. Mandamos $h$ a cero **antes** de agotar la lista, conservando las mismas dos copias de interés. A la derecha se usan $j=d-1$, la región $i>-bu$, la pendiente $\rho_-$ y sus comparadores a distancia $h$, con $b-c'\ge a\delta$ y margen $d-1$ en vez de $d$. Para $\delta^2d$ grande $d-1\ge d/2$. Esto prueba la primera línea de (ExteriorChoque).

### 3. El sesgo de la unidad y el exterior

Para $\rho\in\{\rho_-,\rho_+\}$ y $|\phi|\le1$ medible sobre las listas se tiene en la ley conjunta ordinaria
$$
             |\mathbb E[(\eta_0^\rho-\rho)\phi(F_d)]|\le C d^{-1/2}.
 \tag{CentroChoque}
$$
Se adapta el telescopio de [mezcla §§1–3](manuscrito_paisaje.md#capitulo-38), con control de diferencias **en valor absoluto** de los gradientes en el centro. Sea $M$ la mayor potencia de dos $\le d/16$ suponiendo $d\ge16$. Con $c=v'(\rho)$ tomemos los relojes $\mathcal A_R$ para $0\le u\le R^{3/2}$, $|i+cu|\le4M$ a tiempo $-u$, para $R$ diádico de uno a $M$, y la trivial para $R=0$. Escribamos
$$
  P_{x,R}=\mathbb E[\eta^\rho_x\mid\mathcal A_R],\qquad
             B_R=M^{-1}\sum_{x=1}^M|\eta^\rho_x-P_{x,R}|.
$$
Tenemos
$$
                           \|B_R\|_2\le C(1+R)^{-1/2}.
$$
En efecto basta por Jensen usar una copia independiente fuera de los relojes compartidos y las diferencias entre ambas realizaciones. Para $R=0$ basta el segundo momento. Para $R\ge1$ detallamos el cambio de costo en la prueba de (Copia) de [mezcla](manuscrito_paisaje.md#capitulo-38). En cada grupo de $R$ sitios utilizamos sus ensayos con parámetro $u=u_*,2u_*,\ldots$ hasta $\min(h_0\sqrt R,R)$, omitiendo términos por encima. La variable $u$ en estos ensayos es el parámetro adimensional de esa prueba. En cada éxito los gradientes de la original y su copia quedan entre los dos comparadores a pendientes $\rho\pm u/\sqrt R$ en todos los sitios del grupo. El fallo individual tiene costo $\le C_p u^{-p}$ para todo $p$ por (TubM) y la unión sobre los $O(u)$ subgrupos de la prueba citada. La suma de las diferencias absolutas dentro del grupo se domina en éxito por la masa entre comparadores, de norma cuatro a lo sumo $C(1+u)\sqrt R$ por (EspP) y sus medias. El primer éxito se paga con esta cota para $u=u_*$, y en los otros se gana el factor $C u^{-p/4}$ en segunda norma por el fallo del ensayo anterior y Hölder. En ausencia de éxitos usamos la cota $C R$ en cuarta norma por marginales y el factor $C R^{-p/8}$ por el último fallo, para $R$ suficientemente grande. Al sumar con $p$ grande, dividir por $R$ y promediar los grupos se obtiene la cota indicada. Para $R$ acotado se aumenta la constante.

Tomemos como exterior común $Y=F_{8M}$. Remuestreando independientemente sólo $\mathcal A_R$ se obtiene un $Y_R$ independiente de $\mathcal A_R$, con
$$
                       \mathbb P(Y\ne Y_R)\le C_p (R/M)^p.
$$
Como en (Exterior) de [mezcla](manuscrito_paisaje.md#capitulo-38), se usan (TubM) a duración $R^{3/2}$ y radio $2M$ en los dos ambientes hacia los dos destinos $-8M,8M-1$. Aquí se aplica a la izquierda a velocidad $c_+\ge c$ y a la derecha a velocidad $c_-\le c$, de modo que la separación respecto del tubo remuestreado sólo aumenta hacia el pasado. Los destinos más exteriores se controlan por orden. Como las entradas eran idénticas antes del remuestreo, conservando un óptimo en cada ambiente se conservan los valores de las alturas con la misma ancla.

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

<a id="capitulo-230"></a>

## 230 · Aproximación fuerte de las dos ramas entrantes

[Nota original](choques/acoplar.md) · [Índice](#índice-de-la-demostración)

### 1. Una pareja de semiejes independientes hasta un centro finito

En las condiciones de [exterior](#capitulo-229), existe un acoplamiento de $\Pi_I$ con dos equilibrios ordinarios **independientes** de las pendientes respectivas, de modo que para todo $d\ge1$,
$$
      \mathbb P\{\text{algún gradiente de }F_d
                       \text{ difiere del gradiente de su copia}\}
                        \le C(1+\delta^2 d)^{-1/2}.
 \tag{CopiasChoque}
$$
Es un solo acoplamiento para todos los radios y la afirmación en $\Pi_I$ conserva la unidad numerada en su sitio.

Sean $P,Q$ las leyes completas en los dos espacios y $F_1,F_2,\ldots$ los pares de lecturas con el mismo espacio de llegada para las dos leyes. Se tiene $F_{d+1}$ proyección de $F_d$. Partimos de dos residuos de masa uno, $P,Q$. En el paso $d$ tomamos la máxima medida común debajo de las imágenes por $F_d$ de los dos residuos, es decir el mínimo de las densidades respecto de la suma. Integramos contra esa medida las leyes condicionales de los dos residuos dadas sus lecturas, en producto en cada fibra. Añadimos esta medida conjunta al acoplamiento y restamos de cada residuo la marginal correspondiente.

Las medidas quitadas anteriormente coinciden por todas las lecturas posteriores en sus respectivas parejas. Así la diferencia de las imágenes actuales de los residuos es en cada paso **la diferencia original** de imágenes por $F_d$. Después del paso, las nuevas imágenes son mutuamente singulares, y por consiguiente la masa residual común es la distancia de variación total original para el radio $d$ en la convención de [exterior](#capitulo-229). Tiende a cero por (ExteriorChoque) ya que $\delta>0$. La suma numerable de las medidas quitadas conjuntamente es un acoplamiento completo y da (CopiasChoque). Las desintegraciones existen en estos espacios de Borel estándar.

### 2. Acoplar los precios de entrada

Denotemos por $A^\pm_i(0)=h^\pm_i(0)-h^\pm_0(0)+\rho_\pm i$ las alturas bajo $\Pi_I$ centradas en sus pendientes, con interpolación lineal. En una misma construcción hay dos brownianos estándar independientes $B_+,B_-$ en la semirrecta tales que para $p\ge1$ y $m\ge1$
$$
  \left\|\sup_{0\le u\le m}
       \left(|A^+_{-u}(0)-\sqrt{\chi_+} B_+(u)|
             +|A^-_u(0)-\sqrt{\chi_-} B_-(u)|\right)\right\|_p
      \le C_p\sqrt m\,(1+\delta^2m)^{-a_p}
 \tag{RamasChoque}
$$
para algún $a_p>0$ local uniforme. Se puede conservar además el futuro independiente de los tres objetos iniciales, la muestra sesgada, las copias y los brownianos.

En efecto completamos en cada copia la construcción condicional de (IBFuerte) de [aproximación fuerte](manuscrito_campo.md#capitulo-159) de manera independiente en las dos, y tomamos las mitades indicadas. Por (MomentoFuerte) los errores de las copias respecto de sus brownianos son de norma $p$ a lo sumo $C_p m^{1/2-b_p}$ con $b_p>0$. Como $\delta$ está acotada superiormente estos términos admiten la cota de (RamasChoque).

Queda comparar perfiles y copias, todos cuidadosamente reanclados en cero. Basta $\delta^2m$ grande. Tomamos $d=\lceil m(\delta^2m)^{-1/2}\rceil$. En el éxito de (CopiasChoque) la diferencia en las dos ramas es constante fuera del radio $d$, porque los incrementos coinciden allí. Así se paga a lo sumo la suma de los máximos de las cuatro alturas centradas en radio $d+1$, de norma $p$ a lo sumo $C_p\sqrt d$ por (ColaUnidad) de [colas](manuscrito_microscopico.md#capitulo-219) y (EspP) con máximo diádico. En el fallo usamos Cauchy–Schwarz en el momento de orden $p$, con la misma cota en radio $\lceil m\rceil+1$ a orden $2p$, pagando
$$
             C_p\sqrt m\,(1+\delta^2d)^{-1/(4p)}.
$$
Esto da la cota pedida con $a_p=\min(b_p,1/(8p))$, ajustando la constante para los radios pequeños. En particular, para cada separación fija, la corrección entre las dos muestras y sus respectivas copias al acumular alturas por cualquiera de los dos semiejes es casi seguramente acotada sobre todo el semieje.

<a id="capitulo-231"></a>

## 231 · Dos características a la entrada de un choque

[Nota original](choques/seguir.md) · [Índice](#índice-de-la-demostración)

### 1. Posición y altura

Tomamos $\Pi_I$ de [exterior](#capitulo-229) con la unidad numerada $k$ y los relojes futuros independientes. Usamos la evolución de [una unidad](manuscrito_microscopico.md#capitulo-218). Anclamos ambas alturas en cero al comienzo, y escribimos
$$
 \begin{gathered}
      D_i(t)=h_i^-(t)-h_i^+(t),\qquad K=k-\omega_0,\qquad
            X(t)=\min\{i:D_i(t)\ge K\},\\
      A^\pm_i(t)=h_i^\pm(t)+\rho_\pm i-v_\pm t,\qquad
      \bar\rho=(\rho_++\rho_-)/2,\quad \bar v=(v_++v_-)/2,\\
      b=(v_+-v_-)/\delta,\qquad
          d_+=c_+-b,\quad d_-=b-c_-,\qquad d_\pm\asymp\delta .
 \end{gathered}
$$
La comparabilidad es por (CU) y el teorema fundamental del cálculo. Aquí $b$ denota la velocidad de choque, que puede diferir de la recta auxiliar que separaba las regiones de relojes en la prueba de (ExteriorChoque). La altura de fondo en la partícula es $H^{K-1}_{X(t)}(t)=h^-_{X(t)}(t)$ y arranca en cero. Definimos el precio centrado y el desplazamiento
$$
       Y(t)=h^-_{X(t)}(t)+\bar\rho X(t)-\bar v t,\qquad
       V(t)=\delta(X(t)-bt).
$$
La pareja $(V,Y)$ tiene incrementos estacionarios. En efecto el incremento de $h^-_{X(t)}(t)$ entre dos tiempos se calcula reanclando la altura menor en la posición de la partícula al primer tiempo y usando los gradientes de la pareja y la numeración actual de la unidad. Por [infinita §3](manuscrito_microscopico.md#capitulo-215) ese entorno es estacionario, y los relojes posteriores trasladados al sitio actual son frescos. La altura llamada menor corresponde aquí al perfil de gradientes menores.

Por definición de $D$ y por la etiqueta se tienen las identidades
$$
 \begin{aligned}
    D_i(t)&=\delta(i-bt)+A^-_i(t)-A^+_i(t),\\
    K\le D_{X(t)}(t)&< K+\omega_{X(t)}(t),\\
    V(t)&=A^+_{X(t)}(t)-A^-_{X(t)}(t)+D_{X(t)}(t),\\
    Y(t)&=\tfrac12\big(A^+_{X(t)}(t)+A^-_{X(t)}(t)+D_{X(t)}(t)\big).
 \end{aligned}
 \tag{AlturaChoque}
$$
En particular $\|D_{X(t)}(t)\|_p\le C_p$ para todo tiempo determinista por $|K|\le\omega_0$ y (ColaUnidad) aplicada al comienzo y en el entorno estacionario final.

### 2. Volver de un sitio de observación a la entrada

Para cada $t\ge1$ tal que $R=\delta^3t\ge1$ y cada sitio determinista $i$,
$$
           \|A^\pm_i(t)-A^\pm_{i-c_\pm t}(0)\|_p\le C_p t^{1/3}.
 \tag{VolverChoque}
$$
Las alturas se interpolan en espacio. Además, para todo $m\ge1$ con $\delta\sqrt m\ge1$ y cualquier tiempo $t\ge0$,
$$
        \left\|\sup_{|j-i|\le m}|A^\pm_j(t)-A^\pm_i(t)|\right\|_p
                                    \le C_p\sqrt m .
 \tag{VentanaChoque}
$$
En esta afirmación el centro $i$ es determinista y puede estar en cualquier sitio de la recta.

Para la segunda cota usamos la regla de [muestreo §1](manuscrito_microscopico.md#capitulo-205) con los $\lceil m\rceil$ sitios desde uno, permitiendo además el futuro. La ley ordinaria se pondera por $Z/(\delta\lceil m\rceil)$, donde $Z$ es la masa total en ese bloque al comienzo. La norma dos de este peso es $\le 1+C/(\delta\sqrt m)\le C'$ por (EspP). El sitio elegido puede trasladar el centro dentro de un intervalo de longitud $\lceil m\rceil$. Mayoramos por la oscilación ordinaria sobre la ampliación determinista de radio $3\lceil m\rceil$, que tiene norma $2p$ a lo sumo $C_p\sqrt m$ por estacionariedad y el máximo diádico en (EspP). Cauchy–Schwarz prueba (VentanaChoque).

Para (VolverChoque) aplicamos exactamente el mismo promedio con $m=\lceil t^{2/3}\rceil$, pues $\delta t^{1/3}\ge1$. Un traslado de ambos sitios en a lo sumo $m$ se absorbe usando las oscilaciones espaciales a tiempo cero y a tiempo $t$, en la **ley ordinaria** antes de ponderar. A sitios fijos el error de volver por la característica tiene norma $2p$ a lo sumo $C_p t^{1/3}$ por (Transporte) de [varianza](manuscrito_equilibrio.md#capitulo-1), incluido el cambio por interpolación en una fila. Reanclar al punto elegido al comienzo resta la misma constante en los dos términos. El mismo Cauchy–Schwarz concluye.

### 3. Precio en la etiqueta en vez de la posición predicha

Escribamos
$$
       M=\delta t,\qquad r=\sqrt M/\delta,\qquad
          R=\delta^3 t=\delta^2 M .
$$
Para $R\ge1$ y $t\ge1$, $r\le M$, $\delta\sqrt r=R^{1/4}\ge1$. Además $t^{1/3}=\sqrt M\,R^{-1/6}$ y $\sqrt r=\sqrt M\,R^{-1/4}$. Para todo $p\ge1$ tenemos
$$
       \|X(t)-bt\|_p\le C_p r,\qquad
       \|A^\pm_{X(t)}(t)-A^\pm_{bt}(t)\|_p\le C_p\sqrt r .
 \tag{MoverChoque}
$$
En el resto de esta demostración y en los radios auxiliares del §4 usaremos la letra $r$ para el radio redondeado superiormente $r_*=\max(1,\sqrt{t/\delta})$. En efecto $\sqrt{t/\delta}$ puede ser menor que uno si $1\le t<\delta$. Se tiene $r_*\le\min(M,t^{2/3})$ pues $M=R^{1/3}t^{2/3}$ y $\sqrt{t/\delta}=t^{2/3}R^{-1/6}$. Además $\delta\sqrt{r_*}\ge1$ y $r_*\le C_K\sqrt{t/\delta}$ por la cota superior de $\delta$, así que se conservan las conclusiones a la escala original.

En cada uno de los sitios a distancia $\le u r+2$ de $bt$, $u\ge1$, fijado determinísticamente, (VolverChoque) y (ColaUnidad) dan
$$
              \|A^\pm_i(t)\|_q\le C_q(t^{1/3}+\sqrt{1+ur+d_\pm t})
                                 \le C'_q \sqrt{uM}.
$$
En efecto el argumento inicial está a distancia $\le ur+2+d_\pm t$ de cero. Si $X(t)>bt+ur$ miramos $D_i(t)<K$ en $i=\lfloor bt+ur\rfloor$. Si $X(t)<bt-ur$ miramos $D_i(t)\ge K$ en $i=\lceil bt-ur\rceil$. Para $u\ge 2$, como $\delta(ur-1)\ge u\sqrt M/2$, por (AlturaChoque) se requiere en alguno de los dos casos
$$
           |A^-_i(t)|+|A^+_i(t)|+|K|\ge u\sqrt M/2.
$$
El costo es $\le C_q u^{-q/2}$ para cualquier $q$ fijo. Integrar prueba el primer control, tomando $q>2p$.

Para el segundo usamos (VentanaChoque) en el centro entero más cercano a $bt$ a radios $\lceil 2^{j+1}r\rceil$, $j\ge0$. La primera zona cuesta $C_p\sqrt r$. En cada corona posterior con desplazamiento $>2^{j-1}r$ usamos esa cota de oscilación a orden $2p$ y la probabilidad recién probada elevada a $1/(2p)$. Tomando $q$ suficientemente grande se suman los costos $C_{p,q}\sqrt{2^j r}\,2^{-jq/(4p)}$. La interpolación se absorbe en los radios. Así se obtiene (MoverChoque).

### 4. Dos valores al comienzo

Sumando (VolverChoque) desde el entero vecino, el costo de interpolar una fila absorbido por (VentanaChoque) con radio $r$ y por (VentanaChoque) a tiempo cero, y (MoverChoque), resulta
$$
 \begin{aligned}
       \|A^+_{X(t)}(t)-A^+_{-d_+t}(0)\|_p+
       \|A^-_{X(t)}(t)-A^-_{d_-t}(0)\|_p
                     &\le C_p t^{1/3}.
 \end{aligned}
 \tag{OrigenesChoque}
$$
En particular
$$
                   \|V(t)\|_p+\|Y(t)\|_p\le C_p\sqrt{\delta t}
                     \qquad(t\ge1,\ \delta^3t\ge1).
 \tag{MomentoChoque}
$$
Por (AlturaChoque), para cada intervalo $I$ fijo, la esperanza de cada proceso tiene crecimiento sublineal en tiempo grande. Es aditiva por estacionariedad de incrementos y los momentos son finitos a tiempos pequeños también. Para esta última afirmación se puede escribir el valor a tiempo pequeño como diferencia del valor en un tiempo grande y el incremento posterior al pequeño de duración grande. Se deduce que ambas esperanzas son idénticamente cero al comparar un tiempo cualquiera con sus múltiplos enteros. Se recupera la velocidad $b$ y se tiene exactamente
$$
            \mathbb E h^-_{X(t)}(t)
                     =(\bar v-\bar\rho b)t
                     =(v_\pm-\rho_\pm b)t .
 \tag{MediaChoque}
$$

<a id="capitulo-232"></a>

## 232 · Precio en la escala característica

[Nota original](choques/corto.md) · [Índice](#índice-de-la-demostración)

### 1. Control de momentos a separaciones pequeñas

Conservamos las variables de [seguir](#capitulo-231). Admitimos también $\delta=0$ con la ley puntual $\Pi_\rho$, $b=c=v'(\rho)$, $\bar v=v(\rho)$, $\bar\rho=\rho$ y $V=0$. Siguen valiendo (AlturaChoque), los momentos de $D_{X(t)}(t)$ y los incrementos estacionarios por las mismas demostraciones. Si $t\ge1$ y $\delta^3t\le A$ fijo, para $p\ge1$ se tiene
$$
        \|X(t)-bt\|_p\le C_{A,p}t^{2/3},\qquad
                    \|Y(t)\|_p\le C_{A,p} t^{1/3}.
 \tag{MomentoCorto}
$$
Para $0\le t\le1$ ambos supremos en ese intervalo tienen momentos de todos los órdenes uniformes. En particular (MediaChoque) vale también a $\delta=0$ proyectando el resultado sobre $Y$ y usando $\mathbb E X(t)=ct$ por [infinita](manuscrito_microscopico.md#capitulo-215). En efecto la media de $Y$ es aditiva y (MomentoCorto) da crecimiento sublineal.

La primera desigualdad es (ColaPosicion) de [colas](manuscrito_microscopico.md#capitulo-219) con cambio de centrado de velocidad $\le C\delta$. Para el control a tiempos acotados, $X$ es creciente y $X(1)$ se domina en ley por Poisson de media uno. Para $0\le s\le1$ y $0\le j\le n$, los extremos en tiempo cero y uno acotan $h^-_j(s)$ por monotonía. La entrada en $[-n,n]$ tiene máximo en módulo de norma $p$ a lo sumo $C_p(1+n)$ por (ColaUnidad). En duración uno, el cono de dependencia hacia el pasado desde $j$ supera una distancia $m$ a coste a lo sumo $1/m!$, por la cadena ordenada de relojes requerida. Si su radio es $\le m$, el valor en $j$ se acota por el máximo inicial sobre $[j-m,j]$ más el total de marcas en esas filas hasta tiempo uno. Por (ColaUnidad), los momentos de Poisson y Cauchy–Schwarz sumado sobre los valores de ese radio, resulta $\|h^-_j(1)\|_p\le C_p(1+j)$. Esta cota polinómica, la de tiempo cero y la cola factorial de $X(1)$ bastan, sumando sobre $j$ con el indicador $X(1)\ge j$. Con el mismo argumento en $(0,t]$, usando $t^m/m!$ y Poisson de media $t$, se obtiene la cota
$$
          \left\|\sup_{0\le s\le t}|Y(s)|\right\|_p
                        \le C_p (1+t)^{C_p},\qquad t\ge1.
$$
En esta última suma sólo se usa la cola de los radios y del avance para niveles mayores que $3e t$, donde es exponencial.

Para $1\le u\le a t^{1/3}$ con $a$ suficientemente pequeño fijo, mostraremos
$$
            \mathbb P\{|Y(t)|>C_A u^2t^{1/3}\}\le C_A e^{-d_A u^3}.
 \tag{PrecioCorto}
$$
En las unidades $x=i/t^{2/3}$ e $y=(j-ct)/t^{2/3}$, $c=v'(\bar\rho)$, basta $|y|\le u$ por (ColaPosicion). Para el premio desde $x$ a $y$, centrado por $\bar\rho$ y $v(\bar\rho)$ y dividido por $t^{1/3}$, (TechoRecta) y (PisoCaja) de [techos](manuscrito_aire.md#capitulo-118) dan el techo $C u^2-k u|x|$ y el piso $-C u^2$ desde $x=0$, para todos esos destinos salvo el costo anunciado. Se absorbieron redondeos y factores de escala acotados y separados de cero. Para la entrada $(h^-_i(0)+\bar\rho i)/t^{1/3}$ basta el mayorante $C u^2+(k/2)u|x|$, que se obtiene para $u$ grande según $A$ sumando (ColaUnidad) en radios $\lceil 2^m u t^{2/3}\rceil$ a umbrales proporcionales a $2^m u^2t^{1/3}$. El exponente es al menos $d2^m u^3$ y la deriva en esas unidades es a lo sumo $A^{1/3}|x|/2$. Por la fórmula variacional se obtiene la cota del precio en todos los destinos del intervalo. El costo de cambiar $v(\bar\rho)$ por $\bar v$ es $\le C\delta^2t\le C_A t^{1/3}$. Esto prueba (PrecioCorto), aumentando las constantes para los $u$ acotados. Para el momento de orden $p$ se integra la cota hasta el último nivel, usando luego la cota polinómica en norma $2p$ con Cauchy–Schwarz y el fallo $\le C e^{-dt}$ allí. Así se obtiene (MomentoCorto).

### 2. Una cota común para el régimen difusivo

Para $\delta>0$, $p\ge1$ y $t\ge1$, por [seguir](#capitulo-231) y §1,
$$
   \|V(t)\|_p\le C_p\sqrt{\delta t},\qquad
   \|Y(t)\|_p\le C_p(\sqrt{\delta t}+t^{1/3}).
 \tag{IncrementoChoque}
$$
En efecto para $\delta^3t\le1$ se usa $\delta t^{2/3}\le\sqrt{\delta t}$. Por estacionariedad las cotas se aplican a cualquier incremento en un intervalo determinista de esa duración.

<a id="capitulo-233"></a>

## 233 · Escala difusiva por encima de la ventana característica

[Nota original](choques/doble.md) · [Índice](#índice-de-la-demostración)

### 1. Construcción simultánea

Para $I=(\rho_-,\rho_+]$, $\delta>0$ y la ley sesgada por unidad $\Pi_I$, en las convenciones de [seguir](#capitulo-231) se tienen los siguientes dos brownianos, leídos en tiempo físico,
$$
     G_\pm(t)=\sqrt{\chi_\pm}\, B_\pm(d_\pm t),\qquad
     G(t)=\left(G_+(t)-G_-(t),\frac{G_+(t)+G_-(t)}2\right),
$$
donde $B_+,B_-$ son estándar independientes. Existe un acoplamiento de toda la trayectoria y estos brownianos tal que, simultáneamente para $T\ge1$, $R=\delta^3 T\ge1$ y $p\ge1$,
$$
    \boxed{\displaystyle
       \left\|\sup_{0\le t\le T}\big|(V(t),Y(t))-G(t)\big|\right\|_p
                \le C_p\sqrt{\delta T}\,R^{-\gamma_p},\qquad\gamma_p>0.}
 \tag{ChoqueFuerte}
$$
Usamos la norma máxima. Las constantes y exponentes son locales uniformes y el acoplamiento puede depender de $I$ pero se mantiene a todos los tamaños. El teorema sólo pide que ambos extremos estén en el intervalo compacto interior bajo (CU).

En particular el coeficiente de varianza por tiempo de la posición de la segunda clase a $\delta$ fija es
$$
         \lim_{T\to\infty}\frac{\operatorname{Var} X(T)}T
                    =\frac{\chi_+(c_+-b)+\chi_-(b-c_-)}{\delta^2}.
 \tag{Difusion}
$$
Para el par $(V,Y)$ la matriz por tiempo tiene diagonal $a_++a_-,(a_++a_-)/4$ y entrada no diagonal $(a_+-a_-)/2$ con $a_\pm=\chi_\pm d_\pm$. Es definida positiva. Al dividir por $\delta T$ las covarianzas del par a tiempo $T$ se aproximan por esa matriz por tiempo dividida por $\delta$, con error $O(R^{-\gamma_2})$.

### 2. De un tiempo a todos los tiempos

Usamos [acoplar](#capitulo-230) con los relojes futuros frescos. Para $t\ge1$, $\delta^3 t\ge1$, en los dos puntos deterministas $-d_+t,d_-t$ se aplica (RamasChoque) en radio $\max(1,C\delta t)$ con $C$ suficientemente grande. Con (AlturaChoque) y (OrigenesChoque) se obtiene
$$
       \|(V(t),Y(t))-G(t)\|_p
           \le C_p\sqrt{\delta t}(\delta^3 t)^{-\alpha_p},
                          \qquad \alpha_p=\min(a_p,1/6),
$$
donde $a_p$ es el exponente de (RamasChoque). En efecto $t^{1/3}=\sqrt{\delta t}(\delta^3 t)^{-1/6}$ absorbe además el precio de la masa en los dos sitios de la etiqueta. Para $1\le t\le T$, $\delta^3t\le1$ basta (IncrementoChoque) de [precio corto](#capitulo-232) y el momento gaussiano, que dan $C_p t^{1/3}$. Concluimos que en cualquier sitio temporal fijo de $[1,T]$ el error es $\le C_p\sqrt{\delta T}R^{-\alpha_p}$ en norma $p$.

Interpolamos $(V,Y)$ linealmente desde los tiempos enteros, llamando al resultado $J$. Para el sobrante se usa (MomentoCorto) sobre intervalos físicos unitarios por estacionariedad de incrementos. Para cada $q\ge p$,
$$
        \left\|\sup_{0\le t\le T}|(V(t),Y(t))-J(t)|\right\|_p
                \le C_q T^{1/q}.
$$
Para $q\ge12$ es $\le C_q\sqrt{\delta T}\,R^{-1/6}$ pues el producto sin la constante es $T^{1/3}$. La misma cota de cambio a tiempo fijo y el control a duración uno incluyen $[0,1]$ y el último tramo fraccionario. Para $0\le s,t\le1$,
$$
   \|J(Tt)-J(Ts)\|_q+\|G(Tt)-G(Ts)\|_q
                                 \le C_q\sqrt{\delta T}|t-s|^{1/3}.
$$
Se aplica (IncrementoChoque) entre nodos y $T^{1/3}\le\sqrt{\delta T}$, más interpolación dentro de una celda unitariamente en tiempo físico y descomposición en hasta tres partes para el caso general. En el browniano basta $d_\pm\le C\delta$.

Por encadenamiento diádico el costo en norma $p$ de cada módulo uniforme a distancia $u$ en la escala $[0,1]$ es $\le C_q\sqrt{\delta T}\,u^{1/4}$, eligiendo $q>\max(12,p)$. Se suman desde el nivel de paso comparable a $u$ los máximos de incrementos entre nodos consecutivos de cada nivel de paso $2^{-j}$, que cuestan $C_q\sqrt{\delta T}2^{j(1/q-1/3)}$. Tomamos $\lceil R^{\alpha_p/2}\rceil$ intervalos uniformes en $[0,1]$. La mayor diferencia en los nodos cuesta $\le C_p\sqrt{\delta T}R^{-\alpha_p+\alpha_p/(2p)}$, por la cota puntual y suma de los momentos. Los dos módulos y el sobrante prueban (ChoqueFuerte) con $\gamma_p=\alpha_p/8$. La matriz y (Difusion) se deducen por momentos conjuntos de orden dos y linealidad de $G$.

### 3. Uniformidad en el tamaño y en la separación

Existe $\gamma>0$ tal que en esa misma construcción para $U\ge1$, $\delta^3 U\ge1$,
$$
   \mathbb P\left\{\exists T\ge U:
        \sup_{0\le t\le T}|(V(t),Y(t))-G(t)|
                   > \sqrt{\delta T}\,(\delta^3 T)^{-\gamma}\right\}
                       \le C(\delta^3 U)^{-\gamma}.
$$
Se usa (ChoqueFuerte) para $p=1$ y los tamaños $2^jU$, sumando Markov con $\gamma=\gamma_1/2$. Para $\delta$ fija se obtiene un ahorro de potencia casi seguro en todos los tamaños grandes.

Si $\delta\to0$, $\bar\rho\to\rho$ interior, $R\to\infty$, entonces en la escala $[0,1]$
$$
 \left(
     \frac{X(Tt)-bTt}{\sqrt{T/\delta}},
     \frac{Y(Tt)}{\sqrt{\delta T}}
 \right)_{0\le t\le1}
    \ \Longrightarrow\
 \sqrt{\chi(\rho)v''(\rho)}
     \left(W_1(t),W_2(t)/2\right)_{0\le t\le1}
 \tag{ChoqueDebil}
$$
para brownianos estándar independientes. Se entiende con interpolación continua o aproximación en norma uniforme de las trayectorias crudas. En efecto $d_\pm/\delta\to v''(\rho)/2$ por continuidad de $v''$ y el cálculo de la secante, y $\chi_\pm\to\chi(\rho)$. Las dos componentes gaussianas normalizadas se obtienen como combinaciones de dos brownianos estándar en $[0,1]$ con coeficientes convergentes. (ChoqueFuerte) da el paso al proceso discreto sin pérdida logarítmica por la separación. Para estas escalas se usa la velocidad secante exacta y la media de las dos corrientes en $Y$. La sustitución por los primeros términos de un desarrollo de Taylor puede introducir un sesgo mayor que las fluctuaciones.

<a id="capitulo-234"></a>

## 234 · La ventana de transición de la posición y el precio

[Nota original](choques/critico.md) · [Índice](#índice-de-la-demostración)

### 1. Resultado conjunto

Sea $\rho_0=\bar\rho$, $c=v'(\rho_0)$, $s=\sigma T^{1/3}$, $N=\tau T^{2/3}$, $l=\delta N/(2s)$ y $S=S_T$ como en [entrada de la unidad](manuscrito_microscopico.md#capitulo-220). Usamos las variables de [seguir](#capitulo-231) y [precio en tiempos cortos](#capitulo-232), incluyendo $\delta=0$. Para $0\le l\le A$ y $0\le t\le1$ escribimos
$$
            Z(t)=\frac{X(Tt)-bTt}{N},\qquad
            W(t)=\frac{Y(Tt)}{s}.
$$
Se tiene bajo (CU) en el acoplamiento de (SegundaClase), para $p\ge1$ fijo,
$$
 \boxed{\displaystyle
    \left\|\sup_{0\le t\le1}
      \left|(Z(t),W(t))-(\mathcal I_l(t),K_l(t)-l^2t/4)\right|\right\|_p
                           \le C_{p,A} S^{-\alpha_p}}
 \tag{ChoqueCritico}
$$
para algún $\alpha_p>0$ local uniforme. La ley de OSBD se toma bajo sesgo por unidad y el proceso continuo está definido en [transporte de niveles](manuscrito_microscopico.md#capitulo-223). El resultado se extiende por cambio de escala a cualquier intervalo $[0,B]$ fijo, con otras constantes. En particular la covarianza de los precios transportados se aproxima en la pendiente única a la de [precio en el paisaje](manuscrito_microscopico.md#capitulo-228), y la covarianza entre cada posición y cada precio tiende a cero. No se deduce de esto independencia a separación crítica.

### 2. Centrado

Con $v$ localmente $C^{2,\alpha}$ por [curvatura](manuscrito_tasas.md#capitulo-108) tenemos
$$
      \frac{T}{N}|b-c|\le C_A T^{-\alpha/3},\qquad
      \frac{T}{s}(\bar v-v(\rho_0))=\frac{l^2}{4}
                                           +O_A(T^{-\alpha/3}).
$$
Para la primera se usa la cancelación del término cuadrático entre los dos extremos en torno al punto medio. Para la segunda el término principal es $T v''\delta^2/(8s)=l^2/4$ por $\tau^2=2\sigma v''$. Así basta la posición centrada por $c$ y la altura centrada a $v(\rho_0)$ para comparar con $\mathcal I_l,K_l$ sin restar la media continua.

### 3. Precio en los tiempos de malla

En la prueba de [trayectoria §§2–3](manuscrito_microscopico.md#capitulo-222) se comparan por separado los máximos en ambos semiejes. Así en el mismo éxito el máximo conjunto desde $H^{K-1}(0)$ hacia
$j=\lfloor cTt+Ny\rfloor$, tras sumar $\rho_0 j$ y restar $Tt v(\rho_0)$ y dividir por $s$, difiere del máximo conjunto de la referencia en $\le C S^{-e}$. En efecto $H_0^{K-1}(0)=0$. Podemos usar simultáneamente todos los $y$ de la malla de paso $\le1/Q$ en $[-Q,Q]$ y $O(Q)$ tiempos deterministas en $[1/Q,1]$, con $Q=S^\zeta$ como en esa prueba, salvo fallo $\le C Q^{-2}$. Tomamos paso temporal $\le1/Q$ incluyendo los extremos. En el mismo éxito en cada tiempo hay un $y$ de la malla a distancia $\le2/Q$ de la posición de la interfaz y de la partícula en las coordenadas centradas por $c$.

Para mover el precio desde ese punto hasta la partícula en OSBD, se observa el entorno de $H^{K-1}$ desde $X(Tt)$, de ley estacionaria por (UnaUnidad). La altura en la partícula es $h^-_{X(Tt)}(Tt)$. En radio $\lceil 3N/Q\rceil$ el máximo de los incrementos de la altura desde ese sitio centrados por $\rho_0$ y divididos por $s$ tiene norma $q$ a lo sumo $C_{q,A} Q^{-1/2}$ por (ColaUnidad). El cambio de pendiente a la central sólo aporta $O_A(Q^{-1})$. Para el precio continuo, en el radio respectivo $3/Q$ desde la interfaz se usa (EntornoInterfaz) y la fórmula explícita del máximo de los dos perfiles. Reflexión y la deriva acotada dan $C_{q,A} Q^{-1/2}$ en norma $q$ también aquí. Esas cotas son marginales a cada tiempo. Con $q$ suficientemente grande, por Markov y unión, el costo de mover los precios a todos los tiempos de la malla es $\le C Q^{-1/4}$ salvo fallo $\le C Q^{-2}$. El argumento admite posiciones de malla elegidas en función del acoplamiento.

### 4. Completar la trayectoria

Por (MomentoCorto) y los incrementos estacionarios, interpolando el precio discreto a tiempos $k/T$ se tiene
$$
             \|\widehat W(t)-\widehat W(u)\|_q
                              \le C_{q,A}|t-u|^{1/3}
$$
por el argumento de interpolación de [escala difusiva §2](#capitulo-233). El máximo de los sobrantes en los tiempos físicos unitarios dividido por $s$ cuesta $\le C_{q,A} T^{1/q-1/3}$ en norma $q$. El precio continuo satisface el mismo control de incrementos por (EscalaPrecio), los momentos de [precio §1](manuscrito_microscopico.md#capitulo-228) y estacionariedad. Restar la deriva acotada no lo altera salvo la constante.

Por encadenamiento diádico ambos módulos a distancia $1/Q$ tienen norma $q$ a lo sumo $C_{q,A} Q^{-1/4}$ para $q>12$ como en [escala difusiva](#capitulo-233). El máximo de los errores sobre la malla con cero agregado se extiende así a todo el intervalo al costo $C_A Q^{-1/8}$ con fallo $\le C Q^{-2}$, tomando $q$ suficientemente grande. Los mismos argumentos dan momentos uniformes de todo orden de los supremos de los dos precios. Se concluye por Cauchy–Schwarz en el fallo, §2 y (SegundaClase) para la posición.

<a id="capitulo-235"></a>

## 235 · Separar el perfil macroscópico y los bloques de los dos orígenes

[Nota original](choques/ventanas.md) · [Índice](#índice-de-la-demostración)

### 1. Parámetros de las ventanas

Sea $a>0$ pequeño y $B\ge1$ fijo. Elegimos $u_1<\cdots<u_m$ en $[a,B]$ separados entre sí por al menos $a$. En particular $m$ está acotado. Bajo las condiciones de [seguir](#capitulo-231) escribamos
$$
    M=\delta T,\quad R=\delta^3T,\quad w=T^{2/3}/\delta,\quad
    e_\pm=b-c_\pm=\mp d_\pm,\quad z_{\pm j}=e_\pm T u_j .
$$
Las constantes son uniformes para estos parámetros y los extremos del intervalo de pendientes en un compacto interior fijo bajo (CU). Se supone $R$ suficientemente grande, con lo cual $T$ también lo es. Se tienen $T^{2/3}/M=w/T=R^{-1/3}$, $M\ge C^{-1} R$ y $c\delta\le |e_\pm|\le C\delta$ para alguna constante $c>0$. Los $2m$ orígenes $z_{\pm j}$ están separados a distancias $\ge c_a M$ de cero y entre sí. Tomaremos
$$
              L=R^{1/24},\qquad \epsilon=R^{-1/12}.
$$
Los intervalos de radio $10\epsilon M$ alrededor de los orígenes y de cero son disjuntos y $LT^{2/3}=o(\epsilon M)$.

### 2. Un acoplamiento de los datos iniciales

Se puede realizar conjuntamente la pareja inicial bajo $\Pi_I$, un par de brownianos estándar independientes $\mathcal B_\pm$ sobre la semirrecta y $2m$ perfiles iniciales ordinarios independientes $\eta^{\pm j}$ de pendientes $\rho_\pm$. Los perfiles ordinarios son además independientes de ambos brownianos. Para algún $f>0$, salvo probabilidad $\le C R^{-f}$ se cumplen simultáneamente
$$
 \begin{aligned}
        \eta_i^{\pm j}&=\eta_i^\pm
             &&(|i-z_{\pm j}|\le 4LT^{2/3}),\\
  \sup_{0\le v\le 2B}
       \left|\frac{A^\pm_{e_\pm Tv}(0)}{\sqrt M}
                -\sqrt{\chi_\pm}\,\mathcal B_\pm(d_\pm v/\delta)\right|
                &\le R^{-f}.
 \end{aligned}
 \tag{BloquesOrigen}
$$
Este acoplamiento puede depender del tamaño y de la lista. No se ha condicionado en un suceso favorable de los datos.

Primero acoplamos $F_d$ con dos copias independientes ordinarias para $d=\lceil\epsilon M\rceil$, por (ExteriorChoque) de [exterior](#capitulo-229), con fallo $\le C(\epsilon R)^{-1/2}$. El cambio en los precios de entrada de los semiejes indicados, centrados y anclados en cero, respecto de esas dos copias en el acierto es a lo sumo la suma de las cuatro oscilaciones centrales en radio $2d$. Esa suma tiene norma $p$ a lo sumo $C_p\sqrt{\epsilon M}$ por las marginales como en [acoplamiento](#capitulo-230).

En las dos copias ordinarias independientes conservamos como información exterior $E$ los gradientes fuera de todos los intervalos $|i-z_{\pm j}|\le 2\epsilon M$, cada lista de un signo en la copia de ese signo. Para cada uno de los $2m$ bloques interiores de la primera línea de (BloquesOrigen), todos los demás y $E$ en esa copia son sublistas del exterior a distancia $\ge\epsilon M$. Por (BloqueTV) de [mezcla](manuscrito_paisaje.md#capitulo-38) la ley conjunta de las listas interiores y $E$ está a distancia de variación total
$$
                   \le C_{a,B}\sqrt{LT^{2/3}/(\epsilon M)}
                              =C_{a,B} R^{-5/48}
$$
de las leyes marginales en producto. En efecto se separa un bloque por vez del resto, pagando su cota marginal en la lista restante con el mismo exterior, y se suman los errores.

Se conserva $E$ al acoplar estas dos leyes. Basta tomar el acoplamiento maximal de las listas interiores dado $E$ con las listas independientes del producto. El error medio es la distancia anterior por desintegración, pues las listas interiores son de alfabeto numerable. Se completa cada nueva lista a un perfil ordinario entero con su ley condicional y auxiliares independientes. Así se obtienen los $\eta^{\pm j}$ independientes entre sí e independientes de $E$.

Por otro lado se completa $E$ a dos muestras ordinarias independientes con sus leyes condicionales usando otros auxiliares independientes. Estas muestras completas son independientes de todas las $\eta^{\pm j}$. El cambio de los perfiles respecto de las copias ordinarias antes de esa última completación tiene norma $p$ de su supremo en cada rama $\le C_{a,B,p}\sqrt{\epsilon M}$. En efecto sólo puede cambiar la suma de gradientes en los $m$ intervalos retirados del exterior. Se usan allí en ambas versiones los máximos de las oscilaciones centradas, cada uno con su cota por (EspP) y encadenamiento.

Sobre estas dos últimas muestras se aplica (MomentoFuerte) de [aproximación fuerte](manuscrito_campo.md#capitulo-159) con radio $C_B M$, cada una con su propia aleatoriedad condicional. La lectura recorre la rama negativa a la velocidad $d_+$ para el signo positivo y la positiva a la velocidad $d_-$ para el negativo. Se cambian los brownianos por escala a unidad de espacio $M$ y de altura $\sqrt M$. Los errores divididos por $\sqrt M$ tienen primera norma $\le C M^{-\gamma}$ con algún $\gamma>0$. Se concluye (BloquesOrigen) con Markov para todas las oscilaciones y esos errores, reduciendo $f$ si hace falta.

<a id="capitulo-236"></a>

## 236 · Salidas simultáneas de los dos orígenes

[Nota original](choques/tubos.md) · [Índice](#índice-de-la-demostración)

### 1. Los observables

Conservamos los datos y el acoplamiento de [ventanas](#capitulo-235). Usamos el índice $s\in\{+,-\}$ como signo, también de la pendiente y de su escala. Escribamos
$$
 \begin{gathered}
      H_+(t)=Y(t)+V(t)/2,\qquad H_-(t)=Y(t)-V(t)/2,\\
      O_s(t)=A^s_{e_s t}(0),\qquad
      t_j(r)=u_j T+r w,\qquad |r|\le B ,\\
      E_{sj}(r)=\frac{H_s(t_j(r))-O_s(t_j(r))}{\sigma_s T^{1/3}} .
 \end{gathered}
$$
Por (AlturaChoque), $H_+(t)=A^+_{X(t)}(t)+D_{X(t)}(t)$ y $H_-(t)=A^-_{X(t)}(t)$. El signo en $E$ etiqueta los sumandos y usamos $H_s$ sólo en esta nota y las que siguen sobre el choque para esas combinaciones, sin denotar con él el premio entre dos puntas.

Para cada perfil $\eta^{sj}$ de (BloquesOrigen) tomamos la evolución estacionaria ordinaria de esas pendientes a futuro, de alturas centradas $A^{sj}$, con ancla inicial determinista en cero. En una realización simultánea las $2m$ evoluciones son independientes entre sí e independientes de los dos brownianos $\mathcal B_\pm$ de (BloquesOrigen). Definimos
$$
  F_{sj}(r)=
       \frac{A^{sj}_{z_{sj}+c_s u_jT+e_s r w}(u_jT)
                       - A^{sj}_{z_{sj}+e_s r w}(0)}
                        {\sigma_s T^{1/3}}.
 \tag{CopiasCorrientes}
$$
Se usa interpolación espacial. Para cada $j,s$ y $|r|\le B$ determinista,
$$
             \mathbb P\{|E_{sj}(r)-F_{sj}(r)|>R^{-g}\}\le C R^{-g}
 \tag{HastaCorte}
$$
con algún $g>0$ uniforme en los parámetros de [ventanas](#capitulo-235). Será importante que se usa el mismo acoplamiento para todos los $r$. La estimación en este punto es por consulta.

### 2. Cómo elegir los relojes

Sobre la construcción de entradas independiente de todo reloj futuro tomemos los relojes frescos del par bajo $\Pi_I$. Hacemos coincidir los relojes de la copia $sj$ con ellos en el tubo
$$
    \mathcal U_{sj}=\{(i,v):0<v\le t_j^*,\
                   |i-z_{sj}-c_s v|\le 2L T^{2/3}\},\qquad
                    t_j^*=(u_j-\epsilon)T .
$$
Los tubos son disjuntos para $R$ grande. Con un mismo signo las rectas son paralelas con separación $\ge c_a M$. Con signos opuestos a un tiempo $v$ en ambos, el centro positivo queda a la izquierda de $bv$ a distancia $d_+(u_jT-v)\ge c\epsilon M$ y el negativo a la derecha a distancia al menos $c\epsilon M$ también. Esto domina el radio. Por tanto se completa cada copia fuera del tubo con relojes nuevos independientes, obteniendo las independencias declaradas antes de (CopiasCorrientes). Cada copia es ordinaria, incluso en los sitios donde aún no sabemos si coincidirán sus datos con los del proceso de la unidad.

### 3. Transporte en un tramo corto final

En (VolverChoque) de [seguir](#capitulo-231) se puede cambiar el tiempo inicial de la comparación a un tiempo determinista $a_0\ge0$ manteniendo el sesgo en **tiempo cero**. En efecto se promedia igualmente la ubicación de la unidad a tiempo cero sobre $\lceil t^{2/3}\rceil$ sitios, donde $t$ es la duración de comparación. La traslación conjunta de todo el proceso para centrar allí la unidad inicial traslada por el mismo número de filas ambos sitios deterministas de la comparación. En la ley ordinaria antes de ponderar, a tiempo $a_0$ hay estacionariedad y los relojes posteriores son frescos. La prueba del promedio, incluyendo las dos oscilaciones y la segunda norma del peso de tiempo cero, se mantiene. Vale también con interpolación del argumento final. Tras aplicar la cota en los dos sitios vecinos, en el extremo inicial los distintos redondeos distan a lo sumo dos filas. Se usa (VentanaChoque) con radio $3\lceil t^{2/3}\rceil$ para absorberlos por el mismo precio. Por tanto
$$
    \|A^s_i(a_0+t)-A^s_{i-c_s t}(a_0)\|_p\le C_p t^{1/3}
 \tag{VolverDesde}
$$
en todo $i$ real determinista, para $t\ge1$, $\delta^3 t\ge1$. En la ley ordinaria de las copias se tiene esa cota sin la restricción de $\delta$.

Para $t=t_j(r)$, (AlturaChoque) y (MoverChoque) dan
$$
       \|H_s(t)-A^s_{bt}(t)\|_p\le C_{p,a,B}\, T^{1/3} R^{-1/12}.
$$
En efecto $\sqrt{r_*}$ de esa prueba es de orden $(T/\delta)^{1/4}=T^{1/3}R^{-1/12}$ y absorbe el costo del sitio de la unidad. Aplicamos (VolverDesde) a la duración $t-t_j^*$, comprendida entre $\epsilon T/2$ y $2\epsilon T$ pues $w/T=R^{-1/3}$. El punto en el corte es
$$
         i^*=bt-c_s(t-t_j^*)=z_{sj}+e_s r w+c_s t_j^* .
$$
Así, al reemplazar la altura dinámica en $E_{sj}$ por $A^s_{i^*}(t_j^*)$ se paga en unidades normalizadas a lo sumo $C_p(R^{-1/12}+\epsilon^{1/3})$ en norma $p$. En la copia de (CopiasCorrientes), el mismo reemplazo con $A^{sj}_{i^*}(t_j^*)$ tiene costo $C_p\epsilon^{1/3}$ por la cota ordinaria.

### 4. Igualdad en el corte

En el evento de (BloquesOrigen), los incrementos iniciales de ambos perfiles coinciden en las filas a distancia $\le 3LT^{2/3}$ de $z_{sj}$. El punto donde se resta el valor inicial en las dos lecturas es el mismo, $e_s t=z_{sj}+e_s r w$, dentro de esa ventana por $|e_s r w|\le C_B T^{2/3}$. Afirmamos que los dos óptimos hacia cada uno de los dos enteros vecinos de $i^*$, en el sistema de la unidad y en la copia, pueden tomarse dentro del tubo y con origen dentro de la ventana de igualdad, salvo costo $\le C_q L^{-q}$ para todo $q$ fijo. Usamos costos marginales, sin condicionar en el acierto inicial.

En la copia basta (TubM) de [G, §12.1](../../notas/G/OSBD_RepQ_mejora_polinomica.md) con duración comparable a $T$ y radio $L T^{2/3}/2$, pues el desplazamiento del destino respecto de la recta central es a lo sumo $C_B T^{2/3}+1$. Para la ley de la unidad promediamos de nuevo su ubicación al comienzo en un bloque de $\lceil T^{2/3}\rceil$ filas, con norma dos del peso acotada. En la ley ordinaria basta que los caminos hacia los dos extremos del intervalo de sitios trasladados se confinen a ese radio de sus propias rectas. Por orden se tienen caminos confinados para todos los puntos intermedios, al costo añadido de la longitud del intervalo, que se absorbe en el radio disponible. Tras la traslación de vuelta se sigue dentro del tubo y dentro de la ventana inicial. Se aplica (TubM) a los dos extremos, y Cauchy–Schwarz con potencia doble. Los márgenes incluyen las filas vecinas de las marcas.

En éxito los precios desde el valor de anclaje inicial hasta el destino de corte coinciden. En efecto se evalúa el óptimo confinado de cada muestra en la otra, con las mismas marcas y los mismos incrementos iniciales. Se interpola en las dos puntas. Por las dos comparaciones de §3, Markov, la potencia de (BloquesOrigen) y el costo de confinamiento se obtiene (HastaCorte). El paso por un corte anterior en $\epsilon T$ es el que permite la independencia conjunta de las dos copias cuyas rectas terminarían en el mismo sitio.

<a id="capitulo-237"></a>

## 237 · El segundo orden del choque y las corrientes estacionarias

[Nota original](choques/resto.md) · [Índice](#índice-de-la-demostración)

### 1. Resultado

Bajo (CU) y en la ley de una unidad $\Pi_I$ usamos los parámetros de [ventanas](#capitulo-235),
$$
   R=\delta^3T,\quad M=\delta T,\quad w=T^{2/3}/\delta,\quad
   t_j(r)=u_jT+r w,\quad \lambda_s=\frac{b-c_s}{\delta\tau_s},
      \qquad s\in\{+,-\}.
$$
Se toman $u_1<\cdots<u_m$ en $[a,B]$ separados por al menos $a>0$ y $|r|\le B$ con $B\ge1$ fijo. El signo $s$ etiqueta la pendiente. Sean
$$
 \begin{gathered}
      H_\pm(t)=Y(t)\pm V(t)/2,\qquad
      O_s(t)=A^s_{(b-c_s)t}(0),\\
      E_{sj}(r)=
       \frac{H_s(t_j(r))-O_s(t_j(r))}{\sigma_s T^{1/3}}.
 \end{gathered}
$$
En la referencia usamos dos brownianos estándar $\mathcal B_\pm$ y $2m$ copias $V^{sj}_0(y,t)$ del campo estacionario anclado del paisaje en la dirección cero, todos independientes entre sí. En particular $V^{sj}_0(y,0)$ es un browniano bilateral de varianza dos que se propaga por el paisaje posterior independiente. Definimos
$$
    \begin{aligned}
      G_s(v)&=\sqrt{\chi_s}\,\mathcal B_s(d_s v/\delta),\\
      C_{sj}(r)&=V^{sj}_0(\lambda_s r,u_j)-V^{sj}_0(\lambda_s r,0).
    \end{aligned}
$$
Se pueden acoplar estos procesos con los originales de modo que, para $R$ suficientemente grande, con algún $\gamma>0$, salvo fallo $\le C h$,
$$
 \boxed{\displaystyle
 \begin{aligned}
    \max_s\sup_{0\le v\le2B}
       \left(\left|\frac{H_s(Tv)}{\sqrt M}-G_s(v)\right|
            +\left|\frac{O_s(Tv)}{\sqrt M}-G_s(v)\right|\right)
                &\le h,\\
    \max_{s,j}\sup_{|r|\le B}|E_{sj}(r)-C_{sj}(r)|&\le h,\\
                         h&= R^{-\gamma}+S_T^{-\gamma}.
 \end{aligned}}
 \tag{SegundoChoque}
$$
Aquí $S_T$ es el de [equilibrio fuerte](manuscrito_campo.md#capitulo-162), con constante en el exponente del logaritmo que puede reducirse localmente. Las cotas son uniformes en los extremos del intervalo de pendientes en el compacto interior y en las listas indicadas. El acoplamiento puede depender de la lista y de $T$. Se admite la trayectoria cruda.

En particular, a tiempos macroscópicos distintos, al descontar los **valores iniciales efectivos**, se obtienen dos corrientes independientes con ley de Baik–Rains por tiempo, también independientes de todo el límite browniano de primer orden. En efecto $C_{sj}(0)$ tiene la ley de $u_j^{1/3}$ por una variable de Baik–Rains en la normalización de [aplicaciones](manuscrito_aire.md#capitulo-125). El resto en $V$ se obtiene tomando la diferencia de los dos restos de $H_s$ y en $Y$ la semisuma, conservando los factores $\sigma_s$. En una misma ventana de ancho $w$ se usa en toda la ventana la **misma** sección de corriente para cada signo. Por continuidad de las funciones de los parámetros, para secuencias en que convergen las pendientes y los tiempos se obtienen los límites correspondientes. Si la separación baja a cero usamos $d_s/\delta\to v''(\rho)/2$ en el límite común $\rho$. Se mantiene $R\to\infty$.

### 2. Interpolación de los restos

Primero aproximamos por las copias ordinarias $F_{sj}$ de [tubos](#capitulo-236). Las acoplamos como allí, también con los brownianos macroscópicos. Para comparar en todos los puntos de la ventana precisamos los módulos en coordenadas $r$.

Por (IncrementoChoque) de [corto](#capitulo-232) y estacionariedad, después de interpolar $H_s$ en tiempos físicos enteros se tiene
$$
   \left\|\frac{\widehat H_s(t_j(r))-\widehat H_s(t_j(r'))}
                        {T^{1/3}}\right\|_q
      \le C_{q,B}\big(|r-r'|^{1/2}+R^{-1/9}|r-r'|^{1/3}\big).
$$
En efecto $\sqrt{\delta w}=T^{1/3}$ y $(w/T)^{1/3}=R^{-1/9}$. Entre nodos se aplica la cota directa y para dos puntos generales se interpola como en [doble §2](#capitulo-233). En la ventana hay $O_B(1+w)$ celdas unitarias. Por (MomentoCorto) y estacionariedad la norma $q$ del máximo error crudo normalizado es $\le C_{q,B}T^{1/q-1/3}$ pues $w\le T$. Para $q$ grande da una potencia de $1/R$ por $R\le C T$.

En cada $F_{sj}$ los dos términos son a tiempos fijos y sus posiciones se mueven en a lo sumo $C T^{2/3}|r-r'|$ filas. Por las marginales ordinarias de (EspP), el módulo en norma $q$ **para cada par** de argumentos, en las unidades de $F_{sj}$, es $\le C_q |r-r'|^{1/2}$. El mismo cálculo sirve para $O_s(t_j(r))/T^{1/3}$ usando en él los datos ordinarios de esa copia en toda la ventana. Esta sustitución en los incrementos es exacta en el evento de (BloquesOrigen), porque $|e_s r w|\le C_B T^{2/3}$. Sólo se usan incrementos al comparar el módulo. No se requiere que la altura ordinaria en el centro del bloque reproduzca el precio acumulado desde cero.

Por encadenamiento diádico, como en [doble §2](#capitulo-233), los módulos uniformes a distancia $\theta$ de las partes interpoladas o copiadas tienen norma $q$ a lo sumo $C_q\theta^{1/4}$ para $q>12$, $0<\theta\le1$. Sea $g$ el exponente de (HastaCorte), reducido a $g\le1/10$. Usamos en $r$ una malla de paso $\le R^{-g/2}$ con $O(R^{g/2})$ puntos. Las excepciones de (HastaCorte) cuestan $\le C R^{-g/2}$. Los módulos, el retorno a tiempos crudos y la sustitución de los incrementos de entrada tienen costo y fallo de una potencia de $1/R$ por Markov y (BloquesOrigen). Se obtiene para algún $g'>0$
$$
     \mathbb P\left\{\max_{s,j}\sup_{|r|\le B}
                 |E_{sj}(r)-F_{sj}(r)|> R^{-g'}\right\}
                                  \le C R^{-g'} .
 \tag{RestosCopiados}
$$

### 3. Dos usos de acoplamientos anteriores

La primera línea para $O_s$ se obtuvo ya en (BloquesOrigen). Para $H_s$ usamos que para cierto $\beta>0$
$$
     \mathbb E\sup_{0\le v\le 2B}|H_s(Tv)-O_s(Tv)|
                                     \le C\sqrt M\, R^{-\beta}.
$$
En efecto en la construcción de (ChoqueFuerte) en [doble](#capitulo-233) el mismo browniano de cada rama aproxima $H_s$ por combinación lineal inversa de $G$ en esa nota y $O_s$ por (RamasChoque) hasta el radio $C_B M$. Se toma $p=1$ en ambas. La cota resultante para la diferencia es intrínseca a la ley original, por lo que se usa con Markov en el acoplamiento actual. No se mezclan allí los auxiliares de las dos construcciones.

Finalmente para cada copia ordinaria, trasladamos la fila inicial por $\lfloor z_{sj}\rfloor$ y aplicamos (EquilibrioFuerte) a la pendiente $\rho_s$, a tamaño $T$ y a los tiempos $0,u_j$. Como $e_s r w=\tau_s T^{2/3}\lambda_s r$, los dos términos de $F_{sj}(r)$ se leen en las coordenadas de esa comparación, en posición $\lambda_s r$ salvo redondeos y la fracción de la fila inicial. Para incluir las interpolaciones se usan también las posiciones de los dos nodos vecinos, a distancia $\le 3/(\tau_s T^{2/3})$ en las mismas unidades. En ambas secciones de la referencia los incrementos espaciales son brownianos de varianza dos, por lo cual esos cambios cuestan $\le S_T^{-1}$ con fallo menor que toda potencia de $1/S_T$ por reflexión y unión. La resta cancela la elección de ancla de $A^{sj}$. Se sigue que $F_{sj}$ se puede acoplar con $C_{sj}$ con error uniforme y fallo de orden $O(S_T^{-\beta'})$ para algún $\beta'>0$.

Esta última construcción se completa con su ley condicional en cada evolución ordinaria usando auxiliares independientes. Las evoluciones eran independientes entre sí y de $\mathcal B_\pm$, por lo que se mantiene exactamente la ley conjunta de referencia en §1. Se combinan las excepciones y se reducen los exponentes para absorber constantes en $h$. Esto prueba (SegundoChoque).

### 4. Alcance del descuento

Para cada $p\ge1$, en un punto $r$ fijo del intervalo, (OrigenesChoque) y (AlturaChoque) de [seguimiento](#capitulo-231) dan momentos uniformes de orden $p$ de $E_{sj}(r)$. Con (MomentoChoque) y (ColaUnidad) se tienen las mismas cotas para el primer orden en tiempos fijos normalizados como en §1, incluyendo los tiempos pequeños por (MomentoCorto). Los límites respectivos tienen momentos de todos los órdenes por las colas gaussianas y las de la corriente estacionaria. En consecuencia la comparación se extiende a momentos mixtos fijos de las listas en §1 con error $O(h^{1/2})$ por Cauchy–Schwarz en la excepción y la diferencia de productos en el resto. Para pagar el primer orden a tiempos pequeños se usa $T^{1/3}\le\sqrt M$.

En la segunda línea se descuentan las alturas de entrada completas en los puntos $e_s t_j(r)$. La sola aproximación por los brownianos de primer orden tiene un error admisible que podría exceder $T^{1/3}$. Por eso la afirmación a segundo orden conserva el observable de la configuración inicial.

<a id="capitulo-238"></a>

## 238 · Un acoplamiento browniano explícito de la interfaz a deriva positiva

[Nota original](choques/continuo.md) · [Índice](#índice-de-la-demostración)

### 1. La aproximación

Trabajamos en el paisaje, sin (CU). Por (EscalaPrecio) de [precio](manuscrito_microscopico.md#capitulo-228) basta tratar $l=1$. Escribamos $I=\mathcal I_1$ y $K=K_1$. Para $s\in\{+1,-1\}$ definimos con las copias de [DosMitades](manuscrito_unidades.md#capitulo-196) del lado $s$,
$$
          A_s(x)=B_s(x)+W_s(x),\quad x\ge0,\qquad
          D_s(t)=A_s(t/2).
$$
Los $D_s$ son brownianos estándar independientes. Para algún $C<\infty$, casi seguramente desde un tamaño aleatorio, y también en norma $p$ para todo $T\ge2$ cambiando $C$ por $C_p$,
$$
  \boxed{\displaystyle
       \sup_{0\le t\le T}\max_s
          |K(t)-t/4-s I(t)-D_s(t)|
                          \le C T^{1/3}(\log T)^{2/3}.}
 \tag{BrownianosInterfaz}
$$
El índice $s$ aquí es el **lado espacial de entrada**. La posición se aproxima por $(D_--D_+)/2$ y el precio centrado por $(D_-+D_+)/2$, dos brownianos independientes con varianza por tiempo $1/2$.

Para el perfil de cada lado se tiene exactamente
$$
     U_1(sx)=x+A_s(x)+2Q_s(x),\qquad
     Q_s(x)=\sup_{0\le v\le x}(W_s(v)+v)-W_s(x)-x .
$$
En cada intervalo $[a,a+1]$ con $a\ge0$, el supremo de $Q_s$ tiene cola $\le C e^{-d u}$ a nivel $u$. En efecto $Q_s(a)$ está dominado en ley por el máximo de un browniano con deriva $-1$ desde cero sobre todo tiempo positivo, por inversión de incrementos. La martingala exponencial lo acota por $e^{-2u}$. Para la unidad posterior se suma dos veces la oscilación de $W_s(v)+v$ allí. No se usa independencia entre $A_s$ y $Q_s$.

### 2. Error en un tiempo

Para $t\ge1$ y $1\le u\le a t^{1/3}$, con $a>0$ suficientemente chico, imponemos las siguientes cotas salvo costo $Ce^{-d u^3}$. Denotemos
$$
          M_s(y)=\sup_{x\ge0}\{U_1(sx)+\mathcal L(sx,0;y,t)\}.
$$
Entonces simultáneamente en $|y|\le u t^{2/3}$,
$$
            |M_s(y)-t/4-sy-D_s(t)|\le C u^2 t^{1/3}.
 \tag{RectasInterfaz}
$$
En efecto ponemos $x=t/2+t^{2/3}v$, $y=t^{2/3}w$. Restamos la parábola mediante
$$
    x-(sx-y)^2/t=t/4+s y-t^{1/3}(v-s w)^2 .
$$
El paisaje corregido por la parábola y dividido por $t^{1/3}$ tiene, en cada celda unitaria de $(v,w)$, supremo en módulo de cola $\le C e^{-d h^{3/2}}$ al nivel $h$, por escala, traslación, cizalla y el corolario 10.7 usado en [localizar](manuscrito_microscopico.md#capitulo-225). Por suma en las celdas con $|w|\le u$ lo acotamos en módulo por $C u^2+v^2/16$ con el costo declarado. Asimismo
$$
  \frac{|A_s(x)-A_s(t/2)|+2Q_s(x)}{t^{1/3}}
                                  \le C u^2+v^2/16
$$
salvo costo del mismo orden, uniformemente para $x\ge0$. Para los incrementos de $A_s$ usamos reflexión en los dos lados de $t/2$ hasta radios $2^j u t^{2/3}$ en el dominio, con umbrales proporcionales a $(2^j u)^2 t^{1/3}$. Para $Q_s$ cubrimos esos radios con $O(1+2^j u t^{2/3})$ intervalos unitarios a los mismos umbrales. Los costos de estos últimos se suman pues $u^2t^{1/3}\ge u^3$ y absorbe también $\log(2+t)$ salvo ajuste de constantes. En cada corona se elige el coeficiente de los umbrales suficientemente pequeño para dar el término $v^2/16$ fuera del primer radio.

Se absorbe $v^2/8$ con $(v-sw)^2$ hasta un costo $C u^2$ y para el piso se toma $v=0$. Queda probado (RectasInterfaz). Por la cola gaussiana podemos exigir también $|D_s(t)|\le u t^{2/3}/4$ con el costo declarado. A los dos extremos $y=\pm u t^{2/3}$ se tienen signos contrarios de la diferencia de máximos, tomando $a$ chico según $C$ para que el error en (RectasInterfaz) sea menor que $u t^{2/3}/4$. En el cero, ambos máximos valen $K(t)$. Así
$$
     \mathbb P\{\max_s|K(t)-t/4-s I(t)-D_s(t)|>C u^2 t^{1/3}\}
                          \le C e^{-d u^3}.
 \tag{ErrorInterfaz}
$$
Esta cota vale para todo $u\ge1$ con constantes ajustadas. Para $u>a t^{1/3}$ usamos (EscalaPrecio) con parámetro $t^{1/3}$ en tiempo uno. Por [recorte](manuscrito_microscopico.md#capitulo-225) y las cotas en la prueba de [precio §1](manuscrito_microscopico.md#capitulo-228), a radio $C_a u$ en esas unidades se obtienen cotas $C_a u^2 t^{1/3}$ para $|K(t)|$ y $C_a u t^{2/3}\le C'_a u^2 t^{1/3}$ para $|I(t)|$, con fallo $\le C e^{-d u^3}$. El centrado y los dos brownianos a esos umbrales cumplen la misma estimación por $u>a t^{1/3}$.

### 3. Todos los tiempos

Sobre cada intervalo unitario de tiempos, las oscilaciones de $K$ e $I$ se controlan por estacionariedad de incrementos. En $[0,1]$, para cada incremento diádico de longitud $2^{-k}$, (EscalaPrecio) y las mismas cotas de recorte con parámetro $\le1$ dan umbrales $C2^{-k/3}(u+k)^2$ para el precio y $C2^{-2k/3}(u+k)$ para la posición, con fallo $\le C e^{-d(u+k)^3}$. Se unen las $2^k$ consultas y los niveles y se suman los incrementos por encadenamiento. Así el costo de oscilación es $C u^2$ salvo fallo $\le C'e^{-d'u^3}$ para $u\ge1$. Los dos brownianos tienen la misma cota por reflexión.

Por unión con (ErrorInterfaz) para los tiempos enteros de $[1,T]$, la expresión de la izquierda en (BrownianosInterfaz) se acota por $C T^{1/3}u^2$ con fallo $\le C(1+T)e^{-d u^3}$. Se usa $u=C_0(\log T)^{1/3}+v$ para $v\ge0$ con $C_0$ grande. Se integra en $v$ o se toma $v=0$ y se suma en tamaños diádicos, obteniendo las dos conclusiones.

En particular, para cualquier $l>0$ en el horizonte unitario en tiempo, cuando $l\to\infty$,
$$
       \left(\sqrt{2l}\,\mathcal I_l(t),
              \sqrt{2/l}\,[K_l(t)-l^2t/4]\right)_{t\in[0,1]}
             \Longrightarrow (W_1,W_2)
$$
para dos brownianos estándar independientes. El error en un acoplamiento en norma $p$ del supremo es $O_p(l^{-1/2}(\log l)^{2/3})$, con el subíndice indicando la dependencia en el orden del momento. En efecto por (EscalaPrecio) con $a=l^3$ desde el parámetro uno los dos términos son las posiciones y los precios centrados de ese proceso en tiempo $l^3 t$ multiplicados por $\sqrt2/l^{3/2}$.

<a id="capitulo-239"></a>

## 239 · Los dos órdenes simultáneos en el paisaje

[Nota original](choques/transferir.md) · [Índice](#índice-de-la-demostración)

### 1. De una separación fija en el paisaje a separaciones grandes

Para $l>0$ sea $(\mathcal I_l,K_l)$ la pareja de [transporte de niveles](manuscrito_microscopico.md#capitulo-223) con entrada $U_l$ del máximo de los dos perfiles. El signo $s=\pm1$ denota ahora de nuevo la pendiente, de modo que el lado de entrada correspondiente es $-s$. Definimos
$$
 \begin{aligned}
       P_s(v)&=K_l(v)-l^2v/4+s l \mathcal I_l(v),\\
       N_s(v)&=U_l(-s l v/2)-l^2 v/2,\qquad v\ge0.
 \end{aligned}
$$
Para $l$ grande, $u_j$ y $B$ como en [resto](#capitulo-237), hay un acoplamiento con dos brownianos estándar $G_s$ y $2m$ campos estacionarios $V^{sj}_0$ de la dirección cero todos independientes, de modo que, para algún $\gamma>0$, con fallo $\le C l^{-\gamma}$,
$$
 \begin{gathered}
     \max_s \sup_{0\le v\le 2B}\left(
       |P_s(v)/\sqrt l-G_s(v)|+|N_s(v)/\sqrt l-G_s(v)|
                              \right)\le l^{-\gamma},\\
    \max_{s,j}\sup_{|r|\le B}
       \left|
          (P_s-N_s)(u_j+r/l)
          -[ V^{sj}_0(-s r/2,u_j)-V^{sj}_0(-s r/2,0)]
       \right|\le l^{-\gamma}.
 \end{gathered}
 \tag{DosOrdenesPaisaje}
$$
Damos esta consecuencia continua tomando como insumo la prueba de (SegundoChoque) en una pendiente de OSBD con (CU). La existencia de tal pendiente también se obtiene por la ruta separada de [forma](manuscrito_forma.md#capitulo-103). La aproximación de primer orden de [continuo](#capitulo-238) tiene mejor tasa y se obtuvo dentro del paisaje sin ese insumo.

### 2. Pasar de un régimen al otro a parámetro fijo

Fijemos la pendiente central $\rho_0$, sus constantes $\sigma,\tau,\chi$, y $l$ grande pero fijo. Para $T\to\infty$ en OSBD tomemos
$$
    s_T=\sigma T^{1/3},\quad n_T=\tau T^{2/3},\quad
    d=2\sigma/\tau,\qquad
    \delta=d l T^{-1/3}.
$$
Los extremos son $\rho_0\pm\delta/2$, $R=\delta^3T=d^3 l^3$ es fijo y $w/T=1/(dl)$. Con la notación de [tubos](#capitulo-236), $e_s=b-c_s$,
$$
       e_s/\delta\longrightarrow-sv''/2,\qquad
       e_s T/n_T\longrightarrow -s l/2,\qquad
       \lambda_s\, d\longrightarrow -s/2 .
$$
Se usó $\tau^2=2\sigma v''$. En (SegundoChoque) elegimos el argumento $dr$ en lugar de $r$, ampliando el compacto fijo para la conclusión.

En el acoplamiento de (ChoqueCritico) para este valor fijo de $l$, en los compactos necesarios y en probabilidad,
$$
                 H_s(Tv)/s_T\to P_s(v),\qquad
                 O_s(Tv)/s_T\to N_s(v)
$$
en norma uniforme, en el sentido de diferencia con la referencia de cada acoplamiento. En efecto $V(Tv)/(2s_T)=l(X(Tv)-bTv)/n_T$ y $Y(Tv)$ tiene el centrado de [crítico](#capitulo-234). Para $O_s$ se usa (EntradaUnidad) en el mismo acoplamiento, cambiando el argumento a $e_s Tv/n_T$. En el semieje de signo $-s$ el componente del par de pendiente $s$ es el máximo $U_l$. Cambiar el centrado de la pendiente central a la suya propia da el término $s l e_s Tv/n_T$, cuyo límite es $-l^2v/2$. La continuidad uniforme en compactos de los brownianos basta para el cambio de argumentos, también en el punto común cero. Para ventanas de tiempo mayores que uno se usa la prueba de (ChoqueCritico) en $[0,2B']$ fijo con las mismas entradas, tiempos de malla y comparaciones en esa caja, ajustando sólo las constantes.

En consecuencia
$$
     E_{sj}(dr)\ \longrightarrow\ (P_s-N_s)(u_j+r/l)
$$
en esa misma aproximación, pues $\sigma_s/\sigma\to1$. Los dos miembros de primer orden en unidades de $\sqrt M$ se multiplican por
$$
                    \frac{\sqrt M}{s_T\sqrt l}=\sqrt d/\sigma
$$
para llevarlos a las unidades del §1. Los brownianos correspondientes de (SegundoChoque) convergen tras esta multiplicación a brownianos estándar, porque $d\chi v''/(2\sigma^2)=1$. Los campos de referencia se pueden mantener en los mismos argumentos límite pagando un error que tiende a cero en probabilidad por continuidad. Las independencias se conservan.

### 3. Uniformidad de la cota final

Los dos acoplamientos usados en §2 se pueden unir condicionando en la muestra de OSBD con sus relojes. Los límites de cada lado se usan para un $l$ fijo y sus costos pueden depender de ese $l$. La tasa de (SegundoChoque), en cambio, tiene constantes independientes de $l$ para $d^3 l^3$ grande. En el acoplamiento unido obtenemos los procesos del §1 con sus leyes correctas, con diferencias acotadas por
$$
                     C((dl)^{-3\gamma_0}+S_T^{-\gamma_0})+o_{\mathbb P}(1)
$$
salvo fallo $\le C((dl)^{-3\gamma_0}+S_T^{-\gamma_0})$ para algún $\gamma_0>0$. Basta elegir para cada $l$ y lista un $T$ tan grande que $S_T^{-\gamma_0}\le l^{-3\gamma_0}$ y el término adicional sea $\le l^{-3\gamma_0}$ salvo costo a lo sumo $l^{-3\gamma_0}$. Se reduce el exponente para absorber constantes. Así se obtiene (DosOrdenesPaisaje) sin postular que (ChoqueCritico) tenga uniformidad para $l$ no acotado.

Por último en el primer nivel se puede reemplazar $N_s(v)$ por $(B_{-s}+W_{-s})(lv/2)$, conservando la conclusión con exponente posiblemente menor. La diferencia es dos veces el exceso del máximo corrido sobre el browniano con deriva $l$ en el lado $-s$, y en ley es $2/l$ por el proceso $Q_{-s}$ de [continuo](#capitulo-238) evaluado en $l^3v/2$. Por las colas allí probadas y unión sobre intervalos unitarios su supremo tiene norma $p$ de orden $O_p(\log(l)/l)$ para $l\ge2$. La sustitución es válida también en el descuento de segundo orden, en las unidades de §1.

La sustitución anterior puede realizarse completando los cuatro brownianos por su ley condicional dada $\mathcal P_l$. Los $G_s$ aproximantes se mantienen independientes de los $V_0^{sj}$, sin afirmar que coincidan exactamente con los brownianos de entrada en esa construcción.
