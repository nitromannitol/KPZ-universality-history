# Un retorno temporal microscópico, la intensidad y la contribución hasta $\ell$

**14 de diciembre de 2026.** Se identifica la ley de la próxima brecha y de su pago final en la ley de Palm temporal por evento. Se determina el primer término de la intensidad y la porción del momento logarítmico que proviene de escalas anteriores a $\ell$.

## 1. Resultados

Sean $P_t^\circ,p_t$ la ley por evento de transferencia positiva y su intensidad en la columna cero en [225]. Usamos $\ell,N\to\infty$, $H=\ell N$, $N=2\ell/\delta^2\le\ell^\nu$. Sea $G$ el tiempo hasta el evento siguiente y $Y$ la masa transferida en ese evento. Para una referencia, tomemos dos Poisson independientes de tasa uno $P,Q$ iniciados en cero y definamos
$$
 \begin{split}
    \tau&=\inf\{s>0:P(s)-Q(s)=2\},\\
    L&=\inf\{s>\tau:Q(s)>Q(\tau)\},\qquad
    J=1+P(L)-P(\tau).
 \end{split}                                                        \tag{1}
$$
Se tiene $L\stackrel{\rm ley}=\tau+\operatorname{Exp}(1)$ con el sumando exponencial independiente de $\tau$ y $\Pr(J=k)=2^{-k}$ para $k\ge1$. Se especifica en (1) la dependencia entre $L$ y $J$.

Con constantes que pueden depender de $\nu$,
$$
 \begin{split}
   d_{\rm TV}\big(\operatorname{Ley}_{P_t^\circ}(G,Y),
                                 \operatorname{Ley}(L,J)\big)
                                  &\le C\ell^{-1/8},\\
   |P_t^\circ(G>u)-\Pr(L>u)|
              &\le C u^{-1/2}(u/\ell)^{1/8}\quad (1\le u\le\ell).
 \end{split}                                                       \tag{2}
$$
Y para $\Delta v=v(r+\delta)-v(r)$,
$$
       p_t=\frac{\Delta v}{2}\big(1+O(\ell^{-1/16})\big)
           =\frac{1+O(\ell^{-1/16}+N^{-1/2})}{\sqrt{2H}} .         \tag{3}
$$
En particular el número medio de unidades por evento tiende a dos. Para la media de la raíz hasta la escala de una columna se obtiene
$$
   \mathbb E^\circ_t[\sqrt G\,\mathbf1_{\{G\le\ell\}}]
                                 =\frac{\log\ell}{\sqrt\pi}+O(1). \tag{4}
$$
En unidades de [230] se multiplica (4) por $p_t\sqrt H$. Con el factor exacto $\sqrt H\,\Delta v/2$ en lugar de $p_t\sqrt H$ el error sigue siendo acotado. Con el factor límite $1/\sqrt2$ la sustitución puede costar además $O(N^{-1/2}\log\ell)$ por (3).

## 2. Ley de referencia

La caminata de saltos $+1,-1$ con tasas unitarias es simétrica. Por reflexión a la primera visita a dos y condicionando en el número de saltos se tiene
$$
        \Pr(\tau>u)=\Pr(-2\le P(u)-Q(u)\le1)
                         =\frac{2}{\sqrt{\pi u}}+O(u^{-3/2})
                                                \qquad (u\ge1).
$$
En efecto los caminos que tocan dos y terminan en $k<2$ se corresponden con los que terminan en $4-k>2$. Para $|k|\le2$ el término puntual se escribe
$$
   \frac1{2\pi}\int_{-\pi}^{\pi} e^{-2u(1-\cos t)}\cos(kt)\,dt
                     =\frac1{\sqrt{4\pi u}}+O(u^{-3/2}).
$$
La diferencia con el integrando gaussiano se acota por $C(t^2+u t^4)e^{-c u t^2}$ en ese intervalo y fuera de él se integra la cola gaussiana. Esto da también la finitud de $\tau$. Por la propiedad de Markov fuerte en $\tau$ se obtienen las dos afirmaciones de ley posteriores a (1), contando las marcas de $P$ antes de la primera nueva de $Q$. Al integrar sobre la exponencial, separando sus valores mayores que $u/2$ y usando el teorema del valor medio para el término principal en el resto, se sigue
$$
                 \Pr(L>u)=2/\sqrt{\pi u}+O(u^{-3/2})\quad(u\ge1).
                                                                    \tag{5}
$$
En particular ninguna de estas leyes requiere datos estacionarios de columnas anteriores.

## 3. Terminar la masa presente

