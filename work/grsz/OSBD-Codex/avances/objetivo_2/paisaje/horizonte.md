# Varios equilibrios y la ley de la primera discrepancia

En este archivo se deducen resultados de (Paisaje) y (IB) bajo (CU), en dirección $c=v'(\rho)$, localmente uniformes para $\rho\in K\Subset I$. El paso a una igualdad *exacta* necesita (SinParCercano) y una propiedad de los solapamientos del paisaje. La convergencia de las alturas por sí sola podría dejar discrepancias de masa microscópica en las zonas de coincidencia.

## 1. El horizonte estacionario

Usamos los equilibrios ordinarios simultáneos de [A, §3.2](../../../notas/A/OSBD_integrabilidad_bulk.md), con los mismos relojes, anclando cada perfil en cero en el instante de observación. Para una lista fija $\xi_1<\cdots<\xi_k$ consideramos las pendientes
$$
 \rho_\xi=\rho-\frac{2\sigma\,\xi}{\tau T^{1/3}},
 \qquad
 F^T_\xi\!\left(\frac{i}{\tau T^{2/3}}\right)
    =\frac{h_i^{\rho_\xi}(0)-h_0^{\rho_\xi}(0)+\rho i}
                 {\sigma T^{1/3}},
$$
con las unidades de [OSBD](osbd.md). El orden de $\xi$ es el opuesto al de las pendientes. Entonces
$$
      (F^T_{\xi_1},\ldots,F^T_{\xi_k})
             \Longrightarrow (G_{\xi_1},\ldots,G_{\xi_k})
                \quad\text{en } C_{\rm loc}(\mathbb R)^k ,
 \tag{Horizonte}
