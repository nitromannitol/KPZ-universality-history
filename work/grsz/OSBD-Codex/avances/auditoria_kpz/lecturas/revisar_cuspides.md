# Revisión de N323 · Cúspides, etiquetas repetidas y tasa del campo

15 de diciembre de 2026. Segunda lectura de [N323](../alternativas/cuspides.md), líneas 1–248, SHA-256 `4ed9301e1474127a3948b2d1e63109f7cc2ddc6c6e6840d039c29146d6ee1afd`. Las líneas incluyen los blancos.

**Dictamen favorable.** Verifiqué (Intercambio amplio) con derivas crecientes y consultas repetidas, (Matriz por orígenes) con la dependencia temporal $n^\eta(k^3+kY^3)$ y (Campo por orígenes) para todo $p$ fijo y $0<\theta<1/24$. El argumento del pasado a la izquierda de $-L$ paga por cada fila omitida. La pérdida en el tramo terminal y el peso por fila en la primera parte cubren las oscilaciones de una lista completa, incluso cuando hay empates en los tiempos o abscisas más próximas que la regularización. No encontré una obstrucción a las tasas. Preciso abajo los usos de la altura absoluta, las leyes sin inclinar y los recortes.

Uso las pruebas individuales de N318, el intercambio de N317 y la reducción de N319, verificadas antes en [N320, §§1–6](revisar_intercambio.md) y [N322, §§1–6](revisar_campo.md). Las propuestas adicionales de los respectivos §§7 no son premisas. La ponderación de N320 fue una idea para el argumento actual, que compruebo directamente para las nuevas derivadas. La revisión se refiere a los mismos relojes ordinarios y a parámetros deterministas uniformes en el sentido exterior. $H=-\infty$ sin acceso se mantiene en la composición. El piso $H^+$ se permite en la lectura de las entradas de la matriz, antes del centrado.

## 1. El horizonte para derivas móviles, N323.20–35

Escribo $m$ para el número total de consultas y $k$ para el de abscisas iniciales distintas. El caso vacío no requiere comparación. Así $1\le k\le m$. Se usa una etiqueta $i(e)$ por consulta y se puede repetir la misma etiqueta cuantas veces se quiera dentro de $m\le v$. No se introducen derivas empatadas para representar dos destinos de un mismo origen.

Para $B_j=W_j+a_j\,\mathrm{id}$, con $W_j$ independientes de varianza dos, $0\le a_1<\cdots<a_k\le v$, se tiene
$$
 |p|_B=B_1(x)+\sum_{j=2}^i (B_j-B_{j-1})(p_j),\qquad
                    p_i\le\cdots\le p_1=x .
$$
Cada diferencia adyacente tiende a $-\infty$ en el infinito izquierdo por la brecha estrictamente positiva de derivas. Esto da finitud de los supremos y, usando como competidor la diagonal, permite restringir todos los tiempos a un intervalo acotado para $x$ en un compacto. La continuidad se obtiene por maximización sucesiva de continuas. Para la medibilidad sirven las listas densas con el extremo final prescrito. No se necesita una cota uniforme en la brecha para esta finitud a lista fija.

La recursión en el índice de la primera fila es
$$
 B[i,x]=B_1(x)+\sup_{z\le x}
          \{(B_2,\ldots,B_i)[i-1,z]-B_1(z)\}.
