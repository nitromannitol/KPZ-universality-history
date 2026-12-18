# Comparación antes del límite · I. Equilibrio aproximado y tubos

El objetivo de esta serie es comprobar la estabilidad del argumento de [70](../prueba/70_interfaces.md) a [72](../prueba/72_transicion.md) cuando una de las dos leyes es OSBD todavía discreto. Trabajamos con una entrada exactamente browniana independiente del futuro. Su salida a tiempo finito no tiene por qué tener incrementos exactamente brownianos. Se usará [la versión con tasas del perfil ordinario](potencia.md), en las formas JP8, JQ1 y JQ3, y la geometría de [60](../prueba/60_compacidad.md) y [61](../prueba/61_conversion.md). Ningún resultado de identificación de OSBD es insumo de este cálculo.

## 1. Dos escalas y una fase

Sea $r$ determinista en un compacto interior de precios. Las unidades son las de [74](../prueba/74_osbd.md), con $c=v'(r)$, $\sigma^3=v''(r)\chi(r)^2/2$, $\tau=2\sigma^2/\chi(r)$. En una losa de duración física $S\ge1$ y fase $\theta\in[0,1)$ usamos
$$
 \begin{aligned}
 \Delta&=(\tau S^{2/3})^{-1},&
 i(x)&=\lfloor\theta+x/\Delta\rfloor,&
 j(y)&=\lfloor\theta+cS+y/\Delta\rfloor,\\
 P(x;y)&=\frac{H_{0,S}(i(x),j(y))+r(j(y)-i(x))-Sv(r)}
                          {\sigma S^{1/3}} .
 \end{aligned}
 \tag{Núcleo-finito}
$$
Se admite trasladar las dos filas por el mismo entero y ambos tiempos por un real determinista. Se conserva $-\infty$ sin acceso. Para un perfil $h$ ponemos $Ph(y)=\sup_x(h(x)+P(x;y))$, $X_h(y)=Ph(y)-h(y)$. Las filas de origen viables son finitas hacia cada fila terminal. En los intervalos de una misma fila de origen se toma el supremo, incluyendo sólo los lados permitidos por el piso. Para entradas continuas es el mismo valor que en el cierre de la celda. En un compacto de destinos hay finitas filas terminales. Cuando se usan perfiles escalonados en un compacto con la norma uniforme, sus particiones son deterministas y finitas. Los supremos y funciones de esas listas e incrementos son medibles. Para entradas crecientes a lo sumo linealmente no hay problemas de finitud, usando siempre el candidato vertical.

Como segunda ley se admite $P(x;y)=\mathcal L(x,0;y,1)$, o la sección reescalada a duración uno de una losa del paisaje, de la misma ley. Sea $\beta$ browniano bilateral de varianza dos por unidad de espacio, anclado en cero e independiente de los relojes o del paisaje. Escribimos $X=X_\beta$.

Sea $l\ge2$ un parámetro auxiliar que crecerá. Diremos que un error es **rápido en las dos escalas** si para todo $m>0$ existen $a_m,C_m,l_m$ finitos tales que
$$
             |\text{error}|\le C_m l^{-m}
              \quad(l\ge l_m,\ S\ge l^{a_m}).
 \tag{Dos-escalas}
$$
Para la ley de referencia basta la cota en $l$. La notación $\simeq$ tendrá este significado para una diferencia. Se permiten índices auxiliares en ventanas de longitud a lo sumo $C l^b$ y cantidades de términos o costos acotados por $C l^b$, para cada $b$ fijo. Los exponentes $a_m$ pueden depender de los exponentes fijos de esas ventanas y de la precisión. Reducciones por potencias positivas, sumas de longitud polinómica y multiplicación por factores polinómicos en $l$ conservan la propiedad. En cambio no se permite pagar una potencia de $S$ en una estimación que sólo sea rápida en $l$. Las cotas son uniformes en la fase, en el precio interior y en los traslados deterministas del origen.

