# Qué revela sobre una pendiente el gradiente de otra

**Resultado parcial bajo (CU).** En un fallo de potencia, un bloque a derecha de la primera diferencia de gradientes permite pronosticar una suma descontada de esa diferencia a izquierda. Si los dos pronósticos con cada perfil por separado son pequeños, para una de las pendientes basta consultar **un sitio** del otro perfil para detectar información de sitios lejanos del primero. El sesgo persiste al condicionar en una porción del primero que incluye todo el semieje derecho y hasta un múltiplo fijo de $R$ sitios hacia la izquierda. En §5 se relaciona el signo opuesto con las esperas de la segunda línea y se cuantifica la longitud del transporte en Palm. No se descarta el fallo.

## 1. Perfiles, descuentos y escalas

Tomamos el equilibrio ordinario de [A] con pendientes acopladas por los mismos relojes, en tiempo cero, $\eta_i^r=h_{i-1}^r-h_i^r$. Fijamos el compacto interior y márgenes de (CU) de [I] §7.1. Ante un fallo de la cota de presión de potencia $2<p\le3$ usamos la selección bilateral (RecBi) de esa nota y ponemos
$$
  R=\sqrt{tH},\qquad d=H/R,\qquad \nu=2/(p+1),\qquad
  s=\rho,\quad b=s+\delta,\quad \delta=\lambda d .
$$
En particular $d\to0$ y $H^2/R\to\infty$, pues $H^2\ll t\ll H^p$. Aquí las dos razones de los términos menores a los mayores tienden a cero. Tomamos $\lambda>0$ fijo de (EsperaRec), con el ajuste de escala de la prueba de (Hueco) en [I]. Todas las constantes son uniformes a lo largo de la sucesión con esos márgenes, fijando de antemano los demás parámetros. Se puede bajar $\lambda$ a otro valor positivo fijo por orden.

Escribimos
$$
  X_i^r=\eta_i^r-r,\quad L_i=\eta_i^b-\eta_i^s\ge0,\quad
  W_i^r=\sum_{k\ge0}z^k X_{i-k}^r,\qquad D_i=W_i^b-W_i^s .
$$
Admitimos cualquier $z\in(0,1)$ con $0<c\le (1-z)R\le C<\infty$. Denotamos
$$
  \mathcal Y_i^r=\sigma(\eta_j^r:j\ge i),\qquad
  \mathcal X_i=\mathcal Y_i^s\vee\mathcal Y_i^b,\quad
  P_i^r=\mathbb E[W_i^r\mid\mathcal Y_{i+1}^r],\quad
  \widehat P_i^r=\mathbb E[W_i^r\mid\mathcal X_{i+1}].
$$

Usaremos las siguientes consecuencias de (EspBi), para todo $q<\infty$, desde un índice suficiente según $a>0$ fijo. Con $r$ cualquiera a distancia $O(d)$ de $\rho$ y $y$ determinista,
$$
 \left\|\max_{0\le k\le aR}
    \left|\sum_{j=1}^k X_{y+j}^r\right|\right\|_q
 \le C_q H
 \begin{cases} a^\nu &0<a\le1,\\ a^{2/3}&a\ge1 .\end{cases}
\tag{BloquePareja}
$$
En la primera rama tomamos $u=t a^{2p/(p+1)}$, pues $H/\sqrt t\to0$ y por (EscBi) queda $R_u=aR$, $B_u=Ha^\nu$. En la segunda se invierte $R_u=aR$ para $u\ge t$ y se usa (EscS). La segunda vale simultáneamente para $a\ge1$ en la cola de la sucesión por el margen fijo de pendientes de (EspBi). Se admite la suma en sentido inverso por traslación y diferencias de sumas parciales. Para las sumas de $L$ se agrega el término $aR\delta$ y se suman las dos cotas centradas.

Por Abel en intervalos de largo $\lfloor R\rfloor$ y suma geométrica se tiene $\|W_i^r\|_q\le C_qH$. La recurrencia $W_i^r=X_i^r+zW_{i-1}^r$ y la misma sumación por partes dan
$$
 \left\|\max_{0\le k\le aR}|W_{y+k}^r-W_y^r|\right\|_q
       \le C_q H a^\nu,\qquad 0<a\le1 .
\tag{ModuloPareja}
$$
En efecto, la contribución de $W_y^r$ es a lo sumo $aR(1-z)|W_y^r|$ y la suma con pesos entre cero y uno se controla por dos veces el máximo de sumas parciales.

## 2. Un signo fijo en Palm

Por (Hueco) de [I] existen $h,\pi>0$ con probabilidad $\ge\pi$ de $L_j=0$ en $-n<j\le0$, $n=\lfloor hR\rfloor$. En ese suceso
$$
      D_0-z^nD_{-n}=-\delta(1-z^n)/(1-z).
$$
El lado derecho tiene módulo $\gtrsim H$. Por estacionariedad y la desigualdad triangular, $\|D_0\|_2\gtrsim H$. Elevando al cuadrado $D_1=zD_0+L_1-\delta$ y tomando esperanzas resulta
$$
 \boxed{\,2z\,\mathbb E[D_0 L_1]
       =(1-z^2)\|D_0\|_2^2-\operatorname{Var}L_1
       \asymp H^2/R\, .}
\tag{SignoPalm}
$$
La varianza local es $O(1)$ por [F] (EspP) con la potencia de partida dos. Para el signo basta que sea $o(H^2/R)$. En lo sucesivo $\mathbb E^*$ designa el sesgo espacial por unidad $L_1/\delta$. En particular $\mathbb E^* D_0\ge c_0 H$.

La identidad de cambio de origen, con $\tau_i$ trasladando todos los índices en $i$, es
$$
 \mathbb E^* F=\frac{1}{M\delta}
              \mathbb E\sum_{i=0}^{M-1}L_{1+i}\,\tau_i F,
                    \qquad M=\lfloor R\rfloor.
$$
Como $\|\sum_{j=1}^M L_j\|_2\le C H$ y $M\delta\asymp H$,
$$
             \mathbb E^*|F|\le C
                  \left\|\max_{0\le i<M}|\tau_i F|\right\|_2 .
\tag{MediaPalm}
$$
Se deduce para $r=s,b$,
$$
 \mathbb E^*|W_0^r|^q\le C_q H^q,\qquad
 \mathbb E^*\max_{0\le m\le\epsilon R}|W_{-m}^r-W_0^r|
                         \le C H \epsilon^{\nu-1/4}.
\tag{ModuloPalm}
$$
En la primera cota aplicamos (ModuloPareja) con $a=1$. Para la segunda se cubren los pares de sitios que aparecen tras el traslado por $O(1/\epsilon)$ intervalos de largo $\le3\epsilon R$ y se estima el máximo en cuarta norma por la suma de cuartas potencias. Se toma $0<\epsilon\le1/4$ fijo suficientemente pequeño.

## 3. Ganancia en un bloque y en la innovación

Por traslación, para $1\le j\le\epsilon R+1$,
$$
        \mathbb E[D_0 L_j]=\delta\,\mathbb E^*D_{1-j}
                       \ge (c_0/2)\delta H.
