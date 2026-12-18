# Tracy–Widom GUE y campo reiniciado para cada $0<a<6/7$

**13 de diciembre de 2026.** Aplicación de [25, (1)–(3)] con la entrada puntual [M, (3.1)] y la de campo libre [M, Prop. 14.14]. Se mantienen la orientación y los perfiles de [M, §§2.1–2.4]. Para el campo se corrige también la pendiente de la parte afín que se sustrae.

## 1. Una altura

En el tiempo original una marca de la columna $j$ actualiza la altura a $1+\max(h_j,h_{j-1})$, con el vecino ausente a $-\infty$. Se permiten todos los perfiles $G$ con $G(1)=0$ y $G(j)\in[-\infty,0]$ en las demás columnas, entre la semilla $S$ y el plano $F$. Los relojes comunes son Poisson independientes de tasa uno por columna. Para $t\to\infty$, $k=t^{a+o(1)}$ entero con $0<a<6/7$ fijo, sean
$$
 \ell=t/k,\qquad \nu=\frac{a}{1-a}<6,\qquad
 c(t,k)=t+2\sqrt{tk}-k v_*(\ell),\qquad
 \sigma_0=\sqrt t\,k^{-1/6}=\sqrt\ell\,k^{1/3}.
$$
Aquí y en el campo $v_*$ se toma siempre de [25, (1)] con el parámetro $\ell$ de la sucesión. Es la esperanza truncada del costo de visitas completas de una caja determinista dividida por sus $\lfloor\ell^6\rfloor$ filas. La expansión de [25, (2)] identifica los primeros dos términos de esa esperanza por fila. Se usa el valor completo.

Sea $L(t,k)$ el libre correspondiente. Entonces
$$
 \sup_{S\le G\le F}
 \left| \frac{h_G(t,k)-c(t,k)}{\sigma_0}
       -\frac{L(t,k)-t-2\sqrt{tk}}{\sigma_0}\right|
           \xrightarrow{\mathbb P}0,\qquad
 \frac{h_G(t,k)-c(t,k)}{\sigma_0}
           \ \Longrightarrow\ {\rm TW}_{\rm GUE}.                 \tag{1}
$$
La segunda afirmación vale para toda selección medible admisible, incluso dependiente del entorno. Por reflexión [M, §2.3] se aplica [25, (3)] en la caja de $k$ filas de duración $t$. Con $k=\ell^{\nu+o(1)}$ los tres términos de $W_k/\sigma_0$ son
$$
   \ell^{-1/2} k^{-1/3},\qquad k^{1/6}/\ell,\qquad
                              k^{2/3}/\ell^4.                     \tag{2}
$$
Todos decrecen como potencias. Elegir $\epsilon$ menor que los márgenes da el primer límite, incluso con cota de potencia salvo excepción de cualquier potencia. El segundo es consecuencia de [M, (3.1)] pues $\sigma_0(1+\ell^{-1/2})^{2/3}\sim\sigma_0$. Los extremos de tiempo deterministas no son marcas casi seguramente. No se afirma integrabilidad de una altura que puede ser $-\infty$ en inviabilidad.

## 2. Campo y corrección del término lineal

Ahora $T=T_n\to\infty$, $K=K_n=T_n^{a+o(1)}$ inicialmente entero positivo, $\ell=T/K$, $0<a<6/7$ fijo, $K=\ell^{\nu+o(1)}$. En las columnas $i\in\mathbb Z$ y los tiempos de $\mathbb R$ se usan los núcleos crudos $P^{\rm raw},B^{G,{\rm raw}}$ de [17, §3], en una misma realización de los relojes. Entre $(u,i),(v,j)$ se toman las marcas de $[u,v)$ y las dos columnas extremas incluidas. El reinicio en $i$ con el perfil trasladado se hace inmediatamente antes de $u$ y la salida en $j$ se mide inmediatamente antes de $v$. Se recoge toda marca usada para llegar a una nueva fila. El libre permite omitir filas.