## 2. Control ordinario sin equilibrios aproximados

Supongamos $h=\beta+g$ con $g$ determinista $2$-Lipschitz. Para cada $p\ge1$, en toda ventana $[y_0,y_0+1]$,
$$
 \left\|\sup_y |X_h(y)|\right\|_p\le C_p.
 \tag{Corriente-finita}
$$
Para OSBD también se controla en las mismas normas el supremo de la oscilación espacial, en las coordenadas de la losa, de todas las trayectorias cuyo valor incluido el perfil dista a lo sumo uno del máximo para alguno de esos destinos. La coordenada transversal de una fila $j$ en tiempo $s$ es $\Delta(j-\theta-cs)$. Se incluyen las dos caras de las marcas.

En efecto, trasladando el eje a $y_0$, (Trayectoria) de 60 en el horizonte $S$ da para todo camino con oscilación $R$ hacia esa ventana la cota superior $Z-A R$ para su puntuación centrada, con $A$ tan grande como se quiera, fijado antes de la elección, y $Z$ con momentos de todo orden uniformes. Las unidades y sus inversas se controlan en el compacto. Las discrepancias entre la coordenada real y la de su fila son a lo sumo $\Delta$. El incremento de entrada se acota por $2(R+2\Delta)+Z'(1+R)^{3/4}$ usando el máximo browniano en radios diádicos y las dos caras de las celdas. Con $A>4$, absorbiendo la potencia sublineal, esto da un techo de la forma $Z''-R$ para la corriente y los candidatos. Para el piso se une cada destino con su punto inicial de igual coordenada real. En (Puente-E) de 60–61 se admite la traslación del eje y una unidad de redondeo. En toda la ventana hay un piso simultáneo de momentos uniformes, salvo fallo de acceso de probabilidad $Ce^{-dS}$ tras ajustar las constantes. En ese fallo se toma el origen de la misma fila física que el destino, con costo determinista de centrado $O(S^{2/3})$ y de incremento en norma $p$ a lo sumo $C_p(1+S^{1/3})$, incluso en el supremo, pues la distancia de origen es $O(1+S^{1/3})$. Hölder concluye la cota. Para la referencia se usa (Global) de 70 de la misma manera, para la corriente y el radio de orígenes.


La misma prueba para OSBD vale con el browniano sustituido por la entrada escalonada de un equilibrio ordinario de pendiente $r'$ del compacto ampliado, centrado en su propia pendiente y dividido por $\sigma S^{1/3}$, más una deriva de variación entre dos puntos a lo sumo $2(|x-y|+2\Delta)$. El incremento centrado de la entrada dividido por $(1+R)^{3/4}$ tiene máximo de todos los momentos por (Momentos-E) y encadenamiento en radios diádicos como en la prueba de (Origen-E) de 60. El costo en el evento de fallo de acceso se controla igual.

**Tubos en un horizonte finito.** Para $D\ge1$ y una lista finita de destinos, restringimos los orígenes a $[y-D,y+D]$ y las marcas de los caminos a filas de coordenada transversal en ese intervalo. Podemos exigir que la trayectoria completa permanezca en ese recinto. Si no hay camino, asignamos corriente cero, y en otro caso truncamos la corriente a $[-D,D]$. Para $D$ suficientemente grande respecto de la cota uniforme de $\Delta$, si la oscilación de los caminos de pérdida a lo sumo uno hacia $y$ es menor que $D/2$ y $|X_h(y)|\le D$, el valor no cambia. Basta aproximar el supremo por tales caminos, sin exigir que el origen real en una celda semiabierta sea alcanzado. Por (Corriente-finita) y el control de oscilación, el costo del fallo por centro es $\le C_jD^{-j}$ para todo $j>0$. Para $D$ acotado se puede tomar cero ajustando la constante. Las marcas se leen sólo en el recinto porque se decide la permanencia a partir de la lista de cobros, sus filas y sus tiempos. Grupos de centros separados más de $2D$ usan conjuntos disjuntos de marcas. Toda la lista tiene un único acoplamiento y los incrementos de la entrada son independientes del conjunto de esos auxiliares. Es (Tubos) de 70 exactamente en la entrada browniana. También podemos recortar sólo la entrada y el valor de la corriente, manteniendo el núcleo completo, a idéntico costo por centro. En la referencia se dispone de (Tubos) por [75](../prueba/75_tubos.md) y de este último recorte por (Global).