$$
Sean $n=\lfloor\epsilon R\rfloor$, $T^r=\sum_{j=1}^n X_j^r$ y $T=T^b-T^s$. Entonces
$$
    \mathbb E[D_0 T]\ge c_\epsilon H^2,\qquad
    \left\|\mathbb E[D_0\mid T]\right\|_2\ge c'_\epsilon H.
\tag{PronosticoDoble}
$$
La segunda se deduce por Cauchy y (BloquePareja). No hace falta una hipótesis sobre los pronósticos propios. La prueba también vale al invertir derecha e izquierda si se invierten todos los descuentos y semiejes. Sólo se usaron la estacionariedad espacial, las cotas de bloques y el vacío.

En particular hay una dicotomía. O $\max_r\|P_0^r\|_2\ge c H$, o, escribiendo $\bar r$ para la pendiente restante, se tiene
$$
     \max_r\|\mathbb E[W_0^r\mid\mathcal Y_1^r,T^{\bar r}]-P_0^r\|_2
                  \ge c H .
$$
En efecto cada información contiene $T$ y se usa la desigualdad triangular. Para el segundo caso se puede cuantificar también una pérdida en la energía de las innovaciones. Escribimos
$$
    U^r=X_0^r+zP_{-1}^r-P_0^r,\qquad
    \widehat U^r=X_0^r+z\widehat P_{-1}^r-\widehat P_0^r .
$$
Al descomponer $W_0^r-P_0^r=U^r+z(W_{-1}^r-P_{-1}^r)$ en sus dos partes ortogonales respecto a $\mathcal Y_0^r$ y hacerlo también para $\mathcal X_0$, se obtiene exactamente
$$
      \|U^r\|_2^2-\|\widehat U^r\|_2^2
        =(1-z^2)\,\|\widehat P_0^r-P_0^r\|_2^2 .
\tag{CostoPareja}
$$
Por tanto en el segundo caso para al menos uno de los signos esa diferencia es $\gtrsim H^2/R$.

**Si sólo se conocen límites brownianos.** Supongamos convergencia marginal en compactos de los perfiles centrados en escala $(R,H)$ a dos movimientos brownianos bilaterales, sin afirmar independencia entre ellos. Entonces $\mathbb E[W_0^r T^r]=o(H^2)$ para cada $r$. Para verlo pasamos a subsucesiones con $R(1-z)\to\kappa$ y truncamos la suma en $A R$. La cola es $O(e^{-cA}H)$ en segunda norma. Abel identifica el límite de la suma truncada normalizada como la integral con peso exponencial de los incrementos en un lado, independiente de los del otro. Los momentos de §1 permiten pasar las esperanzas. De (PronosticoDoble) se sigue
$$
       \mathbb E[W_0^b T^s]+\mathbb E[W_0^s T^b]\le -c_\epsilon H^2
$$
ajustando la constante. En cualquier límite conjunto una de las dos integrales normalizadas tiene proyección no nula sobre el semieje opuesto de la pareja, y proyección nula sobre su propio semieje opuesto por independencia de incrementos. Para condicionar en todos los sitios discretos se necesita un control adicional del pronóstico, como en la sección siguiente.

## 4. Un sitio del otro perfil y memoria del orden de $R$

Ahora imponemos la hipótesis adicional
$$
                 \max_{r=s,b}\|P_0^r\|_2=o(H).
\tag{Propios}
$$
En esta sección basta incluso una constante suficientemente pequeña multiplicando $H$ para ambos. Para algún $r\in\{s,b\}$, que puede variar con el índice pero es el mismo para todos los enteros $0\le m\le\epsilon R$, ponemos
$$
      \mathcal A_m=\mathcal Y_{1-m}^r,\qquad
      \mathcal B_m=\sigma(\eta_i^r:-m-\lfloor A R\rfloor+1\le i\le-m),
$$
con $A$ suficientemente grande fijo. Demostraremos, con $c>0$ uniforme,
$$
 \boxed{\begin{aligned}
   \left\|\mathbb E[L_1\mid\mathcal A_m\vee\mathcal B_m]
                 -\mathbb E[L_1\mid\mathcal A_m]\right\|_1
                  &\ge c\delta,\\
   I(\eta_1^{\bar r};\mathcal B_m\mid\mathcal A_m)
                  &\ge c\delta .
 \end{aligned}}
\tag{MemoriaPalm}
$$
Aquí $I$ es la información mutua condicional media con logaritmo natural. En particular la primera cota persiste al ampliar $\mathcal A_m\vee\mathcal B_m$ al perfil entero por Jensen. Los dos pronósticos no negativos de $L_1$ tienen media $\delta$. Si se dividen por $\delta$, la primera cota expresa una distancia en variación total separada de cero en el experimento que conserva la ley de Palm sobre $\mathcal A_m$ y completa el bloque de la izquierda con la ley condicional ordinaria.

### 4.1. Un máximo de proyecciones en el sesgo de Palm

Para cualquier $q>1$, el operador de máximos de esperanzas condicionales en $\mathcal Y_{i+1}^r$ sobre una lista finita de $i$ tiene norma $L^q\to L^q$ a lo sumo $q/(q-1)$ por Doob, leyendo de derecha a izquierda. Por tanto
$$
    \left\|\max_{0\le i<M}
       \mathbb E[|W_i^r|^2\mid\mathcal Y_{i+1}^r]\right\|_2
       \le 2\left\|\max_{0\le i<M}|W_i^r|^2\right\|_2\le C H^2 .
$$
Usamos (MediaPalm) y su versión con traslación determinista del argumento. Esto da para cualquier $k\in\mathbb Z$
$$
    \mathbb E^*\mathbb E[|W_k^r|^2\mid\mathcal Y_{k+1}^r]\le C H^2,\qquad
    \mathbb E^*|W_k^r|^2\le C H^2.
\tag{CuadradoPalm}
$$
También vale la primera cota con $\mathcal Y_{k+l}^r$ en lugar de $\mathcal Y_{k+1}^r$, para cualquier desplazamiento $l$ determinista, pues siguen siendo proyecciones anidadas.

Para $y\le i\le y+aR$, $0<a\le1$ fijo,
$$
       P_i^r=\mathbb E[W_i^r-W_y^r+P_y^r\mid\mathcal Y_{i+1}^r]
$$
por anidamiento. Tomamos el máximo, mayorando la diferencia por el máximo interior de módulos, y aplicamos Doob en cuarta norma y (ModuloPareja). Cubriendo $[0,M)$ se sigue
$$
 \left\|\max_{0\le i<M}|P_i^r|\right\|_4
              \le C a^{-1/4}(H a^\nu+\|P_0^r\|_4).
$$
Por interpolación de (Propios) con la cota en octava norma de $W$, la cuarta norma de $P_0^r$ es $o(H)$. Pasando primero al límite en el récord y luego $a\downarrow0$, (MediaPalm) da
$$
                   \sup_{k\in\mathbb Z}\mathbb E^*|P_k^r|=o(H).
\tag{PropiosPalm}
$$
El supremo es exterior, por traslación en la norma ordinaria del máximo. Este orden de elección de $a$ antes del índice también justifica la versión con constantes pequeñas de (Propios).

