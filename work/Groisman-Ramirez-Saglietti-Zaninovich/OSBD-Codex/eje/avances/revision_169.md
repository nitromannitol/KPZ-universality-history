# Revisión independiente de [169] · Incrementos en tiempo y filas

**Dictamen favorable a (1)–(3) en la versión corregida.** Revisé [169](169_incrementos_en_tiempo_fisico_y_en_filas.md), SHA-256 5eabf09bda52ef0fb5c5a7510dd8195020e35e470b0d6be6759e185a23dc6e8c, usando [167, (1)](167_desviaciones_logaritmicas_simultaneas.md) y [168, (1)–(4)](168_tangentes_y_cortes_a_escala_logaritmica.md). Encontré una afirmación falsa en §2 de la versión d4720671f6ff9d85. Confirmé que la nueva redacción la corrige y que los exponentes y el alcance de los enunciados se conservan.

## 1. El corte después de la fila de cruce

En la versión anterior se fijaba el corte tras $p$ en $v$ cuando $0<p<m$. La última fila visitada hasta $v$ puede seguir dando marcas después de $v$.

Esto sucede con probabilidad que no tiende a cero incluso a puntas deterministas. Tomemos dos filas, $u=0$, $v=h=\ell$ y el óptimo de visitas hasta $2\ell$. Sean $N_i(t)$ los conteos desde cero y $S=N_1-N_2$. Consideremos
$$
  \sup_{0\le t\le\ell}|S(t)|\le3\sqrt\ell,\qquad
                S(3\ell/2)-S(\ell)>7\sqrt\ell .
$$
El primer suceso tiene probabilidad al menos $1-2/9$ por la desigualdad maximal de la martingala y el segundo, independiente, tiene probabilidad de límite positivo por el límite normal. Exigir alguna marca de la fila 1 antes de $\ell$ y de la fila 2 después de $3\ell/2$ cuesta probabilidad evanescente. El corte en $3\ell/2$ permite un peso mayor que $N_2(2\ell)+4\sqrt\ell$. Con corte en $t\le\ell$ se tiene a lo sumo $N_2(2\ell)+3\sqrt\ell+1$, contando incluso una marca de la segunda fila en el corte. Todo óptimo debe recoger marcas de la primera fila después de $v$, y recoge también las anteriores a $v$ por optimalidad. Por tanto $p=1$ y el corte antiguo no es admisible.

La nueva versión usa el máximo entre $v$ y la última marca recogida en $p$ en toda la cadena. Por orden, toda marca recogida en una fila mayor es posterior a esa última marca, y por la definición de $p$ también es posterior a $v$. Se conserva el óptimo y las $m-p$ filas siguientes caben en duración $\le h$. La parte de $p$ después de $v$ entra en la cuenta del sufijo. Para $p=m$ basta esa fila. Si $p=0$ se puede elegir el primer corte al menos en $v$, tomando la última marca de la primera fila si se usó y $v$ si se omitió, salvo que $m=1$ donde no hace falta cortar. Los tramos vacíos del libre admiten cortes repetidos. Para el browniano la aditividad divide la fila que contiene $v$ aun si varios cortes coinciden.

## 2. La inversión y las escalas microscópicas

En las visitas, el prefijo hasta $v$ incluido ocupa exactamente las primeras $p$ filas si $p>0$. Tras invertir el orden de filas y enviar el tiempo a su opuesto, es una cadena de visitas en las últimas $p$ filas de la banda invertida entre $-v$ y $-u$. El orden de la lista de marcas se invierte también. Por [61, (1)](61_bordes_logaritmicos.md) con las mismas puntas nominales para el intervalo interior abierto y el exterior cerrado, su peso es a lo sumo
$$
 \max_{0\le d\le m}K_{\rm inv}[d]([-v,-u])
   \le K_{\rm inv}[m]((-v,-u))+C_A\Lambda
   \le D_m(u,v)+C_A\Lambda.
$$
Esto incluye $p=0$ y cortes en marcas. Sólo se requiere comparabilidad de la duración por fila en la banda entera. El libre de Poisson permite omisiones, y en el browniano se completa el prefijo con tiempos nulos.

En [168, (4)] se toma el óptimo largo con déficit cero y los cortes recién justificados. De $cL\le C_A(\Lambda+\Lambda^{1/3}L^{2/3})$ se obtiene $L\le C'_A\Lambda$ dividiendo por $\Lambda$ y comparando para $L/\Lambda$ grande. Sumando la fila de cruce se puede elegir un número determinista $r\asymp_A\Lambda$ de últimas filas que cubra el sufijo para todos los casos. Si $r>m$ se extiende la banda hacia atrás. Se admite una ampliación fija del grado de ventana para todas estas filas y para las puntas auxiliares posteriores.

