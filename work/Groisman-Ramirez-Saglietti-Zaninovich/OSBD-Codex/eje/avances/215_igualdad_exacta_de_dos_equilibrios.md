# Coincidencia exacta de dos equilibrios en un bloque

**14 de diciembre de 2026.** El horizonte aparece incluso si se observa si cambió algún gradiente, sin umbral de masa. La prueba mantiene el tiempo de observación ordinario y usa una consecuencia simultánea del teorema de redes geodésicas.

## 1. El átomo en cero

Sean $\ell,n\to\infty$, $n\le\ell^\nu$, $n$ entero, y $M=\sqrt\ell$, $D=M\sqrt{n/2}$, $r=r(1/\ell)$, $r_\xi=r-2D\xi/n$ de [212]. Trabajamos con el equilibrio ordinario en los mismos relojes y el horizonte $G$ de esa nota. Para índices deterministas $\xi<\eta$ y posiciones $a<b$, definimos
$$
 \begin{split}
   I_n(\xi,\eta;a,b)
       &={\bf1}\{\eta_i^{r_\xi}=\eta_i^{r_\eta}
                    \ \text{para todo }\lfloor na\rfloor<i\le\lfloor nb\rfloor\},\\
   I(\xi,\eta;a,b)
       &={\bf1}\{(G_\eta-G_\xi)(b)=(G_\eta-G_\xi)(a)\}.
 \end{split}
$$
El símbolo $\eta_i$ con subíndice denota siempre el gradiente. Entonces
$$
            \big((F_\xi)_\xi,(I_n)_{{\xi,\eta;a,b}}\big)
                  \ \Longrightarrow\
            \big((G_\xi)_\xi,(I)_{{\xi,\eta;a,b}}\big)             \tag{1}
$$
para listas finitas deterministas de perfiles e indicadores, con la topología uniforme en compactos para cada perfil. Se permite sustituir cualquiera de los parámetros por sucesiones deterministas convergentes, incluso cuando las dos posiciones o los dos índices tienden a coincidir, manteniendo el orden débil y poniendo el indicador límite igual a uno en esos casos.

## 2. Dos geodésicas exteriores

Tomamos primero todos los datos fijos y las desigualdades estrictas. Se escriben $K=(n/2)^{3/2},T=K\ell$ como en [214]. Observamos la salida en tiempo $Ts$ y anclamos en $\lfloor Ks\rfloor$, para $s>0$ fijo. Los sitios de los dos extremos se toman sumando $\lfloor na\rfloor,\lfloor nb\rfloor$ al ancla. Por estacionariedad se conserva exactamente la ley conjunta de §1 en el lado discreto. Usamos [214] para las cuatro trayectorias de los dos perfiles hacia los dos destinos.