### 4.2. Localizar el test a la izquierda y truncar la discrepancia

Por (SignoPalm) existe $r$ con $\sigma_r\mathbb E^* W_0^r\ge c_0H/2$, donde $\sigma_b=1$ y $\sigma_s=-1$. Por (ModuloPalm) esto sigue valiendo con $c_0/4$ para $W_{-m}^r$, simultáneamente para $0\le m\le\epsilon R$ bajando $\epsilon$. Restando (PropiosPalm), tenemos
$$
      \mathbb E^*(Z-\mathbb E[Z\mid\mathcal A_m])\ge c_1,\qquad
      Z=\sigma_r W_{-m}^r/H.
$$
Quitamos del descuento los términos a partir de $k=\lfloor AR\rfloor$. El costo en el último miembro, al estimar ambas esperanzas, es $\le C e^{-cA}$ por (CuadradoPalm) aplicado con el desplazamiento correspondiente a la cola. Luego recortamos la suma a $[-B,B]$. El costo es $\le C/B$ por la misma cota para la suma y la cola, usando $|x|\mathbf1_{\{|x|>B\}}\le x^2/B$. Elegimos $A,B$ grandes fijos para obtener un test $g$ medible en $\mathcal B_m$, $|g|\le B$, que satisface
$$
              \mathbb E[L_1(g-\mathbb E[g\mid\mathcal A_m])]
                                  \ge c_2\delta .
\tag{TestPalm}
$$
Esto prueba la primera línea de (MemoriaPalm).

Para la segunda usamos [palm_unidades.md](palm_unidades.md) §§1–3 (Mult), que da $\mathbb E[L_1\mathbf1_{\{L_1>J\}}]\le C\delta e^{-cJ}$. Allí el control es en el mismo sesgo por unidad. Se acota la masa que puede llegar al sitio desde la losa de antigüedad $u$ por la masa inicial en su cono de Poisson, independiente de los relojes de la losa. La aplicación a los testigos geométricos de desviación del gradiente en §2 de esa nota cuesta un factor $O(1+u)$, absorbido por la cola exponencial de dichos testigos. Basta tomar $J$ fijo grande tras $B$ para mantener (TestPalm) con $L_1\wedge J$ y $c_2/2$.

Sea $\mathsf P$ la ley conjunta de la información $\mathcal A_m$, el bloque $\mathcal B_m$ y $L_1$, y $\mathsf Q$ la ley que conserva la información $\mathcal A_m$ y desacopla condicionalmente el bloque y $L_1$. La diferencia de medias de $F=(L_1\wedge J)g$ es $\ge c_2\delta/2$ y bajo ambas leyes $\mathbb E F^2\le JB^2\delta$. Cauchy sobre $(\sqrt{d\mathsf P}-\sqrt{d\mathsf Q})(\sqrt{d\mathsf P}+\sqrt{d\mathsf Q})$ da
$$
      c_2^2\delta^2/4\le 4JB^2\delta\,D_{\rm KL}(\mathsf P\Vert\mathsf Q)
$$
por la cota de la distancia de Hellinger cuadrada por la entropía relativa. Esta última es la información pedida, pues $\eta_1^r$ ya es conocida y especificar $L_1$ equivale a especificar $\eta_1^{\bar r}$. No se supuso independencia condicional en la ley original.

### 4.3. La escala y una variante sin hipótesis

En (MemoriaPalm) se permite $m=\lfloor C\delta^{-(p+1)/(p-1)}\rfloor$ para **todo** $C$ fijo a partir de un índice suficiente, por $\delta^{(p+1)/(p-1)}R\to\infty$ de (Hueco). Así en el extremo cúbico la persistencia abarca cualquier múltiplo fijo de $\delta^{-2}$. Por ejemplo, un control $o(\delta)$ en la primera línea con el perfil entero y $m$ en esa escala excluiría el caso (Propios) de un fallo. No basta el control en un único sentido si no se identifica $r$.

Sin (Propios), la prueba hasta la elección del signo y (CuadradoPalm) siguen valiendo. Se puede omitir el condicionamiento en (TestPalm) y centrar $g$ por su media ordinaria, porque $\mathbb E W_{-m}^r=0$. Esto da
$$
   \|\mathbb E[L_1\mid\mathcal B_m]-\delta\|_1\ge c\delta,\qquad
   I\big((\eta_1^s,\eta_1^b);\mathcal B_m\big)\ge c\delta
\tag{MemoriaOrdinaria}
$$
para un mismo signo en ese rango de $m$. Para la información se usa el mismo argumento de truncamiento con producto ordinario. El criterio de exclusión de un fallo que se obtiene así ya no requiere una hipótesis sobre el tamaño de los pronósticos propios.

## 5. Señal de signo opuesto al revelar la espera o la carga transportada

Mantenemos la ley ordinaria con los mismos relojes y ponemos $Q_i=Q_i^\delta(s)$, la espera de la segunda línea de [I] (EsperaDos). En esta orientación
$$
      Q_{i-1}=Q_i+L_i-S_i^\delta(s),\qquad
      L_i>0\ \Longrightarrow\ Q_{i-1}=0 .
$$
En efecto $Q=R^{\rm alt}-r$ en la notación de esa fórmula, con $R^{\rm alt}$ la diferencia de alturas. Además $Q_0$ es función de los $S_i^\delta(s)$ con $i\ge1$. La notación no presume que sea función de $\mathcal X_1$.

Fijemos $K>\max(1,\lambda)$ suficientemente grande e introduzcamos la tercera pendiente $s+Kd$. La notación para el transporte de [I] (TransQ) será
$$
 \Phi_i=Q_i-Q_i^{Kd}(s),\quad G_i=\eta_i^{s+Kd}-\eta_i^b,\quad
 V_i=S_i^{Kd}(s)-S_i^\delta(s),\qquad
 \Phi_i-\Phi_{i-1}=G_i-V_i .
$$
Las tres variables son no negativas y $L_i>0$ implica $\Phi_{i-1}=0$. Sólo se restaron las dos identidades anteriores, con igual base, como en la prueba de (Hueco). Por (EsperaRec) de [I] y (QB) podemos tomar $a,\pi>0$ fijos con
$$
       \mathbb P(\Phi_0\ge a H)\ge\pi,\qquad
       \|\Phi_0\|_q\le\|Q_0\|_q\le C_{\lambda,q}H.
\tag{CargaPositiva}
$$
En detalle, para $k\ge1$ fijo, las dos orientaciones de (QB) con $u=t k^{-2p/(p-1)}$ dan
$$
 \|Q_0^{kd}(s)\|_q+\|Q_0^{-kd}(s)\|_q\le C_q H k^{-2/(p-1)} .
$$
Esto vale desde un índice suficiente según $k$ y con constante independiente de $k$. Así $\mathbb P(Q_0^{Kd}(s)>aH)$ es pequeña frente a $\mathbb P(Q_0\ge 2aH)$ fijando $K$ al final. Para $0<\lambda<1$ se usa $u=t\lambda^{-2p_-/(p_--1)}$ en la rama de (EscBi) por encima de $t$, con $B_u=H\lambda^{-2/(p_--1)}$. La dependencia de $p_-$ se absorbe en la constante.

