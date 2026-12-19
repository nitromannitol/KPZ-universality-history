# Dos revelaciones de una suma descontada

**Equivalencia y resultado parcial bajo (CU).** En [objetivo.md](objetivo.md) §45 la proyección usa los gradientes a tiempo fijo. Al revelar en cambio una fila entera de relojes, la innovación **decrece** incluso a la potencia previa. Se prueba que la tasa óptima de este decrecimiento caracteriza la misma potencia de presión. En el extremo $p=3$ pasa de pedirse una segunda norma $O(1)$ al revelar un gradiente a pedirse $O(N^{-1/3})$ al revelar la fila, con $N$ la longitud de descuento. Los dos predictores se conectan mediante una función analítica de operadores. No se estima aún la tasa crítica bajo la sola potencia previa.

## 1. Ley y enunciado

Trabajamos en una pendiente $s$ del equilibrio ordinario de la recta, localmente uniformemente en un compacto ampliable. Sea $\mathcal H_i$ la información de los gradientes $\eta_j(0)$ con $j\le i$ y $\mathcal F_i$ la de todos los relojes hasta cero en las filas $j\le i$, de modo que $\mathcal H_i\subseteq\mathcal F_i$ por unilateralidad. Escribimos $D_i^{\mathcal H},D_i^{\mathcal F}$ para las diferencias de proyecciones de $i$ y $i-1$ en las dos filtraciones. Usamos origen trasladado en un sitio respecto de [objetivo.md](objetivo.md) §45. Con $X_j=\eta_j-s$, para $|z|<1$ ponemos
$$
        G(z)=\sum_{j\ge0}z^j X_j,\qquad
        m(z)=D_0^{\mathcal H}G(z),\qquad
        A(z)=D_0^{\mathcal F}G(z).
$$
En particular $m(z)$ es la versión trasladada de $m_z$ en aquella sección. El tiempo de observación de los gradientes es cero. No se usa una probabilidad de Palm.

Para $2<p\le3$, con $\xi=(p+1)/(2p)$, $\nu=2/(p+1)$, se cumple
$$
 \boxed{\begin{aligned}
      \Delta_b(s)=O_K(b^p)
        &\iff \|A(z)\|_2^2\le C_K N^{\xi+2/p-2},
                  \qquad 1/2\le z<1,\quad N=(1-z)^{-1}\\
        &\iff \|m(z)\|_2^2\le C_K N^{2\nu-1},
                  \qquad 1/2\le z<1 .
 \end{aligned}}
\tag{DescuentoFila}
$$
La equivalencia de la última cota con la presión se ha revisado en [objetivo.md](objetivo.md) §§45.1–3. Damos la prueba de la primera y de la relación entre las dos innovaciones. Para la primera, bajo la potencia, se obtiene también la cota para parámetros complejos
$$
       \|A(z)\|_2\le C_K |1-z|(1-|z|)^{-\xi/2-1/p}.
\tag{DescuentoComplejo}
$$

## 2. El operador entre los dos espacios de innovación

En la construcción con relojes usamos $\tau_j$ para trasladar observables $j$ sitios a la derecha y complejificamos los espacios de segunda norma. Sean $\mathscr E,\mathscr B$ las imágenes de $D_0^{\mathcal H}$ y $D_0^{\mathcal F}$. Para $v\in\mathscr E$ definimos
$$
           U_k v = D_0^{\mathcal F}\tau_k v\quad(k\ge0),\qquad
           U(z)=\sum_{k\ge0}z^k U_k:\mathscr E\longrightarrow\mathscr B.
$$
Las filas con índices negativos no contribuirían a esta serie porque $\tau_k v$ ya es medible en $\mathcal F_{-1}$ para $k<0$. Se cumplen
$$
      \boxed{\qquad
           A(z)=U(z)m(z),\qquad
           \|U(z)\|_{\mathscr E\to\mathscr B}\le1\quad(|z|<1).
                         \qquad}
\tag{Compresion}
$$
Más precisamente la función de borde es una isometría casi en toda frecuencia, con el significado de convergencia en media cuadrática en la frecuencia para cada vector fijo.

**Prueba.** El pasado remoto de $\mathcal F$ es trivial por independencia de los relojes de filas. Se puede ver aproximando observables por funciones de un número finito de filas. El pasado remoto de $\mathcal H$ es por tanto también trivial. Para $v\in\mathscr E$, las traslaciones $\tau_i v$ son diferencias de martingala ortogonales. Por descomposición en las diferencias de $\mathcal F$ y traslación se obtiene para cualquier sucesión compleja finita $(c_i)$
$$
  \sum_j\left\|\sum_{i\ge j} c_i U_{i-j}v\right\|_2^2
        =\left\|\sum_i c_i\tau_i v\right\|_2^2
        =\sum_i |c_i|^2\|v\|_2^2 .
$$
En particular la serie de Fourier $\sum_{k\ge0} e^{ik\theta}U_k v$ converge en segunda norma en el producto de frecuencia y probabilidad. Por Parseval, al integrar la norma al cuadrado de su límite ponderada por $|\sum_i c_i e^{-ii\theta}|^2$ respecto de $d\theta/(2\pi)$, el resultado es la constante $\|v\|_2^2$ integrada con ese mismo peso. Se deduce la igualdad casi en toda frecuencia por unicidad de los coeficientes de Fourier, o por los núcleos de Fejér como en [borde_condicional.md](borde_condicional.md) §9.3. Puede usarse una misma versión isométrica por separabilidad, aplicándolo primero en un conjunto denso lineal sobre los racionales complejos y extendiendo por continuidad. Al integrar respecto del núcleo de Poisson del disco se obtiene $U(z)v$, por la expansión geométrica de ese núcleo, y así la contracción.

Para la identidad, escribiendo $u_j=D_0^{\mathcal H}X_j$ se tiene $X_j=\sum_{i\le j}\tau_i u_{j-i}$ por ortogonalidad y trivialidad del pasado remoto. Al aplicar $D_0^{\mathcal F}$ se anulan los términos con $i<0$. La suma restante sobre $0\le i\le j$ es la convolución de los $U_i$ con los $u_{j-i}$. La serie con $|z|<1$ se puede multiplicar absolutamente en segunda norma. Esto demuestra (Compresion).

La identidad en el círculo no da una isometría para $z$ real en el interior. Las dos innovaciones de (DescuentoFila) se evalúan en ese interior.

## 3. Una secuencia con correlaciones no negativas

Sea
$$
          a_l=D_0^{\mathcal F}\sum_{k=0}^l X_k
               =D_0^{\mathcal F}(h_{-1}(0)-h_l(0)),\qquad l\ge0.
$$
Se cumplen
$$
          A(z)=(1-z)\sum_{l\ge0}z^l a_l,\qquad
          \langle a_l,a_j\rangle\ge0\quad(l,j\ge0).
\tag{SignoFila}
$$
La primera igualdad es por Abel. Para la segunda se anclan las alturas en $h_{-1}(0)$. Dadas las filas anteriores a cero, la predicción de $h_l(0)$ como función del reloj de la fila cero es creciente. Por [A] (Cola), agregar una marca puede aumentar la altura en la fila cero y en las posteriores a partir de esa época, nunca disminuirla. Los relojes posteriores se promedian con una misma ley independiente. El signo se deduce de la asociación del Poisson en la fila revelada, igual que en [objetivo.md](objetivo.md) §25.1. Las diferencias de proyección centran las funciones en el reloj de esa fila dado el pasado espacial, y los signos menos se cancelan. Se puede aplicar la asociación primero en ventanas finitas a las medias condicionales de cada predicción y pasar al límite en segunda norma.

## 4. Cota en una escala por descomposición en filas y localización temporal

Suponemos disponible la potencia $p$. Para $L\ge1$ entero, $B_L=L^{1/p}$ y $R_L=L^\xi$, se tiene la estimación uniforme en coeficientes complejos
$$
      \boxed{\qquad
       \left\|\sum_{L\le l<2L} c_l a_l\right\|_2
                  \le C_K B_L\sqrt{R_L}\ \max_l |c_l| .
                      \qquad}
\tag{BandaFila}
$$
La localización que sigue se efectúa antes de deshacer una traslación distinta para cada sumando. Esto permite pagar las excepciones sin perder logaritmos.

### 4.1. Un destino común

Sea $c=v'(s)$, $w=4L/c$ y
$$
     Z=h_0(0)-h_{-4L}(-w)+4Ls-wv(s).
$$
Se tiene $\|Z\|_4\le C B_L$ por el argumento característico de [objetivo.md](objetivo.md) §§25.3–4. Para recordar el control, la parte negativa se compara con el puente desde $-4L$ a $0$ y [F] (Pu) en el acceso. La excepción exponencial se paga con el camino vertical, la suma de gradientes inicial y momentos de orden mayor. La parte positiva se controla por las rectas de pendientes $s\pm B_w/R_w$ y (CU). En la corona de orígenes a distancias entre $2^dR_w$ y $2^{d+1}R_w$ de $-4L$, se descuenta $2^d B_w$ de la oscilación de entrada que tiene norma $q$ a lo sumo $C_q 2^{d\nu}B_w$ por [F] (EspP) y encadenamiento diádico. Para la cuarta norma basta tomar $q>4/(1-\nu)$ y sumar las partes positivas, además de la ventana interior y los excesos de recta de norma $O(B_w)$ por [A] (Sand). Se usa $B_w\asymp B_L$ localmente.

Para $L\le l<2L$ se tiene
$$
                D_{-l}^{\mathcal F} Z=-\tau_{-l}a_l .
$$
En efecto $h_{-l-1}(0)-h_{-4L}(-w)$ es medible en $\mathcal F_{-l-1}$. Por ortogonalidad sale $\sum_{L\le l<2L}\|a_l\|_2^2\le C B_L^2$.

### 4.2. Una sola modificación del ambiente para todas las filas

Para $M\ge1$ denotemos por $\mathcal B_{l,M}$ la información de $\mathcal F_{-1}$ junto con las marcas de la fila cero en edades
$$
             |u-l/c|\le M R_L,\qquad u\ge0 .
$$
Escribamos $a_{l,M}=\mathbb E[a_l\mid\mathcal B_{l,M}]$. Afirmamos que para todo $q<\infty$
$$
      \sum_{L\le l<2L}\|a_l-a_{l,M}\|_2^2
                     \le C_{K,q} B_L^2 M^{-q}.