En el continuo escribimos $Y_\zeta(s,y)$ para la salida desde $G_\zeta$ y $p_{\zeta,y}$ para su única geodésica hasta $(y,s)$ en esta lista. La ley de los perfiles de salida reanclados es la del horizonte por [BSS, teorema 2.1](https://arxiv.org/pdf/2203.13242#page=7). Se usa $I_s$ para el indicador de coincidencia de incrementos a la salida. Cada origen tiene ley
$$
                 p_{\zeta,y}(0)\ \stackrel{\rm ley}=\
                      y+\zeta s+s^{2/3}\mathcal Z                 \tag{2}
$$
con $\mathcal Z$ el origen hacia $(0,1)$ desde un browniano bilateral anclado de varianza dos independiente del paisaje. En efecto el término determinista $2\zeta x-(x-y)^2/s$ tiene vértice en $y+\zeta s$ y la diferencia de valores respecto de éste es $-(x-y-\zeta s)^2/s$. Al reanclar en el vértice los incrementos brownianos tienen la misma ley y la sección del paisaje corregida por la parábola conserva su ley por traslación e inclinación [166, (1), §4]. Se usa la escala $s^{2/3}$ y la unicidad de [214]. La fórmula es marginal.

En el evento $p_{\xi,b}(0)<p_{\eta,a}(0)$ estas dos curvas se encuentran en el interior por continuidad y $b>a$. Si además $I_s=1$, sus sufijos intercambiados tienen, junto con las entradas y los prefijos respectivos, suma de premios
$$
             Y_\xi(s,b)+Y_\eta(s,a)=Y_\xi(s,a)+Y_\eta(s,b).
$$
Ambas concatenaciones son óptimas en los nuevos problemas, pues ninguna puede sobrepasar su máximo. En particular son geodésicas entre sus propias puntas por aditividad de la acción. Por unicidad, las dos geodésicas exteriores $p_{\xi,a}$ y $p_{\eta,b}$ se encuentran en un tiempo interior.

Ahora se aplica [Dauvergne, *The 27 geodesic networks in the directed landscape*, lema 3.3(2)](https://arxiv.org/pdf/2302.07802#page=25) y [lema 5.1](https://arxiv.org/pdf/2302.07802#page=46). El cierre de los tiempos de contacto interior de dos geodésicas es un intervalo si es no vacío y nunca se reduce a un punto. Los enunciados valen simultáneamente para las geodésicas, con lo que se aplican a los orígenes aleatorios de esta prueba. Por continuidad, en el evento indicado las dos curvas exteriores coinciden en un intervalo $[\alpha s,\beta s]$, para alguna pareja racional $0<\alpha<\beta<1$.

## 3. Prohibición de una discrepancia oculta

En el acoplamiento de [214] las cuatro trayectorias discretas normalizadas convergen en probabilidad a las cuatro geodésicas de §2 en norma uniforme. Para precisar el redondeo, se pueden usar los destinos nominales $(\lfloor Ks\rfloor+\lfloor ny\rfloor-Ks)/n$ en (2) de [214]. Las geodésicas del límite con esos destinos aproximan a las de destino $y$. En efecto en un mismo paisaje y entrada, sobre un compacto de destinos, los orígenes de los maximizadores están acotados casi seguramente por la caída parabólica de [183, (2)] y el crecimiento del browniano con deriva. Las curvas tienen módulo común por [183, (6)] y las sumas en cada partición pasan al límite. Los valores del máximo con entrada también son continuos en el destino por el recorte compacto. Por unicidad para $y$ todo límite de esas curvas es $p_{\zeta,y}$. Esto se aplica en probabilidad aunque los paisajes acoplados cambien, porque su ley conjunta con la entrada es fija. Análogamente las diferencias de alturas de salida ancladas convergen en compactos en ese acoplamiento, por [214, (1)] y la continuidad del límite. Para los perfiles interpolados se evalúa en la malla y se usa el módulo de la salida continua.

El evento $I_n=1,I_s=0$ tiene probabilidad que tiende a cero. El incremento límite de la diferencia es entonces estrictamente positivo por orden. Se puede excluir primero que esté en $(0,\varepsilon]$ con costo que desaparece al hacer $\varepsilon\downarrow0$, y usar convergencia en probabilidad en el resto. Aquí $I_n$ se lee en el corte final trasladado.

En la dirección inversa, si $I_n=0$, cualesquiera dos óptimos discretos exteriores, desde el perfil de índice $\xi$ al destino izquierdo y desde el de índice $\eta$ al derecho, no pueden tocarse. De haber contacto, intercambiando sufijos se acotaría su suma por la de las dos alturas cruzadas. La desigualdad opuesta vale estrictamente cuando $I_n=0$ por la monotonía de los gradientes, pues al menos una unidad de masa separa las dos sumas. También se puede cortar justo antes o después de una marca asignando el pago de un solo lado. En particular esos dos óptimos no cobran ninguna marca común.

Para cada intervalo racional relativo de §2, la probabilidad de que $I_n=0$ y coincidan en ese intervalo las dos curvas límite exteriores tiende a cero. Para verlo fijamos en cada pareja discreta de columnas el desempate boreliano de [213]. Entre los orígenes estacionarios ganadores para cada destino se puede elegir el menor y después usar la cadena fijada para esa pareja. Reescalamos la losa completa a $K'=sK$ avances nominales con tiempo $sT$, $W'=s^{2/3}n$, $S'=s^{1/3}D$. Los orígenes y caminos discretos normalizados son ajustados por la aproximación anterior, también en esas unidades porque $s$ es fijo. Por ello se pueden exigir orígenes y destinos en $[-(K')^2,(K')^2]$ y posiciones transversales acotadas por una constante grande en todo el intervalo, con costo arbitrariamente chico para $n$ grande.

El premio centrado de la segunda trayectoria en el intervalo es $\ge-C S'$ con el mismo sentido de recorte. En efecto su restricción maximiza entre sus propias puntas, que están en un compacto con duración fija positiva, y se aplica [209, (2)] simultáneamente a esas puntas. Los centros se calculan con el avance efectivo. Esta afirmación usa sólo la ley marginal de los relojes.

En los extremos discretos originales, [214, (2)] da error $C n^{-\rho}$ frente a las curvas con puntas redondeadas. Para evitar exigir una tasa en la continuidad al cambiar el destino límite, podemos usar directamente [213, §5] como sigue. Restringimos la entrada de la **primera** trayectoria a la lista determinista de todos los orígenes en $[-(K')^2,(K')^2]$. En el evento de localización no se cambia su elección, con el mismo desempate, pues el ganador elegido está en la lista. La entrada restringida es independiente de la losa. Se toma como segundo camino el tramo de la otra trayectoria, sin restricciones de elección. Si coinciden las geodésicas exteriores en el intervalo fijado, para cada $\zeta>0$ la distancia uniforme de las dos trayectorias es $\le\zeta W'$ allí salvo probabilidad tendiente a cero, por la aproximación en probabilidad de §3. La conclusión final de [213, §5] excluye tal rival sin cobros comunes al tomar primero el límite superior en $n$, después $\zeta\downarrow0$ y al final retirar las restricciones de ajuste. No hay condicionamiento en el éxito de la restricción.

Por una unión finita seguida de agotamiento de la lista de intervalos racionales se concluye que
$$
       \limsup\Pr\{I_n\ne I_s\}
                   \le\Pr\{p_{\xi,b}(0)\ge p_{\eta,a}(0)\}.       \tag{3}
$$
En el agotamiento se usa que la ley límite en el acoplamiento es la misma para cada $n$, inclusive el evento de coincidencia en alguno de esos intervalos. La derecha tiende a cero al enviar $s$ a infinito por (2), porque $(\eta-\xi)s-(b-a)$ crece más rápido que $s^{2/3}$. Para una lista finita se suman las cotas. Para cada $s$ las dos marginales de perfiles reanclados con sus respectivos indicadores tienen las leyes de los dos lados de (1), independientes de la elección de $s$ como leyes. Probando contra funciones acotadas Lipschitz, primero con $s$ fijo y luego haciéndolo crecer, resulta (1) para datos fijos. Esta prueba no da una potencia en (3).

## 4. Parámetros variables

Sea $\Delta=\eta-\xi>0$. Por [BSS, definición D.1 y (D.1)](https://arxiv.org/pdf/2203.13242#page=63), como proceso en $x$,
$$
    (G_\eta-G_\xi)(x)\ \stackrel{\rm ley}=\
            2(M_\Delta(x)-M_\Delta(0)),\qquad
    M_\Delta(x)=\sup_{z\le x}\{B(z)+\Delta z\},                  \tag{4}
$$
con $B$ browniano bilateral estándar. En efecto se resta el primer perfil a la transformación de dos brownianos independientes de varianza dos y derivas $2\xi,2\eta$. El exceso del máximo pasado sobre el valor presente en $a$ es independiente de los incrementos futuros y exponencial de tasa $2\Delta$. Esto se obtiene para el supremo en tiempo positivo de un browniano de deriva $-\Delta$ por el martingala exponencial de parámetro $2\Delta$ parado al golpear un nivel positivo o uno negativo, enviando el segundo a $-\infty$. Por escala browniana,
$$
       \mathbb E I(\xi,\eta;a,b)=S_*(\Delta^2(b-a)),\qquad
        S_*(x)=\mathbb E \exp\{-2\sup_{0\le z\le x}(B(z)+z)\}.    \tag{5}
$$
La función es continua en $[0,\infty)$ y $S_*(0)=1$.

En el modelo discreto el indicador sólo puede disminuir al ampliar el intervalo espacial o el de índices. Ésta es la razón para usar el acoplamiento ordenado de las pendientes. Para parámetros convergentes se rodean los dos intervalos límite por ampliaciones y reducciones deterministas de radio $\epsilon$. En caso de degeneración se usa como indicador superior la constante uno. Por (1) a datos fijos y (5), la probabilidad límite superior de que difieran los dos indicadores extremos tiende a cero con $\epsilon$. Se concluye por encaje, incluyendo los casos degenerados. Para los perfiles se usa también el orden. En cualquier compacto $[-A,A]$, la distancia uniforme de $F_\xi,F_{\xi'}$ está acotada por el módulo de la diferencia de sus incrementos de $-A$ a $A$, cuya esperanza es $4A|\xi-\xi'|$ por la interpolación y la media exacta. Esto justifica (1) en todo el alcance afirmado.

## 5. Dependencias

Se ha seguido y adaptado el argumento de los caps. 32 §4 y 33 §§2–4 del tomo II a densidad fija, `../avances/objetivo_2/manuscrito_paisaje.md`, `08402d919997f285`, con los dos dictámenes de `../avances/objetivo_2/paisaje/revision.md`, `fd6cfdfdbc8191df`, §5 y el control global de §14, favorables en la consulta del 14 de diciembre. Se conservaron el intercambio interior y el argumento de redes para el límite, verificando las referencias primarias y la normalización. Las partes discretas que en la fuente requieren (CU) uniforme en un compacto interior, (IB), (Origen) y (SinParCercano) se reemplazan aquí por [211]–[214] y (2). Estas pruebas no usan la coincidencia exacta. La aproximación continua de los perfiles por sí sola sólo justifica una de las dos exclusiones del §3. Todos los límites de esta nota se toman sobre secuencias con $n\le\ell^\nu$ para grado fijo, sin pasar por un límite a $c$ fijo.