### 5.1. Un intervalo a ambos lados de la espera

Para $\epsilon>0$ fijo pequeño ponemos $n=\lfloor\epsilon R\rfloor$, $F_-=[1-n,0]$, $F_+=[1,n]$ en los enteros y $L(F)=\sum_{i\in F}L_i$. Para cada $l<\infty$, desde un índice suficiente según $\epsilon,l$,
$$
       \mathbb P\{Q_0>\epsilon^{1/4}H,\ L(F_-)+L(F_+)>0\}
                           \le C_l\epsilon^l .
\tag{VacioEspera}
$$
Para verlo elegimos $k=\epsilon^{-1/2}>\max(1,\lambda)$, independiente del $K$ ya fijado. Si $j\in F_-$ tiene $L_j>0$, la identidad de transporte con $k$ da
$$
       Q_0\le Q_0^{kd}(s)+
                   \sum_{i\in F_-}(\eta_i^{s+kd}-\eta_i^b).
$$
Si $j\in F_+$ es el primer positivo a derecha, $Q_{j-1}=0$ y no hay $L$ en $[1,j-1]$. Luego
$$
 \begin{aligned}
    Q_0&=-\sum_{i=1}^{j-1} S_i^\delta(s)
           \le -\sum_{i=1}^{j-1} S_i^{-kd}(s)\\
       &\le Q_0^{-kd}(s)+
                       \sum_{i=2}^{n+1}(\eta_i^s-\eta_i^{s-kd}).
 \end{aligned}
$$
La primera desigualdad usa el orden en la base común. En la segunda, por (PrefDos), $S_i^{-kd}(s)=\eta_{i+1}^{s-kd}-\eta_{i+1}^s+Q_i^{-kd}(s)-Q_{i-1}^{-kd}(s)$. Los dos mayorantes tienen norma $q$ a lo sumo $C_q H\sqrt\epsilon$ por (QB), (BloquePareja), $\nu\ge1/2$ y $\epsilon k=\sqrt\epsilon$. Los márgenes de (EspBi) se cumplen para cada $k$ fijo a partir de un índice que depende de él. Markov con $q\ge4l$ da (VacioEspera).

Sea $Z$ cualquiera de $Q_0,\Phi_0$ y $F$ cualquiera de $F_\pm$. Para $\epsilon$ pequeño se sigue
$$
 \begin{aligned}
    \mathbb E[Z L(F)]&\le C\epsilon^{5/4}H^2,\\
    \mathbb E[Z(L(F)-n\delta)]
             &=-n\delta\,\mathbb E Z+O(\epsilon^{5/4}H^2)
                         \le -c\epsilon H^2,\\
    \mathbb E[\mathbf1_{\{Z\ge aH\}}(L(F)-n\delta)]
                         &\le -c\epsilon H .
 \end{aligned}
\tag{SignoEspera}
$$
En la primera línea se usa $Z\le\epsilon^{1/4}H$ o bien (VacioEspera) con Hölder y las cuartas normas de (CargaPositiva) y (BloquePareja). Para la última línea elegimos $\epsilon^{1/4}<a$ y usamos nuevamente (VacioEspera). Nótese la diferencia de signo con (SignoPalm), donde en el sitio siguiente había una unidad elegida y $Q_0$ era cero.

En particular, bajo (Propios), un solo bit de la segunda línea, $\mathbf1_{\{Q_0\ge aH\}}$, tiene información mutua condicional $\ge c_\epsilon>0$ con uno de los bloques propios $\eta^r_{1-n:0}$ dada $\mathcal Y_1^r$. Lo mismo vale si el bit es el de la carga $\Phi_0$ y se permite que cambie el signo $r$. En efecto, por ortogonalidad de las innovaciones de §3,
$$
   \left\|\mathbb E\left[\sum_{i=1-n}^0 X_i^r\mid\mathcal Y_1^r\right]\right\|_2
                   \le(2+n(1-z))\|P_0^r\|_2=o(H).
$$
Se usa $X_i^r=\tau_iU^r+P_i^r-zP_{i-1}^r$ y se telescopa. La última línea de (SignoEspera) obliga para algún $r$ a que al desacoplar condicionalmente el bloque y el bit cambie en $\gtrsim\epsilon H$ la esperanza del producto del bit por la suma centrada propia. La segunda norma de ese producto en ambas leyes es $O(H)$ por (BloquePareja). El argumento de Hellinger de §4.2 concluye.

### 5.2. La escala efectiva de transporte por unidad