En cada evento real de transferencia $\sigma$ en la columna cero llamamos $C_\sigma$ a la condición $\omega_0(\sigma)=0$ **después** de la actualización, y $G_\sigma$ a su brecha siguiente. En ese punto construimos $L_\sigma,J_\sigma$ como en (1) con los incrementos futuros de los relojes de $-1,0$ en ese orden. Por el futuro fresco tienen la ley de (1), independiente del pasado hasta $\sigma$ en la observación por evento. En efecto se pueden enumerar los eventos en una ventana determinista como tiempos de parada sucesivos y aplicar Markov fuerte a cada uno antes de sumar y dividir por la intensidad. Ello funciona también con una condición sobre el pasado del evento incluido el estado justo posterior.

Usamos $p=p_t$ en esta prueba y escribimos $C$ con subíndice $0$ para la condición en el evento de observación de Palm. Distingamos la constante genérica $C$ de esa condición. Para $1\le w\le\ell$, en un intervalo de longitud $w$ a lo sumo un evento cumple $C_\sigma$ a menos que haya también una transferencia desde la columna anterior en ese intervalo. En efecto después del primero hay que reponer masa en cero. En particular dos de esos eventos exigen $V_w$ y $R_{-1}(w)>0$ en la notación de [231]. La cuenta total de eventos está acotada por $R_0(w)$. Se deduce por [229, (1)] y [231, (1)] a $\epsilon=1/8$ que
$$
   wp P_t^\circ(C_0)
          \le C\sqrt{w/H}+ C\frac{\sqrt w}{\sqrt N}(w/\ell)^{7/8}.
$$
Dividiendo, con $p\asymp H^{-1/2}$ y $w=\sqrt\ell$, obtenemos
$$
                        P_t^\circ(C_0)\le C\ell^{-3/16}.          \tag{6}
$$
Para los eventos que además tienen $G_\sigma>u$, $1\le u\le w$, su cuenta en el intervalo es a lo sumo $1+w/u$. Por la misma necesidad de reponer masa después del primero,
$$
  wp P_t^\circ(C_0,\ G>u)
           \le C\sqrt{w/H}+C\frac{1+w/u}{\sqrt N}(w/\ell)^{7/8}.
$$
Con $w=u(\ell/u)^{1/4}$, dividiendo por $wp$ y multiplicando por $\sqrt u$, los términos cuestan a lo sumo $C(u/\ell)^{1/8}$ y $C(u/\ell)^{5/32}$. Así
$$
          P_t^\circ(C_0,\ G>u)
                     \le C u^{-1/2}(u/\ell)^{1/8}.                \tag{7}
$$

## 4. Comparar el primer pago

Si falla $C_\sigma$, hasta el evento siguiente la masa en cero se mantiene positiva. En efecto sólo puede disminuir cuando hay transferencia. En $\sigma$ el gradiente de la pendiente mayor se reinicia en $-1$ por [229]. El siguiente pago positivo de exceso en esa pendiente es por tanto el siguiente evento de transferencia. Con sólo los pagos de una unidad procedentes de $-1$, el primer exceso ocurre en $L_\sigma$ unidades de tiempo desde $\sigma$, con cantidad $J_\sigma$. Antes de la primera llegada a dos, la diferencia de cuentas antes de una marca de cero es a lo sumo uno. Después de llegar a dos la primera marca de cero encuentra gradiente previo al menos uno. El exceso adicional que pueda llegar de $-1$ sólo adelanta la primera ocasión de pago. Luego
$$
           G_\sigma\le L_\sigma\qquad\text{si falla }C_\sigma .
$$
Si el reloj de $-1$ no pagó ningún exceso entre ambos eventos, se tiene igualdad, y si además falla $C_{\sigma+G_\sigma}$ se transfiere toda la cantidad $J_\sigma$. Para ver lo último, cuando hay pago positivo del gradiente mayor y el menor es no negativo quedan los dos en $-1$. Por tanto si queda masa, el gradiente menor no pagó exceso.

Para $1\le w\le\ell/2$, en la ley de Palm la probabilidad de que haya un exceso procedente de $-1$ dentro de los $w$ tiempos siguientes se acota por
$$
         \frac{1}{wp}\mathbb E\left[
               R_0(2w)\mathbf1_{V_{2w}}\mathbf1_{\{R_{-1}(2w)>0\}}
                                     \right]
                          \le C(w/\ell)^{3/8}.                    \tag{8}