\tag{CorteFila}
$$

Para $1\le M\le c_0 L/R_L$ con $c_0$ fijo pequeño, copiamos independientemente todos los relojes de cada fila $-l$ en el bloque indicado, en todas las edades **fuera** del intervalo respectivo. Denotemos por $\widehat Z$ la variable en la copia. Se mantiene la ley estacionaria porque la sustitución es en regiones deterministas. El ancla en $(-4L,-w)$ es común. Con probabilidad $\ge 1-C_q M^{-q}$ se tiene $Z=\widehat Z$. En efecto aplicamos [G] (TubM) en los dos ambientes hacia el mismo destino cero, durante la losa de largo $w$, con radio $\epsilon_0 M R_L$ para $\epsilon_0$ fijo suficientemente pequeño. Los orígenes se sitúan en filas estrictamente a la izquierda de $-2L$ por el corte superior de $M$. Las alturas iniciales allí relativas al ancla coinciden por unilateralidad, aunque se hayan modificado relojes anteriores a $-w$. Los tramos de los caminos óptimos en las filas $-l$ sólo usan marcas con edades en los intervalos conservados, porque $|l-cu|\le\epsilon_0 M R_L+1$ implica $|u-l/c|\le M R_L$ para $L$ grande. El margen de una fila cubre los movimientos al cruzar una marca. Por comparación en los dos sentidos los máximos son iguales.

Para $M>c_0L/R_L$ usamos monotonía del error de proyección hasta $M=C_0 L/R_L$ con $C_0$ fijo grande. Más allá, la propia información $\mathcal B_{l,M}$ incluye todas las marcas de fila cero desde $-w$, pero puede no incluir su pasado anterior. En este rango también se necesita una cota que tienda a cero con $M$. Se toma, en vez del tiempo $w$, un horizonte mayor $w'=M R_L/2$ para la comparación de máximos, con $C_0$ de modo que $w'\ge w$. Se copian, como antes, las edades fuera de los mismos intervalos. Estos intervalos contienen todas las edades hasta $w'$ para cada fila del bloque. Por (OriM) hacia el destino cero desde $-w'$ los dos óptimos tienen orígenes a la izquierda de $-2L$ salvo costo $C_d(w')^{-d}$ para cualquier $d$, pues $c w'-2L\ge c w'/2$ y $R_{w'}/w'=(w')^{\xi-1}$. Las alturas relativas al ancla original también coinciden allí. Se obtiene el mismo control para $Z-\widehat Z$ usando la cuarta norma de $Z$ en su duración original. En los dos rangos de copia,
$$
          \|Z-\widehat Z\|_2^2\le C_{K,q} B_L^2 M^{-q}
$$
por Hölder y aumento del orden inicial. Para $L$ en un conjunto acotado se puede usar la cota trivial en el primer rango y en los rangos intermedios acotados.