Para $z=(x,s;y,t)\in U=\{s<t\}$, $h=t-s$, $\zeta=y-x$, sea
$$
 \begin{split}
  \beta&=1+\ell^{-1/2},\qquad
  \tau=2T K^{-1/3}\beta^{1/3},\qquad
  \sigma=\sqrt T\,K^{-1/6}\beta^{2/3},\\
  \Phi(x,s)&=(Ts+\tau x,\lfloor Ks\rfloor),\\
  \chi(z)&=(T+2\sqrt{TK})h+\beta\tau\zeta,\\
  \chi_*(z)&=(T+2\sqrt{TK}-K v_*(\ell))h
                                   +(\beta-d(\ell))\tau\zeta,\\
  P_n(z)&=(P^{\rm raw}-\chi(z))/\sigma,\qquad
  B_n^G(z)=(B^{G,{\rm raw}}-\chi_*(z))/\sigma.
 \end{split}                                                       \tag{3}
$$
Los núcleos se evalúan entre $\Phi(x,s)$ y $\Phi(y,t)$, en orden admisible sobre cada compacto $\mathcal C\subset U$ para $n$ suficientemente grande. El coeficiente $d(\ell)=\kappa p'(\ell)=-\kappa/(\sqrt\ell(1+\sqrt\ell)^3)$ es negativo. Para el signo del centro se resta de la altura libre el defecto, cuya variación lineal en el tiempo es $d(\ell)$ a la precisión de [25, (2)]. Se tiene en la ley gráfica
$$
  \sup_{z\in\mathcal C}\sup_{S\le G\le F}
        |B_n^G(z)-P_n(z)|\xrightarrow{\mathbb P}0.                \tag{4}
$$
**Rectángulos.** En una ventana polinómica que cubra la imagen del compacto, se hace una sola reflexión global $(u,i)\mapsto(-u,-i)$. Para tiempos en una malla $\Delta=\ell^{-B}$ se aplica [M, (2.11)–(2.14)] a todos los perfiles y [25, (3)] a las cajas reflejadas. Dado el grado de ventana y la potencia de fallo se elige $B$ grande para que cada celda temporal contenga a lo sumo una marca de todas las columnas juntas, salvo excepción de la potencia pedida. En efecto con $m$ columnas y longitud $b$ de la ventana cuesta $O((b+\Delta)m^2\Delta)$ por el segundo momento factorial. Los vértices deterministas no son marcas casi seguramente.

Se encierra $[u,v)$ entre $[\lceil u\rceil_\Delta,\lfloor v\rfloor_\Delta)$ y $[\lfloor u\rfloor_\Delta,\lceil v\rceil_\Delta)$, preservando las filas. La altura de cada perfil y el libre son monótonos al extender el intervalo, y los dos libres difieren en a lo sumo dos por eliminación de marcas. El defecto buscado es al menos el del exterior menos dos y a lo sumo el del interior más dos. Esto incluye las posibles marcas en $u$ y en $v$ con la convención indicada. Ningún recorte de una marca de una cadena admisible se usa para preservar su admisibilidad.

En ambos redondeos el número de filas y la duración son
$$
 M=\lfloor Kt\rfloor-\lfloor Ks\rfloor+1=Kh+O(1),\qquad
 V=Th+\tau\zeta+O(\Delta).
$$
Uniformemente $M\asymp_\mathcal C K$ y $|V/(M\ell)-1|\le C_\mathcal C K^{-1/3}$. Al aplicar [25, (2)] con $\mu=V/M$ y $\lambda=\ell$ se obtiene
$$
 \begin{split}
 &|M v_*(V/M)-Kh v_*(\ell)-d(\ell)\tau\zeta|\\
 &\quad\le C_{\mathcal C,\epsilon}
 \left[\ell^{-1}+\ell^\epsilon q_K
        (K^{-2/3}+\ell^{-1/2}K^{-1/3}+\ell^{-5/2})\right]=o(\sigma).
 \end{split}                                                       \tag{5}