## 3. Deriva y perfil de salida

Afirmamos las dos aproximaciones
$$
 \begin{aligned}
     \mathbb E X_{\beta+2u\,\mathrm{id}}(y)&\simeq u^2
                     &&(|u|\le1),\\
  \mathbb E\Psi\big((P\beta(y)-P\beta(y_0))_{y\in I}\big)
    &\simeq
  \mathbb E\Psi\big((\beta(y)-\beta(y_0))_{y\in I}\big)
                     &&(y_0\in I).
 \end{aligned}
 \tag{Equilibrio-finito}
$$
El intervalo $I$ puede ser cualquier compacto intervalar de longitud polinómica en $l$. El test real $\Psi$ tiene cota y constante de Lipschitz para la norma uniforme a lo sumo polinómicas con exponentes fijos. Se admite multiplicarlo por un polinomio de grado fijo de incrementos de la salida en esa misma ventana, con la sustitución correspondiente en el segundo miembro. Para la referencia son igualdades por (Est). En la primera aproximación la uniformidad en $u,y$ queda **fuera** de la esperanza.

**Entrada.** Por traslación de filas y cambio de ancla basta $y_0=0$, con alguna nueva fase, y lo mismo para $y$ en la primera línea. En OSBD sea
$$
 r'=r-\frac{2u\sigma}{\tau S^{1/3}},\qquad
 B_{r'}(x)=\frac{h_{i(x)}(0)-h_{i(0)}(0)+r(i(x)-i(0))}
                            {\sigma S^{1/3}},
$$
con ley de entrada $\mu_{r'}$ independiente del futuro. En toda ventana $[-L,L]$, $1\le L\le C l^b$, se puede cambiar $B_{r'}$ por $\beta(x)+2ux$ en medias de tests acotados Lipschitz de costos polinómicos, con error rápido. Para verlo tómese $n=\lceil(L+1)/\Delta\rceil$. Tras quitar la inclinación, el perfil escalonado es la evaluación del de (Perfil) de 16 para tamaño $n$ y pendiente $r'$ en $(i(x)-i(0))/n$, multiplicado por $\sqrt n/(\sigma S^{1/3})=O(\sqrt L)$. Todos los argumentos pertenecen a $[-1,1]$. Por JP8 o JQ2 el costo de cambiar el perfil continuo por el browniano de varianza $\chi(r')$ es $\le C l^{b'}n^{-\epsilon}$ para un exponente fijo $b'$ y algún $\epsilon>0$ local. Tras el cambio, la ley es la de un browniano en las abscisas $(i(x)-i(0))\Delta$ con varianza por unidad $\tau\chi(r')/\sigma^2$, más $2u(i(x)-i(0))\Delta$. Se acopla por un mismo browniano de referencia. Cambiar la varianza a dos cuesta $O(\sqrt L S^{-\epsilon'})$ en norma uno del supremo por JQ1 y $\tau\chi(r)=2\sigma^2$. Volver a las abscisas reales cuesta a lo sumo $C(1+L)\Delta^{1/4}$ para $\Delta\le1$. Por ejemplo se suman los costos de la seminorma browniana de exponente $1/4$ en intervalos de longitud tres. Esa seminorma tiene media finita por suma diádica de las octavas normas de los incrementos. Todos los errores son rápidos en el sentido de §1.

