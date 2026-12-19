# Revisión B del teorema 47.1

**Dictamen.** En el tramo revisado no encontré una implicación injustificada. El horizonte de BSS proporciona la ley conjunta necesaria. Las ramas inferiores de la columna son independientes bajo la ley sin condicionar. Invertir la elección de ramas da una afirmación falsa, como muestra el cálculo del apartado 3.

**Alcance.** Revisé [§47](../../prueba_kpz/desarrollo/sections/47_horizon.tex), en especial las líneas 135–355, [la figura de las ramas](../../prueba_kpz/desarrollo/figures/branches.tex) y los usos de esas leyes en [§48](../../prueba_kpz/desarrollo/sections/48_joint.tex). De [§41](../../prueba_kpz/desarrollo/sections/41_fields.tex) y [§42](../../prueba_kpz/desarrollo/sections/42_locality.tex) sólo hacen falta las convenciones, el control parabólico y las propiedades del paisaje de referencia. Tomo como premisas los resultados identificados de BSS y DOV. No usé la caracterización de DZ ni resultados sobre deposición. Esta revisión no certifica los demás pasos del teorema.

Las referencias y páginas siguientes corresponden a las versiones de arXiv de la bibliografía. [BSS v8](https://arxiv.org/abs/2203.13242v8), del 13 de octubre de 2023, advierte que sus apéndices incluyen pruebas omitidas en la publicación. [DOV v7](https://arxiv.org/abs/1812.00309v7) es del 12 de octubre de 2022. Verifiqué las fórmulas en esos PDF.

## 1. Construcción y ley de los subvectores

En [BSS, §2.1(viii)–(ix), p. 5](https://arxiv.org/pdf/2203.13242v8#page=5) el coeficiente de difusión multiplica al browniano estándar. Para $\xi_j=a_j/2$, los datos de [BSS, (D.1), Definición D.1 y Observación D.2, p. 63](https://arxiv.org/pdf/2203.13242v8#page=63) son procesos bilaterales independientes $B_j(x)=\sqrt{2}\,\beta_j(x)+a_jx$ anclados en cero. La varianza de un incremento de longitud $r$ es $2r$.

Escribo $T(f,g)(x)=f(x)+\sup_{r\le x}(g-f)(r)$ y $f^\circ=f-f(0)$. La fórmula (D.1) para entradas ancladas da $\Phi(f,g)=T(f,g)^\circ$. Para el componente $i$ pongo $F_{i,i}=B_i$ y $F_{j,i}=T(B_j,F_{j+1,i})$ si $j<i$. La identidad $T(f,g+c)=T(f,g)+c$ absorbe todos los reanclajes interiores de la recursión de BSS. Al expandir se obtiene

\[
 F_{1,i}(x)=B_1(x)+
 \sup_{p_i\le\cdots\le p_2\le x}
       \sum_{j=2}^i (B_j-B_{j-1})(p_j)=B[i,x].
\]

Cada diferencia de la suma tiende a $-\infty$ hacia la izquierda, por las derivas estrictamente crecientes. Con $x$ en un compacto y $p_j\le x$, los restantes sumandos tienen cotas superiores finitas. La lista constante en $x$ da una cota inferior uniforme para el óptimo. Se excluyen así todas las listas con alguna coordenada demasiado negativa. Esto vale también para cada sufijo de la lista. La maximización sucesiva sobre intervalos compactos da continuidad, y los supremos sobre conjuntos densos dan medibilidad.

Por la Definición D.1, $(F_{1,i}^\circ)_{i\le k}$ tiene la ley de $(G_{\xi_i})_{i\le k}$ de un mismo horizonte. La consistencia de estas leyes también se puede leer en [BSS, Teorema D.4, p. 64](https://arxiv.org/pdf/2203.13242v8#page=64), proyectando el límite finito del mismo proceso. Para $i<j$ se proyecta ese horizonte y se vuelve a aplicar la definición con sólo dos parámetros. Se obtiene **en ley**

\[
 (U_i,U_j)\ \stackrel d=\ (C_1,C_1+M-M(0)),\qquad
 M(x)=\sup_{r\le x}\{C_2(r)-C_1(r)\},
\]

con $C_1,C_2$ independientes, de derivas $a_i,a_j$. Esto funciona incluso para índices no consecutivos. Sustituir directamente $C_1,C_2$ por los renglones originales $B_i,B_j$ dentro de la realización grande carecería de justificación. La ley marginal se obtiene tomando un solo índice, también por el Teorema D.5(i) de BSS.

## 2. Qué conserva la evolución

[BSS, (2.2)–(2.3), p. 6](https://arxiv.org/pdf/2203.13242v8#page=6) usa la misma orientación del supremo sobre orígenes que §47. Los perfiles iniciales son continuos y de crecimiento a lo sumo lineal casi seguramente. En [BSS, Teorema 2.1, p. 7](https://arxiv.org/pdf/2203.13242v8#page=7), la parte de invariancia pide que el horizonte inicial sea independiente de todo el paisaje futuro iniciado en tiempo cero, y que las componentes evolucionen en el mismo ambiente. La versión finita se explicita en [BSS, (3.2)–(3.3), p. 11](https://arxiv.org/pdf/2203.13242v8#page=11). Para usarla basta comparar las leyes producto de la lista inicial y el paisaje. El operador es medible por continuidad y supremos racionales. Las condiciones (2.4) pertenecen a la parte de atracción.

Así, para cada $s>0$ determinista, $((R_sU_i)^\circ)_{i\le k}$ tiene la ley conjunta de $(U_i)_{i\le k}$. En $s=0$ basta la identidad. Esta igualdad no preserva en general la ley conjunta con $B$ ni permite condicionar en $B$. En §48, líneas 28–54 y 125–139, la probabilidad de incompatibilidad se estima sin condicionar en $B$. La pareja reanclada es independiente de la columna posterior por construcción. Las constantes de anclaje se cancelan tanto en $E_i$ como en la oscilación de $H_j-H_i$. El test acotado de $B$ no altera la cota. En el último intervalo, los incrementos sobre distancias $\gamma^{2/3}r$ divididos por $\gamma^{1/3}$ tienen varianza $2|r|$ y deriva $a_i\gamma^{1/3}$, y son independientes de la nueva hoja. No se necesita invariancia conjunta de los perfiles para $A$.

## 3. Las dos orientaciones del corte

Sea $z_0$ determinista y $W=C_2-C_1$. Para $x\le z_0$,

\[
 M(x)-M(z_0)=
 \sup_{r\le x}[W(r)-W(z_0)]
 -\sup_{r\le z_0}[W(r)-W(z_0)].
\]

El incremento del perfil alto a la izquierda del corte pertenece a la sigma-álgebra de incrementos de $C_1,C_2$ anteriores al corte. El del perfil bajo a la derecha sólo usa incrementos posteriores de $C_1$. Estas sigma-álgebras son independientes por incrementos disjuntos y continuidad, incluso con $z_0<0$. El argumento concierne a incrementos. Usar niveles anclados en cero podría introducir ruido del otro lado del corte.

**Prueba adversarial de la orientación contraria.** En el corte cero, fijemos $s,t>0$. El incremento alto derecho es
\[
 J=C_1(t)+(N_t-M(0))_+,\qquad N_t=\sup_{0\le r\le t}W(r).
\]
Inclinemos la medida por la densidad
$\exp\{\theta(C_1(-s)-\mathbb EC_1(-s))-\theta^2s\}$, con $\theta>0$. Por la fórmula de momentos gaussianos, esto suma $2\theta\min(r,s)$ a $C_1(-r)$ para $r\ge0$ y deja intactos los procesos futuros y $C_2$. Ahora el máximo pasado se calcula restando $2\theta\min(r,s)$ a $W(-r)$. Disminuye estrictamente casi seguramente. En efecto, el máximo original es positivo por reflexión en un intervalo finito y equivalencia de las leyes con y sin deriva en ese intervalo y ambas trayectorias tienden a $-\infty$, de modo que sus máximos se alcanzan. El nuevo máximo no puede igualar al anterior ni en cero ni en un punto positivo. Como $N_t$ es independiente del pasado y tiene soporte superior no acotado, $\mathbb E J$ aumenta estrictamente bajo la inclinación. Esto sería imposible si $J$ fuese independiente de $C_1(-s)$. Por eso resulta esencial la elección de las ramas inferiores en §47.

## 4. Comparación con una columna

La ley de una columna se recupera de la hipótesis de una lista de picos escogiendo alturas $-b_i$ y umbral de salida cero. Las distribuciones finitas y la continuidad determinan la ley en $C(\mathbb R)$. El giro y la traslación temporal de [DOV, Lema 10.2(1),(3), p. 54](https://arxiv.org/pdf/1812.00309v7#page=54) dan $G(x)\stackrel d=R(-y,0;-x,w)$ como proceso. La [Definición 10.1, pp. 53–54](https://arxiv.org/pdf/1812.00309v7#page=53) y el [Teorema 10.9, p. 60](https://arxiv.org/pdf/1812.00309v7#page=60) fijan el paisaje y la unicidad requerida para las simetrías. Sólo hace falta construir una copia con esa ley para cada celda.

Escribo $M_w(b,v)=R(b,0;v,w)$, $p=-y$, $v_0=-z$. Por [DOV, Lema 9.1, p. 46](https://arxiv.org/pdf/1812.00309v7#page=46) y la escala positiva $w^{1/3}$, $b\mapsto M_w(b,v)-M_w(b,v_0)$ es creciente en sentido débil para $v\ge v_0$ y decreciente para $v\le v_0$. La prueba por cruce de caminos también es válida. En [DOV, (112)–(113) y Teorema 11.1, pp. 60–61](https://arxiv.org/pdf/1812.00309v7#page=60), los centrados suman lo mismo al permutar los destinos y la convergencia sobre compactos permite pasar las desigualdades finitas al límite.

El control de §41 se obtiene de [DOV, (101) y Lema 10.4, pp. 55–56](https://arxiv.org/pdf/1812.00309v7#page=55) con tiempos $0,1$ y coordenadas espaciales arbitrarias. La distancia temporal es cero, y para cambiar una coordenada espacial la distancia corregida es la longitud del cambio. Hacer tender a infinito el umbral temporal deja la cola gaussiana espacial. Para puntos coincidentes el incremento es cero directamente. La [Proposición 10.6, p. 58](https://arxiv.org/pdf/1812.00309v7#page=58) y las simetrías del Lema 10.2 dan todos los momentos en cuadrados unitarios de la hoja corregida de referencia. Sumar los momentos de orden $p>8$ en la retícula con peso $(1+|x|+|y|)^{-p/4}$ produce la envolvente de §41.

Apliquemos $M_w$ a un horizonte independiente de derivas $\pm\Lambda$, con $\Lambda=u^{12}$. El centro de la parte determinista de la oferta es $b_*^\pm=v\pm w\Lambda/2$. Como $|p-v|\le8u^{10}+1$, todo origen del lado incorrecto cumple $D=|b-b_*^\pm|\ge\gamma\Lambda/4$ para $u$ grande. El error browniano tras quitar la deriva se controla por un múltiplo aleatorio de $(1+|b|)^{3/4}$ con todos sus momentos uniformes, sumando las cotas maximales en coronas diádicas. En el evento de control $Z\le u$, los errores en ambos puntos suman a lo sumo $C_\gamma uD^{3/4}$. Al dividir por $D^2/w$ queda $O_\gamma(u^{-14})$. La cota vale simultáneamente para $|v-v_0|\le1$ y para todo origen. El fallo tiene probabilidad $O_{j,\gamma}(u^{-j})$ a todo orden, uniforme para cada elección determinista de $w\in[\gamma,1]$ y $|z|,|y|\le4u^{10}$.

Para acotar por debajo el incremento de la columna, se usa el origen óptimo del perfil correspondiente en $v$ como competidor en $v_0$. Para acotar por arriba se usa el óptimo en $v_0$ como competidor en $v$. La monotonía anterior da la tabla siguiente, donde $\Delta_\pm(h)=Y_\pm(v_0+h)-Y_\pm(v_0)$.

| Punto de la columna | Coordenada reflejada | Cota inferior | Cota superior |
| --- | --- | --- | --- |
| $z+r$ | $v_0-r$ | $D_+(r)=\Delta_+(-r)$ | $E_+(r)=\Delta_-(-r)$ |
| $z-r$ | $v_0+r$ | $D_-(r)=\Delta_-(r)$ | $E_-(r)=\Delta_+(r)$ |

Ambas cotas inferiores tienen deriva $-\Lambda$ en $r$ y las superiores $+\Lambda$, todas con varianza $2r$. Las inferiores son independientes por los apartados 2–3. La figura coincide con la tabla.

## 5. Uso en la estimación por celda

La pareja $C_1,C_2$ que representa $H_i,H_j$ se toma independiente de la construcción de la columna. Las cuatro ramas de esos dos brownianos centradas en el extremo determinista $z$ son independientes entre sí y del par $D_+,D_-$. El éxito del acoplamiento podría sesgar sus leyes. §47, líneas 313–319, usa la inclusión de sucesos y después elimina esa condición. Basta un acoplamiento por celda y por pareja.

En una celda de largo $q$, la oscilación se controla con $\alpha/\sqrt q=u^{5/2}$ y $\Lambda q/\alpha=u^{-489}$. La no constancia del máximo corrido fuerza que su valor hasta $z$ se alcance en la celda. Los márgenes resultantes son $3\alpha$ para $C_1+G$ y $2\alpha$ para $C_2-C_1$ hacia la izquierda. Multiplicar alturas por $u^{14}$ y recorrer tiempos $u^{-28}r$ conserva la varianza y reduce las derivas en valor absoluto a lo sumo a $u^{-2}$. Con $h=4\alpha u^{14}$ resultan dos procesos ordenados a la derecha y tres a la izquierda. En el determinante de transición de varianza dos, el factor de Vandermonde usa $e^{hb_i/2}$. El cambio por deriva acotada se integra contra las gaussianas. Las potencias respectivas son $h$ y $h^3$. La independencia permite multiplicarlas y se obtiene $O(\lambda^2 u^{72})$ por celda. La unión sobre $O(\lambda^{-1}u^7)$ celdas da $O(\lambda^{0.921})$, suficiente para el exponente $9/10$.

El enunciado fija $y$, que entra en $|y|\le4L$ para $\lambda$ pequeña. Si se quiere explicitar uniformidad también para $|y|>4L$, en toda celda relevante y su ampliación se tiene $|x|\le3L$ para $u$ grande. Frente a la oferta en $y$, la pérdida parabólica es al menos $|y|^2/16$. En $Z\le u$ los demás términos cuestan a lo sumo $C[|y|+u(1+|y|)^{3/4}]$. Se excluye entonces que $E_i$ toque las ampliaciones, salvo error rápido. Esta ampliación del control es opcional para las listas fijas de §48.

