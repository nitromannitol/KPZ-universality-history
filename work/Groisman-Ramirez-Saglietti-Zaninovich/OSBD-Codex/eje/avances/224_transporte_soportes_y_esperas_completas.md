# Transporte de soportes y momentos de las esperas sin recorte

**14 de diciembre de 2026.** Se retira el recorte de [219, §4]. Además del acoplamiento de las distancias a la primera discrepancia, se transportan los soportes de todos los cortes en una ventana creciente de la escala de Euler.

## 1. Notación y resultados

Usamos las dos pendientes $r,r+\delta$, las variables $Z,\omega,J^L,J^R,\mathcal T^\pm$ y las escalas $N=2\ell/\delta^2\to\infty$, $N\le\ell^\nu$, $H=\ell N$, $D=\sqrt{\ell N/2}$ de [219]. Sean
$$
   A_N=(J^L/N,J^R/N,\mathcal T^+/H,\mathcal T^-/H),\qquad
   A_*=(UV^2,(1-U)V^2,UV^2,(1-U)V^2)
$$
con $U$ uniforme en $[0,1]$ y $V$ normal estándar independiente. La ley es la ordinaria en el equilibrio bilateral. Para $p\ge1$, $0<\epsilon<1/6$,
$$
 \begin{split}
     \Pr\{\|A_N\|_\infty>x\}&\le C_{p,\nu} x^{-p}\quad(x\ge1),\\
     \left\|\left|\frac{J^L}N-\frac{\mathcal T^+}H\right|
          +\left|\frac{J^R}N-\frac{\mathcal T^-}H\right|\right\|_p
                             &\le C_{p,\nu,\epsilon}N^{-1/3+\epsilon}.
 \end{split}                                                       \tag{1}
$$
En particular para $\ell,N$ suficientemente grandes las cuatro esperas son finitas casi seguramente. Existe un acoplamiento con $A_*$ en que, para algún $e_p>0$,
$$
    \left\|\|A_N-A_*\|_\infty\right\|_p
        +\sup_{z\in\mathbb R^4}
             |\Pr(A_N\le z)-\Pr(A_*\le z)|\le C_{p,\nu} N^{-e_p}.
                                                                    \tag{2}
$$
Se obtiene tasa de potencia para todo momento conjunto de potencias reales no negativas fijas.

Para cerrados de la recta escribimos $E\sim_{L,h}F$ cuando cada punto de cualquiera de ellos en $[-L,L]$ tiene distancia $\le h$ al otro cerrado completo. En el mismo acoplamiento tomamos
$$
   F=\operatorname{supp}(dM),\qquad
   M(x)=\sup_{z\le x}(B(z)+z)
$$
con $B$ browniano bilateral estándar y con $A_*$ dado por las distancias desde cero a ese cerrado como en [219, §3]. Sea
$$
 \begin{split}
     F_s^N&=\{i/N:\omega_i(Hs)>0\},\\
     E_j^N&=\{u/H:Z_j(u-) > Z_j(u)\}.
 \end{split}
$$
Hay $e>0$ que depende sólo de $\nu$ tal que para $L=N^e$, con fallo $\le C N^{-e}$, simultáneamente
$$
 \begin{split}
       F_s^N&\sim_{L,N^{-e}}s+F\qquad (|s|\le L),\\
       E_j^N&\sim_{L,N^{-e}}j/N-F\qquad (|j|\le LN),\\
       \left|D^{-1}Z_j(Hs)-2(M(j/N-s)-M(0))\right|
           &\le N^{-e}\qquad (|s|\le L,\ |j|\le LN).
 \end{split}                                                       \tag{3}
$$
Las medidas discretas se obtienen de la tercera línea por diferencias, con disminuciones en tiempo. En las dos primeras se incluyen masas de una sola unidad.

## 2. Todas las distancias

Para $1\le x\le\ell^P$ y cualquier $P$ fijo vale la primera línea de (1) por [219, (5)]. Elijamos $A=\nu+3$ y luego $P>4B_{A+3}+10$ en la notación de [223]. Para $x>\ell^P$ se usa la misma implicación de desacuerdo de las medias que en [219]. Para las dos direcciones espaciales, la falta de masa en un bloque de $m=\lfloor Nx\rfloor$ implica que una de las sumas de gradientes se aparta de su media en $\ge m\delta/2$. Sea $c'$ una dirección para $r+\delta$ y $c''$ cualquiera de $c,c'$. Entonces $\ell''=1/c''\sim\ell$ por [218, (3)] con $\xi=-\sqrt{\lfloor N\rfloor/N}$, y
$$
          \delta/\sqrt{\ell''}\asymp N^{-1/2}
                                      \ge\ell^{-\nu/2}.