Para Poisson, con $y=C_{A'}\Lambda^{2/3}$, el exponente $\min(y^{3/2},yr^{1/3})$ de [113, (1)](113_colas_de_charlier_por_el_semigrupo.md) supera un múltiplo arbitrario de $\Lambda$ al elegir $C_{A'}$ grande. Se redondea hacia afuera y se aumenta hasta duración entera al menos $r$. Para $h<r$ esto cuesta $O_A(\Lambda)$, y para $h\ge r$ el exceso sobre $h$ es $O_A(\Lambda+\sqrt{h\Lambda})$. En la referencia, la cota a puntas enteras de [168, §2] y la prolongación exterior cuestan además $O_A(1+\sqrt r+\sqrt\Lambda+\Lambda^{2/3}r^{-1/6})=O_A(\sqrt\Lambda)$. Así se conserva el error requerido incluso si $h$ es arbitrariamente pequeño.

Para el signo inferior las marcas nuevas de la última fila se toman en $(v,v+h]$, sin repetir la de $v$. El redondeo interior de una cuenta puede ser vacío para $h<2$, donde basta la no negatividad. La oscilación browniana en intervalos de hasta dos unidades cuesta $O_A(\sqrt\Lambda)$ simultáneamente. El cambio de deriva se absorbe por $h/\sqrt\ell\le\sqrt{h\Lambda}$. Los eventos de filas, bandas y tiempos enteros se imponen antes de elegir la trayectoria, $v$ o $h$. En particular no se aplica una ley de incrementos independientes a una punta seleccionada.

## 3. Incrementos mayores y dos extremos

Para $h>\ell\Lambda$, $r=\lceil C_0(h/\ell)^{3/2}\Lambda^{-1/2}\rceil$ satisface $r\ge C_0\Lambda$ y $\sqrt\ell\,r^{1/3}\Lambda^{2/3}\lesssim_{C_0}\sqrt{h\Lambda}$. Si $r\ge m$ sólo se aplica [167] a $m$. La pérdida de tangente en [64, (2)](64_curvatura_de_la_forma.md) es $O(h^2/(m\ell^{3/2})+1)$ con precisión mayor que $\nu+1$. Si $r<m$, al retener el prefijo de un óptimo hacia $v_i$, las dos últimas duraciones difieren de $r\theta_i$ en $O_A(\ell\Lambda^{1/3}r^{2/3})$. La desviación relativa es $O_A(C_0^{-1/3})$, de modo que cabe usar [168, (1)–(2)] con comparabilidades previamente ampliadas. El defecto cuadrático cuesta $O_A(\sqrt\ell\,r^{1/3}\Lambda^{2/3})$. La nueva cola es viable aun cuando $v_j<v_i$. Se invierte el papel de los óptimos para la otra desigualdad.

Para cambiar el apoyo se usa [64, (1)] con precisión $\nu+2$. El término residual $H\ell^{-\nu-3/2}$ es $O(1+H^2/(m\ell^{3/2}))$ por $m\le\ell^\nu$. La inversión en las leyes puras conserva la duración y los incrementos, con $-B(-t)$ en la referencia. Al mover una punta por vez con $H\le cm\ell/2$ se conserva la comparabilidad. En el rango complementario y $m\ge\Lambda$, $H^2/(m\ell^{3/2})\gtrsim m\sqrt\ell$ absorbe la desviación de [167]. Para $m<\Lambda$ sirve la banda ampliada de §2 para la cota superior. Para la inferior se usa la primera fila y, en las visitas, [44, (4a)](44_base_de_la_induccion.md), pues $m^2\Lambda/\sqrt{V\Lambda}=O(\Lambda^2/\sqrt\ell)=o(1)$. Esto cubre también intervalos disjuntos.

## 4. Filas añadidas y OSBD

Para $\lambda=\theta$ la concatenación inferior usa filas disjuntas y la cota superior directa de [167] basta si $q\ge m$ o $m\le C_1\Lambda$. En el resto $H_0/(m\theta)\le C_A(C_1^{-1}+C_1^{-1/3})$ por [168, (4)], de modo que se puede aplicar (1) al prefijo. En la cola se usa la tangente superior de [168, (1)] para cualquier duración. Los dos términos lineales son $b_D(\theta)(v'-v)$ y su opuesto. Se tiene
$$
 \frac{H_0^2}{m\ell^{3/2}}
   \le C_A\sqrt\ell\,\frac{\Lambda^2+\Lambda^{2/3}q^{4/3}}m
   \le C'_A\sqrt\ell\,(\Lambda+\Lambda^{2/3}q^{1/3}).
$$
La raíz $\sqrt{H_0\Lambda}$ da el mismo límite. Para $\lambda$ general la pendiente larga es una media convexa de $\theta,\lambda$. La corrección determinista y el costo cuadrático de (1) caben en $C_A\sqrt\ell(1+qe^2)$, $e=|\lambda/\theta-1|$. El producto $\sqrt{\Lambda qe}$ tiene exactamente los exponentes de la interpolación final de [169]. El punto auxiliar $v+q\theta$ cabe en una ventana de grado fijo ampliada.

Para OSBD primero se compara cada altura con las visitas completas en su propio intervalo nominal por [61, (1)], con un intervalo exterior cerrado y otro interior abierto que cubran las perturbaciones en el sentido de [167, §4]. Esto permite perfiles y perturbaciones diferentes incluso con $H=0$. Se invierten únicamente las leyes puras. No se exige que una cadena física desde el plano visite todas las filas ni que el perfil invertido tenga la misma dinámica. Con esta lectura no quedan objeciones.
