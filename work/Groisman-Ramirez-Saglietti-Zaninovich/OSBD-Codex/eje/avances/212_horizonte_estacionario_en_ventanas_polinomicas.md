# Acoplamiento con el horizonte estacionario en ventanas polinómicas

**14 de diciembre de 2026.** En una losa suficientemente larga se pueden comparar dos perfiles de salida usando sólo la localización de sus orígenes en los dos bordes de la ventana de observación. El costo esperado de separar los dos comparadores se calcula exactamente en el paisaje.

## 1. Resultado en ley ordinaria

Sean $\ell=1/c\to\infty$, $M=\sqrt\ell$, $r=r(c)$ de [208], $n\to\infty$ entero con $n\le\ell^\nu$ para $\nu\ge1$ fijo. Tomemos las escalas y pendientes
$$
               D=M\sqrt{n/2},\qquad
               r_\xi=r-\frac{2D}{n}\xi .
$$
En la ley estacionaria ordinaria de [211] acoplamos las pendientes por los mismos relojes, con ley conjunta invariante en espacio y tiempo. En el corte cero sean
$$
             F_\xi(j/n)=
                  \frac{h_j^{r_\xi}(0)-h_0^{r_\xi}(0)+rj}{D},
                              \qquad j\in\mathbb Z,
$$
con interpolación lineal. Se mantiene $r$, y no la pendiente desplazada, en el centrado.