$$
La primera cota de [223, (1)] se aplica con umbral $\delta/(3\sqrt{\ell''})\ge(\ell'')^{-A}$ y $m\ge(\ell'')^{B_A}$, dando el costo $\le C_p(Nx)^{-p}$. Para los dos tiempos, si no hay evento en duración $Hx$, una corriente se aparta de su media en al menos $Hx c\delta/2=Nx\delta/2$. En la segunda cota de [223] usamos $m''=Hx/\ell''\sim Nx$ y umbral $\delta/(4\sqrt{\ell''})$. Es admisible por la elección de $P$. Así se cubre el resto de las distancias en (1).

Para la segunda línea seguimos [219, §4]. Si los dos $J$ no superan $N^{1+\epsilon}$ y se cumple el encierro de esa sección, el error dentro de la norma es $\le 2(\lceil N^{2/3+\epsilon}\rceil+2)/N$. El fallo es de probabilidad menor que cualquier potencia de $N^{-1}$. Ahora la primera línea ya probada da las normas de orden $2p$ de todas las variables sin recorte para usar Hölder en el fallo. Se sigue (1).

## 3. Comparaciones deterministas de soportes en una realización

Fijamos $0<\epsilon_0<1/6$, $b_N=\lceil N^{2/3+\epsilon_0}\rceil$. Con fallo $O_m(N^{-m})$ para cualquier $m$ fijo se tiene la banda
$$
      Z_{\lfloor j-Ns\rfloor-b_N}(0)\le Z_j(Hs)
                              \le Z_{\lfloor j-Ns\rfloor+b_N}(0)
               \quad (|j|\le 4N^{1+\epsilon_0},\
                            |s|\le4N^{\epsilon_0}).                \tag{4}
$$
En efecto la extensión en [219, §4] usa la columna cero, pero la prueba por [218, (6)] sirve para cualquier índice $j$, con centro $j-Ns$ en vez de $-Ns$. Los controles de los orígenes se trasladan por estacionariedad. Hay $O(N^{1+\epsilon_0})$ columnas y $O(N^{1+\epsilon_0})$ tiempos de malla, lo que se absorbe en el orden de los momentos de [217]. El factor fijo cuatro no altera las desigualdades estrictas de exponentes de [219]. Entre mallas se usa monotonía temporal.

La banda (4) vale incluso para todos los pares de pendientes en $[r-C\delta,r+C\delta]$ a la vez, a $C$ fijo. Para ello se acoplan también esas dos extremas y se aplican sólo a ellas las cotas de orígenes, con los índices acotados correspondientes de [218]. En cada destino y corte, los menores y los mayores orígenes ganadores son no crecientes al aumentar la pendiente, ya que la diferencia de las entradas en el sentido pendiente menor menos pendiente mayor es no decreciente con el sitio y los precios de tránsito son comunes. Así los orígenes se encierran por los extremos. El argumento vale para las lecturas laterales de la familia de [212]. Sólo el par original se usa para (1)–(3).

Dentro de la mitad de la ventana de (4), todo punto de $F_s^N$ está a distancia $\le (2b_N+4)/N$ de $s+F_0^N$ y recíprocamente. Para verlo, un aumento de $Z$ entre $j-1,j$ a tiempo $Hs$ obliga a un aumento entre las posiciones extremas de sus dos bandas. Inversamente, si $Z_k(0)>Z_{k-1}(0)$, se eligen los dos sitios $\lfloor k+Ns\rfloor\pm(b_N+2)$, cuyas bandas dan valores ordenados estrictamente a tiempo $Hs$. Hay un aumento entre esos dos sitios.

También $E_j^N$ y $j/N-F_0^N$ cumplen esa comparación. En una disminución estricta en tiempo se leen (4) en ese tiempo y en un tiempo anterior a distancia menor que $1/N$ en las coordenadas normalizadas, para deducir un aumento a tiempo cero. Para el recíproco, un aumento en $k$ obliga a una disminución en la columna $j$ entre los dos tiempos normalizados $(j-k\pm(b_N+2))/N$. En estas pruebas sólo el punto de partida de cada comparación debe estar en la mitad de la ventana, para admitir los desplazamientos auxiliares. No se usa independencia entre la posición consultada y las marcas.

## 4. Aproximación en el corte cero