$$
donde $G$ es el horizonte estacionario de [Busani, Seppäläinen y Sorensen, en adelante BSS, §2.4 y definición D.1](https://arxiv.org/pdf/2203.13242). La convergencia incluye las evoluciones a tiempos positivos por los mismos relojes hacia las del paisaje dirigido común e independiente de la lista inicial, en el sentido de [consecuencias §2](consecuencias.md).

En efecto, por (IB) hay ajuste conjunto y cada marginal límite es un browniano bilateral de varianza 2 con deriva $2\xi$. La envolvente (Lineal) se verifica con mayor constante para esa lista por (EspP). El equilibrio conjunto es estacionario en tiempo y en espacio, y la lista inicial es independiente de los relojes futuros. Así, al evolucionar por cualquier tiempo fijo $t>0$ en la escala del paisaje y volver a anclar en la fila $\lfloor cTt\rfloor$, se recupera en ley la lista inicial, salvo el redondeo de a lo sumo una fila en los argumentos. La diferencia desaparece en compactos por ajuste o por los momentos locales a orden alto. Por (Perfiles) toda ley subsecuencial de la lista es invariante para la evolución común del punto fijo KPZ seguida de reanclaje. Sus perfiles tienen a ambos infinitos pendiente asintótica $2\xi$, luego verifican (2.4) de BSS. Por la parte de atracción de su teorema 2.1, al evolucionar esa lista y una de horizonte estacionario en el mismo paisaje independiente, tras reanclar coinciden en cualquier compacto con probabilidad tendiente a uno al crecer el tiempo. Ambas listas conservan sus leyes, por lo que las leyes son iguales. Esto prueba (Horizonte).

La afirmación admite $\xi_i^T\to\xi_i$ con límites distintos por el mismo argumento. Si algunos límites coinciden, la diferencia en norma uniforme sobre un compacto de dos perfiles de esos índices tiene primera norma que tiende a cero por orden de los gradientes. En efecto, se acota por la diferencia de incrementos sobre todo el compacto ampliado para incluir el ancla, cuya esperanza es el doble de la distancia de índices por la longitud, salvo redondeo. No hace falta aquí una topología de Skorokhod en $\xi$.

## 2. Un óptimo hasta un destino desde un perfil de equilibrio

Fijemos una duración reescalada $S>0$, con tiempo físico $ST$, y destinos de coordenadas transversales fijas $y$ en el corte $S$. Desde el perfil inicial $F^T_\xi$, se elige el camino inferior que da el máximo para cada destino. Las curvas, en coordenadas $(i-cTu)/(\tau T^{2/3})$, $0\le u\le S$, convergen junto con la lista del §1 y el ambiente futuro a las curvas maximizadoras desde $G_\xi$ hasta esos destinos. Esto vale para cualquier lista finita determinista de índices y destinos, incluidos destinos deterministas que convergen a los indicados, por continuidad de la evaluación en compactos.

Para verificarlo, el recorte (Libre) y el test en cero de [consecuencias §2](consecuencias.md) localizan los puntos de partida y dan ajuste inferior de los premios de cada trayectoria **sin** la entrada, ya que ésta es ajustada en compactos. La prueba de ajuste y de las identidades en particiones de (Geodesica) se aplica sin cambiar, ahora con el valor inicial sumado una sola vez. En cualquier límite se obtiene una geodésica que maximiza desde el perfil dado. Es casi seguramente única para cada una de las consultas. En efecto, en el corte inicial y en cada corte racional intermedio, el perfil de esa pendiente reanclado es de ley browniana con deriva e independiente del paisaje posterior. El punto maximizador en ese corte es único por el argumento de dos intervalos con un incremento gaussiano independiente en el hueco de [consecuencias §3](consecuencias.md). Toda curva óptima debe pasar por esos puntos por composición. La continuidad fija la curva completa. Este razonamiento evita exigir unicidad entre todos los posibles pares de puntos aleatorios del paisaje.

El origen de esa curva en el corte cero tiene ley
$$
                y+\xi S+S^{2/3}\mathcal Z ,
 \tag{Origen}
$$
donde $\mathcal Z$ es el maximizador de (BR) de [consecuencias](consecuencias.md). Se completa el cuadrado en $2\xi x-(x-y)^2/S$ y se aplican cizalla, traslación y escala al campo corregido y al browniano reanclado. Sólo se afirma la ley marginal de cada origen.

## 3. Recuperar el átomo de coincidencia

Para $\xi<\eta$ y $a<b$ definimos el evento
$$
 E^T=\{F^T_\eta(b_T)-F^T_\eta(a_T)
               =F^T_\xi(b_T)-F^T_\xi(a_T)\},
$$
donde $a_T,b_T$ son puntos deterministas de la malla convergentes a $a,b$. Por orden de los gradientes es la igualdad de todos los gradientes entre los dos sitios. El resultado es la convergencia conjunta
$$
            (F^T,\mathbf1_{E^T})\Longrightarrow
               (G,\mathbf1_{\{(G_\eta-G_\xi)(b)=(G_\eta-G_\xi)(a)\}})
 \tag{Atomo}
$$
para las listas del §1, incluyendo simultáneamente cualquier cantidad finita de tales indicadores con separaciones límite positivas en ambos parámetros.

**Traslado al corte final.** Llevamos la observación al corte de duración $S$ de §2, reanclando en la fila $\lfloor cTS\rfloor$. Las filas finales para $a_T,b_T$ se obtienen sumando ese mismo entero, de modo que el evento conserva exactamente su ley conjunta con los perfiles. Escribimos $h_\xi,h_\eta$ para las dos salidas continuas sin reanclar a tiempo $S$, y $D=h_\eta-h_\xi$, no decreciente por orden en el modelo y paso al límite. Podemos tomar un límite conjunto incluyendo las curvas de §2 y el indicador, que denotaremos $I$. Se cumple
$$
                       I=1\quad\Longrightarrow\quad D(b)=D(a)
$$
por continuidad de la evaluación, pues la igualdad se conserva al reescalar. El punto es excluir $I=0$ en ese átomo.

**Cruce interior.** Sea $p_{\xi,y}$ la geodésica desde $G_\xi$ hasta $y$ en tiempo $S$. Si
$$
                        p_{\xi,b}(0)<p_{\eta,a}(0),
 \tag{OrdenInicial}
$$
las dos curvas se encuentran en algún tiempo interior por sus valores finales $b>a$. Al intercambiar sus colas en ese punto se obtiene una candidata de índice $\xi$ hasta $a$ y otra de índice $\eta$ hasta $b$. La suma de sus premios con entradas es $h_\xi(b)+h_\eta(a)$. En efecto se usan los valores del núcleo a ambos lados del encuentro, y la aditividad en las dos geodésicas originales. Si $D(a)=D(b)$ esa suma vale $h_\xi(a)+h_\eta(b)$, la suma de los dos máximos nuevos. Ambas concatenaciones son entonces óptimas. La igualdad en el corte garantiza que son geodésicas por composición y por optimalidad de los trozos. Por unicidad en §2, son $p_{\xi,a}$ y $p_{\eta,b}$. En particular **estas dos curvas exteriores se encuentran** en un punto interior.

Por [Dauvergne, *The 27 geodesic networks in the directed landscape*, lemas 3.3(2) y 5.1](https://arxiv.org/pdf/2302.07802), casi seguramente para todas las geodésicas el cierre de los tiempos interiores comunes de coincidencia es un intervalo cuando no es vacío y no puede ser un solo punto. Por continuidad en nuestro caso las curvas exteriores coinciden en un intervalo cerrado $[\alpha S,\beta S]$ con $0<\alpha<\beta<1$ racionales elegibles en una lista numerable. Se usa el resultado simultáneo para todas las geodésicas, ya que sus orígenes son aleatorios.

**El paso a la igualdad discreta.** Si las dos trayectorias exteriores discretas coinciden en un sitio en algún corte, al intercambiar colas se tiene
$$
 h^T_\xi(a_T)+h^T_\eta(b_T)
        \le h^T_\xi(b_T)+h^T_\eta(a_T)
$$
con $h^T$ las salidas en las filas indicadas. La desigualdad inversa vale por orden, luego hay igualdad exacta. En una marca se puede cortar justo antes o justo después, con el cobro en un solo tramo. Por tanto, si el indicador discreto es cero, las trayectorias exteriores son disjuntas en posiciones durante todo el tramo, y permanecen ordenadas porque los saltos son unitarios en una misma fila por marca.

Fijemos una de las parejas $\alpha,\beta$. Para cualquier $\varepsilon>0$, al costo de $\varepsilon$ en probabilidad, se pueden restringir los dos orígenes discretos a una ventana de radio $C(ST)^{2/3}$ y exigir que el premio centrado efectivo del segundo camino en el subintervalo sea al menos $-C(ST)^{1/3}$. Esto sale del recorte y del ajuste de §2, y de (Trayecto) en los dos complementos. La primera trayectoria seleccionada sigue siendo el óptimo inferior cuando se restringe su entrada a esa ventana, en el evento de que su origen pertenezca a ella. La entrada restringida está fijada antes de usar los relojes de la losa. No se condiciona en el éxito del recorte. Así (SinParCercano) de [estabilidad §1](../estabilidad.md), con duración $ST$ y la primera entrada restringida, excluye en el orden $T\to\infty$ y luego $r\downarrow0$ que, siendo el indicador cero, las dos trayectorias estén a distancia uniforme menor que $r$ en coordenadas reescaladas en todo $[\alpha S,\beta S]$, salvo el costo $\varepsilon$. El factor entre las dos unidades de distancia es $\tau/S^{2/3}$, acotado para $S$ fijo. El segundo camino puede ser cualquiera en esa exclusión.

Al pasar al límite conjunto se usa el abierto donde el indicador es cero y la distancia de las curvas es menor que $r$ en el intervalo, absorbiendo la diferencia con las interpolaciones mediante $2r$ en la cota anterior. Al hacer $r\downarrow0$ y $\varepsilon\downarrow0$ se obtiene
$$
 \mathbb P\{I=0,\ p_{\xi,a}=p_{\eta,b}\text{ en }[\alpha S,\beta S]\}=0 .
$$
Se toma la unión numerable. Por tanto $\mathbb P(I=0,D(a)=D(b))$ está acotada por la probabilidad de fallo de (OrdenInicial). Por (Origen), ésta tiende a cero cuando $S\to\infty$, pues la separación de las dos medias de localización es $(\eta-\xi)S-(b-a)$ y la escala de los errores es $S^{2/3}$. No se necesita independencia de los orígenes. La ley límite conjunta de los perfiles finales reanclados y del indicador se puede fijar primero a lo largo de una subsucesión inicial y, para cada $S$ fijo, extenderla a una ley con caminos por otra extracción. Por estacionariedad aquella ley es siempre la misma. Se puede entonces hacer $S\to\infty$ en la cota para esa ley. Así se obtiene (Atomo), también para listas finitas por unión.

## 4. El conjunto de sitios y la distribución de espera

En el acoplamiento ordinario de $\rho,\rho+\delta$ a tiempo fijo, sea
$$
    N=\frac{2\chi(\rho)}{\delta^2},\qquad
    \mathcal D_\delta=\{i/N:\eta_i^{\rho+\delta}>\eta_i^\rho\},
             \qquad J_\delta=\inf\{i\ge1:i/N\in\mathcal D_\delta\}.
$$
Tomamos $T^{1/3}=2\sigma/(\tau\delta)$ en §1. Entonces $\tau T^{2/3}=N$, $\rho_{-1}=\rho+\delta$, $\rho_0=\rho$. La diferencia $F^T_0-F^T_{-1}$ tiene incrementos no negativos y sus incrementos de malla son exactamente las masas de discrepancia divididas por $\sigma T^{1/3}$. Por [BSS, definición D.1 y (D.1)](https://arxiv.org/pdf/2203.13242), el proceso límite de esa diferencia tiene ley
$$
      M(x)-M(0),\qquad M(x)=\sup_{z\le x}\{2W(z)+2z\},
$$
con $W$ un browniano bilateral estándar. En efecto en la definición de la pareja se restan dos brownianos independientes de varianza 2 y derivas 0 y $-2$.

La medida que da masa $(\eta_i^{\rho+\delta}-\eta_i^\rho)/(\sigma T^{1/3})$ en $i/N$ converge vagamente en ley a $dM$, y **conjuntamente**
$$
                    \mathcal D_\delta\Longrightarrow\operatorname{supp}(dM)
 \tag{Soporte}
$$
en la topología de cerrados de Fell, localmente. Para verlo, se usan (Horizonte) y (Atomo) para todos los intervalos racionales redondeados a la malla tomando sus dos pisos. Se pasa a una realización de convergencia casi segura del perfil y de esos indicadores, válida por el producto numerable de espacios polacos y la identificación de cada proyección finita. Los incrementos dan la convergencia de las medidas porque $M$ es continuo. Todo entorno de un punto del soporte contiene un intervalo racional con incremento positivo y por tanto un sitio para todo índice grande. Inversamente, un punto fuera del soporte pertenece al interior de un intervalo racional de incremento nulo que, por (Atomo), queda sin sitios en su interior recortado por un margen fijo arbitrario, eventualmente. Esto excluye todos los límites de sitios en el complemento y demuestra (Soporte).

Como consecuencia, para $x>0$,
$$
     \mathbb P(J_\delta>\lfloor Nx\rfloor)
           \longrightarrow S(x)=\mathbb P(M(x)=M(0))
                =\mathbb E\exp\left(-2\sup_{0\le z\le x}(W(z)+z)\right).
 \tag{Espera}
$$
La primera igualdad límite se obtiene directamente de (Atomo). Para la última, $M(0)/2$ es el supremo de un browniano con deriva $-1$ en el semieje positivo e independiente del futuro, de ley exponencial de tasa 2 por el martingala exponencial parado en un nivel superior y otro inferior, haciendo después tender el inferior a $-\infty$.

Equivalentemente,
$$
 \boxed{\displaystyle
     \frac{\delta^2 J_\delta}{2\chi(\rho)}\Longrightarrow J_*,
         \qquad
     \mathbb E e^{-sJ_*}=\frac{2}{1+\sqrt{1+2s}},\qquad s\ge0 .}
 \tag{Primera}
$$
En efecto $J_*$ es el tiempo en que el browniano estándar con deriva uno alcanza ese nivel exponencial independiente. Para un nivel fijo $a>0$ la transformada es $\exp[-a(\sqrt{1+2s}-1)]$ por parada del martingala exponencial (detener también en tiempo determinista y usar que el tiempo de llegada es finito casi seguramente). Al integrar en $a$ se obtiene (Primera). Si $\Phi,\phi$ son función de distribución y densidad normal estándar,
$$
              S(x)=2(1+x)\Phi(-\sqrt x)-2\sqrt x\,\phi(\sqrt x).
 \tag{Cola}
$$
Por reflexión, la probabilidad de que el máximo de $W(z)+z$ hasta $x$ no supere $a\ge0$ es $\Phi((a-x)/\sqrt x)-e^{2a}\Phi((-a-x)/\sqrt x)$. Se deduce, por ejemplo, inclinando el browniano sin deriva por $\exp(W(x)-x/2)$ y reflejando en el primer cruce de $a$. Integrar contra $2e^{-2a}da$ da respectivamente $2\Phi(-\sqrt x)$ y $2\sqrt x[\phi(\sqrt x)-\sqrt x\Phi(-\sqrt x)]$. Esto prueba (Cola).

Por la cota exponencial uniforme del [Objetivo 1](../../prueba_objetivo.md), hay convergencia de todos los momentos positivos y uniformidad en el umbral en (Espera) por continuidad. En especial
$$
     \delta^2\mathbb E J_\delta=\chi(\rho)+o_K(1),\qquad
     \delta^4\operatorname{Var}J_\delta=3\chi(\rho)^2+o_K(1).
$$
Se usó $\mathbb E J_*=1/2$ y $\mathbb E J_*^2=1$, por la transformada. Las probabilidades de (Espera) son ordinarias, desde un sitio fijo.

## 5. Ley de Palm por sitio ocupado

Ponemos $p_\delta=\mathbb P(0\in\mathcal D_\delta)>0$. Es positivo por la media $\delta$ del gradiente de discrepancia. Bajo $\mathbb P^\circ$, la ley condicionada en que el origen sea un sitio ocupado, sea $G_\delta$ la distancia entera al sitio ocupado siguiente. Se trata de Palm por sitio, sin ponderar por la masa. El tamaño de la brecha que contiene al sitio de observación ordinario, asignando el extremo izquierdo a cada brecha, tiene la ley de $G_\delta$ sesgada por longitud. En particular
$$
 p_\delta\mathbb E^\circ G_\delta=1,\qquad
 \mathbb P(J_\delta>m)=p_\delta\mathbb E^\circ (G_\delta-m)_+,\quad m\in\mathbb Z_{\ge0}.
$$
Esto se ve sumando por las posibles distancias del último sitio ocupado a la izquierda, incluyéndose a sí mismo. La cota del Objetivo 1 y estacionariedad descartan el semieje vacío en cualquiera de los sentidos. Condicionada en la longitud ordinaria $l$, la distancia al extremo derecho desde el sitio de observación es uniforme en $\{1,\ldots,l\}$.

Definimos la probabilidad sesgada $Q_\delta$ mediante $dQ_\delta=p_\delta G_\delta\,d\mathbb P^\circ$. Entonces
$$
      G_\delta/N\ \Longrightarrow\ Z^2\quad\text{bajo }Q_\delta,\qquad
                     Z\sim\mathcal N(0,1).
 \tag{Brecha}
$$
Convergen asimismo todos los momentos positivos. En efecto, para $x\ge0$ ponemos $S_\delta(x)=p_\delta\mathbb E^\circ(G_\delta-Nx)_+$. Es la interpolación lineal de las probabilidades anteriores. Converge a $S$, convexa y suave en $x>0$. Por las dos secantes a distancia $h$ y pasando primero al límite y luego $h\downarrow0$,
$$
        N p_\delta\mathbb P^\circ(G_\delta>Nx)=-S'_{\delta,+}(x)
                           \longrightarrow -S'(x).
$$
En particular, para cada $x>0$,
$$
 Q_\delta(G_\delta>Nx)=S_\delta(x)-x S'_{\delta,+}(x)
                   \longrightarrow S(x)-xS'(x)=2\Phi(-\sqrt x).
$$
Para $x$ grande, $Q_\delta(G_\delta>Nx)\le2S_\delta(x/2)$ tiene cola exponencial uniforme. Esto prueba (Brecha). La ley límite conjunta de la longitud ordinaria dividida por $N$ y la posición fraccional en esa brecha es entonces $(Z^2,U)$ con $U$ uniforme independiente en $[0,1]$, pues la longitud sin normalizar diverge en probabilidad. En particular, para $m\ge1$,
$$
       \frac{\mathbb E^\circ G_\delta^m}
            {N^{m-1}\mathbb E^\circ G_\delta}
                   \longrightarrow\mathbb E|Z|^{2m-2}.
$$
Todas estas convergencias son locales uniformes en la pendiente. No presuponen que las distancias sucesivas sean independientes ni se extienden por definición a Palm por evento temporal.

En cambio, sin el sesgo de longitud, $G_\delta/N\to0$ en todas las normas de momento de orden positivo bajo Palm por sitio. En efecto $\liminf Np_\delta\ge-S'(x)$ para todo $x>0$ y $-S'(x)=2\phi(\sqrt x)/\sqrt x-2\Phi(-\sqrt x)$ diverge cuando $x\downarrow0$. Por la última fórmula los momentos de orden $\ge1$ sin sesgo tienden a cero y luego también los menores. Como control de normalización, la ley ordinaria de $J_*$ coincide con $UZ^2$, pues $\int_0^1(1+2su)^{-1/2}\,du=2/(1+\sqrt{1+2s})$.
