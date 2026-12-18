# 020 · Una componente gaussiana de la altura

14 de diciembre de 2026, versión 1. BD bilateral lateral de tasa uno en la recta. Usamos 001 v2 §§1–3, 007 v2 §3, 008 v1 §3, 014 v2 §§1–4 y la localización (108) de 019 v1 §2. La cuestión aquí es si el piso logarítmico corresponde a una componente identificable en la distribución. El argumento conserva una segunda coordenada, una integral compensada, al mover la inserción hasta el instante final.

## 1. Resultado

Usamos cualquiera de las lecturas $F_T$ de (107), con sus convenciones de dirección, $k,r,D$ y ley de muestreo. Escribimos $j=v(r)$, $L=\log T$ y $X=(F_T-b_T)/\sqrt L$ para cualquier centro determinista. No suponemos que $X$ sea ajustada. Para cada constante
$$
             0<a< j\sqrt{k/D}
$$
con extremo derecho infinito si $D=0$, existen integrales compensadas $Z=Z_T$ deterministas en sus pesos, de varianza uno, tales que con $Y=X-aZ$ y $G$ normal estándar independiente,
$$
  \begin{aligned}
   d_{\rm BL}\big(\mathcal L(Y,Z),\mathcal L(Y,G)\big)&\longrightarrow0,\\
   \sup_{z\in\mathbb R}\big|\mathbb P(X\le z)
                  -\mathbb P(Y+aG\le z)\big|&\longrightarrow0 .
  \end{aligned}
 \tag{110}
$$
Aquí $d_{\rm BL}$ usa el supremo de las diferencias de medias contra funciones acotadas por uno y de constante Lipschitz a lo sumo uno. Si $D>0$ vale también para $a=j\sqrt{k/D}$ con una elección diagonal de pesos. Así, para todo $h\ge0$ fijo, con $\Phi$ la distribución normal estándar,
$$
  \limsup_{T\to\infty}\sup_z \mathbb P(X\in[z,z+h])
             \le 2\Phi\left(\frac{h\sqrt D}{2j\sqrt k}\right)-1 .
 \tag{111}
$$
Para $D>0$ todo límite en ley a esta escala es una convolución por la normal de varianza $kj^2/D$. Para $D=0$ la masa de todo intervalo de longitud acotada tiende a cero uniformemente en su centro. Todo esto es compatible con que las fluctuaciones típicas sean mucho mayores que $\sqrt{\log T}$.

## 2. Pesos suaves y generador ampliado

Fijemos $a$ estrictamente interior en el intervalo indicado. Elegimos $\zeta>0$ pequeño y una función $\chi$ de clase $C^1$, de soporte compacto, entre cero y uno, igual a uno en $[\alpha-\zeta,\beta+\zeta]$, con
$$
                C_\chi=\int_{\mathbb R}\chi(x)^2\,dx=kj^2/a^2>D.
$$
Es posible ensanchar continuamente el soporte desde una aproximación estrecha del indicador. Fijamos $\theta$ para (108). En cada una de las $k$ ventanas de esa estimación usamos
$$
 w_i(s)=\frac{\rho_T(u)}{u\sqrt V}\chi(d_i),\qquad
 \sum_i\int_0^T w_i(s)^2\,ds=1,\qquad
 Z=\sum_i\int_0^T w_i(s)(dN_i(s)-ds).
$$
Los pesos se prolongan por cero. Se toma $0\le\rho_T\le1$ de clase $C^1$, nula fuera de $[1,\theta T]$, igual a uno en $[2,\theta T/2]$ y con $|\rho_T'(u)|\le C/u$, usando dos transiciones a escala de sus extremos. Como $\sum_i\chi(d_i)^2=u C_\chi+O(1)$ por suma de Riemann de variación acotada, $V=k C_\chi L+O(1)$. En el soporte temporal de una ventana,
$$
 \max_i |w_i|\le C/(u\sqrt L),\quad
 \max_i |w_i'|\le C/(u^2\sqrt L),\qquad
 \#\{i:\ |w_i|+|w_i'|>0\}\le C u .
 \tag{112}
$$
Las constantes pueden depender de los pesos elegidos.

Sea $\psi\in C^2_b(\mathbb R^2)$, con norma hasta orden dos acotada por uno. Escribimos $X_i^s$ para la variable con inserción en $(i,s)$, manteniendo el valor de la integral en $Z$ cuando no se indique un desplazamiento. Por (43), (78) y el mismo argumento para la recta y el equilibrio,
$$
          \sum_i\mathbb E |X_i^s-X|=\mathbb E A/\sqrt L\le C/\sqrt L,
$$
donde $A$ es la ganancia en la lectura al actualizar el sitio terminal al final, con el piso especificado si corresponde. Se tiene $\mathbb E A^2\le C$ por (24), 010 v2 §2 y 014 v2 §1.

