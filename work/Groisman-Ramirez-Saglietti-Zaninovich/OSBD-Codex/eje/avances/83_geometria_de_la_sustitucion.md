# Geometría de la sustitución para varias cajas

**13 de diciembre de 2026.** Queremos una tasa de aproximación simultánea en los dos argumentos del núcleo. La idea de comparar leyes de campos mediante sustituciones locales y controlar las bifurcaciones se inspira en [Dauvergne y Zhang, §§3–4](https://arxiv.org/pdf/2412.13032v3#page=9). Usaremos entradas arbitrarias en los ensayos de [29], un perfil común construido por intervalos y un desarrollo de Taylor en un número creciente de coordenadas. Primero se establecen las estimaciones geométricas. No suponen acoplamiento cercano de las dos leyes.

## 1. Parámetros, leyes y convenciones

Fijemos $\nu\ge1$, $0.95\ell\le\lambda\le1.05\ell$. En las notas [83]–[86] tomamos
$$
 \ell^{1/100}\le m\le\ell^\nu,\qquad
 0<p\le10^{-5},\qquad \omega=\frac{10^{-12}p}{\nu+1},\qquad
 H=m^\omega,\qquad L=H^\eta,\qquad 0<\eta<10^{-8}.                \tag{1}
$$
En [84] se fijará una cota superior adicional para $\eta$ independiente de $m,\ell$. Elegimos $p$ de modo que [82, (1)] valga con ese exponente. Se puede disminuir. Una excepción arbitraria tendrá probabilidad $O_A(H^{-A})$ para cada $A>0$, con constantes que pueden depender además de los parámetros fijos. Aquí $\ell$ y $m$ están acotados por potencias fijas de $H$.

Usamos los desplazamientos físicos de [77, §1]. Abreviamos
$$
 s_j=\sqrt\lambda\,j^{1/3},\qquad w_j=2\lambda j^{2/3}.
$$
Escribiremos $B_{i,j}(u,v)$ para la cantidad centrada browniana en las $j$ filas posteriores al nivel $i$, con tiempos $i\lambda+u$ y $(i+j)\lambda+v$. Usaremos $Q_{i,j}$ para las visitas y, alternativamente, para el libre de Poisson. En cada aplicación se fija una de estas dos leyes reales. El centro en los tres casos es el de [74, §1] en la tangente de $\lambda$, con un mismo apoyo $b_\lambda$ en todas las piezas de visitas. No se divide todavía por $s_j$. Usamos $\widetilde Q_{i,j}$ para indicar piso cero en crudo a duración no negativa como en [77, §1]. En dominio temporal inválido el valor es $-\infty$. Usaremos la letra $C_{i,j}$ para cualquiera de los núcleos puros sin piso. En particular $B_{i,j}(w_j x,w_j y)/s_j$ tiene ley $P_j(x,y)$, y $\widetilde Q_{i,j}(w_j x,w_j y)/s_j$ tiene la ley real de [75, §2].

Se pueden trasladar los tiempos en cualquier banda por una constante determinista. Todas las ventanas de tiempos y filas usadas tienen tamaños de grado polinómico fijo en $\ell$. Trabajamos en dos familias independientes de filas, una real y otra browniana. Se usa una misma familia para todas las bandas de cada tipo, de modo que dos bandas adyacentes de la misma ley se componen exactamente sin el piso. En una suma de leyes distintas mantenemos el centro de cada pieza con la dependencia completa en el corte.

Salvo excepción arbitraria valen [74, (1)–(4)] simultáneamente con $\kappa=1/1000$ y con cada $\ell^{\eta_0}$ de esas cotas reemplazado por $L$, pues podemos tomar $\eta_0=\omega\eta/200$. En particular se puede poner o quitar el piso en cualquier banda de duración comparable a la nominal. El umbral $\ell^\kappa$ en [74, (4)] corresponde a la altura de la subbanda desde un extremo. Todos los máximos de sumas de un número acotado de piezas con piso en ventanas de duración comparable tienen momentos de cualquier orden fijo acotados por una potencia fija de $H$ si los demás datos sumados también tienen esas cotas en norma uniforme. Basta la cuenta total, el máximo de las oscilaciones brownianas multiplicado por el número de filas y los centros deterministas. La misma observación sirve para valores sin piso en los que se restringe a viabilidad. Esto permite pagar en esperanza los fallos de potencia arbitraria, por Cauchy–Schwarz, especificando por separado qué valor finito usar si no hay trayectoria.

Para las franjas de altura $m/H^2\le j\le m$, en cualquier cuadrado de desplazamientos sobre un intervalo de longitud $\le H^2w_j$, tras normalizar por $s_j$ se tiene
$$
 \begin{split}
 \|\operatorname{Ley}(\widetilde Q_{i,j}/s_j)
          -\operatorname{Ley}(B_{i,j}/s_j)\|_{\rm max}&\le H^{-200},\\
 \|\operatorname{Ley}(P_j)-\operatorname{Ley}(\mathcal S)\|_{\rm var}
                                      &\le H^{-200}.
 \end{split}                                                      \tag{2}
$$
En la segunda línea se traslada el centro del intervalo a cero y se divide el argumento por $w_j$. Las ventanas para (2) son deterministas, o fijadas por datos que preservan la ley de la banda. La primera línea usa [75, (4)] con $J=100$, $\gamma_J=0.497495$, $p_0=10^8$. En efecto $j\ge\ell^{(1-2\omega)/100}$, $H^2\le\ell^{1/(10000J)}$ y $C\ell^{-\gamma_J} H^{2p_0}\le H^{-200}$. La segunda usa [82, (1)] puesto que $j^p\ge H^{20}$ para $m$ grande. En la primera se puede agrandar el intervalo a longitud al menos $w_j$. Las duraciones en todo el cuadrado son comparables a $j\lambda$ porque $H^2=o(j^{1/3})$.
## 2. Aumento de una banda larga y unión con una corta

En el evento de §1, sean $\ell^{1/1000}\le d\le n\le m$, $|x-y|\le 10Lw_n$. Entonces
$$
 C_{i,n}(x,y+w_d z)-C_{i,n}(x,y)
                           \le C L^2 s_d\sqrt{1+|z|} .            \tag{3}
$$
Se permite cualquier $z$ en la ventana, incluido un primer valor $-\infty$. La misma afirmación vale al variar la entrada.

En efecto, $L\ll n^{1/3}$. Si $j=\lceil d(1+|z|)^{3/2}\rceil\ge n/10$, basta la cota superior de [74, (1)] y la inferior de [74, (2)] en la segunda punta, donde la pérdida es $\le C L^2 s_n$. Si $j<n/10$, el desplazamiento añadido es $\le w_j$. En una trayectoria óptima de la primera caja se conserva el prefijo hasta antes de las últimas $j$ filas. El corte allí tiene desplazamiento a distancia $\le C L w_j$ de $y+w_d z$ por [74, (4)] y
$$
             (10Lw_n+w_j)j/n\le(10L+1)w_j .
$$
La pendiente de toda la caja es comparable a $\lambda$. Las dos terminaciones desde este corte tienen también duraciones comparables, pues $L=o(j^{1/3})$. Sus valores centrados tienen diferencia acotada por $C L^2s_j$ por [74, (1)–(2)], cancelando el prefijo común en la tangente de $\lambda$. Es la cota buscada. Desde la otra punta se conserva el sufijo y se emplea la otra versión de [74, (4)].

Tomemos una banda larga de altura $n$ seguida de una corta de altura $d$ con los mismos datos y
$$
 V(x,y)=\max_v\big\{C_{i,n}(x,v)+\widehat C_{i+n,d}(v,y)\big\}.
$$
La ley de cada parte es pura, pudiendo diferir. El dato es simultáneo para toda elección de puntas en el rango. Tenemos
$$
 \begin{split}
 |V(x,y)-C_{i,n}(x,y)| &\le C L^4s_d,\\
 C_{i,n}(x,v)+\widehat C_{i+n,d}(v,y)\ge V(x,y)-L^4s_d
                    &\ \Longrightarrow\ |v-y|\le C L^4w_d .
 \end{split}                                                       \tag{4}
$$
También vale en el orden corta, larga, con $C_{i+d,n}(x,y)$ como referencia larga y $|v-x|$ en la segunda línea. Para verlo, en el orden inicial, la prueba $v=y$ pierde a lo sumo $C L s_d$ por [74, (2)]. Con $z=(v-y)/w_d$ la cota superior para el aumento respecto del valor largo, en unidades $s_d$, es
$$
          C L^2\sqrt{1+|z|}+C L-c\,z^2/(1+|z|).
$$
Se usó (3) y la racionalización de [74, §4]. El supremo está acotado por $C' L^4$ y para $|z|>C''L^4$ con $C''$ grande la expresión es menor que $-L^4-C L$. En el orden opuesto se usa (3) para la entrada y se cambia el signo de $z$ en la duración de la banda corta. La comparación también sirve si hay una separación de niveles entre las dos bandas y se identifica el desplazamiento en el corte, conservando los tiempos que corresponden a cada una en sus filas. En efecto sólo se usaron estimaciones individuales en esos desplazamientos.
## 3. Orden de los cambios y recorte

Dividamos las $m$ filas en $\lfloor H\rfloor$ bloques enteros cuyas alturas difieren a lo sumo en uno. Agrupamos en una sola pieza los primeros $\lceil H^{31/32}\rceil$ bloques y en otra los últimos $\lceil H^{31/32}\rceil$. Se sustituyen las piezas de izquierda a derecha, pasando de todo real a todo browniano. Para $|x|,|y|\le Lw_m$ se considera tras cada paso la maximización en el corte entre el prefijo browniano y el sufijo real con los centros de §1. En los dos casos puros se usa el núcleo completo. Si algún máximo vale $-\infty$, se le asigna cero **en centrado** sólo para disponer de una variable integrable en los pasos intermedios. En los extremos puros se usa piso cero en crudo en las visitas. En el acierto los valores y maximizadores son los de las sumas sin piso. Todos los cortes posibles quedan en una ventana física de tamaño polinómico por el orden de los tiempos.

En los cambios de los dos extremos cada una de las dos opciones tiene una pieza larga común de altura $m-d$ y una de altura $d\asymp mH^{-1/32}$. Por (4) se tiene simultáneamente
$$
 \sup_{|x|,|y|\le Lw_m}
    |\text{valor después}-\text{valor antes}|
                              \le C L^4 H^{-1/96}s_m.             \tag{5}
$$
El resultado usa el máximo sobre **todos** los cortes físicamente admisibles. Cuando ambas piezas son del mismo tipo se usa composición pura. La misma cota con constante mayor vale en esperanza por §1. Precisemos la medibilidad, pues la asignación de cero en centrado al fallar todos los cortes no conserva en general la semicontinuidad superior. En la ventana determinista se enumeran las finitas cadenas posibles del sufijo real. Si $X=x$, $Y=m\lambda+y$ y las marcas extremas de una cadena no vacía son $\alpha,\beta$, se requiere $X\le\alpha,\ \beta\le Y$ y se optimiza en el tiempo del corte en $[X,\alpha]$. Es el máximo de una función continua de las puntas y el corte, continuo en las puntas dentro de ese cerrado por parametrización de la variable libre en $[0,1]$. Para el libre se agrega la cadena vacía con intervalo $[X,Y]$. Los casos puros se obtienen por la misma enumeración sin corte o por continuidad. Cuando $x_r\uparrow x,\ y_r\downarrow y$, las cadenas admisibles en el límite siguen disponibles y las demás quedan excluidas finalmente. Se obtiene así convergencia de los valores simultáneos incluso en inviabilidad. Basta un denso numerable con los extremos para el supremo de (5). Las cuentas, oscilaciones y centros de §1 también controlan todas las duraciones admisibles de estos cortes por la ventana abarcadora.

En un cambio interior denotemos las alturas del prefijo, la pieza a sustituir y el sufijo por $n,d,h$, respectivamente. Entonces
$$
         n+d+h=m,\quad d\asymp m/H,\quad
                    \min(n,h)\ge c m H^{-1/32}.                 \tag{6}
$$
Se puede restringir simultáneamente los dos desplazamientos de corte $u,v$ al intervalo
$$
                  I=[-L^{40}w_m,L^{40}w_m]                     \tag{7}
$$
en ambas opciones de la pieza intermedia. En efecto una de las dos uniones adyacentes es pura. Entre las dos bandas que quedan, la más larga tiene altura $\ge m/2$, y $|x-y|\le10L$ veces su anchura. El corte entre ellas tiene desplazamiento $\le C L^4w_m$ en módulo por (4). La banda pura que se desdobla tiene pendiente comparable pues $L^4w_m=o(\lambda \min(n,h))$. El corte en su interior satisface [74, (4)] desde el extremo correspondiente a las $d$ filas, y la interpolación da para el segundo desplazamiento también módulo $\le C' L^4w_m$. Más precisamente
$$
       |u-v|\le C Lw_d+C L^4w_m\,d/\min(n+d,h+d)\le C'Lw_d .
$$
Aquí $w_m d/(w_d\min(n+d,h+d))=O(H^{-1/3+1/32})$. En todo $I^2$ las tres duraciones son comparables a las nominales, incluida la central pues $L^{40}w_m=o(\lambda d)$. Por tanto se puede tomar piso en cada pieza en el máximo restringido. Se paga el fallo en esperanza como en (5) y a continuación se puede usar la ley original de las tres piezas independientes.

También consideraremos un máximo sin la pieza intermedia, identificando los desplazamientos a través de los niveles que omite. Sean
$$
     F_x(u)=B_{0,n}(x,u),\qquad G_y(v)=\widetilde Q_{n+d,h}(v,y),
       \qquad b_{x,y}=\max_{v\in I}\{F_x(v)+G_y(v)\}.
$$
En el acierto,
$$
 v\in I,\quad F_x(v)+G_y(v)\ge b_{x,y}-L^4s_d
                          \ \Longrightarrow\ |v|\le C L^4 w_m.  \tag{8}
$$
Para (8) basta el argumento de (4) con corta de altura $\min(n,h)$, que es mayor que $d$. Las puntas están a distancia $\le10L$ veces la anchura de la larga pues $\max(n,h)\ge m/3$. La prueba de cota inferior está dentro de $I$, el piso es inactivo allí y en todo $I$, y sólo se pide proximidad al máximo restringido. El suceso (8) se puede exigir usando sólo las dos bandas exteriores. Su probabilidad de fallo es de potencia arbitraria.