Sea $G=(G_\xi)_{\xi\in\mathbb R}$ el horizonte estacionario de [Busani, Seppäläinen y Sorensen, §2.4](https://arxiv.org/pdf/2203.13242#page=6), anclado en cero. Cada marginal es un browniano bilateral con varianza dos por unidad y deriva $2\xi$. Hay $e>0$ según $\nu$ tal que para $B=n^e$ y cualquier lista determinista $\Xi\subset[-B,B]$ con cardinal $\le 10 n^{5e}$ existe un acoplamiento que cumple
$$
    \Pr\left\{\max_{\xi\in\Xi}
           \sup_{|x|\le B}|F_\xi(x)-G_\xi(x)|> C n^{-5e}\right\}
                                                    \le C n^{-9e}.   \tag{1}
$$
Se puede además incluir toda la familia sobre $[-B,B]$, continua por la derecha en $\xi$ con límites a izquierda en $C_{\rm loc}(\mathbb R)$, con
$$
    \Pr\left\{\int_{-B}^B \sup_{|x|\le B}
                    |F_\xi(x)-G_\xi(x)|\,d\xi>C n^{-2e}\right\}
                                                   \le C n^{-9e}.   \tag{2}
$$
Se puede tomar la pareja independiente de todos los relojes futuros al corte. Las probabilidades en (1)–(2) son para una escala $n$ por vez. En particular $D$ se elige sin conocer el coeficiente de varianza en el límite $n\to\infty$ a $\ell$ fija.

## 2. La familia en los mismos relojes

Para $|\xi|\le 2B$ se tiene $r_\xi/M\to-1$ uniformemente. Existe $c_\xi$ interior con $r_\xi$ entre los apoyos en el sentido de [208, (3)], por maximización de (1) de esa nota. Para cada pendiente podemos usar (1) de [211]. Damos los detalles para tener el orden simultáneo.

Tomemos una lista numerable densa que incluya todos los índices deterministas que se usarán en la prueba. Para cada sitio $i$ usemos una uniforme independiente $U_i$ y los gradientes iniciales $\lfloor r_\xi+U_i\rfloor$ para todos los índices de la lista. Son no crecientes en $\xi$ y la evolución común conserva el orden por la regla de transferencia de [211, §2]. Para cada pendiente, la corriente media hasta tiempo $t$ dividida por $t$ converge a $v(r_\xi)$. En efecto respecto de la entrada afín el error de la altura en el sitio cero está acotado por el máximo en valor absoluto de las sumas parciales de los errores de redondeo hasta el extremo del cono $D_t$ de [208, §1]. Condicional a los relojes su primera media es a lo sumo $2\sqrt{D_t}$ por la desigualdad maximal de segundo momento. Al promediar en tiempo, [211, §2] se aplica sin más cambio. Se extrae un límite común en el producto numerable por ajuste coordenada a coordenada, preservando (1) de esa nota en cada marginal y el orden conjunto casi seguro. La evolución en el producto sigue siendo Feller por dependencia finita de cada prueba cilíndrica en los relojes. Se obtiene la ley bilateral estacionaria con relojes comunes.

En un corte fijo se completa a derecha en $\xi$ por monotonía de cada gradiente entero y acotación local entre dos índices de la lista. En un bloque espacial finito sólo hay finitos cambios en un compacto interior de índices. Para cada índice determinista fijado de antemano, casi seguramente no hay salto en ese índice, pues la esperanza de la diferencia en valor absoluto de dos gradientes ordenados es la diferencia de sus medias, $2D|\xi-\eta|/n$. Esto justifica las marginales al completar, con la misma corriente por Lipschitz de $f$ y continuidad de $v$. Se puede incluir un margen exterior antes de completar. Las evaluaciones en cualquier lista finita y su evolución en un intervalo fijo coinciden con los límites laterales por el cono finito. Estas observaciones permiten realizar la familia con los lados indicados. Si se usa la unicidad de [208, §4] y [A, §3.2] para las densidades deterministas, la construcción coincide con la ordinaria de la línea superior. La prueba de (1) sólo necesita la estacionariedad conjunta y (1) de [211] en cada marginal. La de (2) usa además el orden.

## 3. Elección de una losa más larga

Usamos una losa de $K=\lceil n^{3/2+90e}\rceil$ avances nominales y tiempo $T=K\ell$. Para simplificar los índices la tomamos de $0$ a $T$ y leemos las salidas ancladas en $K$. Por estacionariedad conjunta tienen la ley requerida, con los relojes posteriores independientes. Ponemos
$$
        S=M K^{1/3},\quad W=2K^{2/3},\quad
        h=n/W\asymp n^{-60e},\quad D=S\sqrt h,\quad
        A=n^{10e},\quad z_\xi=\xi/\sqrt h .
$$

Fijamos $\gamma=1/1000$ en [208]. Elegimos $e<1/1000$ suficientemente pequeño según $\nu$ para que $\ell^\gamma\ge n^{100e}$ y los parámetros $R$ de [209] y de [211, (4)] sean $\ge n^{100e}$ a los tamaños en prueba. Esto es posible usando de antemano el grado $4\nu+4$ para $K$ y para todo $K'\in[K/2,2K]$, con $\ell'\in[\ell/2,2\ell]$. Todas las condiciones se imponen para $n,\ell$ suficientemente grandes.

Se tiene
$$
     c_\xi/c\longrightarrow1,\qquad
                   \frac{K-c_\xi T}{W}=z_\xi+o(1)               \tag{3}
$$
uniformemente para $|\xi|\le 2B$. La primera afirmación se deduce de [208, (4)–(5)]. En efecto $r_\xi\sim-M$ y $c_\xi$ maximiza la fórmula de $v$. Para la segunda se usa [208, (7)] con $P>2\nu+2$ y $\delta=\max(c,c_\xi)$. Si $|c-c_\xi|\ge\delta^{1+P}$, con $u=(c_\xi-c)/c$,
$$
       -\sqrt{2/n}\,\xi
              =\big(1-(1+u)^{-1/2}\big)(1+O(c^\gamma)).
$$
Por tanto $u=-2\sqrt{2/n}\,\xi+O(\xi^2/n+c^\gamma|\xi|/\sqrt n)$. Al multiplicar por $-K/W$ el error es $o(1)$ y el término principal es $z_\xi$. Si la separación es menor, $|u|\le C c^P$ y también $|r_\xi-r|/M\le C c^P$ por monotonía de los apoyos y la estimación anterior de secantes en $c(1\pm C_0 c^P)$ con $C_0$ fijo suficientemente grande. Así los dos miembros de la segunda aproximación de (3) son $o(1)$.

Tomamos el acoplamiento de los relojes de la losa con el paisaje $L$ de [209] y la entrada estacionaria independiente de esa pareja. Cuando se usan relojes anteriores o posteriores para construir las demás variables, se puede restringir primero la ley conjunta a los relojes de la losa y al paisaje, y completar el pasado y el futuro sin introducir dependencia con ese futuro. Los bordes de tiempo fijo no tienen marcas casi seguramente.

## 4. Las dos entradas y la localización

Sea $\widetilde G$ un horizonte estacionario independiente de esa construcción. En el paisaje de la losa pongamos
$$
     Y_\xi(y)=\sup_{x\in\mathbb R}
        \{\sqrt h\,\widetilde G_\xi(x/h)+L(x,0;y,1)\},\qquad
     G_\xi(u)=\frac{Y_\xi(hu)-Y_\xi(0)}{\sqrt h}.
$$
El proceso $G$ tiene la ley del horizonte estacionario por [BSS, teorema 2.1, invariancia](https://arxiv.org/pdf/2203.13242#page=7). En efecto $h^{-1/2}L(hx,0;hy,1)$ tiene la ley de la sección a duración $h^{-3/2}$, por la escala del paisaje, independientemente de $\widetilde G$. La entrada de $Y_\xi$ es marginalmente un browniano de varianza dos con deriva $2z_\xi$.

Sea $N=\lceil n B\rceil$ y $b=N/W\le 2Bh$. Consideremos las dos semillas deterministas por índice
$$
      a_-=\lfloor W(z_\xi-4A)\rfloor,\qquad
      a_+=\lceil W(z_\xi+4A)\rceil,\qquad x_\pm=a_\pm/W .
$$
Con fallo $\le C n^{-15e}$ por índice fijo se cumplen las dos afirmaciones siguientes.

* En la salida estacionaria de pendiente $r_\xi$ hacia $K-N,K+N$ todos los orígenes del tiempo cero están entre $a_-$ y $a_+$.
* Para $Y_\xi$ hacia $-b,b$ todos los orígenes están en $[x_-,x_+]$.

En la primera usamos [211, (4)] con $\ell_\xi=1/c_\xi$ y $K_\xi=c_\xi T\sim K$, trasladando el origen nominal hasta cada destino menos $\lfloor K_\xi\rfloor$. Si $K_\xi$ no es entero la prueba de [211, §4] vale con $j=\lfloor K_\xi\rfloor$ en vez del entero exacto. En [209, (2)] se toman los índices de destino $\lfloor K_\xi\rfloor$ y $\lfloor K_\xi\rfloor+a$, con las mismas posiciones nominales $0,a/(2K_\xi^{2/3})$. El avance en el centrado es el real de la pareja de índices. No se cambia la ley de equilibrio. Como $b=o(1)$ y se tiene (3), basta el radio $2 A K_\xi^{2/3}+1$ en cada caso.

En la segunda, el máximo de la parábola más la deriva en cada destino $y$ se da en $z_\xi+y$, y la pérdida determinista es $(x-z_\xi-y)^2$. Restamos allí el valor browniano y el residuo parabólico. Los dos destinos son deterministas. En cada anillo diádico $d\le |x-z_\xi-y|\le 2d$ a partir de $d=A$, la probabilidad de que el incremento browniano exceda $d^2/3$ es $\le C e^{-c_0 d^3}$ por reflexión. El módulo del residuo parabólico en el anillo y en el centro queda por debajo de $d^2/4$ salvo probabilidad $O_p(d^{-p})$ para todo $p$ fijo. En efecto en [183, (2)] a duración uno el logaritmo es $O(\log(2+d))$ porque $|z_\xi|\le C n^{31e}$ y $d\ge n^{10e}$. La variable aleatoria de esa cota tiene cola de potencia exponencial. La suma da la afirmación, incluyendo la existencia del máximo por continuidad y caída en el infinito.

## 5. Comparación de incrementos

Escribimos $U(x,y)$ para el núcleo de semilla de [209, (1)] a tiempos $0,1$. A posiciones $x=i/W$, $y=j/W$ sus columnas son $i,K+j$. Se toma siempre el entero exacto en esta notación. El núcleo sin piso tiene la desigualdad de Monge de [211, §4] para todos los orígenes y destinos en orden, y el paisaje la misma por intercambio de geodésicas en un contacto. En ambas leyes el valor con dos parejas cruzadas finitas garantiza que las dos parejas ordenadas tienen valores finitos.

Si en los extremos de un intervalo todos los orígenes óptimos están entre dos bordes, ocurre lo mismo para los destinos intermedios. En efecto, un origen exterior de un destino intermedio se podría intercambiar con el del extremo correspondiente por Monge. Al sumar las alturas de entrada se conserva la suma y por optimalidad el extremo también admitiría el origen exterior. Esta afirmación vale para los destinos enteros del problema discreto. Para el paisaje basta aplicarla en la lista finita de interés.

Para un máximo $Y$ con entrada arbitraria y núcleo $Q$, con los orígenes entre $x_-,x_+$, por la misma comparación para $y_1<y_2$,
$$
 Q(x_-,y_2)-Q(x_-,y_1)\le Y(y_2)-Y(y_1)
                       \le Q(x_+,y_2)-Q(x_+,y_1).              \tag{4}
$$
Se usa en la izquierda el origen ganador de $y_1$ y en la derecha el de $y_2$. Los dos bordes tienen acceso en los destinos comparados. En el caso discreto la entrada efectiva es $(h_i^{r_\xi}(0)+ri)/S$, de modo que el incremento de salida de $0$ a $j/W$ es $\sqrt h F_\xi(j/n)$ tras trasladar el marco de observación de §3. En el continuo es $\sqrt h G_\xi(j/n)$.

Por [209, (2)] los valores discretos en las dos semillas difieren de los continuos en $\le 2 R^{-4}$ simultáneamente. Las puntas están en el dominio pues $|x_\pm|\le C n^{31e}$. Para
$$
                 V(y)=L(x_+,0;y,1)-L(x_-,0;y,1)
$$
la diferencia $V(b)-V(-b)$ es no negativa por Monge. De (4) con el ancla en cero y el incremento en el orden correspondiente a cada signo de $j$ se deduce
$$
     \max_{|j|\le N}|F_\xi(j/n)-G_\xi(j/n)|
             \le h^{-1/2}\{V(b)-V(-b)+4R^{-4}\}.                 \tag{5}
$$
La media del primer término de la derecha se calcula sin condicionar en los aciertos. Como la media del residuo parabólico es la misma en cada pareja a duración uno,
$$
       h^{-1/2}\mathbb E[V(b)-V(-b)]
         =4 b(x_+-x_-)/\sqrt h\le C B A\sqrt h\le C n^{-19e}.
$$
Así el costo de un error superior a $C n^{-5e}$ en (5) por índice es $\le C n^{-14e}$ más los fallos de §4 y [209]. El término determinista es $O(n^{-370e})$. La interpolación añade a lo sumo la oscilación del browniano con deriva en cada paso $1/n$, de orden $\le n^{-5e}$ salvo probabilidad menor que toda potencia prescrita de $n^{-1}$, por reflexión y unión sobre las celdas. Se obtiene (1).

## 6. Integración en la pendiente

Se puede añadir a la lista una malla de paso $\le n^{-4e}$ en $[-B,B]$ con ambos extremos, aumentando sólo por una constante la cuenta que se acaba de hacer. Los incrementos espaciales de $F_\xi$ son no decrecientes en $\xi$. Lo mismo vale casi seguramente para $G_\xi$. Una justificación independiente de esta última propiedad es aplicar (1) a cualquier lista racional fija, con los perfiles de §2 en una sucesión de escalas crecientes. Las desigualdades de incrementos en posiciones racionales son cerradas y pasan al límite en ley. La continuidad espacial y la continuidad a derecha del horizonte en su índice las extienden simultáneamente.

En cada celda de la malla de pendientes, el cambio en norma uniforme en $[-B,B]$ respecto del perfil izquierdo queda acotado por el aumento del incremento espacial total en $[-B,B]$ entre los dos extremos de la celda, tanto para $F$ como para $G$. Se usan el ancla en cero y la monotonía de los incrementos. Al sumar las integrales, la contribución de esos cambios está acotada por el paso máximo por la suma de los dos aumentos totales de $-B$ a $B$. En el acierto de la lista basta acotar el de $G$, más $O(n^{-5e})$ por (1). Los dos perfiles $G_{\pm B}$ son marginalmente brownianos de varianza dos y derivas $\pm2B$, luego el aumento es $\le C B^2$ salvo probabilidad $\le C\exp(-c_0 B^3)$. El error integrado de los perfiles izquierdos es $\le C B n^{-5e}$. Esto da (2).

## 7. Comparación con las notas de la otra línea

La fuente para la normalización y la pregunta es el cap. 33 §1 del tomo II de densidad fija, `../avances/objetivo_2/manuscrito_paisaje.md`, `08402d919997f285`, con dictámenes positivos en `../avances/objetivo_2/paisaje/revision.md`, `fd6cfdfdbc8191df`, §§5 y 14. También se consultó el tomo VII `../avances/objetivo_2/manuscrito_campo.md`, `ea8937ae2dd7e102`, cap. 159 §1, y la revisión `../avances/objetivo_2/campo/revision.md`, `548dcfc40482d334`, §§5 y 13. La construcción del orden del §2 usa la regla de [A] §§3.1–3.2, en la versión y revisión de [211, §2]. Consultas del 14 de diciembre. En el cap. 33 se parte de un principio de invariancia de los perfiles y se usa la atracción del horizonte. En el cap. 159 hay una aproximación con un movimiento browniano a todos los tamaños, con constantes en compactos interiores. Ninguno de los dos controles se introduce como hipótesis. Para el capítulo de equilibrio conjunto bastan aquí el resultado externo de invariancia de BSS, [209] y la localización de primera media [211]. En particular (1) da directamente el principio de invariancia a una escala al tomar $\xi=0$.

En las unidades de [209], a tamaño de observación $K_0=(n/2)^{3/2}$ se tiene $n=W_0$, $D=S_0$ y $r_\xi=r-M K_0^{-1/3}\xi$. En la losa auxiliar de §3 se usó en cambio $n/W\to0$. Todas las constantes de (1)–(2) son uniformes en la ventana polinómica indicada. No se invierte el orden de los límites para inferir $\chi(r)\sim M^2$, ni se concluye aún convergencia de las probabilidades de coincidencia exacta a partir de la proximidad de las funciones.