Sea $\gamma$ de [222] y $0<a<\min(\gamma/4,\epsilon_0/4,1/100)$. Usamos $n=\lfloor N\rfloor$ e índices $-\sqrt{n/N},0$. En el acoplamiento de [222] usamos para el horizonte la nueva variable horizontal $x$ evaluando en $Nx/n$ y multiplicando por $\sqrt{n/N}$. El par así obtenido tiene ley del horizonte de índices $-1,0$ por escala browniana en [220, §2], quitando el centrado en el punto medio. Su diferencia tiene así representación $2(M(x)-M(0))$ que puede completarse con el browniano por desintegración.

Tomamos los intervalos de la malla de paso $N^{-a}$ que cubren $[-8N^a,8N^a]$, con cero nodo. Para [222] se multiplican sus extremos por $N/n$. La lista tiene tamaño $O(N^{2a})$ y parámetros de módulo $O(N^a)$, en el rango permitido. Con fallo $O(n^{-4\gamma})$ hay coincidencia exacta de visibilidad en cada uno de esos intervalos, abiertos a izquierda y cerrados a derecha. Casi seguramente ningún nodo determinista pertenece a $F$, por [219, §3], así la positividad de la masa límite es equivalente a que el soporte corte la celda. La presencia de un sitio discreto se lee exactamente con los pisos. Se sigue
$$
       F_0^N\sim_{7N^a,N^{-a}}F .
$$
El control de perfiles de [222] da además, en cada nodo espacial $j/N$ de la red discreta dentro de ese radio, error $\le C n^{-10\gamma}$ entre $D^{-1} Z_j(0)$ y $2(M(j/N)-M(0))$.

Se completa el acoplamiento con los relojes y la evolución bilateral mediante sus leyes condicionales dada la pareja a tiempo cero, como en [219]. Se imponen (4) y las comparaciones de §3. Para la masa en (4) basta además un módulo $\le N^{-1/10}$ del máximo $M$ a distancias $\le (b_N+2)/N$ en $[-7N^a,7N^a]$. Para fijar los exponentes tomamos aquí $\epsilon_0=1/12$, de modo que la distancia es $O(N^{-1/4})$. El costo de fallo es de potencia arbitraria por reflexión browniana en los intervalos superpuestos de esa escala y unión, pues todo aumento del máximo se acota por la oscilación local del browniano con su deriva. Se obtiene (3) con $e=a/2$ disminuyendo $a$ si hace falta.

## 5. Cuatro observaciones a la vez

La malla de §4 incluye cero. Si las distancias a ambos lados en $F$ son $\le N^a$, la primera celda ocupada de cada lado coincide con la primera del campo discreto en el acierto. La convención sobre el extremo derecho de cada celda incluye cero en la última celda izquierda, como exige $J^L$. Luego los dos errores espaciales son $\le N^{-a}+1/N$. Las distancias límite superan $N^a$ con costo de potencia arbitraria por [219, (3)]. Su ley conjunta permite usar esas dos distancias como las dos primeras coordenadas de $A_*$. Para las dos temporales se usa (1) o el encierro del §2 en el mismo acoplamiento. Así
$$
          \Pr\{\|A_N-A_*\|_\infty>3N^{-a}\}\le C N^{-a}.
$$
La primera línea de (1) y Hölder dan error $\le C_p N^{-a/(2p)}$ en norma de orden $p$, donde la constante depende de $p,\nu$. Para los rectángulos se usa que $UV^2$ asigna a cualquier intervalo de longitud $s\in(0,1)$ masa $\le C\sqrt s$, pues $\mathbb E\min(1,s/V^2)\le C\sqrt s$ separando $|V|$ en $\sqrt s$. Se aplica a las cuatro coordenadas, sin exigir densidad conjunta. Esto da (2). Para momentos conjuntos se escriben diferencias telescópicas de productos y se aplica Hölder. Para exponentes menores que uno se usa la continuidad Hölder de la potencia y para mayores la cota por su derivada entre los dos valores.

El marco de comparación de cerrados y el paso a los rectángulos se retomaron de los caps. 185 §1, 186 §§1–2 y 187 §1 del tomo VIII de la carpeta superior en la versión y con los dictámenes de [219, §5], incluidos los controles de los §§12–14 de su revisión. Las pruebas aquí usan [218], [222] y [223]. No se presupone un acoplamiento a la vez en todos los tamaños ni la convergencia bajo un cambio aleatorio del parámetro de pendiente. La simultaneidad en (3) es sobre posiciones y tiempos para el par prefijado. La banda (4) entre discrepancias del propio modelo tiene el alcance más amplio de §3.