**Salida.** Para aplicar el cambio del párrafo anterior fijamos los relojes de la losa y restringimos el supremo de entrada a un intervalo que contenga $I$ con un margen $l^2$ a cada lado. Donde no haya origen viable en la restricción se asigna cero. A relojes fijos la acción restringida es $1$-Lipschitz para la norma uniforme y restar el valor en el ancla cuesta otro factor dos. Para las dos entradas, la probabilidad de que cambie la salida en algún punto de $I$ es rápida, por el §2 aplicado a las ventanas unitarias que lo cubren. El costo de los tests en el fallo se paga con su cota. Las variables de interés no recortadas tienen momentos de orden fijo de crecimiento polinómico en $l$, por (Corriente-finita), el control de la entrada y unión sobre las ventanas unitarias. Así se puede también comparar la media de salida en cero truncándola a $\pm l$ antes de sustituir las entradas y retirando el truncamiento con momentos arbitrariamente altos. Para los productos de grado fijo mencionados en el enunciado se truncan las evaluaciones escalares a una potencia de $l$ superior al exponente de crecimiento en norma. Aquí para cada orden $p\ge1$ las normas de todas las evaluaciones en el intervalo están acotadas por $C_p(1+|I|)^2$, usando la suma de los supremos unitarios y sus incrementos de ancla. Quedan costos Lipschitz polinómicos fijos y errores rápidos.

A entrada $B_{r'}$ el resultado se lee en el equilibrio a la época $S$. En cero su media es
$$
   \frac{S[v(r')-v(r)]-(r'-r)(j(0)-i(0))}
              {\sigma S^{1/3}}
      =\frac{2\sigma v''(r)}{\tau^2}u^2+O(S^{-\epsilon''})
      =u^2+O(S^{-\epsilon''}).
$$
Se usó el resto de Taylor de orden $2+\epsilon_0$ para algún $\epsilon_0>0$ de JQ3, el redondeo de menos de una fila y $\tau^2=2\sigma v''(r)$. Para $u=0$ los incrementos finales tienen la ley inicial centrada, con la fase de llegada. Repetir el cálculo de entrada da la segunda línea de (Equilibrio-finito).

## 4. Oscilaciones y desplazamientos de malla

En la segunda línea de (Equilibrio-finito), la oscilación sobre todos los pares a distancia a lo sumo $a$ en $I$ es $2$-Lipschitz en el perfil. A cualquier umbral $b$ de inversa polinómica podemos por tanto mayorar la probabilidad de superar $b$ por la probabilidad browniana correspondiente con umbral $b/2$ más un error rápido, usando una función lineal a trozos. Si $a$ es inversamente polinómico y $b/\sqrt a$ crece como potencia positiva de $l$, todo el costo es rápido por reflexión y un cubrimiento de paso $a$. Esta conclusión permite controlar también cualquier pareja más próxima, incluidos los límites laterales de las funciones escalonadas.

Al trasladar el centro de una observación de $x$ a $x'$ con $|x-x'|\le\Delta$, se tiene en la misma muestra
$$
                     \|X(x')-X(x)\|_p\simeq0
 \tag{Fase-finita}
$$
para $p$ fijo. En efecto se procede como antes a umbral $l^{-m}$ arbitrario y paso $l^{-2m-2}\ge\Delta$ a $S$ suficientemente grande. Se paga el fallo con (Corriente-finita) a orden doble. Para los incrementos de $\beta$ con sus extremos trasladados por ese desplazamiento se tiene directamente el costo $C_p\sqrt\Delta$. El campo de corrientes a entrada browniana y los incrementos de entrada son estacionarios conjuntamente bajo traslaciones enteras en unidades de $\Delta$. Por tanto para los momentos mixtos de una corriente y una lista fija de incrementos de entrada de longitud polinómica, trasladar **todos** los argumentos por una misma cantidad real da un error rápido. Se usa primero la traslación de red más cercana y después (Fase-finita) con Hölder. Esto sólo exige uniformidad centro por centro.