Consideremos la inserción del generador que evoluciona conjuntamente las alturas y la integral,
$$
 \begin{aligned}
 J(s)=\mathbb E\sum_i\big\{&
        \psi(X_i^s,Z+w_i(s))-\psi(X,Z)\\
             &-w_i(s)\psi_z(X,Z)\big\}.
 \end{aligned}
$$
La identidad que permite comparar todos los tiempos es
$$
 J(t)-J(s)=\int_s^t\sum_i w_i'(b)\,
   \mathbb E\big[\psi_z(X_i^b,Z+w_i(b))-\psi_z(X,Z)\big]\,db .
 \tag{113}
$$
En una caja que contenga los soportes, sea $P_{s,t}$ la transición del par de perfil e integral acumulada y sea $\mathcal L_b$ su generador en el instante $b$. Este último aplica la marca y desplaza la segunda coordenada en $w_i(b)$, resta la identidad y suma la deriva de compensación $-\sum_i w_i(b)\partial_z$. Si $f$ lee $\psi$ de la altura terminal normalizada y la integral, entonces $J(b)$ en caja se calcula aplicando
$$
             P_{0,b}\mathcal L_b P_{b,T} f
$$
y promediando la entrada. Al derivar, los dos términos con $\mathcal L_b^2$ se cancelan, quedando sólo la derivada explícita de $\mathcal L_b$. La derivada en la integral conmuta con las transiciones, por lo que resulta (113). Estas derivaciones pueden hacerse condicionando en las listas de marcas en la caja. Los operadores de salto son sumas finitas de traslaciones en la segunda coordenada y sustituciones en el perfil. La deriva determinista traslada esa coordenada y sólo se requieren dos derivadas acotadas, pues la derivación en cada extremo introduce a lo sumo una. No se deriva el máximo del perfil.

Para pasar a la recta con $T$ fijo el soporte espacial de los pesos y sus derivadas es finito. En el resto de $J$ sólo importa la inserción que cambia la lectura de altura. Se domina la suma por el tamaño del cono retrospectivo hasta el corte multiplicado por dos, de media finita por 001 §1. Se aplica convergencia dominada por estabilización, también dentro de la integral de (113).

Por (112) y el control de la masa, la integral del valor absoluto de la derecha de (113) en toda la losa está acotada por
$$
 C\sum_{\text{ventanas}}\int_1^{\theta T}
             \left(\frac1{u^2 L}+\frac{u}{u^3 L}\right)du
                      \le C/L .
$$
Al separar los desplazamientos en $Z$ en $J(s)$, su parte lineal tras la compensación cuesta a lo sumo $\max_i |w_i(s)|\mathbb E A/\sqrt L$, y el resto $\tfrac12\sum_i w_i(s)^2$. Así, uniformemente en $s$ y en las pruebas indicadas, evaluando en $T$ donde los pesos se anulan,
$$
 \sum_i \mathbb E[\psi(X_i^s,Z)-\psi(X,Z)]
                = L^{-1/2}\mathbb E[A\psi_x(X,Z)]+O(1/L).
 \tag{114}
$$


## 3. Actividad terminal y ecuación normal

En (114) podemos sustituir $A$ por $j$ con un error $o(1/\sqrt L)$. Para verlo, fijemos una duración $m$ y sustituyamos $X$ y $Z$ en $\psi_x$ por los observables detenidos en $T-m$, con el mismo destino, centro y normalizaciones. El cambio en $X$ tiende a cero en primera media por las cotas de flujo en el último intervalo, usando (78) también en la semilla y las direcciones interiores de ese intervalo. El cambio en $Z$ tiende a cero en segunda media por (112). La derivada de prueba es acotada y Lipschitz, por lo que se puede multiplicar por $A$ usando su segunda norma uniforme.

Sea $A_m$ la actividad final en ese destino desde una recta de pendiente $r$ iniciada en $T-m$, en los mismos relojes. Entonces
$$
             \lim_{m\to\infty}\limsup_{T\to\infty}
                              \mathbb E|A-A_m|=0 .
$$
En efecto se compara con una entrada estacionaria a la pendiente límite, evolucionada en relojes comunes. Para la recta y el equilibrio vale (39), también si la pendiente converge a $r$ por el acoplamiento ordenado a distancia media igual a la diferencia de pendientes, o la contracción para rectas. En semilla se usa 014 §2, pagando la falta de acceso con sus cotas de momentos. Se compara esa actividad estacionaria con la de la recta corta por (39). Finalmente $A_m$ es independiente de los observables detenidos y su media tiende a $j$. El argumento es uniforme sobre la bola de pruebas elegida.

Aplicando la fórmula de adición de un punto a la integral $Z$ se obtiene
$$
 \mathbb E[Z\psi(X,Z)]
  =\int_0^T\sum_i w_i(s)
       \mathbb E[\psi(X_i^s,Z+w_i(s))-\psi(X,Z)]\,ds .