$$
Las constantes verticales intermedias se cancelan al reanclar. Por [(D.1), definición D.1 y observación D.2 de Busani, Seppäläinen y Sorensen v8](https://arxiv.org/pdf/2203.13242v8#page=63), el anclaje de las listas corresponde a $\Phi^k$, con parámetros $\xi_j=a_j/2$, para **cualquier** lista estrictamente creciente de reales. La difusión allí es $\sqrt 2$. Cada $U_i$ es individualmente browniano bilateral de deriva $a_i$. La proyección a cualesquiera dos parámetros, aun no consecutivos, da la representación (Pareja) de 72.66–71. Por [el teorema 2.1 de BSS v8](https://arxiv.org/pdf/2203.13242v8#page=7) se conserva la ley conjunta tras propagar en el mismo paisaje independiente y reanclar cada salida en cero. Sólo se usa la parte de invariancia, sin régimen asintótico en las derivas ni hipótesis de atracción. Se aplica a cada tamaño fijo antes de hacer las estimaciones uniformes.

En el telescopio el exterior es $(B,R_{0,s},A_{t,1})$ con identidad en $s=0$. Nombro $H_i=R_{0,s}U_i$, $\bar H_i=H_i-H_i(0)$ y $G_e(z)=A_{t,1}(z;y_e)$. La losa central $P=A_{s,t}$ o $R_{s,t}$ es independiente de ese exterior. Por N317.74–90, los campos completos a izquierda y derecha del paso se leen con
$$
       V_e(P)=\sup_z\{(P H_{i(e)})(z)+G_e(z)\}.
$$
Se transmite la misma fila física en cada corte de OSBD, con la fase común. Para el control de las curvas se usa la ley de $\bar H$ tras integrar $B$ y el primer tramo del paisaje. No se dice que condicionada en $B$ tenga la misma ley. Se conservan las constantes $H_i(0)$ al calcular las alturas en los tests.

## 2. Extensión cuantitativa del intercambio, N323.38–54

Escribo $u=\ell^{-1/1000}=l^{1/1500}$, $d=1/l$, $\ell=d^{2/3}$, $L_0=u^{10}$, $q=\ell u^3$ y $\alpha=\sqrt\ell\,u^4$. Un fallo rápido tiene el sentido de N317.9. Para cada precisión polinómica fijada se admiten $T\ge\exp(l^a)$ y $l$ suficientemente grande. Todos los cambios de unidades y conteos siguientes tienen exponentes fijos en $l$, independientes de la lista concreta.

### 2.1. Comparaciones ordinarias y recorte global

Por las dos ramas del browniano ordinario con $|a_i|\le v\le u^{1/10}$ se tiene $|\bar H_i(x)|\le 2u^{1/10}|x|+u$ para todo $x$ salvo fallo rápido. Contra una recta de pendiente $u^{1/10}$ tras quitar la deriva el costo por signo y rama es $\le e^{-u^{1+1/10}}$. Se puede unir en las etiquetas.

Para $w=1-t\in[\gamma,1]$, $\gamma=\lceil l/u\rceil/l\in[u^{-1},2u^{-1}]$, se aplica (Ventana) de N314.7–22 a tiempo físico $Tw$ con parámetro $u^{1/2}$, en las unidades de $w$, trasladando el eje al destino. Dividir ambas posiciones por $w^{2/3}$ y luego trasladar por $y_e/w^{2/3}$ sólo cambia la fase determinista y el entero común que se resta a ambas filas. Al volver a las alturas originales el exceso cuesta $C u^{1/2}w^{1/3}$ y el descuento ganado es $c u^{1/4}w^{-1/3}|z-y_e|$. Para $u$ grande domina $32u^{1/10}|z-y_e|$. El piso en $z=y_e$ usa la misma ventana local. La probabilidad de fallo $Ce^{-c u^{1/2}}$ es rápida incluso tras unir los destinos. La condición $u^{1/2}\le\sqrt{\log(Tw)}$ queda cubierta aumentando $a$.

Para el techo central global en OSBD, el factor $(d+1/T)^{-1/3}$ de (Tramo), 60.24–71, es comparable a $l^{1/3}$, suficiente para dominar $32u^{1/10}$ tras las constantes de escala. Los pisos causan un error $O(T^{-2/3}d^{-1/3})$. Para $R$, con $h=|x-z|$ se usa $-h^2/d\le-32u^{1/10}h+256d u^{1/5}$ y (Global) de 70.44–51. Los controles de momentos de todos los órdenes admiten umbral $u$ y la unión polinómica. Así se conservan las dos últimas líneas locales de N317.94–110 y se puede usar globalmente
$$
 P(x;z)\le C u(1+|x|+|z|)^{1/4}-32u^{1/10}|x-z| .
$$
Las líneas locales son el descuento $8/\sqrt\ell$ hacia cada $|z|\le L_0$ con intercepto $C\sqrt\ell u$ y el piso $-C\sqrt\ell u$ en $x=z$. Se piden además los accesos de las cajas de radio $4L_0$ de N317.110. Las derivas auxiliares no cambian la ley de ninguna de estas losas.

Después de restar $H_i(0)$, el candidato en $x=z=y_e$ da piso $-Cu$, puesto que $u^{1/10}|y_e|\le u^{1/5}$. Con $b_0=|x-z|+|z-y_e|$ el aumento del perfil cuesta $\le 2u^{1/10}(b_0+|y_e|)+u$ y $|x|+|z|\le2b_0+2|y_e|$. Fuera de $|x|,|z|\le L_0/2$ se tiene $b_0\ge cL_0$ y
$$
 Cu(1+b_0+|y_e|)^{1/4}+Cu-30u^{1/10} b_0
$$
queda estrictamente por debajo del piso. El mismo cálculo basta para $H_i+G_e$. Para $|z|\le L_0$ y $|x|>2L_0$ basta $\lvert x-z\rvert\ge |x|/2$ y el descuento local $8/\sqrt\ell\gg u^{1/10}$, comparando con $x=z$ tras quitar el anclaje. Se conserva el recorte del óptimo interior aun cuando la salida más competitiva vaya a elegirse después.

### 2.2. Pegado y usos de una sola entrada

La deriva cuesta en cada celda $u^{1/10}q=o(\sqrt q\,u)$. La reflexión y el conteo de celdas dan oscilación $\le\sqrt q\,u=\sqrt\ell u^{5/2}$ para todos los perfiles. Las seminormas de exponente $1/4$ también se pueden recortar a costo rápido, aunque N318 permite aquí directamente entradas acotadas. A distancia $b_1\ell$ se cruzan a lo sumo $2+b_1/u^3$ interiores de celdas. En unidades $\sqrt\ell$, sobre el perfil en $z$ se tiene el techo
$$
       Cu+2u^{5/2}+b_1 u^{-1/2}-8b_1 .
$$
Así se excluye $b_1\ge u^3$ y el cambio central cuesta $<\alpha/3$ en altura original. Este argumento vale para la entrada restringida o global de cada etiqueta y para el perfil continuo $F$ de incrementos pegados. La prueba de N317.119–164 se aplica con $D_e$ y $m_e$ por **consulta**, usando el supremo en cada intersección cerrada de celda y ventana, con las caras reales de $G_e$. Si dos consultas tienen la misma etiqueta, las dos prescriben literalmente los mismos incrementos en una celda compartida, cualquiera que sea $y_e$. Si las etiquetas son distintas sólo hay conflicto cuando una diferencia de perfiles no es constante allí.

En exterior compatible se copia en cada celda un incremento activo o cero, con continuidad en los bordes y anclaje fijo al principio. La altura del pegado en su dominio tiene cota polinómica por la suma de las oscilaciones sobre las celdas. La salida para la consulta $e$ se recupera de $PF$ por
$$
 \sup_{z\in D_e}\{(P F)(z)-F(z)+H_{i(e)}(z)+G_e(z)\}.
$$
El mapa a todas las consultas tiene constante Lipschitz uno para las dos normas máximas y es medible por las piezas y extremos de las particiones. En el exterior incompatible se usa individualmente el incremento truncado a $[-1,1]$ de N317.166–174, con $\bar H_{i(e)}$ restringido en la entrada y $H_{i(e)}(0)$ y $m_e$ restituidos en el test. Todos los usos de N318.80–89 son a exterior fijado, con test acotado. Los buenos eventos que requieren el núcleo central no se imponen dentro de la comparación individual. Se restituye el vector original pagando su fallo bajo cada ley completa.

### 2.3. Incompatibilidad y suma

Para una celda $I=[z-q,z]$ y dos consultas activas de etiquetas $i<j$, retenemos sólo la actividad de la primera y la variación de $H_j-H_i$ en $I$. Son propiedades invariantes por constantes verticales individuales. Por §1, en la probabilidad ordinaria se representan mediante dos brownianos $C_1,C_2$ de derivas $a_i,a_j$ independientes de la columna futura $G_e$ de la consulta de etiqueta $i$. La variación corresponde al aumento estricto del máximo corrido de $C_2-C_1$ en $I$. Es un evento $\mathcal B$ de las dos curvas. La brecha positiva asegura la finitud del máximo pasado, sin una estimación de su tamaño.

En N317.193–216, $f=C_1-C_1(z)$ en $[-2L_0,2L_0]$, y $\psi$ eleva en $2\alpha$ el entorno $I+[-2q,2q]$ y se anula fuera de $I+[-3q,3q]$. La actividad da un intervalo de longitud $\le q$ en ese entorno con supremo a distancia $\le\alpha$ del competitivo. El recorte global de §2.1 se aplica a $C_1$ y su columna futura. La amplitud $O(u^{1/10} L_0+u)$ de la entrada y los techos y pisos de la columna dejan ambas evaluaciones dentro de $[-l^2,l^2]$ salvo fallo rápido. Tras ese truncamiento la diferencia está entre cero y $2\alpha$ y en el modelo finito es $\ge\alpha$ cuando hay actividad y valen los controles. El indicador $\mathbf1_{\mathcal B}$ se conserva al comparar las dos medias de las entradas **por separado**. El indicador de actividad ya no está multiplicando esas medias, pues se lo mayoró usando la elevación. N318 permite reemplazar la columna futura de OSBD por la de $R$ con error rápido, aun tras dividir por $\alpha$. Sólo queda dos veces la probabilidad en la referencia del aumento estricto de la salida y del evento $\mathcal B$, más los errores rápidos.

Por 72.19–39, [DOV v7, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54) y [Dauvergne v4, (1) y corolario 1.3](https://arxiv.org/pdf/2302.00097v4#page=4), los incrementos de la columna parabólica en $[z-w^{2/3},z+w^{2/3}]$ se dominan en probabilidad por los de un browniano bilateral de varianza dos con deriva de módulo $\le 2w^{-1/3}+2|y_e-z|/w\le C u^{11}$, con factor absoluto. Se usó el corolario en $[0,2]$ para la curva parabólica, reanclando en uno e invirtiendo el intervalo tras la dominación. El dominio contiene $[z-u^{-28},z+u^{-28}]$ y $[z-4q,z+3q]$. En el pequeño intervalo de contacto el costo de las nuevas derivas también queda dominado por $C u^{11} q=o(\alpha)$. La razón $\alpha/\sqrt q=u^{5/2}$ permite descartar el fallo del módulo de las tres curvas a costo rápido.

Las dos restricciones necesarias de N317.226–235 dejan en la rama derecha dos brownianos ordenados y en la izquierda tres, con márgenes $h=5\alpha u^{14}$ tras multiplicar alturas por $u^{14}$ y llevar el tiempo a uno. Todas las derivas son ahora $\le C u^{-3}$ en módulo. En la ley dominante las dos ramas son independientes, incluida la pareja de curvas. La probabilidad de no colisión de $d_0=2,3$ curvas a distancia inicial $h$ cuesta $O(h^{d_0(d_0-1)/2})$. En efecto la reflexión en la primera colisión deja el determinante de las gaussianas en los extremos ordenados. Extraídos los factores gaussianos, el determinante es el de las potencias de $e^{h b_i/2}$ para las llegadas $b_i$. Cada diferencia del producto de Vandermonde aporta $O(h)$ por un factor polinómico y exponencial lineal en esas llegadas. Las derivas acotadas sólo añaden otro factor exponencial lineal uniforme, integrable con las gaussianas. Así el costo conjunto es $O(h^4)=O(\ell^2 u^{72})$ sin inversa de la brecha. Las constantes se aplican a cada pareja sin condicionar en las demás.

El número de parejas es $\le v^2$ y el de celdas $O(\ell^{-1}u^7)$. La incompatibilidad cuesta a lo sumo $C\ell u^{79+1/5}+{\rm error\ rápido}\le C'\ell^{0.9}$. La comparación lineal en exterior incompatible cancela las medias individuales de los incrementos truncados salvo error rápido. La aproximación tiene módulo a lo sumo $1+m$ aun si falla una identidad. El resto de Taylor en el evento bueno es $\le C v^2m^2\alpha^2$. Las derivadas segundas acotadas bastan por variación de las derivadas primeras a lo largo de las coordenadas. El costo por paso es
$$
           C \ell^{0.9}v^4\alpha^2+{\rm error\ rápido}
              \le C'\ell^{1.9}u^{8+2/5}\le C''\ell^{1.89}.
$$
Los $l=\ell^{-3/2}$ pasos cuestan $O(\ell^{0.39})$. En la cola final de duración $\gamma$ las entradas reancladas en los destinos tienen en esas unidades deriva $a_i\gamma^{1/3}\le 2^{1/3}u^{1/10-1/3}<1$. Se aplica N317.268 con el mismo umbral $u^{1/20}$ y la unión sobre las consultas. El costo es $O(\gamma^{1/3}u^{1/20})=O(u^{-1/3+1/20})$.

Todas estas estimaciones se hacen contra un peso boreliano de $B$ de módulo $\le1$, que se retira en las estimaciones de fallos. Eligiendo el signo de la diferencia de medias condicionales se obtiene $C u^{-1/5}$ en (Intercambio amplio). Los recortes y conteos usaron sólo $m,v\le u^{1/10}$ y el crecimiento indicado de las curvas. Basta un exponente temporal fijo para la aplicación posterior. No se han pedido momentos de $B[i,0]$ uniformes sobre derivas casi coincidentes.

## 3. Cambio de ley, N323.58–95

Tomo $0<\xi<\min(1/100,\eta/16)$, $L=8(Y+k^{2/3}+1)$, $\rho=n^{-4(J+b+3)}$, $M=n^{4\xi}$ y $a_j=j/\sqrt L$. Entonces $|x_i|,|y_e|\le L/8$, $k\le L^{3/2}$, $a_k\le L$ y $k\sqrt L\le L^2$. Las funciones $d_j$ de N323.69–77 son las nuevas derivadas **totales**, de modo que el cambio de media es la primitiva anclada de $g_j=d_j-a_j$, que tiene soporte de derivada en $[-L,L]$. Para cada pico
$$
 \int_{-L}^L Q_i^2
  =\log(1+(L+x_i)/\rho)+\log(1+(L-x_i)/\rho)
  \le 2\log(1+2L/\rho).
$$
El término $kQ_*^2$ y el cuadrado de la suma parcial son cada uno $\le k\sum_iQ_i^2$. Al sumar las $k$ filas,
$$
 E=\sum_j\|g_j\|_2^2
    \le C M^2\{kL^3+k^3\log(1+2L/\rho)\}
    \le C_{b,J,\xi} n^{9\xi}(k^3+kY^3).
$$
Se usaron $M^2=n^{8\xi}$, $kL^3=O(kY^3+k^3)$ y $\log(1+2L/\rho)=O_{b,J}(\log n)$. Esta estimación admite acumulación de muchos picos en un intervalo de longitud menor que $\rho$.

Para funciones escalonadas de cambio de deriva, la densidad es el producto de las razones gaussianas en los incrementos orientados de izquierda a derecha, con cero incluido entre los cortes. En la rama negativa se usan incrementos de esa misma orientación, que también son independientes y de varianza dos por unidad. Los puentes condicionados a los extremos no cambian con una deriva constante. Resulta
$$
 Z_g=\exp\left(\tfrac12\sum_j\int g_j\,dW_j-\tfrac14 E\right),\qquad
 \mathbb E Z_g Z_f=\exp\left(\tfrac12\sum_j\langle g_j,f_j\rangle\right).
$$
Para cada $n$ fijo se aproxima en norma dos en la ventana, lo que por la última identidad da convergencia de densidades en norma dos. Las primitivas convergen uniformemente aun fuera de la ventana porque el cambio allí es constante. La densidad límite representa la ley de las curvas modificadas en las evaluaciones finitas y por continuidad en el espacio de curvas. En particular $\|Z_g\|_2=e^{E/4}$. Como la densidad depende sólo de $B$, los campos conservan su ley y su independencia de la entrada inclinada.

## 4. Controles para la lectura, N323.97–132

Se muestrean ahora $W_j$ ordinarios y los campos independientes, aplicando ya la modificación determinista. En esta parte llamo pequeño a un fallo de probabilidad $\le C_m n^{-m}$ para todo $m$ fijo. Las estimaciones se comprueban después de representar la ley inclinada de esta manera.

* **Oscilación.** En cada paso diádico $s$ desde el comparable a $\rho$ hasta el comparable a $4L$ se cubre por intervalos solapados de longitud $O(s)$ de modo que todo par a distancia $\le s$ quede en uno. El número total sobre los pasos y las filas es polinómico, pues $k,L,1/\rho$ son de tamaño polinómico. La reflexión con umbral $C n^\xi\sqrt s$ tiene cola $Ce^{-d n^{2\xi}}$. Elegir el paso comparable con $|t-s'|\vee\rho$ da N323.103 incluso bajo la escala $\rho$.
* La cota de crecimiento de $U_i$ se aplica al horizonte de las curvas **originales** $B_j=W_j+a_j\,\mathrm{id}$. Como $a_j\le L$, las dos ramas y los dos signos contra una recta con margen de pendiente uno cuestan $O(e^{-n^\xi})$ por etiqueta. Para $D_j=B_j-B_{j-1}$, el proceso $D_j(t-u)-D_j(t)$, $u\ge0$, en cualquiera de los dos cortes deterministas $t=0,-L$, es browniano de varianza cuatro y deriva $-1/\sqrt L$. La exponencial de parámetro $1/(2\sqrt L)$ da probabilidad $\le e^{-n^\xi/2}$ de exceder $n^\xi\sqrt L$. Se une en $j,t$ sin pedir independencia entre comparaciones vecinas. Como $B_1(0)=D_j(0)=0$, la diagonal y el máximo pasado dan $0\le B[i,0]\le k n^\xi\sqrt L$. También $|B_i(x_i)|\le C n^\xi L^2$ por oscilación y deriva.
* **Campos.** Con el tiempo de §1 de N323 se puede tomar en N314 $u=C_0 n^\xi L^2\le\sqrt{\log T}$. Esto asegura acceso en la ventana, piso en $(x_i,y_e)$ y techo global $C n^\xi L^2-4(L+1)|x|$, pues el descuento disponible es $c\sqrt{C_0}n^{\xi/2}L$. Para el módulo de $R$ se usa [DOV v7, proposición 10.5](https://arxiv.org/pdf/1812.00309v7#page=57) con duración uno y cambio temporal cero en una caja de tamaño $O(L)$. El umbral $n^{\xi/2}$ de la constante tiene fallo pequeño. Se absorbe $\sqrt{\log(CL/\rho)}$ en el otro factor $n^{\xi/2}$ y debajo de $\rho$ se usa el módulo de paso $\rho$. La parábola cuesta $C L |x-x_i|$.
* Para $A$ se toma una cubierta a escala unidad, por ejemplo centros enteros y radio dos para incluir todo par a distancia $\le1$. A centro $(x_0,y_e)$, $c'=c+\tau T^{-1/3}(y_e-x_0)$ da $|r'-r|\le C L T^{-1/3}$ en una ampliación interior por (CU). La traslación por $-\lfloor\theta+\tau T^{2/3}x_0\rfloor$ da las coordenadas acotadas de N319.76–91. El cambio del término de centrado entre dos abscisas a distancia $h$ cuesta $O(L(h+T^{-2/3}))$. Con $u=n^{2\xi}$ en (Ventana) de la nueva carta, $\Delta\ll\rho$ y el módulo local a $h\le1$ está dominado por $C n^\xi(\sqrt h+\sqrt\rho)$ antes del centrado. Se tiene $LT^{-2/3}\ll\sqrt\rho$. Para $h>1$ se suman $O(1+h)$ pasos de tamaño acotado, lo que se absorbe en $C n^\xi Lh$. Se unieron sólo $O(m(1+L))$ ventanas con fallo pequeño. De este modo el módulo cubre saltos de la hoja cruda sin declarar continuidad a $T$ fijo.

## 5. Pérdida determinista para cada lista, N323.134–185

### 5.1. Extremos fuera de la ventana

Fijo $i=i(e)$, $y=y_e$, una lista $p_i\le\cdots\le p_1=x$ y la fila activa $\lambda(t)$, que es $i$ hasta $p_i$ y luego $j$ en $(p_{j+1},p_j)$ para $j<i$. Los instantes de salto no cuentan para las integrales. La contribución del **cambio** de ley a la diferencia frente a la diagonal es
$$
 \int_{-L}^{L}
 \{\mathbf1_{\{t<x\}} g_{\lambda(t)}(t)
               -\mathbf1_{\{t<x_i\}}g_i(t)\}\,dt .
$$
El primer término se entiende cero tras $x$. En efecto se cancela en ambas listas el valor de la primitiva de la fila $i$ a izquierda de $-L$ y las demás filas sólo aportan incrementos. Esto sigue siendo cierto para $p_i<-L$ y aunque las primitivas estén inicialmente ancladas en cero.

En la expresión anterior reemplazar $g_j$ por $d_j$ cuesta $\le4L^2$ porque en cada tiempo se está a lo sumo en una fila por lista y $a_j\le L$. Hasta $x_i$ toda fila $j\le i$ tiene $d_j\le d_i$ donde ambas están definidas, pues si no ha pasado su pico tiene la suma parcial más corta, y si ya lo pasó es negativa. Si $x<-L$ no hay contribución de la lista en $[-L,x_i]$ y se pierde al menos $M L(L+x_i)$. Si $x>L$ en $[x_i,L]$ todas las filas activas tienen pendiente $\le-ML$. Se pierde al menos $M L(L-x_i)$. Cada pérdida es $\ge(7/8)M L^2$.

Por otra parte la contribución antes de modificar es $\le C n^\xi L^2$, ya que
$$
 |p|_B\le U_i(x)+B[i,0]
 \le (L+1)|x|+n^\xi+k n^\xi\sqrt L
$$
y el techo del campo absorbe el crecimiento lineal, mientras que el valor de la diagonal se controla en §4. Si $P(x;y)=-\infty$ la comparación es directa. Al ser $M=n^{4\xi}$, el extremo exterior tiene margen negativo. En este caso se comparó primero con la ley original porque la diferencia de derivadas es de soporte compacto.

### 5.2. Pasado a la izquierda de $-L$

Para $|x|\le L$, sea $p'_j=p_j\vee(-L)$ y sea $m_0$ el número de índices $j\ge2$ con $p_j<-L$. Son los $m_0$ primeros en el orden de visita. En la expresión por diferencias adyacentes el término $B_1(x)$ no cambia al recortar. Para cada índice recortado, las constantes de las modificaciones a la izquierda de $-L$ se cancelan al tomar la diferencia entre $p_j$ y $-L$. Por (Pasado) se obtiene exactamente la cota
$$
 |p|_{\widehat B}-|p'|_{\widehat B}
    =\sum_{j:p_j<-L} [D_j(p_j)-D_j(-L)]
    \le m_0 n^\xi\sqrt L .
$$
Aquí $D_j=B_j-B_{j-1}$ son las diferencias **sin** modificar. No se supone que un máximo pasado para un tiempo elegido por la trayectoria sea independiente del resto.

Sea $\mathcal D$ la integral de la ventaja determinista de la diagonal sobre la lista recortada, ahora con las derivadas totales $d_j$. Las constantes en $-L$ vuelven a cancelarse. Los integrandos de pérdida son no negativos a ambos lados de $x_i$. En $(-L,-L/2)$, antes de todos los picos, si la lista está activa se tiene $j\le i-m_0$, incluso si además hubo cambios exactamente en $-L$. Entonces
$$
 d_i(t)-d_j(t)=M\sum_{a=j+1}^i Q_a(t)\ge c M m_0/\sqrt L,
$$
porque $|t-x_a|+\rho\le L+Y+\rho\le 2L$. Si ya terminó la lista, se pierde $d_i(t)\ge ML\ge M m_0/\sqrt L$. Integrar da $\mathcal D\ge c' M m_0\sqrt L$. Para $m_0=0$ no hay costo pasado. Para $m_0\ge1$ basta $\mathcal D/3$ para pagarlo a $n$ grande. Esto incluye $x=-L$ y movimientos instantáneos de varias filas a la vez.

### 5.3. Intervalos de la lista recortada

En este apartado $p$ es la lista ya recortada. Uso $r_-=(x_i-p_i)_+$ para distinguirlo del precio, y $r_+=(x-x_i)_+$. Si $r_->0$, en $[p_i,x_i]$ las filas activas tienen índice $j<i$ salvo en un conjunto de longitud cero. Las posiciones $x_j$ de los picos de las filas visitadas son no crecientes en el recorrido. En cuanto una fila queda en su pico o a su derecha, todas las que puedan seguir también estarán a la derecha del suyo. Si la lista termina antes de $x_i$ se añade pendiente cero hasta ese punto. Quedan por tanto una parte inicial de longitudes $l_j$ en las filas antes de sus picos y un solo tramo terminal de longitud $r_0$ que termina en $x_i$. Se tiene $r_-=r_0+\sum_{j<i}l_j$. Si $r_-=0$ todos esos términos son cero. Para $i=1$ la suma está vacía.

En la parte inicial, $p_i\le t\le x_j\le x_a\le x_i$ para $j<a\le i$. De ahí $Q_a(t)\ge(r_-+\rho)^{-1/2}$ sin cota inferior de $x_a-x_j$. La diferencia de pendientes aporta al menos $M(i-j)/\sqrt{r_-+\rho}$ en la fila $j$. En el tramo terminal izquierdo la diagonal aporta por lo menos $M(L+\sqrt k Q_i)$ y la lista a lo sumo cero. En el derecho $[x_i,x]$ si $x>x_i$ la lista aporta a lo sumo $-M(L+\sqrt k Q_i)$, también si su fila inicial $i$ continúa más allá de $x_i$. Esto usa $Q_*\ge Q_i$. En particular $r_0\ge(x_i-x)_+$ y $r_0+r_+\ge|x-x_i|$. Sea $S_1=\sum_{j<i}(i-j)l_j$. Al integrar los dos intervalos adyacentes a $x_i$ resulta
$$
 \frac{\mathcal D}{M}\ \ge\
 \frac{S_1}{\sqrt{r_-+\rho}} + L|x-x_i|
   +2\sqrt k\big(\sqrt{r_0+\rho}+\sqrt{r_++\rho}-2\sqrt\rho\big).
$$
La resta de las dos raíces de regularización es necesaria para tramos menores que $\rho$.

Escribiendo $A=\mathcal D/M$, se tiene
$$
 \sqrt{k r_0}+\sqrt{k r_+}\le A/2+2\sqrt{k\rho}.
$$
Si $r_-\le\rho$ queda controlada $\sqrt{r_-}$ por $\sqrt\rho$. Si $r_0\ge r_-/2$ la paga el término anterior. En otro caso $S_1\ge r_--r_0>r_-/2$ y $S_1/\sqrt{r_-+\rho}\ge \sqrt{r_-}/(2\sqrt2)$. Por último
$$
 \sqrt{S_1}\le\tfrac12(S_1/\sqrt{r_-+\rho}+\sqrt{r_-+\rho}).
$$
Estas desigualdades dan (Pago) con constante absoluta para el $Q$ de N323.177–185, incluido el caso $r_-=S_1=0$.

## 6. Oscilaciones y lectura, N323.188–225

La parte browniana de la diferencia recortada es
$$
 W_i(p_i)-W_i(x_i)+
 \sum_{j<i}\big(W_j(p_j)-W_j(p_{j+1})\big).
$$
Si $p_i<x_i$ el primer término se cobra una vez en módulo, con longitud $r_-$. Su signo es el opuesto al de un incremento hacia la derecha. Si $p_i>x_i$ está incluido en los incrementos del intervalo derecho de longitud $r_+$. El resto consiste en intervalos consecutivos. Se los puede cortar en el comienzo del tramo terminal y en $x_i$ sin que el número de porciones exceda $Ck$. Los tramos de la primera parte aportan
$$
    \sum_{j<i}\sqrt{l_j}\le
        \sqrt{S_1}\left(\sum_{j<i}1/(i-j)\right)^{1/2}
        \le C\sqrt{S_1\log(2k)} .
$$
La suma de raíces de las longitudes restantes es $\le C(\sqrt{k r_0}+\sqrt{k r_+})$ por Cauchy. La parte donde el recorrido ya terminó no consume incrementos. Cada aplicación del módulo añade a lo sumo $C n^\xi\sqrt\rho$. Para el campo se usa $\sqrt{|x-x_i|}\le\sqrt{r_-}+\sqrt{r_+}$. En conjunto, por (Pago),
$$
 C n^\xi\{\sqrt{\log(2k)}\,Q+k\sqrt\rho\}
       \le C n^{2\xi}\{\mathcal D/M+k\sqrt\rho\}.
$$
Dado $M=n^{4\xi}$, el término con $\mathcal D$ se absorbe en otro tercio de la pérdida. El resto satisface $n^{2\xi}k\sqrt\rho\le n^{2\xi-2J-b-6}\le n^{-J}$. Con §5.2 y §5.1 se obtiene (Concentración) para todas las listas, sin condicionar en sus instantes de cambio de fila.

El supremo de las listas con campo y extremo libre está entre la puntuación diagonal $\widehat B_i(x_i)+P(x_i;y)$ y esa puntuación más $C n^{-J}$. Para $x=x_i$ el término de campo se anula en (Concentración), y el supremo a extremo fijo sin campo está entre $\widehat B_i(x_i)$ y $\widehat B_i(x_i)+C n^{-J}$. Ambos admiten la lista constante y el segundo usa el mismo índice inicial. Restar cancela también el anclaje $\widehat B[i,0]$. Así se obtiene N323.205–210 aun sin que se alcance el supremo con el núcleo escalonado. En toda la lista de consultas hay acceso en el suceso utilizado.

Ahora $v=n^{b+J+3}$, $H_*=k^3+kY^3$ y $l=\lceil\exp(n^{12\xi}H_*)\rceil$. A $n$ grande $k,m,Y,a_k\le v\le u^{1/10}$ y $\log l\le n^{12\xi}H_*+\log 2$. Para cada exponente fijo $a$ del intercambio se tiene $a\log l\le n^\eta H_*\le\log\log T$ por $12\xi<\eta$. En particular la cota inicial de $n$ puede depender de las precisiones requeridas, sin factor adicional por el cardinal total en $H_*$.

Dado un test de la matriz acotado y Lipschitz por uno en norma máxima, su convolución producto con densidades suaves de radio $n^{-J}$ tiene error $\le n^{-J}$ y las mismas cotas de módulo y de Lipschitz. Cada derivada segunda tiene cota $\le C n^{2J}\le C v^2$ por las normas integrales de las derivadas de una o dos densidades. No se suma en la dimensión en esta suavización. Se traslada el argumento por $-(U_{i(e)}(x_{i(e)}))_e$, que es medible en $B$, y se obtiene $\mathbb E_B|\Delta_B|\le C u^{-1/5}$ para la diferencia de medias condicionadas. Con $\lvert\Delta_B\rvert\le2$ se tiene
$$
 |\mathbb E_B Z_g \Delta_B|
    \le e^{E/4}(2\mathbb E_B|\Delta_B|)^{1/2}
    \le C\exp(C'n^{9\xi}H_*-n^{12\xi}H_*/15000)
    \le C''n^{-J}.
$$
El cambio de ley también modifica el perfil restado en el test. Una vez reescrita cada esperanza con las curvas $\widehat B$, se aplican la lectura anterior y los fallos pequeños de la ley de $W$ y los campos ordinarios. El costo lo pagan las cotas de Lipschitz y módulo del test y se retira la convolución al final. Ninguno de estos errores se multiplica por $\|Z_g\|_2$. Esto comprueba (Matriz por orígenes), con la comparación de matrices completas y sin requerir independencia entre lecturas con la misma etiqueta.

## 7. Paso al campo, N323.228–247

La red de N319 tiene $O(n)$ intervalos y $O(n^{8/3+\delta})$ nodos espaciales. En cada intervalo las unidades son las de su duración física $T/n$, la fase es la parte fraccionaria de la fase transportada y la red tiene radio $Y=2n^{2/3+\delta}$. Para el producto cartesiano de todas las entradas y salidas, $m=O(n^{16/3+2\delta})\le n^8$ y $k=O(n^{8/3+\delta})$. Entonces
$$
        k^3=O(n^{8+3\delta}),\qquad
        kY^3=O(n^{14/3+4\delta})=O(n^{8+3\delta}).
$$
El menor exponente del segundo término usa $\delta<1/12$. La matriz en cada intervalo puede contener todas las parejas. No hace falta recortarla a una banda. Las estimaciones de N319.38–100 se mantienen con tal de que $T/n$ crezca como se indica aquí. En particular en las cartas unitarias inclinadas de (Elemental) basta que $u=n^{2\delta}$ sea $\le\sqrt{\log(T/n)}$ y que las correcciones de red sean despreciables.

Se cuantiza cada matriz a costo esperado $\le n^{-J}$ para el costo $1\wedge\|\cdot\|_\infty$ de la diferencia. La dualidad finita de N319.104–112 y (Matriz por orígenes) dan un acoplamiento de costo esperado $\le C n^{-J}$ por tramo. Las losas son independientes dentro de cada ley, por intervalos de tiempo disjuntos de las marcas y por DOV, definición 10.1. Se toman tablas producto para los códigos y luego las leyes completas restringidas a sus secuencias de códigos. Así se restauran las dos leyes completas y los fallos geométricos se cobran por sus probabilidades marginales. En particular no se pide independencia de los errores reales entre intervalos tras el levantamiento.

La suma de costos truncados supera o iguala uno con probabilidad $O(n^{1-J})$. En el complemento, al comparar la misma cadena en ambas redes se pierde a lo sumo $n^{-1/3}$ por esa suma, además del error de discretización $O(n^{-1/3+\delta})$. En el suceso malo se usa Hölder con el supremo de los valores finales de las consultas redondeadas en un compacto fijo interior, de momentos uniformes de todos los órdenes. Para $J>2+p/3$ hay $p'>p$ con $(J-1)(1/p-1/p')>1/3-\delta$. El error en norma $p$ del supremo tiene así el orden de discretización. Los controles de piso, acceso e interpolación son exactamente los de N319 y N322. El transporte $W_p$ se formula en $C(\mathcal K)$ para el interpolado y el paisaje.

Para $n=\lfloor(\log\log T)^{1/(8+3\delta+2\eta)}\rfloor$ se tiene $\log\log(T/n)\ge \tfrac12\log\log T$ a $T$ grande. Por tanto $n^\eta(k^3+kY^3)\le C n^{8+3\delta+\eta}$ queda cubierto gracias al margen $n^\eta$. El exponente de la tasa es $(1/3-\delta)/(8+3\delta+2\eta)$, que admite cualquier $\theta<1/24$ escogiendo $\delta,\eta>0$ suficientemente pequeños antes de fijar $\xi$. No se obtiene el extremo ni una constante uniforme al aproximarse a él.

## 8. Prueba finita de las desigualdades y versiones

Como control adicional para detectar errores de extremos contrasté las cuentas de §5 y la suma de raíces de §6 en 253940 listas, sin discrepancias. No se usa esta comprobación para el argumento asintótico. Para reproducirla se puede tomar $k=1,\ldots,4$, $Y=1$, $L=8(2+k^{2/3})$, $\rho=10^{-4},10^{-10}$ y cada subconjunto ordenado de $k$ elementos de $\{-1,-1/2,0,1/2,1\}$. Añadí para cada $k$ la lista de picos todos en cero y la de $10^{-7}(j-k/2)$ con $j=0,\ldots,k-1$, incluso repeticiones fuera de la hipótesis de picos distintos. Para cada índice inicial $1\le i\le k$ enumeré las listas ordenadas de $i$ tiempos con repetición en la unión de ese conjunto de cinco puntos, $\{-2L,-L,-3L/4,-L/2,-1.5,1.5,L/2,L,2L\}$ y $x_j+\{-0.23,0,0.05\}$ para cada pico.

Integré $d_j/M$ por la primitiva $2\,\operatorname{sgn}(t-x_i)(\sqrt{|t-x_i|+\rho}-\sqrt\rho)$ de cada $Q_i$ y los cortes en los puntos medios entre picos vecinos para $Q_*$. Verifiqué la pérdida por deriva total de al menos $7L^2/8$ en los extremos exteriores tras dividir por $M$. Para extremos interiores comprobé la pérdida por el pasado $\ge m_0\sqrt L/4$ en esas unidades, (Pérdida), (Pago) con constante 10 y la suma de raíces acotada por
$$
 \sqrt{r_-}+\sqrt{S_1 \sum_{j<i}(i-j)^{-1}}
                   +\sqrt{k r_0}+\sqrt{k r_+}.
$$
La tolerancia numérica fue de hasta $10^{-7}$. Hubo 190 listas de extremo izquierdo exterior, 37484 de extremo derecho exterior y 216266 de extremo interior, de las que 33000 usaron antes de $-L$ al menos una fila que se recorta. Las pruebas analíticas anteriores cubren también pasos inferiores a $\rho$ y $i=1$.

Las rutas de esta tabla son relativas a `avances/auditoria_kpz/` y las fechas son locales de Santiago. Los enlaces a las fuentes externas se dan en los pasajes correspondientes.

| Fuente | Pasaje usado | Fecha de copia | SHA-256 |
|---|---|---|---|
| `alternativas/cuspides.md` | N323 · 1–248 | 2026-12-15T04:27:00 | `4ed9301e1474127a3948b2d1e63109f7cc2ddc6c6e6840d039c29146d6ee1afd` |
| `alternativas/finito_perfil.md` | N318 · 17–89 | 2026-12-15T04:07:37 | `886cded1f8c94c9ba653e1d510b6cd571dc254060ce080214f217092ace7bc51` |
| `alternativas/finito_campo.md` | N319 · 7–143 | 2026-12-15T04:12:29 | `05e64be471630296cb699c293afe782a15a88aa1746cb46c86eebbb2f14d9108` |
| `lecturas/intercambio_cuantitativo.md` | N317 · 7–315 | 2026-12-15T04:00:32 | `b7e92149360b63762d53a124d1919577bcb8c2782954a8a70a7cc0e1217e8ce2` |
| `lecturas/revisar_intercambio.md` | N320 · 1–288 y 289–449 para contraste | 2026-12-15T04:13:25 | `88a2c3afb283ae24d19b9dbb451e02b7a8393af5fe9be9f699bb6c3a05215aa2` |
| `lecturas/revisar_campo.md` | N322 · 1–185 | 2026-12-15T04:25:20 | `1177801fe4d62fb29305c21cc7703a40b98fd79a6996fb786464dd8422fea5c9` |
| `alternativas/semilla_tasa.md` | N314 · 7–58 | 2026-12-15T04:03:04 | `f20b88b06ecd75ab5865be632fa0debaab81a88c14c33aff1f0f7e29cafe54fe` |
| `prueba/01_modelo.md` | 5–22 | 2026-12-14T18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| `prueba/60_compacidad.md` | 24–71, 121–198 | 2026-12-14T18:25:20 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| `prueba/61_conversion.md` | 5–67 | 2026-12-14T23:02:18 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| `prueba/70_interfaces.md` | 44–51 | 2026-12-15T00:52:20 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| `prueba/72_unicidad.md` | N297 · 19–80 | 2026-12-15T03:47:20 | `6343eccc7c41dc280954790e4f6afa5ebb2972aa96a2fd17b30f70e369d669d0` |
| `lecturas/horizonte.md` | N310 · 7–29, 304–345 | 2026-12-15T03:54:10 | `a19bd033d8727e0191f594f6360c95862afd25157eb0197e9eebf08cdaec640f` |
| `prueba/74_osbd.md` | 5–20 | 2026-12-14T22:45:07 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |

El dictamen usa las comparaciones ya auditadas para una sola entrada y la referencia, sin volver a probar desde cero sus dependencias. El cambio de derivas y las estimaciones nuevas de las trayectorias se comprobaron aquí con las leyes y el orden de los parámetros de N323. El resultado es local en las cuatro variables, con precios y fases deterministas. No se afirma una realización común en todos los parámetros.