$$
La fila adicional se paga con $|v_*(\ell)|+\ell|d(\ell)|=O(1/\ell)$ y el desplazamiento temporal con $O(\ell^{-2}\Delta)$. Los cocientes de los tres términos tras $q_K$ por la escala, incluyendo $q_K$ y antes de la pérdida, son de órdenes
$$
      \ell^{-3/2},\qquad K^{1/3}/\ell^2,\qquad K^{2/3}/\ell^4 .
$$
Se elige $\epsilon$ menor que todos los márgenes aquí y en (2). Esto y [25, (3)] prueban (4) con margen de potencia y excepción arbitraria, sin condicionar la ley en los tiempos seleccionados. El término $|d(\ell)|\tau/\sigma$ tiene orden $K^{1/3}/\ell^{3/2}$ y en general no se puede omitir en (3).

## 3. Topología

En un acoplamiento con el directed landscape $\mathcal L$ que conserva la ley de los relojes comunes para cada $n$ se tiene
$$
    \boxed{\quad
     \sup_{z\in\mathcal C}\sup_{S\le G\le F}
              |B_n^G(z)-\mathcal L(z)|
                   \xrightarrow{\mathbb P}0
             \quad\text{para todo compacto }\mathcal C\subset U .\quad}
                                                                    \tag{6}
$$
En efecto el libre, las escalas y la aplicación $\Phi$ son exactamente los de [17, §3]. El régimen $K=T^{a+o(1)}$, $0<a<6/7$ está contenido en el de [M, Prop. 14.14], que permite $0<a<1$. Se usa la recuperación de los relojes de [17, §3] a partir de las evaluaciones con $u,v,s,t$ racionales en tiempos físicos $u,v$ y niveles $s,t$. La palabra de cada rectángulo se aproxima desde abajo en ambos tiempos en las mismas celdas de filas dentro de un compacto ligeramente mayor. Por tanto se conserva el límite uniforme del libre, sin presuponer una ley boreliana para la norma uniforme sobre los campos crudos. (4) en ese acoplamiento prueba (6). Los supremos sobre perfiles se reducen a los dos extremos por monotonía. Para los parámetros del compacto se admite la compleción como en [17, §3].

Las interpolaciones multilineales de malla $1/n$ de [17, §3], con cero en vértices no finitos o no admisibles, convergen en ley en $C(U)$ con la topología uniforme sobre compactos para toda selección medible de perfiles. En efecto sobre un compacto ampliado todos los vértices utilizados son admisibles y finitos simultáneamente con probabilidad que tiende a uno. El módulo de continuidad del límite a distancia $2/n$ y dos veces el error de (6) en ese compacto dominan el error entre interpolaciones y campos sin interpolar. Esto permite el agotamiento por compactos y conserva la uniformidad en los perfiles. El argumento para $K$ real de [17, §3] también se aplica. Con $b=\lfloor K\rfloor/K$, $T'=bT$, $K'=bK$ se conserva $\ell$, incluido $d(\ell)$. El cambio $(x,s)\mapsto (b^{-2/3}x,b^{-1}s)$ conserva las coordenadas físicas y ambos centros en (3), y $\sigma'=b^{1/3}\sigma$. Se concluye por $b\to1$ para los campos crudos y se interpola después del cambio de escala. El orden entre perfiles para las interpolaciones se usa sólo en el evento de finitud común, pues fuera de él el reemplazo por cero podría romperlo. Para una selección que también dependa de información adicional se compara la interpolación con la de la semilla en la ley original usando (4) en los vértices, antes de aplicar la convergencia débil de la segunda.

Los resultados son para núcleos reiniciados. El extremo $a=6/7$ no está contenido, ni se da una conclusión negativa sobre la ley límite en ese extremo. La comparación pierde allí su margen frente a la fluctuación en (2).