$$
La traslación del segundo argumento da $\mathbb E\psi_z(X,Z)+o(1)$ por la normalización. Los errores están acotados por las integrales de $\sum_i |w_i|^3$ y de $\max_i w_i^2\,\mathbb E A/\sqrt L$, que tienden a cero por (112). En la parte de la altura, podemos reemplazar $\chi(d_i)$ por uno en cada ventana, pues por (108) el error integrado está acotado por $C L^{-1}\int_1^\infty e^{-bu}du/u$. Se aplica (114) con la sustitución de $A$ y se usa
$$
        \frac{k}{\sqrt{V L}}\int_1^{\theta T}\rho_T(u)\frac{du}{u}
                      \longrightarrow \sqrt{k/C_\chi}.
$$
Queda así la identidad asintótica
$$
 \mathbb E\big[ Z\psi(X,Z)-\psi_z(X,Z)-a\psi_x(X,Z)\big]=o(1)
 \tag{115}
$$
uniforme en las pruebas, por lo tanto también en cualquier bola fija con dos derivadas acotadas.


## 4. Separación de la variable gaussiana

Tomemos $\psi(x,z)=e^{\mathrm i\tau z}f(x-az)$ para $f$ acotada con dos derivadas acotadas, usando las partes real e imaginaria en (115). Si $H_T(\tau)=\mathbb E[e^{\mathrm i\tau Z}f(Y)]$, se obtiene $H_T'(\tau)=-\tau H_T(\tau)+o(1)$ uniformemente en compactos de $\tau$ y en bolas fijas de $f$. Integrar con el factor $e^{\tau^2/2}$ da
$$
        H_T(\tau)-e^{-\tau^2/2}\mathbb E f(Y)=o(1).
$$
Se extiende a la bola unitaria de pruebas Lipschitz por convolución con una densidad suave en un intervalo de radio $\epsilon$, seguida del límite $\epsilon\downarrow0$.

Para obtener la primera línea de (110) sin pedir ajuste en $Y$, restringimos $Z,G$ a $[-M,M]$ con error de colas $O(M^{-2})$ en pruebas acotadas. Interpolamos una prueba conjunta Lipschitz en su segunda coordenada mediante una malla fija fina y funciones lineales por tramos, prolongando periódicamente entre $-M-1$ y $M+1$ después de anularla linealmente en los extremos de esa banda. El error en el intervalo original es a lo sumo el paso de malla. Cada función de interpolación se aproxima uniformemente por un polinomio trigonométrico de ese período, por ejemplo promediando las sumas parciales de Fourier. Los coeficientes en $Y$ son evaluaciones de la prueba y están en la bola unitaria. Aplicamos la identidad anterior a los finitos términos y retiramos sucesivamente los errores. Se prueba (110) en distancia acotada Lipschitz. En particular se pueden comparar $X=Y+aZ$ y $Y+aG$. Esta segunda variable tiene densidad acotada por $1/(a\sqrt{2\pi})$, de modo que alisar indicadores de semirrectas en un margen $\epsilon$ y luego hacer $\epsilon\downarrow0$ da la segunda línea de (110).

Si $0<D$, elegimos una sucesión $a_l\uparrow a_*=j\sqrt{k/D}$ y horizontes a partir de los cuales el primer error de (110) es menor que $1/l$ con los pesos correspondientes. Usar esos pesos y sustituir $a_l$ por $a_*$ cambia el error a lo sumo en $2|a_l-a_*|\mathbb E|Z|$. Esto da la afirmación al extremo. Condicionando en $Y$, el mayor intervalo de longitud $h$ para la normal se centra en su media. Se deduce (111) de la segunda línea de (110), tomando $a\to\infty$ si $D=0$. Si $X$ tiene un límite en ley en alguna subsucesión, $Y$ es ajustada allí por la segunda norma de $Z$. La primera línea de (110) y extracción de una subsucesión de $Y$ identifican el límite de $X$ como la convolución anunciada.

## 5. Proyección en segunda media

Para cada elección fija de los pesos se obtiene además, sin suponer una cota de segunda norma de $X$ independiente de $T$,
$$
              \operatorname{Cov}(X,Z)\longrightarrow a,\qquad
              \operatorname{Var} X=a^2+\operatorname{Var}Y+o(1).
 \tag{116}
$$
En efecto se aplica la adición de un punto a $X$ directamente. Se usa (108) para retirar $\chi$ con el mismo costo que en §3 y la masa $\mathbb E A\to j$ para el término principal. La igualdad de varianzas se sigue de $Y=X-aZ$. Al tomar una diagonal para $D>0$ se exige además el error de la covarianza menor que $1/l$, lo cual es posible. Así, si las varianzas de $X$ alcanzaran el piso $kj^2/D$ en una subsucesión, en esa subsucesión $X-\mathbb E X$ convergería a la normal centrada de esa varianza. Se usa que $Z$ converge a la normal estándar, también en la diagonal por (110).