En la ley de Palm por llegadas $G$ de (TransQ) llamamos $\ell$ a la distancia de la unidad elegida desde el sitio de llegada al de retiro. La tasa es $(K-\lambda)d$ y la notación $\mathbb E_G^*$ conserva la multiplicidad de las llegadas. Se tiene
$$
     c R\le\mathbb E_G^*\ell,\qquad
     \|\ell\|_{L^q(\mathbb P_G^*)}\le C_q R,\qquad
     \mathbb P_G^*(\ell\ge c' R)\ge c'.
\tag{LongitudPareja}
$$
Para la primera, el conteo de cortes de (PalmQ) da $(K-\lambda)d\,\mathbb E_G^*\ell=\mathbb E\Phi_0\ge a\pi H$. El argumento cuenta tantas unidades como quedan en la lista tras cada sitio y se aplica sin modificaciones a los incrementos de pendientes desiguales. Para la segunda se usa $\ell\le J-1$ con $J=\inf\{j\ge1:L_j>0\}$ desde el sitio de llegada. Para $A\ge4$ y $M=\lfloor R\rfloor$, la misma traslación que en (MediaPalm) da
$$
 \mathbb P_G^*(J> A R)\le
  \frac{\|\sum_{i=0}^{M-1}G_i\|_2}{M(K-\lambda)d}
   \mathbb P\{L([M,\lfloor AR\rfloor])=0\}^{1/2}.
$$
El prefactor está acotado. En el vacío de la derecha la suma centrada tiene módulo $\gtrsim A H$, mientras que su norma $l$ es $\le C_l A^{2/3}H$ por (BloquePareja). Como $l$ es arbitrario, obtenemos todas las cotas de momentos. La probabilidad inferior se deduce por Cauchy de los dos primeros momentos. Esta estimación de escala es una consecuencia del supuesto de fallo y no una estimación crítica uniforme en $\delta$.

## 6. Alcance

La obstrucción para una pareja de pronósticos pequeños es el costo de pronosticar desde un semieje ampliado a las dos pendientes. En particular (MemoriaPalm) pide detectar una fracción fija de la masa de un sitio incluso muy lejos, al revelar una parte del otro lado de un único perfil. La versión sin condicionar (MemoriaOrdinaria) requiere menos información. Para excluir el fallo por esta vía faltaría, por ejemplo, demostrar que para $m=\lfloor A\delta^{-2}\rfloor$ el cambio al condicionar $L_1$ en el perfil de una pendiente en $(-\infty,-m]$ es $o_A(1)\delta$ en primera norma, uniformemente en las dos pendientes y separaciones suficientemente pequeñas. La escala de la carga y los signos de §5 no prueban ese olvido.

## 7. Equivalencia con una probabilidad de retorno y con la información de un bit

Esta sección da un criterio sin (Propios). Para un compacto interior de pendientes y separaciones $0<\delta\le\delta_0$ pequeñas fijamos $b=s+\delta$. Escribimos
$$
       Z_i=\mathbf1_{\{L_i>0\}},\quad
       \pi_\delta=\mathbb E Z_i,\quad
       \mathcal F_0=\sigma(\eta_i^s,\eta_i^b:i\le0),\qquad
       \gamma=\frac{p+1}{p-1},\quad
       \xi=\frac{p+1}{2p},\quad \zeta=1-\xi .
$$
Usamos la ley ordinaria del acoplamiento. En los siguientes enunciados $o_A(1)$ tiende a cero cuando $A\to\infty$, uniformemente en los parámetros indicados. Todos los enunciados se piden localmente en el intervalo abierto de (CU), con margen para comparadores. Para $2<p\le3$ son equivalentes las siguientes afirmaciones.

1. La cota local de presión de potencia $p$ de [I] (Vacio).
2. A distancias $n\ge A\delta^{-\gamma}$,
   $$
       \boxed{\displaystyle
        \mathbb P(Z_n=1\mid Z_0=1)
                   \le (1+o_A(1))\,\pi_\delta .}
   \tag{Retorno}
   $$
3. A las mismas distancias, $\mathbb E[L_0 L_n]\le(1+o_A(1))\delta^2$.
4. Para $n=\lceil A\delta^{-\gamma}\rceil$, $\|\mathbb E[L_n\mid\mathcal F_0]-\delta\|_1=o_A(1)\delta$.
5. Para ese $n$, $I(Z_n;\mathcal F_0)=o_A(1)\delta$.

En 4 basta ensayar las dos informaciones $\sigma(\eta_i^r:i\le0)$, $r=s,b$, por separado. En (Retorno) el condicionamiento es por **sitio ocupado**, sin peso de multiplicidad. Para el objetivo cúbico $\gamma=2$. El criterio 2 sólo compara dos sitios determinados y admite cualquier déficit en la probabilidad condicional respecto de la ordinaria.

### 7.1. La obstrucción en caso de fallo

Por (Mult) de [palm_unidades.md](palm_unidades.md), $\mathbb E L_i^2\le C\delta$. Así $c\delta\le\pi_\delta\le\delta$ por Cauchy e integralidad. Tomamos $Y=L$ o $Y=Z$, $\mu=\mathbb E Y_0\asymp\delta$. Bajo el supuesto de fallo recuperamos la sucesión de §1 y ponemos
$$
                    B_i=\sum_{k\ge0}z^k(Y_{i-k}-\mu).
$$
Las cotas de §1 para $D_i$ se mantienen para $B_i$. En efecto en bloques de largo $\le aR$ con $a\le1$ las sumas parciales en módulo están acotadas por la suma de $L$ en el bloque más $aR\delta$. Para el descuento completo se usan bloques de largo $\lfloor R\rfloor$ como antes. En particular (ModuloPareja) vale para $B$. La prueba de §2 se aplica de nuevo con el peso $Y_1/\mu$, que en (MediaPalm) sólo requiere $\|\sum_{1:M}Y_j\|_2\le C H$. El mismo vacío de (Hueco) fuerza $\|B_0\|_2\gtrsim H$. Por tanto
$$
    \mathbb E[B_0Y_1]\ge c\delta H,\qquad
    \sup_{k\in\mathbb Z}\mathbb E[|B_k|^2Y_1]\le C\delta H^2,\qquad
    \mathbb E\left[Y_1\max_{0\le m\le\epsilon R}|B_{-m}-B_0|\right]
                        \le C\delta H\epsilon^{\nu-1/4}.
$$
Fijamos $\epsilon$ pequeño y luego $C_0$ grande. Para $m=\lfloor\epsilon R\rfloor$ y $M'=\lfloor C_0R\rfloor$ se obtiene
$$
 \sum_{k=m}^{M'-1} z^k\operatorname{Cov}(Y_1,Y_{-k})
    =\mathbb E[Y_1(z^mB_{-m}-z^{M'}B_{-M'})]\ge c'\delta H .
\tag{BandaRetorno}
$$
En el primer extremo se usa $1-z^m=O(\epsilon)$ y en el último $z^{M'}\le C e^{-c C_0}$. Como la suma de pesos es $O(R)$, para algún $n=k+1$ de esa banda
$$
                   \operatorname{Cov}(Y_0,Y_n)\ge c''\delta^2 .
$$
Esto contradice tanto 2, tomando $Z$, como 3, tomando $L$, pues $\delta^\gamma R\to\infty$ y $\pi_\delta\asymp\delta$. La obstrucción (BandaRetorno) sólo emplea el exceso medio sobre distancias de orden $R$.

Para 4 basta (MemoriaOrdinaria) de §4.3, trasladando el sitio 1 al $n$ pedido y tomando $m=n-1$. Para cada $A$ fijo se cumple $m\le\epsilon R$ en la cola del récord. Para 5 usamos la misma prueba con $B$ de $Y=Z$, sin descomponer por pendientes. El test $B_{-m}/H$ truncado al cabo de $\lfloor C_0R\rfloor$ términos tiene media cero y correlación con $Z_1$ al menos $c\delta$ por las estimaciones anteriores. Se recorta a módulo constante grande con costo pequeño frente a $\delta$ en esa correlación, tanto en la ley conjunta como en la ley producto, por las segundas normas ordinaria y en Palm por $Z_1$. Por Cauchy con Hellinger como en §4.2, la información entre $Z_1$ y los dos perfiles hasta $-m$ es $\ge c\delta$. En efecto el producto del test recortado por $Z_1$ tiene segundo momento $O(\delta)$ bajo ambas leyes. Así se excluye 5. Para 4 y 5 toda vez que se elige $A$ grande la constante en el minorante es independiente de $A$.

### 7.2. El costo de separar los perfiles a dos pendientes

Supongamos ahora disponible la potencia $p$. Para $n\ge1$ pongamos
$$
             T_*=\min(n^{1/\xi},\,n/\delta).
$$
Para $Y=L$ o $Z$ probaremos, uniformemente en los compactos indicados,
$$
 \boxed{\begin{aligned}
       \|\mathbb E[Y_n\mid\mathcal F_0]-\mu\|_2&\le C T_*^{-\zeta},\\
       |\operatorname{Cov}(Y_0,Y_n)|&\le C T_*^{-2\zeta}.
 \end{aligned}}
\tag{SepararPareja}
$$
La prueba adapta [pasado_simetrico.md](pasado_simetrico.md) §§1, 3 y 5. Detallamos tanto la información del semieje como la diferencia entre las velocidades.

**Corte temporal.** Si se conoce la historia de los dos perfiles y los relojes hasta $-u$, la predicción de $Y_i-\mu$ en cualquier norma $q$ finita cuesta $\le C_q(1+u)^{-\zeta}$. Para verlo se inicia una pareja independiente de la ley conjunta en $-u$ con los mismos relojes futuros. La diferencia de $Y_i$ entre las dos versiones tiene módulo acotado por la suma de los módulos de las diferencias de los gradientes individuales, también para $Z$ por integralidad. La prueba de (CorteTemporal) en la nota citada controla precisamente la esperanza condicional de **ese módulo** para cada pendiente. En su argumento de último fallo, después de un fallo de encaje las pendientes comparadoras se inician independientemente en el siguiente corte. Su ancho medio en gradiente es el doble de la separación individual, y se multiplica por la probabilidad del fallo anterior elevada a $1/q$ al tomar la norma. La estimación (FalloCorte) usa (OriM) para los dos extremos de cada ventana en cada perfil, y la suma geométrica converge eligiendo el orden de los momentos según $q$. La historia de la pareja completa queda en el pasado del corte inicial y los relojes futuros siguen siendo independientes. Es la misma prueba para historias adicionales construidas hasta el corte con los relojes auxiliares de abajo.

**Separación geométrica.** Sean $c_r=v'(r)$ y $\Gamma$ una constante de Lipschitz para $v'$ en el compacto ampliado. Fijamos $0<c_*<1$ con $\Gamma c_*\le1/32$. Partimos de $u_0=n$ y duplicamos hasta el último $T\le c_*T_*$, suponiendo $n$ grande y $\delta_0$ suficientemente pequeño para que exista. Para $n$ acotado basta aumentar la constante en (SepararPareja). La frontera para separar los relojes a tiempo $w\in[-T,0]$ es
$$
                     i=c_s w+n/2 .
$$
Las características $c_r w$ y $n+c_r w$, $r=s,b$, quedan de sus lados respectivos con distancia $\ge 15n/32$. En efecto el corrimiento por cambio de pendiente es a lo sumo $\Gamma\delta T\le n/32$. Para $u$ en la lista se inicia cada versión con la verdadera historia hasta $-u$. La versión izquierda conserva los relojes a la izquierda de la frontera, incluidos los de la igualdad, y sustituye los demás por una copia independiente en $(-u,0]$. La derecha conserva los de la derecha estricta y sustituye los restantes por otra copia independiente. Se usan las mismas dos copias para toda la lista. Cada versión tiene la ley estacionaria correcta de la pareja, y sus relojes posteriores a $-u$ son independientes entre versiones y del pasado hasta $-u$.

Sea $V$ una función de $\mathcal F_0$ de norma dos $\le1$ para la primera cota, o bien $Y_0-\mu$ para la segunda. Denotemos $X=Y_n-\mu$ y $V_u,X_u$ las evaluaciones en las versiones izquierda y derecha. Llamamos $a=1$ en el primer caso y $a=2$ en el segundo. Condicionando hasta $-T$, el corte temporal y Cauchy dan
$$
                       |\mathbb E[V_T X_T]|\le C T^{-a\zeta}.
$$
En el primer caso sólo se usa la norma de $V_T$, en el segundo se aplican dos predicciones centradas.

**Control del semieje.** Para $u/2\ge u_0$ de la lista,
$$
              \mathbb P(V_{u/2}\ne V_u)\le C_l(u^\xi/n)^l .
\tag{SemiejePareja}
$$
Basta que en cada versión y pendiente haya un camino óptimo hacia el sitio cero en tiempo cero que, en la duración completa $u$, permanezca a la izquierda de la frontera durante la losa de cambio. Se aplica [G] (TubM) con tolerancia $n/8$, ampliando la constante si $n/u^\xi$ está acotado. La ley de entrada en $-u$ es estacionaria e independiente de los relojes utilizados desde allí, también en la versión de duración $u/2$. Hacia cualquier destino $i<0$ se puede elegir un óptimo débilmente a la izquierda del de cero. Al remontar en cada marca, la elección de predecesores óptimos da un mapa monótono, con una opción de desempate común. Alternativamente se intercambian prefijos en el último encuentro. Los caminos permanecen en la parte común cuando difieren los relojes y las alturas iniciales son iguales en $-u$ con una misma ancla. Sus premios se conservan al pasar a la otra versión, pues se conserva cada marca usada. Se obtiene igualdad de todas las alturas del semieje por las dos comparaciones y numerabilidad. Para $u=u_0$ el mismo argumento compara $V_{u_0}$ con $V$, y se usan los dos destinos $n-1,n$ a la derecha para $X_{u_0}$ y $X$. El error en la media del producto es $O_M(n^{-M})$ de cualquier orden por Hölder con las segundas normas de las pruebas y los cuartos momentos de $X$, pues $u_0^\xi/n=n^{-\zeta}$.

**Paso diádico.** Descomponemos
$$
    V_{u/2}X_{u/2}-V_u X_u
          =(V_{u/2}-V_u)X_{u/2}+V_u(X_{u/2}-X_u).
$$
Para $a=1$ en el primer sumando, después de $-u/2$ los relojes de $X_{u/2}$ son independientes de los de ambas versiones de $V$ en ese tramo, y de todos los datos hasta el corte. Se usa el predictor en cuarta norma y se aplica Hölder con exponentes $4,2,4$ al predictor, la suma de los módulos de las pruebas y el indicador de cambio de (SemiejePareja). La cota es $C_M u^{-\zeta}(u^\xi/n)^M$ para cualquier $M$ fijo.

En el segundo sumando, y también en el primero si $a=2$, la variable que cambia es una observación local de la pareja. Para justificar el costo de dos predicciones simultáneas describimos la primera pérdida de coincidencia. Sean $u_j=2^{-j}u$ hasta llegar a $u_j=u_0$. Para cada pendiente se toman los intervalos de sitios de centros $x-c_r u_j$, con $x=0$ o $n$ según la observación que cambia, y radios
$$
       n/4-\sum_{h=1}^j\alpha n\,2^{-h/4}\ge n/8
$$
con $\alpha$ pequeña fija. Al tiempo $-u$ hay coincidencia. Sea $E_j$ el primer desacuerdo entre las dos versiones en los gradientes de las aristas interiores de alguno de sus intervalos en $-u_j$. Se tiene
$$
      \mathbb P(E_j)\le C_l(u^\xi/n)^l 2^{-j(\xi-1/4)l}.
$$
En el primer paso basta (TubM) para los extremos de cada intervalo en ambas versiones con tolerancia $\alpha n\,2^{-1/4}/2$. Los caminos hacia los extremos quedan del lado común y los orígenes en el intervalo precedente. Se conservan los valores intermedios por la misma monotonía de predecesores. En los pasos posteriores los relojes de ambas versiones de la variable que cambia son iguales. Basta (OriM) en los extremos para que todos los orígenes estén en el intervalo anterior, con tolerancia $\alpha n\,2^{-j/4}/2$. En éste, sin fallo previo, los dos perfiles de una misma pendiente diferían a lo sumo en una constante aditiva común al intervalo. La razón entre la tolerancia y $u_j^\xi$ da la probabilidad indicada. Los redondeos quedan absorbidos porque $T\le n^{1/\xi}$ y $u_j\ge n$.

En $E_j$ condicionamos en todos los datos hasta $-u_j$. Desde allí los relojes de las dos versiones de la observación que cambia son comunes e independientes de los que utiliza la otra variable y de la historia conjunta hasta el corte. Si $a=2$ el producto condicional se factoriza, y los dos predictores, uno de ellos de una diferencia, tienen cuarta norma $\le C u_j^{-\zeta}$. El costo es $\le C u_j^{-2\zeta}\mathbb P(E_j)^{1/2}$. Si $a=1$ se usa la cuarta norma del predictor local, la segunda norma de la prueba y $\mathbb P(E_j)^{1/4}$. Si queda acuerdo hasta $-u_0$, ambos gradientes finales coinciden salvo error de cualquier orden por (OriM) aplicado hacia $x-1,x$. La suma sobre $j$, aumentando $l$, cuesta a lo sumo
$$
             C_M\{u^{-a\zeta}(u^\xi/n)^M+n^{-M}\}.
$$
Sumando sobre $u$ para $M\xi>2\zeta$ y $M$ grande, el costo es $O(T^{-a\zeta})$ porque $T^\xi\le n$ y $T\asymp T_*$. La dualidad en $L^2$ concluye la primera cota de (SepararPareja). La segunda sale directamente con la prueba local.

### 7.3. De la potencia de presión a las cuatro condiciones

Para $n\ge A\delta^{-\gamma}$ con $A\ge1$ se tiene $T_*=n/\delta$, pues $\gamma=\xi/\zeta$. Por tanto
$$
           T_*^{-\zeta}\le\delta A^{-\zeta}.
$$
La segunda línea de (SepararPareja) da 2 y 3 con error relativo $O(A^{-2\zeta})$. La primera da 4 con $O(A^{-\zeta})$. Para 5 escribimos $q=\mathbb E[Z_n\mid\mathcal F_0]$. Acotando la entropía relativa binaria por la distancia $\chi^2$ y tomando media,
$$
         I(Z_n;\mathcal F_0)\le
              \frac{\|q-\pi_\delta\|_2^2}{\pi_\delta(1-\pi_\delta)}
              \le C\delta A^{-2\zeta}.
$$
Usamos $\pi_\delta\asymp\delta$ y $\delta_0$ suficientemente pequeño. Se completa la equivalencia. Queda abierto el control de (Retorno) a la distancia crítica sin asumir la potencia que se busca.

## 8. Dos observaciones de una misma fila en tiempos separados

Conservamos las convenciones de §7. En la fila cero y tiempo físico $w$ ponemos
$$
 \begin{aligned}
    d(w)&=f(\eta_0^b(w-))-f(\eta_0^s(w-)),\qquad
    \chi(w)=\mathbf1_{\{d(w)>0\}},\\
    \mathcal N(du)&=\chi(u)N_0(du),\qquad
    a=\mathbb E\chi(0),\qquad
    B_j=\mathcal N((j-1,j]),\quad Z_j^{\mathrm t}=\mathbf1_{\{B_j>0\}} .
 \end{aligned}
$$
Se cuenta una sola vez cada marca que transmite discrepancias, con independencia de la multiplicidad. La información $\mathcal H_0$ recoge únicamente los incrementos de las dos alturas de esa fila hasta cero. Tanto $B_j$ como $Z_j^{\mathrm t}$ se observan en los incrementos de esa pareja sobre la ventana unidad.

Denotemos por $\mathbb P_e$ la Palm de eventos de $\mathcal N$ y por $a_e(u)=\mathbb E_e\chi(u)$ para $u>0$ la intensidad media de retorno en esa ley. Con $p_Z=\mathbb P(Z_0^{\mathrm t}=1)$, cada condición siguiente equivale, bajo (CU), a la potencia de presión $p$.

1. Para todo $n\ge A\delta^{-\gamma}$ entero,
   $$
    \mathbb P(Z_n^{\mathrm t}=1\mid Z_0^{\mathrm t}=1)
                \le (1+o_A(1))p_Z .
   \tag{RetornoVentana}
   $$
2. Para todo $u\ge A\delta^{-\gamma}$ real,
   $$
                        a_e(u)\le(1+o_A(1))a .
   \tag{RetornoEvento}
   $$
3. Para $n=\lceil A\delta^{-\gamma}\rceil$,
   $$
                     I(Z_n^{\mathrm t};\mathcal H_0)=o_A(1)\delta .
   \tag{BitTemporal}
   $$

Los cuantificadores y la uniformidad son los de §7. La segunda condición trata de **todos** los eventos de retorno. No exige que el evento en el tiempo considerado sea el primer desacuerdo después del origen.

### 8.1. En el fallo, de la primera discrepancia al exceso de retornos

Por (Int) de [palm_unidades.md](palm_unidades.md) tenemos $a\asymp\delta$. Además
$$
   \mathbb E B_0^2=a+
      2\mathbb E\int_{-1}^0\mathcal N((-1,u))\,\chi(u)\,du
        \le a+2\|B_0\|_2\sqrt a .
$$
Se usó compensación y la norma es finita por el conteo de Poisson. Así $\mathbb E B_0^2=O(\delta)$ y $p_Z\asymp\delta$ por Cauchy. El conteo de eventos y su indicador cumplen entonces la misma comparación de medias que en §7.1.

En el récord de un supuesto fallo hay probabilidad $\ge c>0$ de que no haya discrepancias en tiempo cero entre los sitios $1-\lfloor hR\rfloor$ y cero por (Hueco). La primera influencia desde la izquierda en la fila cero requiere marcas sucesivas de izquierda a derecha. La probabilidad de que lleguen antes de $hR/3$ es exponencialmente pequeña por el cono de Poisson, como en [I] (TiempoV). Por tanto hay probabilidad separada de cero de que $B_j=0$ a lo largo de $\lfloor hR/3\rfloor$ épocas sucesivas. Esto vale en cualquier trasladado por estacionariedad temporal.

Para $0<\epsilon\le1$ fijo y $l=\lfloor\epsilon R\rfloor$,
$$
   \left\|\sum_{j=1}^l B_j\right\|_q\le
     \left\|h_0^b(l)-h_0^b(0)-h_0^s(l)+h_0^s(0)\right\|_q
                         \le C_q H\epsilon^\nu .
\tag{BloqueTemporal}
$$
En efecto, la diferencia de medias es $\le\delta l$. Para cada pendiente se usa (CarBi) a duración $l$ y (BloquePareja) en el desplazamiento inicial $\lfloor c_r l\rfloor$. El costo de (CarBi) es $O_q(B_l^{\rm esc})$, donde $B_l^{\rm esc}$ es la escala de [I] (EscBi), ajena al conteo de eventos. Es $\le H(l/t)^{1/3}$ por las razones de (EscBi), absorbible para cada $\epsilon$ fijo porque $R/t=d\to0$. Todo se aplica para índices suficientemente avanzados según $\epsilon$.

Estas son todas las estimaciones necesarias para la prueba de §7.1. Se puede usar tal cual para $Y_j=B_j$ o $Z_j^{\mathrm t}$, en la recta de índices temporales. Para las normas de máximos de sumas parciales basta la suma total de los conteos en el bloque más el largo por la media, por no negatividad. Con $Z^{\mathrm t}$ se contradicen (RetornoVentana) y (BitTemporal), en el segundo caso porque las ventanas anteriores están en $\mathcal H_0$. Con $B$ se obtiene para algún $n\asymp R$
$$
                   \mathbb E[B_0B_n]\ge a^2+c\delta^2.
$$
Por la fórmula de Palm para dos intervalos disjuntos,
$$
               \mathbb E[B_0B_n]
                =a\int_{-1}^0\int_{n-1}^n a_e(v-u)\,dv\,du.
\tag{DosEventos}
$$
En efecto se elige por evento en la primera ventana y en el futuro del evento se compensa el reloj de la fila. Bajo esa Palm la marca en el origen está insertada y la ley previa se pondera con $\chi(0)/a$ por Mecke. Los relojes futuros conservan su ley independiente porque la ponderación sólo lee el pasado. Así (DosEventos) contradice (RetornoEvento), dado que $(n-1)\delta^\gamma\to\infty$.

### 8.2. La potencia controla la dependencia temporal

Suponemos disponible la potencia $p$. Para $x$ grande sea $T_*=\min(x^{1/\xi},x/\delta)$. Si $Y(x)$ es $\chi(x)$ o bien $Z_x^{\mathrm t}$ para $x$ entero, se cumplen
$$
 \left\|\mathbb E[Y(x)\mid\mathcal H_0]-\mathbb E Y(x)\right\|_2
       \le C T_*^{-\zeta},\qquad
 |\operatorname{Cov}(Y(0),Y(x))|\le C T_*^{-2\zeta}.
\tag{SepararTemporal}
$$
Damos las modificaciones de §7.2 para justificar el uso de historias y ventanas temporales.

- Para $\chi$ la cota desde un corte anterior usa la misma comparación de dos parejas independientes al inicio con los mismos relojes posteriores. El módulo de la diferencia de $\chi$ está acotado por la suma de los módulos de las diferencias de los dos gradientes individuales. Para el indicador de ventana, un cambio exige que alguna marca de la ventana vea un cambio de $\chi$. La esperanza condicional del número de esas marcas se calcula por compensación. Se integra en la ventana de largo uno la cota de (CorteTemporal) para las diferencias de gradientes de las dos versiones y se aplica Minkowski. El costo es $O_q(u^{-\zeta})$ en norma $q$ si la distancia temporal del corte al final de la ventana es $u\ge2$.
- Ponemos $u_0=x$ y duplicamos hasta $T\asymp T_*$ como antes. En $w\le0$ la observación de tiempo $x$ se coloca a la **izquierda** y el tiempo cero a la **derecha**, con frontera $c_s(w-x/2)$. Después de cero la primera continúa con los relojes verdaderos. Para $r=s,b$ las características de una observación con destino en tiempo $y=0,x$ son $c_r(w-y)$. Por (CU), $c_s$ tiene una cota inferior $c_{\min}>0$. Se elige $c_*$ aún menor en función de $c_{\min},\Gamma$ y después $\delta_0$ pequeño, de modo que $\Gamma\delta(T+x)\le c_{\min} x/16$. El desfase de un tiempo unidad de los extremos de una ventana y el de un sitio de los gradientes son acotados. Así ambas familias quedan a distancia $\ge c_{\min}x/4$ de la frontera del lado pedido para $x$ grande.
- En (SemiejePareja), ahora para $\mathcal H_0$, basta el óptimo hacia el sitio cero en tiempo cero en cada pendiente y versión para asegurar confinamiento a la derecha en la losa de cambio. Para un destino en el mismo sitio en un tiempo anterior el camino largo ya estaba débilmente a la izquierda de ese destino, pues sólo avanza. Se elige un camino hacia el destino temprano débilmente a la derecha del largo en su tramo común, por intercambio de prefijos. Así se conserva la historia de alturas de esa fila en $[-u,0]$ al cambiar los relojes. Se puede trabajar primero en tiempos racionales y luego usar continuidad por la derecha, con el pasado hasta $-u$ ya común. Para comparar con las variables verdaderas en $u_0$, en la observación futura de ventana basta para el lado izquierdo el óptimo hacia el tiempo más temprano $x-1$. Los posteriores admiten óptimos a su izquierda hasta ese tiempo. Para $\chi$ se toman los dos sitios vecinos del gradiente. Todos estos controles usan (TubM) con tolerancia proporcional a $x$ en duraciones de orden $u_0$ o $u$.
- En el primer desacuerdo de versiones de una variable local, los centros en $-u_j$ son $c_r(-u_j-y)$ con $y=0$ o $x$. Los radios de §7.2 se multiplican por $c_{\min}/4$. La prueba de la cota de $\mathbb P(E_j)$ no cambia porque en cada losa las dos versiones comparadas mantienen la misma velocidad. En el acuerdo hasta $-u_0$ basta (OriM) hacia los dos extremos de la ventana de tiempos o los dos sitios del gradiente. Para los tiempos intermedios se eligen orígenes entre los extremos por orden, como en el punto anterior. La constante aditiva común al intervalo de orígenes se cancela al tomar incrementos. Las duraciones para el control de orígenes y los predictores están entre $u_j-1$ y $2u_j$, pues $x\le u_j$. Las independencias al condicionar hasta $-u_j$ se conservan, con los relojes posteriores a cero usados sólo en la observación de tiempo $x$.

Por tanto los mismos pasos diádicos y Hölder de §7.2 dan (SepararTemporal). Igual que en §7.3, con el indicador de ventana se deducen (RetornoVentana) y (BitTemporal).

### 8.3. De la actividad ordinaria a la Palm por evento

Queda pasar la segunda cota de (SepararTemporal) para $\chi$ al retorno después de una transmisión. Denotamos por $\chi^{+0}(u)$ la actividad después de añadir una marca en la fila cero al tiempo cero. Mecke da
$$
                  a\,a_e(u)=\mathbb E[\chi(0)\chi^{+0}(u)] .
$$
Afirmamos que para $u\ge1$,
$$
                \mathbb P\{\chi^{+0}(u)\ne\chi(u)\}
                            \le C e^{-c u}.
$$
La inserción no altera las entradas de la fila, por unilateralidad. En cada pendiente $r$ deja al comenzar una altura $h_0^r(0-)+f(\eta_0^r(0-))$. El único término que podría aumentar la altura final por esta causa es dicha altura inicial más $N_0((0,u))$, pues los candidatos que toman la entrada en marcas posteriores son los mismos por [A] (Cola). El aumento de altura ordinario hasta $u-$ supera $(1+\epsilon)u$ salvo probabilidad exponencial por [G] (LinQ), eligiendo $\epsilon>0$ con $v(r)>1+2\epsilon$ uniformemente. El conteo de Poisson más $f(\eta_0^r(0-))$ es menor que ese umbral salvo probabilidad exponencial por Chernoff y [palm_unidades.md](palm_unidades.md) (Local) en ley ordinaria. Esto prueba la afirmación para ambas pendientes por unión.

Finalmente
$$
       |a\,a_e(u)-a^2|
                  \le C\min(u^{1/\xi},u/\delta)^{-2\zeta}
                           +C e^{-cu}.
$$
Como $a\asymp\delta$, esto da (RetornoEvento) con error relativo $O(A^{-2\zeta})$. Las desigualdades de §8.2 y esta última sólo se han probado con el exponente de una potencia ya disponible. No dan aún el control en la escala $\delta^{-2}$.