$$
Se sumó sobre los eventos de $(0,w]$ y se utilizó [231]. Por invariancia de Palm al pasar al evento siguiente, la probabilidad de $C_{\sigma+G_\sigma}$ en la observación por evento es la de (6). Para esta invariancia basta sumar una prueba acotada en los puntos de un intervalo y en sus sucesores. Las sumas difieren a lo sumo en dos términos de borde y las medias, divididas por la longitud y por $p$, son las dos medias a comparar por estacionariedad. Se hace crecer la longitud, usando la existencia de puntos a ambos lados de [224].

Se acoplan así $(G,Y)$ y $(L,J)$ bajo $P_t^\circ$ con fallo a lo sumo la suma de dos veces (6), (8) y $\Pr(L>w)$. Con $w=\sqrt\ell$ se obtiene la primera línea de (2), incluso con $O(\ell^{-3/16})$.

## 5. Precisión de la cola de la brecha siguiente

La desigualdad superior para $P_t^\circ(G>u)$ sigue de $G\le L$ fuera de $C_0$ y (7). Para la inferior necesitamos estimar la frecuencia de eventos $\sigma$ con
$$
             C_\sigma^c,\qquad G_\sigma\le u<L_\sigma .
$$
Supongamos $1\le u\le\ell/2$ y contemos esos eventos en $(0,u]$. Exigen un exceso en $-1$ entre $\sigma$ y $\sigma+G_\sigma$ pues de lo contrario el primer pago estaría en $L_\sigma$. De los eventos contados **anteriores** al primer exceso de $-1$ en $(0,2u]$ hay a lo sumo uno. En efecto el siguiente evento de cero debe ser posterior a ese exceso. La esperanza de esta parte cuesta por [231]
$$
             \Pr(V_{2u},R_{-1}(2u)>0)
                         \le C N^{-1/2}(u/\ell)^{7/8}.
$$
Para los restantes conservamos sólo las condiciones de que ya hubo un exceso de $-1$ desde el comienzo del intervalo y de que $L_\sigma>u$. La primera se conoce en la parada. Por independencia del futuro y (5), la media de su cuenta se acota por
$$
    \Pr(L>u)\mathbb E\big[R_0(u)\mathbf1_{V_u}
                          \mathbf1_{\{R_{-1}(u)>0\}}\big]
                  \le C N^{-1/2}(u/\ell)^{7/8}.
$$
No se ha supuesto independencia entre los incrementos futuros empleados para paradas diferentes. Dividiendo estas dos cotas por $up$ se obtiene el costo $C u^{-1/2}(u/\ell)^{3/8}$. Para los eventos con $C_\sigma$ y $L_\sigma>u$, la probabilidad de Palm es $P_t^\circ(C_0)\Pr(L>u)$ por la misma independencia a partir de la parada. Junto con (6) esto da la otra desigualdad de la segunda línea de (2). Para $\ell/2<u\le\ell$ bastan (5) y [230, (1)].

## 6. Intensidad y raíz

La ley del pago final $Y$ es también la del pago en el punto de muestreo, por la invariancia de §4. Para cada $q>1$ fijo, se tiene $\mathbb E_t^\circ Y^q\le C_q/p$ por compensación como en [225, §1], pues la cantidad transferida en una marca está acotada por la parte positiva del gradiente mayor, con momentos ordinarios acotados por [216, (2)]. Bajo el acoplamiento de §4, Hölder en el fallo da
$$
             |\mathbb E_t^\circ Y-2|
             \le C_q p^{-1/q}(\ell^{-1/8})^{1-1/q}
             \le C_\nu \ell^{-1/16}
$$
tomando $q$ grande según $\nu$, por $p^{-1}\le C\sqrt{\ell N}$ y $N\le\ell^\nu$. Se usó $\mathbb E J=2$. De $\Delta v=p\mathbb E_t^\circ Y$ y [225, §1] resulta (3).

Finalmente la media truncada de (4) es
$$
     \frac12\int_0^\ell u^{-1/2} P_t^\circ(G>u)\,du
                           -\sqrt\ell\, P_t^\circ(G>\ell).
$$
El segundo término se acota por [230]. En $[1,\ell]$, (2) permite sustituir la cola por (5) a costo $O(1)$ ya que $\int_1^\ell (u/\ell)^{1/8}du/u$ está acotada. El tramo inicial cuesta a lo sumo uno. Esto prueba (4). Las fórmulas no identifican aún la parte de la raíz correspondiente a $\ell<G<H$.

La prueba se basa en las observaciones por evento de [225] y las cotas [229]–[231]. En particular no se tomó una ley de Palm de pendiente única de la carpeta superior ni se supuso que los puntos de transferencia constituyan un proceso de renovación.