Proyectamos $\widehat Z$ en todos los relojes originales, integrando los auxiliares, y llamamos $Z'$ al resultado. Sus diferencias $D_{-l}^{\mathcal F} Z'$ sólo dependen de las filas hasta $-l-1$ y de las marcas conservadas de la fila $-l$. En efecto al proyectar en $\mathcal F_{-l}$ se integran las filas originales posteriores, independientes del resto, y ninguna marca sustituida de la fila $-l$ participa en $Z'$. Por optimalidad de la proyección que define $a_{l,M}$ y ortogonalidad en las filas,
$$
    \sum_{L\le l<2L}\|a_l-a_{l,M}\|_2^2
       \le\sum_{L\le l<2L}\|D_{-l}^{\mathcal F}(Z-Z')\|_2^2
       \le \|Z-\widehat Z\|_2^2 .
$$
Con esto y la monotonía para los parámetros intermedios queda probado (CorteFila).

### 4.3. Ortogonalidad después de trasladar a la fila cero

Cada $a_{l,M}$ sigue centrada en la fila cero dadas las filas anteriores. Por tanto al deshacer la traslación del destino común, dos de estas variables son ortogonales siempre que sus intervalos de edades en la fila cero sean disjuntos. Lo mismo ocurre para las diferencias $a_{l,2M}-a_{l,M}$ usando los intervalos mayores. El número de intervalos que intersectan cada uno es a lo sumo $C M R_L$. Por Cauchy–Schwarz en cada par,
$$
  \left\|\sum_{L\le l<2L} c_l(a_{l,2M}-a_{l,M})\right\|_2
    \le C_{K,q} (M R_L)^{1/2} B_L M^{-q/2}\ \max_l|c_l|.
$$
En $M=1$ la misma cuenta para $a_{l,1}$ usa §4.1. Sumamos en $M$ diádico con $q>1$. Las aproximaciones convergen en segunda norma por (CorteFila), lo que prueba (BandaFila).

Finalmente multiplicamos (BandaFila) por $|1-z|$ con $c_l=z^l$ y sumamos en $L$ diádico. Como $|z|^L\le\exp(-(1-|z|)L)$ la suma cuesta $C (1-|z|)^{-1/p-\xi/2}$. Se añade $a_0$ usando los momentos de una coordenada. Esto demuestra (DescuentoComplejo).

## 5. La positividad en un fallo de potencia

Usamos el récord bilateral de [I] §7 para el fallo de la potencia $p$, con pendiente $s=\rho$ y escalas $H,t,R=\sqrt{tH}$ donde $t=o(H^p)$. Por (InicioFilas) de [objetivo.md](objetivo.md) §25.3 existe $n\asymp t$ tal que
$$
               \sum_{l=0}^{n-1}\|a_l\|_2^2\ge c_1 H^2 .
\tag{InicioDescuento}
$$
Para verificar la aplicación se toma la altura en el destino $n$ al tiempo $T$ de aquel apartado, con ancla en la fila cero al tiempo cero, y se condiciona en las filas hasta cero. El recorte de Lipschitz uno en (InicioFilas) sólo disminuye la varianza condicional por la fórmula de dos copias. Las diferencias al revelar las filas $1,\ldots,n$ para la altura sin recortar son las trasladadas de $-a_{n-i}$, por la misma cuenta de §4.1 con la fila $i$. Da lo mismo aquí condicionar en los relojes hasta $T$ o en las filas bilaterales, pues los relojes posteriores son independientes y no intervienen. Así se obtiene (InicioDescuento). El uso de (InicioFilas) depende de la excursión de [auditoria_vacio.md](auditoria_vacio.md) §3, que se mantiene en la selección bilateral como en [objetivo.md](objetivo.md) §34.3.

Si $0\le h\le\epsilon R$ es entero, con $\epsilon>0$ pequeño fijo, entonces
$$
   \sum_{l=0}^{n-1}\|a_{l+h}-a_l\|_2^2\le C(2\epsilon)^{2\nu}H^2 .
$$
En efecto al trasladar los dos destinos a $n+h,n$ a tiempo cero se obtienen en las filas $1,\ldots,n$ diferencias de proyecciones del mismo incremento de altura entre destinos. La suma está acotada por la varianza del incremento. Usamos [I] (EspBi) a escala $w=t(2\epsilon)^{1/\xi}$ con $R_w=2\epsilon R$ y $B_w=(2\epsilon)^\nu H$ para el índice grande según el $\epsilon$ fijado. Con (InicioDescuento) y Cauchy–Schwarz, para $\epsilon$ suficientemente pequeño resulta
$$
         \sum_{l=0}^{n-1}\langle a_l,a_{l+h}\rangle
                                \ge c_1 H^2/2.
\tag{DesfaseEspacial}
$$

Ahora tomamos $z=1-1/t$. En (SignoFila) retenemos sólo los pares de índices anteriores para los enteros $0\le h\le\epsilon R$. Sus pesos $z^{2l+h}$ están acotados inferiormente y los productos internos son todos no negativos. En consecuencia
$$
         \boxed{\displaystyle
           \|A(1-1/t)\|_2^2\ge c_2\,R H^2/t^2 .}
\tag{RelojesGrandes}
$$
La razón entre este minorante y $t^{\xi+2/p-2}$, salvo constante, vale $(H/t^{1/p})^{5/2}\to\infty$. Esto demuestra (DescuentoFila), sin hacer uso de que la prueba de (InnovacionGrande) para el otro criterio mire sólo los gradientes del semieje.

En particular para $p=3$, si se probara $\|A(1-1/N)\|_2\le C_K N^{-1/3}$, saldría la potencia cúbica y [F] (EspP) daría varianza de la suma de $n$ gradientes $\le C_K n$. Para las dos leyes en [I] (Objetivo), si los primeros $n$ gradientes coinciden una de las sumas dista de su media al menos $n\delta/2$. Chebyshev y $n=\lfloor A_*/\delta^2\rfloor$ darían en el límite superior una cota $C_K/A_*$ y luego el límite pedido.

## 6. Cuánto comprime el operador en el interior

En cualquier fallo anterior el argumento de [objetivo.md](objetivo.md) §45.3 da $N=DR$ con $D$ grande fijo y
$$
                 \|m(1-1/N)\|_2\ge c_D H/\sqrt R\longrightarrow\infty
$$
pues $H^3/t\to\infty$ para $p\le3$. Por (DescuentoComplejo) aplicado a cualquier potencia previa $2<p_0<3$, si $\xi_0=(p_0+1)/(2p_0)$, el vector unitario $v_N=m(1-1/N)/\|m(1-1/N)\|_2$ cumple
$$
       \|U(1-1/N)v_N\|_2
          \le C_{K,D}\,N^{-(1-1/p_0-\xi_0/2)}\,\sqrt R/H .
\tag{CompresionGrande}
$$
Esta es una consecuencia del fallo. La cota de (RelojesGrandes) se refiere en cambio a la longitud $t$ de descuento. Tanto $\|A(z)\|_2$ como $\|m(z)\|_2$ usan la misma variable terminal, pero la primera proyección puede perder casi toda la norma de la segunda. No se ha probado un minorante que descarte la compresión de (CompresionGrande).

## 7. Una obstrucción a usar sólo la positividad y la localización

**Ejemplo auxiliar demostrado.** Para cada $2<p<3$ las dos filtraciones, la representación (Compresion), la positividad de (SignoFila) y la localización temporal de (CorteFila) son compatibles con
$$
       \|A(1-1/N)\|_2\asymp N^{\xi/2+1/p-1},
       \qquad
       \|m(1-1/N)\|_2\asymp N^{\nu-1/2}.
\tag{CompresionAuxiliar}
$$
Construimos la serie con ruido de filas independiente y observación de su pasado espacial. En ella los $a_l$ son incluso crecientes en las variables independientes de la fila revelada. La serie es gaussiana, no tiene los gradientes enteros ni la evolución de OSBD. No refuta (Objetivo) ni (CU). Muestra que para obtener una mejora por esta vía falta usar una propiedad adicional del mecanismo de crecimiento.

### 7.1. Variables independientes en ventanas temporales

En cada fila $i\in\mathbb Z$ damos variables normales estándar independientes entre sí y entre filas, con una etiqueta de edad para cada variable. En la fila cero sea $e_0$ una de ellas, y para cada $L=1,2,4,\ldots$ dividimos los enteros de $[L,2L)$ en intervalos $I$ de largo $d=2^{\lfloor\xi\log_2 L\rfloor}$. Usamos para cada intervalo su propia variable $e_I$ en la fila cero, de edad el doble del punto medio entre el primer y el último sitio de $I$. Sus traslaciones son las variables correspondientes en las otras filas. Escribamos
$$
   h_d(j)=d^{-1}\min(j+1,d-j)\quad(0\le j<d),
        \qquad h_d(j)=0\quad\text{fuera de ese rango}.
$$
Definimos $a_{-1}=0$, $a_0=e_0$ y para $l\in I$,
$$
            a_l=L^{1/p-1/2}\,h_d(l-\min I)\,e_I,\qquad
            b_l=a_l-a_{l-1}\quad(l\ge0).
$$
La suma de $\|a_l\|_2^2$ en una escala $[L,2L)$ es comparable con $L^{2/p}$ y la de $\|b_l\|_2^2$ es a lo sumo $C L^{2/p-2\xi}$, por las pendientes y los valores extremos de los triángulos. El exponente de esta última cota es negativo. Ponemos
$$
               X_j=\sum_{l\ge0}\tau_{j-l} b_l
$$
en segunda norma, donde $\tau_i$ es la traslación de la fila cero a $i$. Se toman como $\mathcal F_j$ todas las filas hasta $j$ y como $\mathcal H_j$ la observación de los $X_i$ hasta $j$. Los $b_l$ son exactamente $D_0^{\mathcal F}X_l$. Por lo tanto los $a_l$ son las innovaciones de sumas parciales de §3. Se cumple (SignoFila), pues los coeficientes de las variables independientes en los $a_l$ son no negativos. Para la localización en torno a la edad $2l$ cada $a_l$ usa una única variable a distancia a lo sumo $d\le L^\xi$. Por consiguiente vale (CorteFila) incluso con error nulo para $M$ mayor que una constante.

Para $z=1-1/N$, sumando cuadrados por intervalos independientes,
$$
     \|A(z)\|_2^2
       =(1-z)^2
         \left(1+\sum_L L^{2/p-1}
          \sum_{I\subset[L,2L)}
               \left|\sum_{l\in I} z^l h_d(l-\min I)\right|^2\right).
$$
La contribución de $L$ dentro del paréntesis se acota por $C L^{2/p}d\,e^{-2L/N}$ y si $L\asymp N$ es al menos $c L^{2/p} d$. Así queda la primera cota de (CompresionAuxiliar).

### 7.2. El espectro observado

La función de Fourier $A(e^{i\theta})=\sum_{l\ge0}e^{il\theta}b_l$ existe en segunda norma en el producto de frecuencia y probabilidad. Para $S(\theta)=\|A(e^{i\theta})\|_2^2$, con norma en las variables gaussianas, se tiene
$$
              S(\theta)\asymp |1-e^{i\theta}|^{1-2\nu}
                             \quad(0<|\theta|\le\pi).
\tag{EspectroAuxiliar}
$$
En efecto, la fórmula del apartado anterior vale en el círculo usando $|1-e^{i\theta}|^2$ como factor, por el cálculo en cada coordenada independiente. Se usa
$$
  \left|\sum_j e^{ij\theta}h_d(j)\right|
       \le C d\min(1,(d|\theta|)^{-2}),
$$
pues la suma absoluta de las segundas diferencias es $O(1/d)$. Hay cota inferior $c d$ si $d|\theta|\le1$, tomando la parte real. Por tanto las escalas aportan dentro del paréntesis a lo sumo $C L^{2/p+\xi}\min(1,(L^\xi|\theta|)^{-4})$. Al sumar por encima y debajo de $L=|\theta|^{-1/\xi}$ se obtiene la cota superior, pues $2/p-3\xi<0$ y $1/(p\xi)=\nu$. La cota inferior a frecuencia pequeña sale de una sola escala comparable con ese umbral y con $d|\theta|\le1$. Lejos de cero basta el término de $e_0$.

### 7.3. Recuperación de la innovación observada

Verificamos la segunda cota de (CompresionAuxiliar) directamente. Sea $\alpha=\nu-1/2\in(0,1/2)$ y
$$
  u(\theta)=\tfrac12\log(S(\theta)|1-e^{i\theta}|^{2\alpha}),\qquad
  f(z)=(1-z)^{-\alpha}
      \exp\left(\int_{-\pi}^{\pi}
          \frac{e^{i\theta}+z}{e^{i\theta}-z}
                      u(\theta)\frac{d\theta}{2\pi}\right).
$$
Usamos la rama con valor uno en cero para la potencia de $1-z$. Por (EspectroAuxiliar), $u$ es real, par y acotada. La parte real de la integral es el promedio de Poisson de $u$. Por tanto $f$ tiene coeficientes reales y $|f(z)|\asymp |1-z|^{-\alpha}$ en el disco. Sus coeficientes son de cuadrado sumable por Parseval en radios crecientes y la cota uniforme de la integral de $|1-re^{i\theta}|^{-2\alpha}$ para $r<1$. Los de $1/f$ también, pues esa función es acotada. El valor de borde $f_*$ en segunda norma satisface $|f_*|^2=S$ casi en todas partes. Para verlo se pasa a una subsucesión de radios con convergencia casi segura de $f$ y de las partes reales de las integrales, que convergen a $u$ en segunda norma por los núcleos de Poisson. En esos mismos radios se obtiene la identificación del inverso de borde.

El cociente $V(z)=A(z)/f(z)$ tiene coeficientes vectoriales $v_l$ en el espacio gaussiano lineal de la fila cero, de cuadrados sumables pues $1/f$ es acotada. Por el mismo argumento de subsucesiones su valor de borde tiene norma uno casi en todas partes. Las variables
$$
            \varepsilon_j=\sum_{l\ge0}\tau_{j-l}v_l
$$
son por tanto normales estándar independientes. En efecto son conjuntamente gaussianas y sus covarianzas son los coeficientes de Fourier de la norma al cuadrado del valor de borde de $V$, por ortogonalidad entre filas. De $A=f V$ se deduce $X_j=\sum_{l\ge0} f_l\varepsilon_{j-l}$, con $f_l$ los coeficientes de $f$. La igualdad de las series en segunda norma se ve proyectando en cada fila, donde sólo hay una convolución finita.

Recíprocamente, escribamos $q_l$ para los coeficientes de $1/f$. Para $r<1$ la suma $\sum_{l\ge0}r^l q_l X_{j-l}$ pertenece a la información observada hasta $j$. Su distancia en segunda norma a $\varepsilon_j$ es la norma en frecuencia de
$$
                     f_*(\theta)/f(r e^{i\theta})-1
$$
por la representación en las $\varepsilon$ independientes. Tiende a cero sobre la subsucesión anterior por dominación, pues $1/f$ es acotada y $f_*$ es cuadrado integrable. Se recuperan así las $\varepsilon$ desde el pasado observado y $\mathcal H_j=\sigma(\varepsilon_i:i\le j)$ módulo nulos. Resulta $m(z)=f(z)\varepsilon_0$, lo que concluye (CompresionAuxiliar). La compresión en la dirección $\varepsilon_0$ en este ejemplo la realiza exactamente el cociente vectorial $V(z)$.

## 8. Un criterio variacional para el costo de la amplitud

**Reducción parcial bajo (CU) y obstrucción posterior.** Usamos ahora la orientación opuesta de lectura. El balance de [amplitud_borde.md](amplitud_borde.md) §§1–4 da una condición necesaria de fallo para un operador que actúa en una sola ley, sin descuentos ni longitudes del récord en su definición. Los incrementos de los pronósticos a largos distintos se trasladan a una misma fila antes de aplicar Fourier. Se retienen en el criterio las pérdidas de información en el interior. En [velocidad_innovacion.md](velocidad_innovacion.md) se obtiene la condición para el ínfimo sin necesidad del fallo, por lo que es imprescindible restringir las pruebas.

### 8.1. Una traslación y una marca

Sea $C_j$ la historia de los incrementos de la corriente en la fila $j$ hasta tiempo cero. Trabajamos en tiempo ordinario, en pendiente $s$ de un compacto interior ampliable. Recuperamos $\eta_i=\eta_i(0)$ de $(C_{i-1},C_i)$ por [A] (Cola), pues todos los saltos de $C_i$ son visibles. Para $d,L\ge1$ enteros con $L\ge d+1$ definimos
$$
  \mathcal A_L=\sigma(\eta_j:j\ge0)\vee\sigma(C_j:j\ge L),
  \qquad \mathcal Y=\sigma(\eta_j:j\ge1).
$$
Una función admisible $F$ es compleja de segunda norma finita, medible en $\mathcal A_L$, con $\mathbb E[F\mid\mathcal Y]=0$. Para $\ell=0,\ldots,d$ escribimos $\partial_\ell$ para la diferencia al aplicar la actualización de una marca en la fila $\ell$ a los gradientes y conservar los $C_j$ con $j\ge L$. En esa actualización se transfiere $k_\ell=1+\eta_\ell^+$ de $\eta_\ell$ a $\eta_{\ell+1}$. La operación está bien definida en clases de equivalencia. En efecto se inserta una marca uniformemente en $(-h,0)$, con densidad de ley de relojes dada por Mecke, como en [amplitud_borde.md](amplitud_borde.md) §2.2. Si no hay marcas ordinarias de $\ell-1,\ell,\ell+1$ durante ese lapso, se obtiene exactamente el cambio pedido de los gradientes sin tocar ninguna de las historias de la derecha. El error de probabilidad $O(h)$ permite pasar a la continuidad absoluta en el límite. Pedimos también que $\partial_\ell\tau_j F$ tenga segunda norma finita para $1\le j\le\ell+1$.

Para $|\lambda|=1$ definimos
$$
 \begin{aligned}
   \mathsf D_{d,\lambda}(F)
     &=\|F-\lambda\partial_0\tau_1 F\|_2^2
       +\sum_{\ell=1}^d
          \left\|\partial_\ell
             \sum_{j=1}^{\ell+1}\lambda^j\tau_j F\right\|_2^2 ,\\
   \beta_{d,L}(s)
     &=\inf_{\lambda,F\ne0}
               \mathsf D_{d,\lambda}(F)/\|F\|_2^2 .
 \end{aligned}
\tag{CostoTraslado}
$$
En particular $\partial_0\tau_1 F$ compara el valor de $F$ desde la fila siguiente al agregar $k_0$ al primero de sus gradientes con el valor sin agregado. Sin la suma en $\ell$, al optimizar en $\lambda$ el cociente sería
$$
   1-\frac{2|\langle F,\partial_0\tau_1 F\rangle|
                       -\|\partial_0\tau_1 F\|_2^2}{\|F\|_2^2}.
$$

Para todo fallo de una potencia $p\le3$ de presión, en su sucesión de pendientes $s=\rho$ y con $c=v'(s)$ se cumple
$$
     \boxed{\qquad
        \beta_{d,L}(s)\le 1-c+o(1)
            \qquad(d,L\ \text{fijos}).\qquad}
\tag{NecesarioTraslado}
$$
Por consiguiente una cota $\beta_{d,L}(s)\ge 1-v'(s)+\epsilon$ en cada compacto, para algún par fijo $d,L$ y $\epsilon>0$ admitidos según el compacto, implicaría la presión cúbica y (Objetivo) como en §5. Pero esa separación estricta sobre todas las funciones admisibles queda descartada por (VelocidadTraslado) de [velocidad_innovacion.md](velocidad_innovacion.md).

### 8.2. Identidades al trasladar las innovaciones

Usamos las notaciones $G,P_m,P_m^k,J_m,L_m,E_m,\sigma_a$ de [amplitud_borde.md](amplitud_borde.md) §1, con $a=-\log(1-1/(DR))$ en el fallo y $D$ grande fijo como allí. Aquí $L_m$ es una varianza y $L$ sin subíndice es el corte fijo de las historias en §8.1. Ponemos
$$
                 F_m=\tau_m(P_{m+1}-P_m)\qquad(m\ge0).
$$
Se tiene $\|F_m\|_2^2=J_{m+1}-J_m$, y $F_m$ está centrada dados $(\eta_{1:m},C_m)$. Las filas posteriores a $m$ se generan de $C_m$ y relojes independientes de todos los datos de las filas hasta $m$, por [A] (Cola). Por tanto el centrado sigue valiendo al agregar a ese condicionamiento todos los gradientes posteriores a $m$, de donde $\mathbb E[F_m\mid\mathcal Y]=0$. Para $m\ge L$ hay medibilidad en $\mathcal A_L$.

La primera identidad, para $m\ge1$, es
$$
 \|F_m-\partial_0\tau_1 F_{m-1}\|_2^2
     =\|P_{m+1}-P_m^k\|_2^2
             +\|P_m\circ\Phi_{-m}-P_m^k\|_2^2 .
\tag{CostoBordeTraslado}
$$
En efecto $\partial_0\tau_1 F_{m-1}$ es la traslación por $m$ de $P_m\circ\Phi_{-m}-P_m$, pues la actualización en $-m$ no afecta los argumentos de $P_{m-1}$. La comparación que se obtiene es $P_{m+1}-P_m\circ\Phi_{-m}$, y se intercala ortogonalmente la proyección $P_m^k$ porque $P_m\circ\Phi_{-m}$ sólo usa $C_0$, los $m$ gradientes del bloque y la amplitud $k_{-m}$.

La segunda identidad para $1\le\ell<m$ es
$$
       \partial_\ell\sum_{j=1}^{\ell+1}\tau_j F_{m-j}
             =\tau_m(P_m\circ\Phi_{-m+\ell}-P_m).
\tag{CostoInteriorTraslado}
$$
La suma sin la diferencia es $\tau_m(P_m-P_{m-\ell-1})$. Al sitio $-m+\ell$ y a su vecino derecho los dos los ve el primer predictor y ninguno el segundo. La historia de salida no cambia. Estos cálculos también dan integrabilidad cuadrática de las diferencias individuales $\partial_\ell\tau_j F_k$ para $k\ge L$. En efecto, con $m=k+j$, son diferencias de los cambios de dos predictores a los que se aplica la marca $-m+\ell$. Se trata de un cambio interior, de uno de borde o de un cambio nulo. La integrabilidad en el caso de borde sale por (CostoBordeTraslado) y en el interior por la finitud de $E_m$ al largo correspondiente.

Por (CostoRestoEntrada) y (InnovacionEntrada), para $n\to\infty$, $n\le R^{9/10}$,
$$
 \begin{aligned}
 J_n&\le(1/c+o(1))n\sigma_a^2,\qquad
 J_n\ge(1-o(1))n\sigma_a^2,\\
 \sum_{m=1}^{n-1}
  \left\{\|F_m-\partial_0\tau_1 F_{m-1}\|_2^2+
       \sum_{\ell=1}^{\min(d,m-1)}
        \left\|\partial_\ell\sum_{j=1}^{\ell+1}\tau_j F_{m-j}\right\|_2^2
  \right\}&\le J_n-(1-o(1))n\sigma_a^2.
 \end{aligned}
\tag{SumaTraslado}
$$
Para la última cota se usa, antes de mayorizar $J_n$, que el miembro izquierdo está acotado por
$\sum_{m=0}^{n-1}(\|P_{m+1}-P_m^k\|_2^2+E_m)$.
Cada $E_m\le(1+o(1))L_m-\sigma_a^2$ y la suma de los $L_m$ es a lo sumo $J_n$. Esto preserva la constante $1-c$ tras normalizar por $J_n$.

### 8.3. Elección del extremo y Fourier

Se puede escoger $n\asymp R^{9/10}$ con $n+d+2\le R^{9/10}$ de modo que la suma de
$$
             \|F_b\|_2^2+E_b+L_b
$$
para todos los enteros $b$ a distancia $\le 2d+5$ de $n$ sea $O_d(\sigma_a^2)$. Basta promediar en $n$ entre $R^{9/10}/3$ y $R^{9/10}/2$, por las cotas de sumas precedentes. Lo mismo vale cerca del extremo fijo $L$, con constante según $L,d$. En particular en esos bordes la suma de los cuadrados de las diferencias individuales usadas en §8.2 cuesta $O_{d,L}(\sigma_a^2)$. Para ese paso basta que cada cambio del predictor $P_b$ sea nulo, interior de costo $\le E_b$ o de borde de costo $\le 2E_b+2L_b$ por suma y resta de $P_b^k$.

Ponemos $F(\lambda)=\sum_{m=L}^{n-1}\lambda^m F_m$ y usamos medida uniforme en el círculo. Para el primer término de (CostoTraslado), el coeficiente de grado $m$ es $F_m-\partial_0\tau_1 F_{m-1}$ tomando cero fuera del intervalo en los dos subíndices. Para cada término interior es $\partial_\ell\sum_{j=1}^{\ell+1}\tau_j F_{m-j}$ con la misma convención. Por (SumaTraslado), el control en los extremos y Parseval,
$$
   \int\mathsf D_{d,\lambda}(F(\lambda))\,d\lambda
       \le J_n-(1-o(1))n\sigma_a^2,\qquad
   \int\|F(\lambda)\|_2^2\,d\lambda=J_n-J_L.
$$
En efecto sólo $O_d(1)$ coeficientes de cada polinomio cerca de cada extremo pueden requerir el control aparte. Como $J_L=O_L(\sigma_a^2)$ y $J_n\le(1/c+o(1))n\sigma_a^2$, la definición por ínfimo da (NecesarioTraslado).


### 8.4. Exclusión de funciones cilíndricas acotadas de largo fijo

**Resultado demostrado.** Fijemos un entero $r\ge0$ y $M<\infty$. En la definición de $\beta_{d,L}$ restrinjamos las funciones a
$$
        F=F(\eta_{0:r}),\qquad \|F\|_\infty\le M\|F\|_2 .
$$
Entonces el ínfimo restringido tiende a $+\infty$ al dejar crecer $d$, uniformemente en el compacto de pendientes y en $L\ge d+1$. El ínfimo vacío se entiende $+\infty$. Este hecho excluye obtener (NecesarioTraslado) en esos espacios restringidos, aunque la fase pueda variar.

Supongamos lo contrario y tomemos una sucesión de funciones normalizadas con $\|F\|_2=1$, $d\to\infty$ y costo acotado. Para $\ell\ge r+1$ cada término interior de (CostoTraslado) tiene la misma norma que
$$
               \partial_0 \sum_{j=-r}^1\lambda^j\tau_j F .
$$
En efecto los sumandos más a la izquierda no ven los dos gradientes cambiados, y la traslación sólo aporta un factor de módulo uno. Esta norma tiende a cero. Extraemos límites de pendientes y fases por compacidad y de los valores en cada palabra por diagonal y acotación. Todas las palabras finitas tienen probabilidad positiva por [borde_condicional.md](borde_condicional.md) §10 (AtomoSufijo). Las leyes en cualquier cantidad fija de sitios convergen en variación total a la ley de la pendiente límite por el acoplamiento monótono de [A], pues la probabilidad de diferencia en cada sitio es a lo sumo la diferencia de pendientes por integralidad. Por acotación se preservan la norma uno y el centrado dado $\mathcal Y$, ensayando primero contra funciones de un número finito de gradientes a la derecha. Para la fase y la función límite se obtiene, en todas las palabras,
$$
                  \partial_0\sum_{j=-r}^1\lambda^j\tau_j F=0.
$$
Trabajamos ahora determinísticamente con secuencias de enteros. Sea $z$ una configuración de gradientes que vale cero fuera de un conjunto finito, y definamos
$$
       B(z)=\sum_{j\in\mathbb Z}\lambda^j
                   \big((\tau_j F)(z)-F(0,\ldots,0)\big).
$$
La suma es finita y el resultado es invariante al aplicar una marca en cualquier fila por la última identidad y traslación. Es por tanto invariante al redistribuir arbitrariamente el total de dos entradas consecutivas entre ellas. En efecto, las iteraciones de la marca mandan el primer valor $y$ a $\min(-1,y-1)$ en cada paso. Desde cualesquiera dos valores iniciales se puede llegar al mismo entero suficientemente negativo, eventualmente con cantidades de pasos diferentes. El segundo valor está determinado por la suma.

Así $B(z)$ sólo depende del total de los enteros de $z$, que siempre se puede concentrar en cero. Para dos configuraciones con soportes a distancia mayor que $r$, $B$ de la suma es la suma de los $B$ por localidad. Por tanto la función del total es aditiva en los enteros y es también acotada, pues basta evaluarla con un soporte de un sitio. Se concluye $B=0$.

Para cualquier configuración de gradientes y $n\ge1$, tomamos $z$ que coincide con ella en $[1,n+r]$ y vale cero fuera. De $B(z)=0$ resulta
$$
       \left|\sum_{j=1}^n \lambda^j
                (\tau_j F-F(0,\ldots,0))\right|\le 4r M
$$
por los dos bordes. Pero la varianza compleja de esta suma es $n$ por el centrado respecto de todos los gradientes posteriores y la normalización. La contradicción demuestra la exclusión.

**Qué queda.** Esta exclusión usa simultáneamente una cota uniforme de los valores y un largo fijo de la dependencia espacial. La condición (NecesarioTraslado) admite funciones no acotadas, dependencia de un número creciente de gradientes y de historias de filas distantes. Al estudiar una familia de pruebas producida por el fallo importa la restricción adicional sobre la norma antes de normalizar, como en [objetivo.md](objetivo.md) §50.


## 9. La misma función a todos los largos, sin hipótesis de acotación

**Implicación demostrada bajo (CU).** Fijemos una potencia previa $2<p_0<3$ de [G] (Pol), $\nu_0=2/(p_0+1)$, $\zeta_0=(p_0-1)/(2p_0)$. Se siguen usando el equilibrio ordinario y el centrado en $\mathcal Y$ de §8. Sea $r\ge0$ entero y supongamos que una función $F=F(\eta_{0:r})$ de segunda norma finita no nula y una fase $|\lambda|=1$ satisfacen
$$
                \sup_{d\ge1}\mathsf D_{d,\lambda}(F)<\infty .
\tag{TodosLosLargos}
$$
Aquí se usa **la misma función** al variar $d$ y se supone $\mathbb E[F\mid\mathcal Y]=0$. No se exige una cota numérica determinada para el supremo. Con $M=(1+r)^{1/\zeta_0}$, se tiene entonces $\lambda=1$ y
$$
 \boxed{\displaystyle
       \left\|\sum_{j=0}^{n-1}(\eta_j-s)\right\|_2
          \le C_K M^{\nu_0-1/2}\sqrt n\qquad(n\ge1).}
\tag{LargoFijo}
$$
La constante es localmente uniforme en $s$ y no depende de los valores de $F$ ni del valor del supremo. En particular, si en cada pendiente del compacto se dispusiera de una función así con largo uniformemente acotado, se obtendría (Objetivo) por Chebyshev como en §5. Más generalmente, en los récords de fallo de presión la presencia de funciones así con $M^{\nu_0-1/2}=o(H/\sqrt R)$ contradice (InnovacionGrande) de [objetivo.md](objetivo.md) §45.3, pues por Abel (LargoFijo) daría $\|G_z\|_2=o(H)$ a $N=DR$ para la suma espacial de esa sección.

### 9.1. Una estimación condicional para una palabra inicial

Escribimos $\mathcal Y_n=\sigma(\eta_j:j\ge n)$. Para $n\ge 4(1+r)$, toda función $\psi$ de $\eta_{0:r}$ con $|\psi|\le1$ y $1\le q<\infty$, vale
$$
  \left\|\mathbb E[\psi\mid\mathcal Y_n]-\mathbb E\psi\right\|_q
                 \le C_{K,q}(1+r)n^{-\zeta_0}.
\tag{PalabraDerecha}
$$
Para verlo separamos a tiempo $-u$, con $u=n/8$, y llamamos $\mathcal C_{-u}$ a toda la historia del sistema hasta entonces. Se tiene la misma cota para $\mathcal C_{-u}$ en lugar de $\mathcal Y_n$. En efecto en [pasado_simetrico.md](pasado_simetrico.md) §1 la construcción que prueba (CorteTemporal) da, para el gradiente de cada sitio y una copia iniciada independientemente con el mismo futuro, la cota $C_q(1+u)^{-\zeta_0}$ en norma $q$ de la esperanza condicional del **módulo** de la diferencia. Se usa el último fallo de las parejas ordenadas, cuya anchura final de media $2d_j$ es independiente de la historia hasta el inicio de esa pareja. Esta estimación controla también la probabilidad condicional de desacuerdo por integralidad. Se suma en los $r+1$ sitios y se usa que la segunda versión del bloque es independiente de $\mathcal C_{-u}$.

Para pasar al sufijo de gradientes, en su cálculo desde $-u$ sustituimos los relojes de sitios $\le r$ por copias independientes. El sufijo modificado tiene la misma ley y es condicionalmente independiente de $\psi$ dada $\mathcal C_{-u}$. Las dos versiones del sufijo coinciden salvo probabilidad $O(e^{-c_1n})$. En efecto, para afectar alguna de las alturas en los sitios desde $n-1$ inclusive se necesita una cadena por las filas $r+1,\ldots,n-1$ durante la losa, cuya probabilidad es a lo sumo $\mathbb P(\operatorname{Pois}(u)\ge n-1-r)$. Se ensaya $\psi-\mathbb E\psi$ contra una función del sufijo de norma $q'$ a lo sumo uno, $1/q+1/q'=1$. Cambiar a la prueba en el sufijo modificado cuesta $O(e^{-c_1 n/q})$ por Hölder, y después se usa la estimación en $\mathcal C_{-u}$. Esto demuestra (PalabraDerecha).

### 9.2. Forma algebraica de la función

Por la repetición de una misma norma para $\ell\ge r+1$ en §8.4, (TodosLosLargos) implica exactamente
$$
                   \partial_0\sum_{j=-r}^1\lambda^j\tau_j F=0.
$$
Vale en todas las palabras por (AtomoSufijo). La prueba de §8.4 hasta la aditividad de $B$ no requiere acotación, y da $B(z)=\alpha\sum_i z_i$ para algún $\alpha\in\mathbb C$. Trasladando una configuración de soporte unitario se deduce $(1-\lambda)\alpha=0$. Con $b=F(0,\ldots,0)$ y $f=F-b-\alpha\eta_0$, la suma de las traslaciones de $f$ con pesos $\lambda^j$ es nula en todas las configuraciones de soporte finito. En particular la suma en $j\ge0$ en esas configuraciones sólo depende de $\eta_{0:r-1}$, pues es la opuesta de la suma en $j<0$ y no depende de las entradas negativas. Llamémosla $g$. Al separar el término cero se obtiene la identidad en toda palabra
$$
             F=b+\alpha\eta_0+g-\lambda\tau_1g .
$$
La función $g$ toma valores finitos, y para $r=0$ puede tomarse cero. Todavía hay que demostrar su integrabilidad y el control uniforme.

Primero $g\in L^{3/2}$ a ley y función fijas. En efecto $\|g-\lambda^n\tau_n g\|_2\le C_F n$ por telescopado. Elijamos $b_0$ tal que $\mathbb P(|g|>b_0)\le1/4$ y, para $x$ grande, $n=\lceil x^{1/8}\rceil$. Por (PalabraDerecha), salvo costo $O_{r,q}(x^{-q\zeta_0/8})$,
$\mathbb P(|g|\le b_0\mid\mathcal Y_n)\ge1/2$. El evento $|\tau_ng|>x$ es medible en $\mathcal Y_n$. Para $x\ge 2 b_0$ se sigue
$$
      \mathbb P(|g|>x)
          \le 2\mathbb P(|g-\lambda^n\tau_n g|\ge x/2)
                         + C_{r,q}x^{-q\zeta_0/8}
          \le C_{F,r} x^{-7/4}
$$
tomando $q$ suficientemente grande. Luego podemos restarle la media a $g$ y, por el centrado de $F$, queda
$$
             F=\alpha(\eta_0-s)+g-\lambda\tau_1g .
\tag{DiferenciaFinita}
$$

### 9.3. Regularización por el centrado en el sufijo

Escribamos $S_n=\sum_{j=0}^{n-1}(\eta_j-s)$. Multiplicamos las traslaciones de (DiferenciaFinita) por $\lambda^j$ y proyectamos su suma en $\mathcal Y_n$. Cada sumando $\tau_j F$ para $j<n$ tiene proyección cero y $\alpha\lambda^j=\alpha$. Por tanto
$$
           \lambda^n\tau_n g
               =\mathbb E[g+\alpha S_n\mid\mathcal Y_n].
\tag{PredecirDiferencia}
$$
Afirmamos para todo $q$ finito que
$$
                       \|g\|_q\le C_{K,q}|\alpha|M^{\nu_0}.
\tag{RegularidadDiferencia}
$$

Para el primer paso tomamos $D=\|g\|_{3/2}+|\alpha|M^{\nu_0}$. El caso $D=0$ es inmediato. Dividimos por $D$, llamando $W=g/D$ y $\gamma=\alpha/D$. Se tiene $\|W\|_{3/2}\le1$ y $|\gamma|\le M^{-\nu_0}$. Para $x\ge64$ tomamos $n=\lceil8M x^{1/8}\rceil$. Por [F] (EspP) a la potencia previa y contracción, para todo $q$ finito
$$
     \|\mathbb E[\gamma S_n\mid\mathcal Y_n]\|_q
                              \le C_{K,q}x^{\nu_0/8}.
$$
Además $\mathbb P(|W|>16)\le1/64$. Aplicando (PalabraDerecha) a ese evento, con $(1+r)n^{-\zeta_0}\le x^{-\zeta_0/8}$, vemos que salvo una excepción $A$ de probabilidad $\le C_{K,l}x^{-l}$ para cada $l$ fijo se cumplen simultáneamente
$$
   |\mathbb E[\gamma S_n\mid\mathcal Y_n]|\le x/4,\qquad
   \mathbb P(|W|>16\mid\mathcal Y_n)\le1/8 .
$$
Los dos fallos son medibles en $\mathcal Y_n$. Para el costo se aumenta $q$ antes de aplicar Markov.

En el buen evento, por (PredecirDiferencia) y la cota puntual
$|W|\le16+2x\,\mathbf1_{\{|W|>16\}}+(|W|-2x)^+$,
$$
       (|\tau_n W|-x)^+
                   \le\mathbb E[(|W|-2x)^+\mid\mathcal Y_n].
$$
En $A$ el costo medio de la izquierda es $\le\mathbb P(A)^{1/3}$ por Hölder. Por estacionariedad queda para cada $l$ fijo
$$
       \mathbb E(|W|-x)^+
            \le\mathbb E(|W|-2x)^++C_{K,l}x^{-l}.
$$
Se itera en $x,2x,4x,\ldots$ y el término final tiende a cero por integrabilidad. Resulta una cota de todo orden para la cola integrada y por tanto $\|W\|_q\le C_{K,q}$ uniformemente.

Para absorber el término $\|g\|_{3/2}$ de $D$, la segunda norma acotada de $W$ permite recortarla a un disco de radio fijo grande con costo $\le1/8$ en norma $3/2$. Como $W$ es centrada, para $n=\lceil A_* M\rceil$ con $A_*$ suficientemente grande, (PalabraDerecha) aplicada a la función recortada da
$$
                     \|\mathbb E[W\mid\mathcal Y_n]\|_{3/2}\le1/2 .
$$
Se pagan el error de recorte y su media, y $A_*$ se elige después del radio de recorte según las constantes locales. Por (PredecirDiferencia) y (EspP) a ese $n$,
$$
       \|g\|_{3/2}\le D/2+C_K |\alpha| M^{\nu_0},
$$
lo que junto con las cotas para $W$ prueba (RegularidadDiferencia).

Finalmente $\alpha=0$ daría $g=0$ y $F=0$, de modo que $\alpha\ne0$ y $\lambda=1$. Por el centrado en el sufijo, las traslaciones de $F$ son ortogonales. Sumando (DiferenciaFinita) para $n=\lceil M\rceil$ y usando (EspP) y (RegularidadDiferencia) se obtiene
$$
              \|F\|_2\le C_K|\alpha| M^{\nu_0-1/2}.
$$
Por la misma identidad a cualquier $n\ge M$,
$$
    |\alpha|\|S_n\|_2
        \le \sqrt n\,\|F\|_2+2\|g\|_2
        \le C_K\sqrt n\,|\alpha| M^{\nu_0-1/2}.
$$
Para $n<M$ basta (EspP). Esto termina (LargoFijo).

**Límite de esta implicación.** En (NecesarioTraslado) la función puede cambiar con $d$ y la cota sólo es necesaria a $d$ prefijado antes del límite del récord. Incluso restringiendo a un mismo número de gradientes, para cada función por separado se deduce allí una norma interior $O(d^{-1/2})$ al normalizar. El paso a (DiferenciaFinita) en este apartado usa la anulación exacta. Una sucesión de funciones normalizadas en $L^2$ puede perder norma en palabras raras al pasar a un límite puntual. La estimación (RegularidadDiferencia) se obtuvo para el término telescópico exacto y no justifica descartar esa pérdida en una sucesión aproximada.


## 10. El pronóstico descontado y la aproximación por funciones locales

**Resultado bajo (CU).** Para la prueba concreta de [amplitud_borde.md](amplitud_borde.md) §9 podemos prescindir de la hipótesis (TodosLosLargos) de §9. Usamos la notación con $z\in[1/2,1)$ para el descuento espacial, $N=1/(1-z)$,
$$
 \begin{aligned}
      W&=\sum_{j\ge0}z^j X_{-j},\qquad X_j=\eta_j-s,\qquad
      P=\mathbb E[W\mid\mathcal Y_1],\\
      U&=\mathbb E[W\mid\mathcal Y_0]-P
          =X_0+z\tau_{-1}P-P,\qquad
      P^{[r]}=\mathbb E[P\mid\eta_{1:r}],\qquad
      \delta_r=\|P-P^{[r]}\|_2 .
 \end{aligned}
$$
Aquí $U$ es la variable llamada $M$ en esa referencia y $P^{[0]}=0$. Sean $M=(1+r)^{1/\zeta_0}$ y $\nu_0,\zeta_0$ los exponentes de §9 para una potencia previa disponible. Entonces para $r\ge0$ entero y cualquier $z$ de ese rango,
$$
 \boxed{\begin{aligned}
     \|P\|_2&\le C_K(M^{\nu_0}+\delta_r),\\
     \|U\|_2&\le C_K\left(n^{\nu_0-1/2}
                   +\frac{\delta_r}{\sqrt n}\right)
                  \qquad(M\le n\le N,\ n\ \text{entero}),\\
     U \text{ medible en }\eta_{0:r}
        &\ \Longrightarrow\ \delta_r=0,\quad
            \|U\|_2\le C_K M^{\nu_0-1/2}.
 \end{aligned}}
\tag{CostoLocalDescuento}
$$
En el último caso no se necesita cota del tamaño de la función de los gradientes ni que la misma prueba se use para distintos descuentos. La primera línea da una condición necesaria cuantitativa en términos de la mejor aproximación en segunda norma del pronóstico por el bloque.

### 10.1. Control de la cola de una aproximación

La identidad de predicción, para todo $n\ge1$, es
$$
        P=\mathbb E\left[S_{n,z}+z^n\tau_{-n}P\mid\mathcal Y_1\right],
        \qquad S_{n,z}=\sum_{j=0}^{n-1} z^j X_{-j}.
\tag{IterarPronostico}
$$
En efecto al iterar la identidad para $U$ y proyectar, cada innovación trasladada a la izquierda desaparece. Para todo $q$ fijo finito, $\|S_{n,z}\|_q\le C_{K,q} n^{\nu_0}$ por [F] (EspP) y Abel.

Escribamos $D=\|P\|_2+M^{\nu_0}$, $Z=P/D$, $Z_0=P^{[r]}/D$, $Z_1=Z-Z_0$. Entonces $\|Z\|_2,\|Z_0\|_2\le1$. Para $x\ge128$ y $n=\lceil8M x^{1/8}\rceil$ se cumplen
$$
 \left|\mathbb E[S_{n,z}/D\mid\mathcal Y_1]\right|\le x/4,\qquad
 \mathbb P(|\tau_{-n}Z_0|>16\mid\mathcal Y_1)\le1/8
$$
salvo probabilidad $\le C_{K,l}x^{-l}$ para cualquier $l$ fijo. Se aplica a la primera condición la estimación de los momentos de $S_{n,z}$ con $n^{\nu_0}/D\le C x^{\nu_0/8}$. Para la segunda se usa (PalabraDerecha) por traslación, pues $Z_0$ sólo usa el bloque $1,\ldots,r$ y $\mathbb P(|Z_0|>16)\le1/256$.

En el buen evento de estas dos condiciones, (IterarPronostico) implica
$$
  (|Z|-x)^+
   \le \mathbb E\!\left[(|\tau_{-n}Z_0|-2x)^+
                  +(|\tau_{-n}Z_1|-x/4)^+\mid\mathcal Y_1\right].
$$
En efecto para el valor absoluto de la primera parte se pagan además $16+2x/8$ como en §9.3, y para la segunda $x/4$. En el mal evento la esperanza de la izquierda se controla por Cauchy–Schwarz con $\|Z\|_2\le1$. Como $Z_0$ es proyección condicional de $Z$, resulta
$$
    \mathbb E(|Z|-x)^+
      \le \mathbb E(|Z|-2x)^+ + \mathbb E(|Z_1|-x/4)^+
                          + C_{K,l}x^{-l}
$$
aumentando el orden inicial. Esta vez integramos en $x\ge b\ge128$. El primer término de la derecha integrado cuesta a lo sumo la mitad del de la izquierda por el cambio de variable $2x$. Por tanto, para cada $l$ fijo positivo,
$$
              \|(|Z|-b)^+\|_2\le C\|Z_1\|_2+C_{K,l}b^{-l}.
\tag{ColaAproximacion}
$$
Se usó $\int_b^\infty (y-x)^+\,dx=((y-b)^+)^2/2$ para $y\ge0$.

La misma cota vale para $Z_0$ en la izquierda por convexidad. Recortamos $Z_0$ a $[-b,b]$ y tomamos $n=\lceil A_* M\rceil$. Por (PalabraDerecha) en norma dos y centrado de $Z_0$, obtenemos
$$
   \|\mathbb E[\tau_{-n}Z\mid\mathcal Y_1]\|_2
       \le C\|Z_1\|_2+C_{K,1}b^{-1}+C_K b A_*^{-\zeta_0}.
$$
La diferencia con la versión recortada y su media se pagan mediante (ColaAproximacion). Elegimos $b$ fijo y luego $A_*$ grande para que los dos últimos sumandos sumen a lo sumo $1/2$. Al aplicar (IterarPronostico) se concluye
$$
             \|P\|_2\le C_K M^{\nu_0}+C\delta_r+D/2 ,
$$
que da la primera línea de (CostoLocalDescuento).

Para la segunda, por ortogonalidad de las innovaciones,
$$
   \left(\sum_{j=0}^{n-1}z^{2j}\right)^{1/2}\|U\|_2
       =\left\| S_{n,z}+z^n\tau_{-n}P-P\right\|_2
       \le C_K n^{\nu_0}+2\|P\|_2 .
$$
Si $M\le n\le N$ el prefactor es comparable con $\sqrt n$, lo cual termina esa parte.

### 10.2. Del soporte de la innovación al del pronóstico

Supongamos que $U$ depende sólo de $\eta_{0:r}$ y escribamos $V=X_0-U$. Por la identidad para $U$,
$$
                    P=\sum_{j\ge0}z^j\tau_{-j} V.
\tag{IterarIzquierda}
$$
La convergencia es en segunda norma y absoluta casi seguramente. Para cualquier $i\le-1$ se tiene $\partial_i P=0$ porque el dato de $P$ empieza en uno. La identidad (IterarIzquierda) se mantiene después de la actualización por (PalabraTerminal). Tomemos $i=-1$ y traslademos en uno a la derecha. Queda
$$
             \partial_0\sum_{j=-r}^{1}z^{-j}\tau_j V=0 .
$$
Sólo esos sumandos ven alguno de los dos gradientes modificados. Por (AtomoSufijo) la igualdad se cumple en todas las palabras enteras.

Como en §9.2, para toda configuración $x$ con soporte finito la suma
$$
       \sum_{j\in\mathbb Z} z^{-j}
                      \big((\tau_j V)(x)-V(0,\ldots,0)\big)
$$
vale cero. En efecto, el argumento de aditividad de §8.4 vale para cualquier peso geométrico no nulo, pues la suma es finita sobre esa configuración. Tendría que ser proporcional al total de $x$ y al trasladar $x$ en uno se multiplicaría por $z^{-1}\ne1$, lo que obliga a anularse. La parte de la suma con $j\le0$ sólo depende entonces de $x_{1:r}$. Para verlo, coincide con la opuesta de la suma en $j\ge1$ y no usa ninguna entrada posterior a $r$, de modo que se puede poner cero en todas esas entradas.

Aplicamos esto a una configuración ordinaria restringida a $[-b,r]$ y completada por ceros. La parte con $j\le0$ converge en probabilidad, al hacer $b\to\infty$, a $P-V(0,\ldots,0)/(1-z)$. En efecto hasta el índice $-b$ coincide con la suma verdadera. Los $r$ sumandos siguientes, que tocan el borde izquierdo introducido, tienen pesos a lo sumo $z^b$ y valores de leyes fijas por traslación, con entradas parciales completadas por cero. Se anulan por tanto en probabilidad sin necesitar integrabilidad en esas leyes. Los demás sumandos son cero en la configuración recortada. Por (IterarIzquierda) resulta que $P$ depende sólo de $\eta_{1:r}$ y $\delta_r=0$.

Para $\lceil M\rceil\le N$ tomamos $n=\lceil M\rceil$ en la segunda línea de (CostoLocalDescuento). En el otro caso, iterando la última identidad de §10.1 hasta infinito o usando la ortogonalidad de $W-P=\sum_{j\ge0}z^j\tau_{-j}U$, tenemos $\|U\|_2\le\sqrt{1-z^2}\|W\|_2\le C_K N^{\nu_0-1/2}$ por Abel y (EspP). Esto concluye la última línea.

### 10.3. Consecuencia en el récord

En (TrasladoEstatico) de [amplitud_borde.md](amplitud_borde.md) §9 se tiene $z=e^{-a/c}$, $N\asymp_D R$ y $\|U\|_2\asymp_D H/\sqrt R\to\infty$. Para esta parte sólo hace falta su primera línea, deducida de (DescuentoEspacial) de [entropia_tandem.md](entropia_tandem.md) §11 y del error de pronóstico temporal. Tomemos un entero
$$
       n=\left\lfloor
                  \left(\epsilon H/\sqrt R\right)^{1/(\nu_0-1/2)}
          \right\rfloor
$$
con $\epsilon>0$ fijo suficientemente pequeño. Se tiene $n\to\infty$ y $n\le N$ por la cota previa $\|U\|_2\le C_K N^{\nu_0-1/2}$. Para todo $r$ con $1+r\le n^{\zeta_0}$ se obtiene
$$
                 \delta_r\ge c_{D,K}\sqrt n\, H/\sqrt R .
$$
Es la segunda línea de (CostoLocalDescuento) absorbiendo $C_K n^{\nu_0-1/2}$ a izquierda. En particular la innovación no puede depender sólo de esos $r+1$ gradientes. La cota cuantitativa concierne al error de aproximación del pronóstico. Aún no da una cota inferior de igual tipo para el error de aproximación de la propia innovación en una palabra fija.


### 10.4. A potencia estrictamente menor que tres

En un fallo con $2<p<3$, $\nu=2/(p+1)>1/2$ y $d=H/R$, se tiene la restricción más fuerte
$$
   \boxed{\qquad
      \|P\|_2\ge c_D H,\qquad
      \inf_{0\le r\le \epsilon_D/d}\delta_r\ge c'_D H .
       \qquad}
\tag{PronosticoLejano}
$$
Las constantes son positivas para cada $p$ fijo y pueden depender del compacto. Se usa el descuento del récord de §10.3. La conclusión sobre $\delta_r$ vale también a $p=3$ si la primera cota se tiene separadamente.

Para la primera usamos $n=\lfloor\theta R\rfloor$ con $\theta$ pequeño fijo y la igualdad ortogonal del final de §10.1. En [I] (EspBi) tomamos la duración $u=t(2\theta)^{1/\xi}$ con $\xi=(p+1)/(2p)$. Para índices suficientemente avanzados según $\theta$ se usan las escalas $B_u=(2\theta)^\nu H$ y $R_u=2\theta R$, pues $H/\sqrt t\to0$. Por tanto por Abel y (EspBi) el costo $\|S_{n,z}\|_2$ es a lo sumo $C(2\theta)^\nu H$. El prefactor de $\|U\|_2$ en la igualdad ortogonal es al menos $c_D\sqrt{\theta R}$. Resulta
$$
               c_D\sqrt\theta\, H\le C (2\theta)^\nu H+2\|P\|_2 .
$$
Elegimos $\theta$ suficientemente pequeño usando $\nu>1/2$. Este paso pierde su ventaja en el extremo.

Para la segunda cota, suponemos $\|P\|_2\ge c_D H$ y elegimos de nuevo $\theta$ pequeño fijo de modo que $\|S_{n,z}\|_2\le c_D H/4$ y $n\ge1$. Ahora basta una separación condicional de la palabra de longitud $r$ a distancia $n$ del sufijo. Para cada $\epsilon>0$ fijo, existen $\epsilon'>0$ e índice suficiente tales que
$$
 \left\|\mathbb E[\tau_{-n}\psi\mid\mathcal Y_1]-\mathbb E\psi\right\|_2
                      \le\epsilon
 \quad\text{para}\quad
 |\psi(\eta_{1:r})|\le1,\quad 1\le r\le\epsilon'/d .
\tag{SepararPalabra}
$$
Damos la prueba para explicitar la uniformidad y la escala $1/d$. En este rango $r/n\to0$. Fijamos una duración $w=\gamma t$ con $\gamma>0$ pequeño fijo según $\epsilon,\theta$. El tiempo de observación es cero. Las dos versiones de la palabra y del sufijo parten de la misma historia hasta $-w$. En el intervalo posterior dividimos los relojes con la frontera determinista $i=cs-n/2$ a tiempo $s\in[-w,0]$, con $c=v'(\rho)$. Para la versión de la palabra sustituimos los relojes a la derecha por auxiliares independientes y para la del sufijo sustituimos los de la izquierda por otros auxiliares independientes. Los dos futuros así usados son independientes entre sí y de la historia inicial.

Salvo probabilidad $C_q(R_w/n)^q$ coinciden en cada versión los datos requeridos con los verdaderos. En cada ambiente se aplica (TubBi) con tolerancia $n/8$ al destino $r-n$ para la palabra y al destino cero para el sufijo. Para toda altura a la izquierda del primer destino existe también un óptimo a la izquierda de la frontera, por el orden de los predecesores al retroceder con un mismo desempate. Para toda altura a la derecha del segundo existe uno a la derecha por la misma razón. Las alturas iniciales son comunes y la comparación de los candidatos en los dos sentidos conserva la palabra y **todo** el sufijo. Se puede elegir $\gamma$ para que la raíz de esa probabilidad sea arbitrariamente pequeña, ya que $R_w/R\le\gamma^{2/3}$.

En cada producto con una prueba del sufijo de norma dos a lo sumo uno se puede por tanto pasar a las versiones separadas a costo $O_q((R_w/n)^{q/2})$ por Cauchy–Schwarz y la cota puntual sobre la función de la palabra. En las versiones separadas se predice primero la palabra desde la historia inicial. Por [entropia_tandem.md](entropia_tandem.md) §7.1 (CorteBiTiempo), aplicando de nuevo el control del módulo de la diferencia con una copia independiente al inicio y sumando en los sitios, la segunda norma de esta predicción centrada es a lo sumo $C r a_w$. Se tiene $a_w/d\le\gamma^{-1/3}$ por (EscBi). Se elige primero $\gamma$ y después $\epsilon'$ suficientemente pequeño. Esto prueba (SepararPalabra).

Finalmente $\|P^{[r]}\|_4\le C_D H$ uniformemente en $r$ por proyección de $W$ y (EspBi) a duración $t$ con Abel y subdivisión en bloques de largo $\lfloor R\rfloor$. Recortamos $P^{[r]}/H$ a un intervalo fijo grande para que el costo en segunda norma y en media sea pequeño según $c_D$. Aplicamos (SepararPalabra), con $\epsilon$ elegido después del recorte, y usamos el centrado. Para $\epsilon_D$ suficientemente pequeño,
$$
         \|\mathbb E[\tau_{-n}P^{[r]}\mid\mathcal Y_1]\|_2
                  \le c_D H/4,\qquad 0\le r\le\epsilon_D/d.
$$
Por (IterarPronostico), $\|P\|_2\le c_D H/2+\delta_r$. Esto demuestra (PronosticoLejano).

## 11. En el extremo, un pronóstico pequeño fuerza un límite browniano

**Implicación condicional en una sucesión de fallo.** Nos situamos en §10.3 con $p=3$. A lo largo de cualquier subsucesión en que
$$
                       \|P\|_2/H\longrightarrow0,
\tag{PronosticoPequeno}
$$
extraemos, si hace falta, otra subsucesión para que
$$
                     R\|U\|_2^2/H^2\longrightarrow v_*\in(0,\infty)
$$
por (TrasladoEstatico). El parámetro $v_*$ es una varianza sin relación de definición con la velocidad de altura. Definimos $\mathcal B(0)=0$ y, en la malla de toda la recta,
$$
       \mathcal B((j+1)/R)-\mathcal B(j/R)=X_{-j}/H
                      \qquad (j\in\mathbb Z)
$$
con interpolación lineal. Entonces
$$
       \boxed{\qquad
          \mathcal B\ \Longrightarrow\ \sqrt{v_*}\,\mathcal W
              \quad\text{en compactos de la recta},\qquad}
\tag{BrownianoEnFallo}
$$
donde $\mathcal W$ es movimiento browniano bilateral estándar anclado en cero. La ley es la de un único perfil ordinario. El resultado usa (PronosticoPequeno) a **un solo descuento** de la forma de §10.3. La escala de normalización es $H$, con $H/\sqrt R\to\infty$. Por tanto la forma del límite en esta implicación no da por sí sola la escala de (Objetivo).

Junto con §10.4 esto separa dos posibilidades para una subsucesión del fallo. Si $\|P\|_2/H$ permanece separado de cero se cumple (PronosticoLejano) incluso para $p=3$. Si tiende a cero, se obtiene (BrownianoEnFallo). Ambas posibilidades siguen abiertas.

### 11.1. Aproximación por diferencias de martingala

Escribamos $U_i=\tau_i U$ y $P_i=\tau_i P$ en esta sección. Para $a_0\le b_0$ enteros, por $X_i=U_i+P_i-zP_{i-1}$,
$$
 \left\|\sum_{i=a_0}^{b_0}(X_i-U_i)\right\|_2
         \le \big(2+(b_0-a_0)(1-z)\big)\|P\|_2 .
\tag{MartingalaBloque}
$$
En largos $O(R)$ la cota es $o(H)$ bajo (PronosticoPequeno). Los $U_i$ son diferencias de martingala al leer los sitios de derecha a izquierda. En particular el segundo momento de un incremento de $\mathcal B$ sobre un intervalo fijo de largo $b$ converge a $b v_*$, por ortogonalidad y la cota de redondeo $O(1/H)$ en segunda norma.

Para un entero $K\ge2$ fijo dividimos un compacto $[-T,T]$, $T\ge1$ entero fijo, en intervalos $[j/K,(j+1)/K]$. Tomamos $n_j=\lfloor j R/K\rfloor$ y las variables
$$
       Z_j=\frac{\sqrt K}{H}
                   \sum_{b=n_j}^{n_{j+1}-1} X_{-b},
       \qquad
       D_j=\frac{\sqrt K}{H}
                   \sum_{b=n_j}^{n_{j+1}-1} U_{-b}.
$$
Los índices son $-KT\le j<KT$. Para $K$ fijo se tiene $\|D_j-Z_j\|_2=o(1)$, $\mathbb E Z_j^2\to v_*$. Además, para todo $q<\infty$,
$$
          \limsup_{\text{récord}}\max_j\|Z_j\|_q\le C_q
$$
uniformemente en $K$. En efecto en (EspBi) se toma $w=t(2/K)^{3/2}$, con $B_w=(2/K)^{1/2}H$ y $R_w=2R/K$ para el índice suficientemente avanzado según $K$. Se usa ahí $H/\sqrt t\to0$ y que el exponente de fallo es tres. La misma cota vale para el máximo de los módulos de sumas parciales dentro de cada bloque con esa normalización.

### 11.2. Separación de segundos momentos en subintervalos

Afirmamos que para $h=|j-k|\ge3$,
$$
     \limsup_{\text{récord}}
              |\operatorname{Cov}(Z_j^2,Z_k^2)|\le C_T h^{-2/15}.
\tag{CuadradosBloque}
$$
Se usan $T,K$ fijos al pasar al límite, con constante independiente de $K$. Los redondeos no cambian el orden de separación. Para verlo tomamos una duración
$$
          u=\gamma h\, t\, K^{-3/2},\qquad
          R_u/R=(\gamma h)^{2/3}/K,\qquad
          a_u/(H/R)=\sqrt K\,(\gamma h)^{-1/3}
$$
con $\gamma>0$ fijo pequeño según $T$ de modo que $u\le t$ y los tubos siguientes tengan margen. Las fórmulas de escala son válidas para todo índice suficientemente avanzado según $T,K$. Separamos los relojes posteriores a $-u$ por la recta de pendiente espacial $c$ en función del tiempo que al tiempo cero pasa por el punto medio entre los extremos más próximos de los dos intervalos espaciales usados por las sumas. Para cada bloque sustituimos los relojes del lado opuesto por otros independientes, como en §10.4, manteniendo toda la historia inicial. Si se prefiere, se usan como extremos los de los dos intervalos de alturas cuyo incremento da cada suma, añadiendo a cada intervalo de gradientes un sitio a izquierda.

En cada versión hacia cada extremo la banda de radio $h R/(10K)$ queda estrictamente en el lado propio. Por (TubBi), en los sistemas verdaderos y modificados, las dos sumas se conservan salvo probabilidad $O_{q,T}(h^{-q})$ para todo $q$ fijo. En efecto la razón entre la tolerancia y $R_u$ es una constante por $h^{1/3}$ y basta comparar los dos valores óptimos en cada extremo. El costo en la esperanza del producto de cuadrados es de ese mismo tipo por los momentos de §11.1 y Hölder, aumentando el orden inicial. Después del cambio los futuros de las dos variables son condicionalmente independientes dada $\mathcal C_{-u}$.

Para cada bloque probamos
$$
         \limsup_{\text{récord}}
           \|\mathbb E[Z_j^2\mid\mathcal C_{-u}]
                          -\mathbb E Z_j^2\|_2
                 \le C_T h^{-1/15}.
$$
Comparamos con una versión $\widehat Z_j$ que parte de un perfil independiente en $-u$ y usa los mismos relojes posteriores. Es independiente de $\mathcal C_{-u}$. Por el control de la diferencia absoluta en la prueba de (CorteBiTiempo) de [entropia_tandem.md](entropia_tandem.md) §7.1,
$$
       \|Z_j-\widehat Z_j\|_1
           \le C\frac{\sqrt K}{H}\left(1+\frac RK\right) a_u
           \le C_T h^{-1/3}
$$
para el índice suficientemente avanzado. Interpolamos con la sexta norma uniformemente acotada, lo que da una tercera norma $\le C_T h^{-1/15}$, pues $1/3=(1/5)\cdot1+(4/5)\cdot(1/6)$. Por Hölder con exponentes tres y seis, la segunda norma de $Z_j^2-\widehat Z_j^2$ tiene esa misma cota. Se proyecta y se obtiene el resultado. La ley condicional de cada bloque modificado dada la historia inicial es la misma que la original. Por tanto Cauchy–Schwarz en el producto de las dos predicciones centradas prueba (CuadradosBloque).

### 11.3. Variación cuadrática y ley de los incrementos

Fijemos una función real $b$ constante a trozos sobre $[-T,T]$, con un número finito de cortes racionales. Hacemos crecer $K$ por múltiplos de un denominador común, usando $b_j$ para su valor interior en cada celda. En los límites sucesivos, primero sobre el récord a $K$ fijo y luego en $K$, tenemos
$$
 \begin{aligned}
       Q_K&=\frac1K\sum_j b_j^2 D_j^2
             \ \longrightarrow\ q_*:=v_*\int_{-T}^T b(x)^2\,dx
                              &&\text{en primera norma},\\
       &\frac1K\mathbb E\max_j |b_j D_j|^2\longrightarrow0 .
 \end{aligned}
\tag{VariacionBloques}
$$
El significado es que el límite superior de cada error sobre el récord tiende a cero con $K$. Para la primera línea podemos cambiar $D_j$ por $Z_j$ en los cuadrados a costo $o(1)$ en primera norma a $K$ fijo, por (MartingalaBloque) y Cauchy–Schwarz. El segundo momento medio da el límite $q_*$ y la varianza de la suma con $Z_j^2$ tiene límite superior $O_{T,b}(K^{-2/15})$ por (CuadradosBloque), sumando en los desfases y acotando los menores que tres por los cuartos momentos. Para la segunda línea se usa $\mathbb E\max_j |Z_j|^2\le(\sum_j\mathbb E|Z_j|^4)^{1/2}=O_T(\sqrt K)$ y la convergencia en segunda norma de cada diferencia a $K$ fijo. No se usaron cuartos momentos uniformes de las diferencias de martingala normalizadas.

Para deducir el límite gaussiano damos el argumento de productos. Sean $b_jD_j/\sqrt K=L_j$ y, en orden creciente de índices, cortemos la lista justo después del primer índice para el que la suma de los $L_j^2$ ya excede $q_*+1$. Se ponen a cero todos los posteriores, obteniendo $L_j^*$. La decisión de mantener cada índice es medible antes de su propia revelación, de modo que para todo $\theta\in\mathbb R$ el producto
$$
                    \prod_j (1+i\theta L_j^*)
$$
tiene esperanza uno por inducción. Su módulo al cuadrado es a lo sumo $e^{\theta^2(q_*+1)}(1+\theta^2\max_j L_j^2)$, también para productos parciales, acotando aparte el posible exceso final. Así hay integrabilidad uniforme del producto en los límites de (VariacionBloques). La probabilidad de haber cortado tiende a cero. Por el desarrollo de $\log(1+i\theta x)$ alrededor de cero y (VariacionBloques), la diferencia entre ese producto y
$$
               \exp\left(i\theta\sum_j L_j+\theta^2 q_*/2\right)
$$
tiende a cero en probabilidad y por tanto en primera norma. En efecto el resto del desarrollo en la suma es $O_\theta(\max_j|L_j|\,Q_K)$ en el evento de máximo pequeño y ausencia de corte. Concluimos que la función característica de $\sum_j L_j$ tiende a $e^{-\theta^2 q_*/2}$.

En esa suma podemos volver a $Z_j$ por (MartingalaBloque), a $K$ fijo antes de tomar el segundo límite. La combinación de incrementos así obtenida es la misma para todos los refinamientos por los denominadores elegidos, pues se usan los mismos redondeos en los extremos fijos. Al pasar a interpolación lineal los costos en esos extremos tienden también a cero. Esto da las distribuciones conjuntas gaussianas de incrementos en extremos racionales, con las covarianzas afirmadas.

Por último, para cada $\epsilon>0$ el límite superior sobre el récord de la probabilidad de oscilación mayor que $\epsilon$ en algún par a distancia $\le1/K$ en $[-T,T]$ es a lo sumo $C_T\epsilon^{-4}/K$. En efecto bastan las máximas oscilaciones dentro de cada celda o de dos consecutivas, con los redondeos incluidos, por el control de sumas parciales de §11.1 en orden cuatro y una unión sobre $2KT$ celdas. La aproximación por la interpolación en una malla racional fija y luego esta cota al refinar la malla prueban (BrownianoEnFallo), por ejemplo ensayando con funciones acotadas de constante de Lipschitz a lo sumo uno para la norma uniforme.
