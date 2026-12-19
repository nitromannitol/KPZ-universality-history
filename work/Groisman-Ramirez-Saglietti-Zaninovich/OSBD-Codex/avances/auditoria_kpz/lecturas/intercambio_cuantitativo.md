# Intercambio cuantitativo de losas a tiempo finito

Propuesta de prueba del agente oponer_hueco, 15 de diciembre de 2026. Nota auxiliar para una segunda lectura. **Resultado condicional** a la comparación individual en §1 y a los controles indicados. Se da una ruta completa desde esa comparación hasta las evaluaciones de una hoja. No se toma como premisa la ley límite de OSBD. Los puntos clave son el descuento lineal de (Tramo) en el pegado, una elevación local de la entrada para trasladar el evento de separación y una cancelación de orden uno con incrementos truncados. Los parámetros se eligen antes de los límites.

## 1. Insumos y objetivo

Usamos las unidades y el núcleo crudo $A_{s,t}$ de [N293](../alternativas/finito_barreras.md), líneas 5–15. $R_{s,t}$ denota el paisaje dirigido. El tiempo macroscópico total es uno y el físico es $T$. Los tiempos, el precio $r$ en un compacto interior, la fase $\theta\in[0,1)$ y las listas de puntos son deterministas. Toda uniformidad que sigue es exterior. Las curvas iniciales son independientes de los campos. Escribimos $A^{\rm fin}$ si una evaluación final usa $H^+$ en lugar de $H$. En cualquier composición se conserva $-\infty$ sin acceso.

Sea $l\ge2$ entero. Un error es **rápido** si para cada $m>0$ valen $C_m l^{-m}$ como cota de su módulo y $T\ge\exp(l^{a_m})$, $l\ge l_m$, como condiciones suficientes, con $C_m,a_m,l_m$ fijos. Los exponentes pueden depender del compacto y de todos los exponentes polinómicos que se hayan prefijado. Para probabilidades se usa la misma convención. En cada aplicación se requiere sólo un número finito de precisiones. Se permiten sumas de longitud polinómica y factores polinómicos en $l$, también después de cambiar unidades en una duración $w\in[l^{-1},1]$. En efecto $wT\ge\exp(l^{a})$ si $T\ge\exp(l^{a+1})$ para $l$ grande.

Además de la composición y la independencia de los intervalos, se toman como insumos los controles de [60](../prueba/60_compacidad.md), [61](../prueba/61_conversion.md), las unidades de [74](../prueba/74_osbd.md) y las propiedades de referencia verificadas en [horizonte](horizonte.md), §§1, 4 y 8. En particular se usa la ley conjunta del horizonte estacionario, su invariancia reanclada para $R$ y (Columna) de [N297](../prueba/72_unicidad.md). El insumo adicional que se ha de probar por separado es el siguiente.

**Comparación individual (CI).** A duración uno, para todo exponente fijo $b$, para cualquier lista no vacía de a lo sumo $l^b$ espigas y a lo sumo $l^b$ destinos con posiciones y alturas en módulo $\le l^b$, la distancia acotada Lipschitz entre los vectores de salida de $A$ y de $R$, en norma máxima, es rápida. En una evaluación real de la salida se puede rellenar por cero la falta de acceso. También basta la misma estimación para las leyes de los perfiles completos en norma uniforme en ventanas polinómicas. No se requiere una comparación para dos entradas conjuntas.

Definimos las escalas de intercambio por
$$
 d=l^{-1},\qquad \ell=d^{2/3},\qquad u=\ell^{-1/1000},
 \qquad L=u^{10},\quad q=\ell u^3,\quad \alpha=\sqrt\ell\,u^4 .
$$
Fijemos $1\le k\le v\le u^{1/10}$ y $|x_i|,|y_i|\le v$, $1\le i\le k$, permitiendo repeticiones. Para $B_i$ brownianos bilaterales independientes de varianza dos y pendientes $a_i=i/(k+1)$, anclados en cero, sea $U=(U_i)$ el horizonte de N297, líneas 44–71. Denotemos por
$$
 Y_P=((P_{0,1}U_i)(y_i))_{i\le k}
$$
el vector de salidas con su nivel absoluto para cada campo. Para cualquier familia medible de tests $\varphi_B$ en $\mathbb R^k$ de módulo y constante Lipschitz en norma máxima $\le1$, dos veces continuamente derivables con derivadas segundas de módulo $\le C v^2$, probaré
$$
 \mathbb E_B\left|\mathbb E_A\varphi_B(Y_A)
                     -\mathbb E_R\varphi_B(Y_R)\right|
                  \le C' u^{-1/5}.
 \tag{Horizonte finito}
$$
La cota usa $T\ge\exp(l^{a})$ y $l$ suficientemente grande para un $a$ fijo. El lado izquierdo permite todos los pesos borelianos de las curvas iniciales, incluidos los signos de diferencias de medias. Con las rampas de ancho uno se deducirá para $T\ge\exp(\exp(v^{13}))$ y $v$ grande
$$
 d_{\rm BL}\left(
    \operatorname{Ley}((A^{\rm fin}_{0,1}(x_i;y_i))_{i\le k}),
    \operatorname{Ley}((R_{0,1}(x_i;y_i))_{i\le k})
             \right)\le C/v .
 \tag{Hoja finita}
$$
Los exponentes son suficientes para obtener una potencia del doble logaritmo en una hoja. No se optimizan.

## 2. Uso de una sola transición

### 2.1. Extensión a intervalos compactos

De (CI) se deduce la comparación rápida a entrada continua $F$ en un intervalo compacto no vacío $J$, con valor inactivo fuera de $J$, para la salida en norma uniforme en un intervalo compacto $I$. Se permiten tamaños polinómicos fijos en $l$ de las posiciones, las longitudes, $\|F\|_\infty$ en $J$, su seminorma de Hölder de exponente $1/4$ allí y las cotas y constantes Lipschitz de cada test de la salida. La afirmación vale para $A_{s,t}$ y $R_{s,t}$ con $w=t-s\in[l^{-1},1]$.

Primero se reduce por cambio de escala a duración uno y tiempo físico $S=wT$. La fase nueva es la parte fraccionaria de $\theta+cTs$ después de trasladar las filas por su parte entera. El núcleo sobre coordenadas $w^{2/3}x,w^{2/3}y$, dividido por $w^{1/3}$, es el de N288, líneas 7–20, a tiempo físico $S$. La entrada se transforma en $w^{-1/3}F(w^{2/3}\cdot)$. Las cantidades anteriores siguen siendo polinómicas. La referencia tiene el mismo cambio de escala. Los precios y las constantes físicas de la carta original se mantienen.

A duración uno y en una caja $[-l^b,l^b]^2$, los datos crudos tienen acceso en toda la caja salvo excepción rápida. Además, para cada $j>0$ se puede escoger un paso $l^{-p}$ con $p$ fijo suficientemente grande de modo que la oscilación de los valores reales en parejas de puntos de la caja a distancia máxima $l^{-p}$ sea $\le l^{-j}$ salvo excepción rápida. Para el paisaje se obtiene de [DOV v7, proposición 10.5](https://arxiv.org/pdf/1812.00309v7#page=57), aplicando la cota al residuo parabólico y sumando $O(l^b l^{-p})$ por la parábola.

Justificamos esa misma afirmación en OSBD sin exigir uniformidad de (Puente-E) en radios crecientes. Cubrimos la caja por cuadrados solapados de lado fijo, de modo que pares a distancia $\le1/2$ quepan en uno. En el cuadrado de centro $(x_0,y_0)$ tomamos
$$
 c'=c+\tau S^{-1/3}(y_0-x_0),\qquad r'=(v')^{-1}(c').
$$
Se usa aquí $v(r)$ para la velocidad y $v$ sin argumento para el tamaño de la lista. Las pendientes $r'$ quedan en un compacto interior ampliado con $|r-r'|\le C l^b S^{-1/3}$. Sea $\theta'$ la fase del tramo y $K=\lfloor\theta'+\tau S^{2/3}x_0\rfloor$. Tras la traslación por $-K$ se pueden usar en la carta de 60 para $r'$ las coordenadas
$$
 x'=\frac{\theta'+\tau S^{2/3}x-K}{S^{2/3}},\qquad
 y'=\frac{\theta'+cS+\tau S^{2/3}y-K-c'S}{S^{2/3}} .
$$
Son acotadas, afines de Lipschitz uniforme y representan exactamente las filas originales trasladadas. La altura se divide por la constante original $\sigma S^{1/3}$. El cambio del centrado del numerador a las filas $i,j'$ de la pareja es $(r-r')(j'-i)-S(v(r)-v(r'))$. Su oscilación a paso $h$ en unidades de altura es $O(l^b(h+S^{-2/3}))$.

En la caja fija de la nueva carta, la interpolación de 60 tiene seminorma de Hölder $1/4$ de toda norma fija acotada uniformemente. En efecto se suma en los niveles diádicos $k'$ el máximo absoluto de las aristas multiplicado por $2^{k'/4}$, usando momentos de orden mayor que 48 en la estimación $C_p2^{-k'(1/3-4/p)}$ y la interpolación multilineal por debajo del último nivel. Por 60, líneas 185–196, el error uniforme frente al campo con piso es $O_{L^p}(S^{-1/40})$ y la falta de acceso crudo simultáneo es exponencialmente improbable. Hacemos unión sobre $O(l^{2b})$ cuadrados. Exigir que las seminormas sean $\le l$ cuesta una excepción rápida por Markov de orden arbitrario. El error con factor $S^{-1/40}$ también es rápido. Esto da el módulo anunciado, aumentando $p$ en el paso $l^{-p}$ según $b,j$.

Tomemos en $I,J$ mallas de paso a lo sumo $l^{-p}$ con los extremos. En $J$ reemplazamos la entrada por las espigas de las alturas de esos nodos. El módulo de la entrada y el del núcleo dan una pérdida uniforme arbitrariamente pequeña en potencias de $l$. Interpolando en $I$ las salidas de la malla tenemos esa misma precisión en norma uniforme, también para el campo escalonado. Los tests se pagan con su cota en las excepciones. La aplicación que interpola valores finitos no aumenta la norma máxima de las diferencias. Componer con ella el test buscado permite usar (CI) en las dos listas polinómicas. Una precisión concreta se fija antes del paso de malla, luego se invoca (CI) para ese tamaño de lista y la precisión necesaria. Esto evita una dependencia circular entre la elección de precisión y el número de nodos.

### 2.2. Exterior aleatorio y funciones de la salida

A exterior fijado se admiten maximizaciones de la salida sumada a una función acotada conocida del exterior en una unión compacta de intervalos cerrados, y listas de esas maximizaciones, pues la aplicación es $1$-Lipschitz en normas máximas. La función adicional puede tener discontinuidades de malla y cota arbitraria. Lo importante es la cota del test compuesto. Las salidas escalonadas tienen partición determinista para fase y precio fijos. Se usan los supremos con las caras realmente permitidas y se pueden calcular en puntos interiores densos más extremos y puntos de salto. Se admite un valor de reemplazo fijo para los argumentos que no sean viables. La falta de acceso a algún par de los dos compactos tiene costo rápido por §2.1.

Los perfiles y tests pueden depender de datos exteriores independientes de la losa del paso. Se restringe al conjunto exterior que satisface las cotas deterministas necesarias y se integra al final. Para suprimir una mala elección exterior basta la probabilidad de su fallo por la cota del test. Esta práctica no autoriza condicionar la comparación en que la losa misma cumpla sus cotas de regularidad.

## 3. Intercambio y recorte del paso

Para $s\in[0,1]$ interpolamos por
$$
 Y_i^{s}=\big(A_{s,1}(R_{0,s}U_i)\big)(y_i).
$$
Se usa la identidad a duración cero. Tomamos $B,R,A$ independientes y la misma fase de $A$ para todas las sublosas. Entonces $Y^0=Y_A$, $Y^1=Y_R$. Fijemos
$$
 \gamma=\frac{\lceil l/u\rceil}{l},
$$
de modo que $u^{-1}\le\gamma\le2u^{-1}$ para $l$ grande. Para cada paso de $s$ a $t=s+d\le1-\gamma$ de esta malla, sean
$$
 H_i=R_{0,s}U_i,\quad \bar H_i=H_i-H_i(0),\qquad
 G_i(z)=A_{t,1}(z;y_i),\qquad
 V_i(P)=\sup_z\big((P H_i)(z)+G_i(z)\big).
$$
El exterior de cada paso está formado por $B,R_{0,s},A_{t,1}$, con la convención en cero. Ambas elecciones $P=A_{s,t},R_{s,t}$ son independientes de ese exterior. Por composición, la primera da $Y^s$ y la segunda $Y^t$. Para OSBD la parametrización $i_s(x)$ recorre todas las filas y el centrado se suma exactamente. Con entradas continuas se supremiza dentro de cada celda semiabierta. Al pasar de una hoja a la siguiente se conserva su fase, de modo que nunca se mezclan dos filas por tomar indebidamente ambos lados de un salto. A tiempos físicos positivos los orígenes viables de una fila son finitos casi seguramente. Los vectores completos de salidas son reales, también fuera de los recortes, por esos orígenes y el competidor de la misma fila física, o por (Global) en el paisaje.

Por el [teorema 2.1 de BSS v8](https://arxiv.org/pdf/2203.13242v8#page=7), los $\bar H_i$ tienen la ley conjunta del horizonte estacionario y son independientes de los $G_i$. No se pide independencia entre $\bar H$ y $B$. Sólo se usa la ley del horizonte **sin condicionar** para estimar los errores que se sumarán contra pesos acotados de $B$.

### 3.1. Mayorantes y competidores

Con probabilidad de fallo rápida en cada paso, simultáneamente en $i$ y para las dos losas centrales, se tienen las cotas siguientes. Las constantes pueden depender de las unidades en el compacto de precios.
$$
 \begin{aligned}
 |\bar H_i(x)|&\le 2|x|+u,\\
 G_i(z)&\le C u-32|z-y_i|,\qquad G_i(y_i)\ge-C u,\\
 P(x;z)&\le C u(1+|x|+|z|)^{1/4}-32|x-z|,\\
 P(x;z)&\le C\sqrt\ell\,u-8|x-z|/\sqrt\ell
                       &&(|z|\le L),\\
 P(z;z)&\ge-C\sqrt\ell\,u&&(|z|\le L).
 \end{aligned}
 \tag{Control}
$$
La primera cota se sigue de las dos ramas de un browniano con deriva de módulo menor que uno contra rectas de pendiente absoluta dos. Para las otras cotas explicito la elección de los ejes.

* En unidades de una sola losa de duración física $S$ y tiempo macroscópico reescalado a uno, (Tramo) da para todos los orígenes $x'$ y destinos $z'$ en una ventana unitaria fija un mayorante $Z-A_0|x'-z'|$ del núcleo, con $A_0$ tan grande como se quiera fijado de antemano. Las normas de $Z$ a todo orden son uniformes en la posición de esa ventana al trasladar el eje. El redondeo cuesta $O(1)$ en estas unidades. El piso en las parejas diagonales de toda la ventana se obtiene por (Puente-E) en una caja fija, salvo fallo de acceso de probabilidad exponencialmente pequeña en $S$. En el paisaje se obtiene el mismo mayorante y piso en una ventana unitaria por traslación y (Global), absorbiendo el crecimiento en el origen en el descuento cuadrático. Para $G_i$ usamos la duración $w=1-t\in[\gamma,1]$ y la ventana que contiene $y_i/w^{2/3}$. Al volver a sus unidades el descuento es $A_0 w^{-1/3}|z-y_i|$. Para $P$ usamos la duración $d$ y se suman los fallos sobre $O(1+L/\ell)$ ventanas unitarias. Aquí $d^{-1/3}=\ell^{-1/2}$. Exigir $Z\le u$ en todas estas aplicaciones tiene costo rápido tomando el orden de momentos después del exponente de la unión.
* Para el tercer renglón, válido aun con $z$ no acotado, se aplica en OSBD (Tramo) en el horizonte físico completo $T$ al tramo $[Ts,Tt]$. Su duración relativa con corrección de red es $\delta=d+1/T$. La potencia $\delta^{1/4}$ es acotada, el peso $(1+|z|)^{1/20}$ está dominado por el indicado y el descuento se puede elegir mayor que 32 después de convertir las unidades. La perturbación de las posiciones por redondeo en el término con $\delta^{-1/3}$ es $O(T^{-2/3} d^{-1/3})$. En el paisaje, (Global) en duración $d$ da el mismo mayorante al usar $-b^2/d\le-32|b|+256d$.
* Se puede exigir además acceso de todas las parejas sobre las ventanas cerradas de radio $4L$ para los tramos centrales y finales. Se obtiene en §2.1 o directamente por la probabilidad de fallo de acceso en un cono interior y la unión sobre las filas. Sus velocidades se apartan de $c$ a lo sumo en $O(L T^{-1/3}/d)$, uniformemente pequeñas en el régimen usado. Si se cuentan filas físicas se usa la cola exponencial en $dT$ para absorber su número. No se paga una potencia de $T$ con un error que sea sólo rápido en $l$.

Por la diagonal en $y_i$ hay un competidor de valor al menos $H_i(0)-C'u$ para el supremo de $H_i+G_i$ y para $V_i(P)$. Si se restan $H_i(0)$ y los términos constantes, el mayorante de la puntuación de $x,z$ en $V_i(P)$ queda dominado por
$$
 2|x|-32|x-z|-32|z-y_i|
          +C u(1+|x|+|z|)^{1/4}.
$$
Como $|x|+|z|\le |x-z|+2|z-y_i|+2|y_i|$ y $|y_i|\le u^{1/10}$, fuera de $|x|,|z|\le L/2$ el mayorante es menor que el piso menos uno para $l$ grande. Lo mismo vale para $H_i+G_i$ fuera de $|z|\le L/2$.

### 3.2. Descuento lineal y celdas de pegado

En cada celda cerrada de longitud $q$ de la partición $q\mathbb Z$ que toca $[-2L,2L]$ exigimos para cada $i$ una oscilación de $\bar H_i$ de a lo sumo $\sqrt q\,u=\sqrt\ell\,u^{5/2}$. Las derivas son de módulo a lo sumo uno. La reflexión y la unión polinómica dan fallo rápido. En la unión de esas celdas exigimos también seminormas de Hölder de exponente $1/4$ en cada celda a lo sumo $u$, lo que cuesta una excepción rápida por momentos de todos los órdenes. Estos requisitos son exteriores.

Sean $D$ la unión cerrada de las celdas de pegado y $F$ cualquier perfil anclado en el extremo izquierdo de $D$ e inactivo fuera, continuo en $D$ y que en cada celda copia incrementos de alguno de los $H_i$ o es constante. Sus cotas de altura y seminorma $1/4$ son polinómicas, usando la suma sobre el número de celdas. Lo mismo vale para cada $\bar H_i|_D$. Para $f=F$ o $f=H_i|_D$ y $z\in[-L,L]$, si $|x-z|=b\ell$ con $x\in D$,
$$
 |f(x)-f(z)|\le(2+b/u^3)\sqrt\ell\,u^{5/2}.
$$
En efecto el segmento corta a lo sumo $2+b/u^3$ interiores de celdas. Combinando con (Control), en unidades $\sqrt\ell$ el exceso de la puntuación sobre $f(z)$ está acotado por
$$
 C u+2u^{5/2}+b\,u^{-1/2}-8b .
$$
Para $b\ge u^3$ es menor que $-C u$ con margen creciente, así que se excluye frente a la diagonal. El término $b\,u^{-1/2}$ es la razón de usar el módulo de la celda $q$ entera. Un encadenamiento que cobrara $u$ por cada paso $\ell$ no permitiría absorberlo con este descuento lineal. Para $H_i$ sin restricción, los $x$ exteriores a $D$ se excluyen también cuando $|z|\le L$ por la cuarta línea de (Control), pues $|x-z|\ge L$ y $|\bar H_i(x)-\bar H_i(z)|\le 2|x|+2|z|+2u$. Se concluye
$$
 \begin{aligned}
 |(P f)(z)-f(z)|&\le C\sqrt\ell\,u^{5/2}<\alpha/3,\\
 (P f)(z)&=\sup_{|x-z|<q}\{f(x)+P(x;z)\}
 \end{aligned}
 \tag{Celda}
$$
también para $H_i$ completo. La estimación de los competidores excluidos tiene margen positivo. No se presupone que el supremo se alcance en una celda semiabierta.

## 4. El exterior, la compatibilidad y la comparación con una sola entrada

Sea $\mathcal O$ el exterior de §3. Definimos usando exclusivamente $\mathcal O$
$$
 m_i=\sup_{z\in[-L,L]}(H_i(z)+G_i(z)).
$$
Para cada $i$, sea $D_i$ la unión de las intersecciones no vacías de las celdas cerradas de paso $q$ con $[-L,L]$ en las que el supremo de $H_i+G_i$ sobre dicha intersección sea al menos $m_i-\alpha$. Es un compacto y contiene una celda que realiza el máximo **de los supremos**, pues la partición es finita. En falta de acceso se adopta una convención medible, por ejemplo $m_i=H_i(0)$ y $D_i=\{0\}$ si $G_i$ es inactiva en todo $[-L,L]$. En los cálculos de comparación se excluyen los exteriores que no dan acceso simultáneo en la caja correspondiente. Este rechazo cuesta una excepción rápida.

En el evento de control, $m_i$ es también el supremo global y el de $[-2L,2L]$. Por §§3.1–3.2,
$$
 |V_i(P)-m_i|\le\alpha,\qquad
 V_i(P)=\sup_{z\in D_i}\{(P H_i)(z)+G_i(z)\}.
 \tag{Destino}
$$
En efecto fuera de $D_i$ dentro de la ventana se pierde al menos $\alpha$ en $H_i+G_i$ y la variación de la losa cuesta menos de $\alpha/3$. Fuera de la ventana rige el recorte global.

En las celdas de $D$ se activa $i$ cuando la distancia de la celda a $D_i$ es a lo sumo $q$. El exterior es incompatible si alguna celda tiene índices activos $i<j$ con $H_j-H_i$ no constante allí. Todo se mide por los datos exteriores. En cada celda de $D$ elegimos el menor activo y copiamos sus incrementos, o elegimos incrementos cero si no hay activos. Se construye así el perfil $F$ de §3.2. En compatibilidad, para $z\in D_i$ los incrementos de $F$ coinciden con los de $H_i$ en $[z-q,z+q]$ por actividad de $i$ en todas las celdas tocadas y continuidad en los bordes. Por (Celda) y (Destino),
$$
 V_i(P)=\sup_{z\in D_i}
      \{(P F)(z)-F(z)+H_i(z)+G_i(z)\}.
 \tag{Una entrada}
$$

El lado derecho da un test de un solo perfil de salida en $[-L,L]$, mediante una aplicación $1$-Lipschitz hacia la norma máxima vectorial. Bajo la ley de la losa a exterior fijo comparamos este test para ambas elecciones de $P$ por §2. Se define incluso cuando falla el control de la losa y allí se devuelve un valor real a las salidas sin acceso. La diferencia con el test del vector original tiene costo de probabilidad rápida en la esperanza total, por la identidad en el evento bueno y el módulo acotado del test. Las condiciones exteriores de regularidad pueden imponerse porque sólo dependen de $\mathcal O$. En particular la afirmación sigue siendo válida contra todo peso boreliano de $B$ de módulo a lo sumo uno y multiplicando por el indicador de compatibilidad.

Para cada $i$ individual, en cualquier exterior regular, disponemos además de la comparación rápida de las medias de
$$
 g\ \longmapsto\
 {\rm clip}_{[-1,1]}\left(
   \sup_{z\in[-L,L]}\{g(z)+H_i(0)+G_i(z)\}-m_i
                    \right)
 \tag{Lineal truncado}
$$
sobre $g=P(\bar H_i|_D)$, por §2. El recorte $\mathrm{clip}_{[-1,1]}$ es la proyección al intervalo indicado. La constante $H_i(0)$ se resta en la entrada y vuelve dentro del test. Por el recorte global y (Celda) este funcional coincide, en el evento bueno, con el incremento $V_i(P)-m_i$. Lo utilizaremos en los exteriores incompatibles. En particular la comparación nunca exige que la salida individual tenga exactamente la ley del paisaje ni su media sin truncar.

## 5. La separación por elevación local

Probaremos, por paso y sin pesos adicionales, que
$$
 \mathbb P\{\mathcal O\text{ incompatible}\}\le C\ell^{0.9}.
 \tag{Separación finita}
$$
La prueba no requiere la ley conjunta de las columnas inversas del núcleo aproximante ni su densidad respecto del paisaje.

Fijemos una celda $I=[z-q,z]$ e índices $i<j$. Si $i$ está activo la celda toca $[-L,L]$ a distancia $\le q$, por lo que basta $|z|\le L+2q$. Hay un intervalo de $D_i$ dentro de $I+[-2q,2q]$ en que el supremo de $H_i+G_i$ llega al umbral $m_i-\alpha$. Aquí se usan la distancia de la celda a $D_i$ y el diámetro $\le q$ de cada intervalo que la compone.

Las condiciones de actividad de $i$ y de variación de $H_j-H_i$ en $I$ son invariantes por constantes verticales independientes. Por N297, líneas 59–71, podemos usar para ellas la representación
$$
 C_1(x),\qquad C_1(x)+\sup_{r\le x}(C_2(r)-C_1(r)),
$$
salvo anclajes, con $C_1,C_2$ brownianos independientes de varianza dos y derivas $a_i,a_j$, independientes de $G_i$. Sea $\mathcal B$ el evento de que el máximo corrido de $C_2-C_1$ aumente en $I$. Éste usa sólo las dos curvas. La probabilidad que se va a acotar es ordinaria, aun si el error de la losa se prueba finalmente con pesos de $B$. Es suficiente acotar el evento mayor de que $i$ esté activo y ocurra $\mathcal B$. Se ha descartado la actividad de $j$.

### 5.1. Retirada de la columna del núcleo finito

Tomemos $J=[-2L,2L]$ y $f=C_1-C_1(z)$ en $J$, inactiva fuera. Sea $\psi$ continua, igual a $2\alpha$ en $I+[-2q,2q]$, cero fuera de $I+[-3q,3q]$, lineal en los dos intervalos intermedios. Para $P'=A_{t,1},R_{t,1}$ escribimos
$$
 W(P')=(P'f)(y_i),\qquad W'(P')=(P'(f+\psi))(y_i).
$$
A curva fijada son evaluaciones de dos entradas individuales en el mismo destino. La diferencia está en $[0,2\alpha]$ cuando los valores son finitos. Se usa la misma función de truncamiento a $[-K,K]$ en ambos términos y se llama $\Delta(P')$ a la diferencia truncada, con $-\infty$ enviado a $-K$.

Podemos tomar $K=l^2$. Bajo el modelo finito, salvo excepción rápida, ambos valores están en $[-K,K]$. En efecto para $C_1$ también rige $|C_1(x)|\le2|x|+u$ salvo fallo rápido. Se aplican las cotas de $G_i$ de (Control) y el competidor $y_i\in J$. En estas condiciones, $W(A_{t,1})$ es asimismo el supremo sobre $[-L,L]$ por el recorte global aplicado a $C_1$. Si $i$ está activo, la definición de $\psi$ da $\Delta(A_{t,1})\ge\alpha$ incluso con supremos no alcanzados. No se usa un módulo del campo finito para esta inferencia.

Las entradas $f,f+\psi$ satisfacen las condiciones de §2 salvo fallo rápido. Para $f$ basta recortar los supremos y la seminorma $1/4$ de la curva en el intervalo de longitud $4L$, de crecimiento polinómico en todas las normas por escala y deriva acotada. La rampa tiene constante Lipschitz $2\alpha/q$, también polinómica. El tiempo disponible $1-t$ es al menos $\gamma$. Para cada una de las dos evaluaciones truncadas se condiciona en las curvas, se usa la comparación individual y se restituye el peso $\mathbf1_\mathcal B$. Así, con un error rápido $\mathfrak e$ que puede cambiar de línea en línea,
$$
 \begin{aligned}
 \mathbb P_A\{i\text{ activo},\mathcal B\}
 &\le \alpha^{-1}\mathbb E[\mathbf1_\mathcal B\Delta(A_{t,1})]
                      +\mathfrak e\\
 &\le \alpha^{-1}\mathbb E[\mathbf1_\mathcal B\Delta(R_{t,1})]
                      +\mathfrak e\\
 &\le 2\mathbb P_R\{\mathcal B,\ W'(R_{t,1})>W(R_{t,1})\}
                      +\mathfrak e .
 \end{aligned}
 \tag{Dos salidas}
$$
La división por $\alpha$ es polinómica. Cada media comparada usa una sola entrada. No se reemplaza por una estimación de la diferencia absoluta de las dos salidas en un acoplamiento.

### 5.2. El mayorante browniano

Denotemos la columna de referencia por $G=R_{t,1}(\cdot;y_i)$, $w=1-t$. El evento del último renglón de (Dos salidas) fuerza un punto en $I+[-3q,3q]$ con puntuación $C_1+G$ a lo sumo $2\alpha$ por debajo de su supremo sobre $J$. El intervalo $[z-u^{-28},z+u^{-28}]$ está dentro de $J$. La columna hacia atrás es una curva parabólica de Airy reescalada. Como se comprueba en [horizonte, §8.2](horizonte.md), por [Dauvergne v4, corolario 1.3](https://arxiv.org/pdf/2302.00097v4#page=4) su ley de incrementos alrededor de $z$ en $[z-w^{2/3},z+w^{2/3}]$ está dominada en probabilidad por una constante absoluta veces la de un browniano bilateral de varianza dos con deriva de módulo
$$
 \le 2w^{-1/3}+2|y_i-z|/w\le C u^{11}.
$$
Se usa la curva **parabólica** en esa comparación. La escala $w^{1/3}$ de alturas frente a $w^{2/3}$ de posiciones conserva la varianza dos.

El intervalo $[z-4q,z+3q]$ está en la ventana de dominación y los módulos de $G,C_1,C_2$ allí son $\le\alpha$ salvo excepción rápida. En efecto, $u^{11}q/\alpha=\sqrt\ell\,u^{10}\to0$ y $\alpha/\sqrt q=u^{5/2}$. Por el contacto y el incremento del máximo corrido en $I$ se siguen necesariamente
$$
 \begin{aligned}
 C_1(x)-C_1(z)+G(x)-G(z)&\le4\alpha
                  &&(x\in J),\\
 C_2(x)-C_2(z)-C_1(x)+C_1(z)&\le2\alpha
                  &&(x\le z).
 \end{aligned}
$$
La segunda desigualdad usa que el máximo sobre todo el pasado hasta $z$ se alcanza en $I$. Restringimos ambas a $|x-z|\le u^{-28}$ y descartamos las demás condiciones. Este intervalo cabe en el de dominación pues $w\ge u^{-1}$. La sustitución por el browniano se hace para las dos ramas conjuntamente, a $C_1,C_2$ fijos, sin imponer al sustituto ninguna relación con otros destinos.

En cada rama se cambia el parámetro a longitud uno y las alturas se multiplican por $u^{14}$. Las derivas están acotadas por $C u^{11-14}\le C$. Pongamos $h=5\alpha u^{14}$. A la derecha se requiere la supervivencia ordenada de dos brownianos independientes de varianza dos separados inicialmente por $h$, y a la izquierda la de tres separados sucesivamente por $h$. En esta última rama el orden es $C_2^--h<C_1^-<-G^-+h$ en los incrementos reescalados. Las ramas son independientes en el mayorante. Por el argumento del determinante de N297, líneas 191–197, verificado en [horizonte, §8.4](horizonte.md), los dos costos son $O(h)$ y $O(h^3)$ con constantes uniformes para derivas en un conjunto acotado. No dependen de una separación mínima entre $y_i,y_j$ ni del inverso de $a_j-a_i$.

El costo por celda y par resulta $O(h^4)=O(\ell^2 u^{72})$ más error rápido. Sumando en $O(L/q)=O(\ell^{-1}u^7)$ celdas y $\le k^2\le u^{1/5}$ pares,
$$
 \mathbb P\{\mathcal O\text{ incompatible}\}
      \le C\ell u^{79+1/5}+\mathfrak e
      \le C'\ell^{0.9}.
$$
Esto prueba (Separación finita).

## 6. Cancelación y suma a tiempo finito

Sea $\kappa(B)$ cualquier función boreliana de módulo a lo sumo uno. Para cada paso comparamos las medias de $\kappa(B)\varphi_B(V(P))$ en las dos losas. En compatibilidad el costo es rápido por (Una entrada). En incompatibilidad empleamos
$$
 \varphi_B(m)+\sum_{i=1}^k\partial_i\varphi_B(m)\,J_i(P)
$$
como aproximación, donde $J_i$ es (Lineal truncado). El vector $m$ es el mismo en ambas comparaciones y sus coordenadas son exteriores. Las derivadas primeras tienen módulo a lo sumo uno por la propiedad Lipschitz. El factor $\kappa(B)$, el indicador de incompatibilidad y cada derivada sólo dependen del exterior. Por tanto las dos medias de esta aproximación difieren en una cantidad rápida por §4 y la suma polinómica de términos. Se puede restringir de entrada al conjunto de exteriores regulares usado allí y en su complemento pagar el fallo mediante la cota del test. No se estima el error de la comparación individual bajo una ley de la losa condicionada en su buen funcionamiento.

Cuando valen los controles de ambas partes del paso y $\alpha\le1$, $J_i(P)=V_i(P)-m_i$. Taylor a lo largo del segmento da entonces costo de resto
$$
 C v^2\left(\sum_{i=1}^k |V_i(P)-m_i|\right)^2
       \le C v^2 k^2 \alpha^2 .
$$
Donde falla esta identidad basta el costo $2+k$ por truncamiento. Esto evita cualquier exigencia sobre la primera norma del máximo condicionado en un mal exterior. Por (Separación finita), tomando la esperanza en la ley ordinaria, el error total por paso queda acotado por
$$
 C v^2 k^2\ell^{0.9}\alpha^2+\mathfrak e
 \le C'\ell^{1.9}u^{8+2/5}+\mathfrak e
 \le C''\ell^{1.89}.
$$
Se ha usado sólo que $|\kappa|\le1$ para el costo de los sucesos excepcionales y de incompatibilidad. No se aplicó la estimación de probabilidad en una ley inclinada.

Al sumar sobre a lo sumo $l=\ell^{-3/2}$ pasos queda $O(\ell^{0.39})$. Para la parte final de duración $\gamma$ comparamos con el mismo vector $(H_i(y_i))_{i\le k}$ tomado en $s=1-\gamma$. A escala de la losa final los incrementos desde $y_i$ son brownianos de varianza dos y deriva $a_i\gamma^{1/3}$, independientes de esa losa. Los argumentos de (Control) con la ventana unitaria en torno a $y_i/\gamma^{2/3}$ dan, excepto con probabilidad rápida, cota superior de núcleo $C u^{1/20}-8|x'|$ en posiciones $x'$ relativas al destino e inferior en la diagonal $-C u^{1/20}$. La elección de $u^{1/20}$ en lugar de $u$ conserva excepción rápida al aumentar el orden de momentos. El incremento de entrada está acotado en módulo por $2|x'|+u^{1/20}$ salvo la misma clase de fallo por las dos ramas del browniano. Todo se toma simultáneamente en $k\le u^{1/10}$ índices. La norma máxima del cambio del vector en las unidades originales es entonces a lo sumo $C\gamma^{1/3}u^{1/20}$, y fuera de ese evento se paga la cota dos de la diferencia de tests. Por tanto el costo de la cola del telescopio es $O(u^{-1/3+1/20})$.

En conjunto, uniformemente en el peso inicial,
$$
 \left|\mathbb E[\kappa(B)(\varphi_B(Y_A)-\varphi_B(Y_R))]\right|
    \le C\big(\ell^{0.39}+u^{-1/3+1/20}\big)+\mathfrak e
    \le C' u^{-1/5}.
$$
Eligiendo el signo de la diferencia de medias condicionales en $B$ se obtiene (Horizonte finito). Sus constantes no dependen del peso. Las dos comparaciones de §2 que se usan en §4 y en §5 emplean precisiones polinómicas fijas después de todos los conteos y divisiones. Así basta un único exponente finito $a$ en la condición $T\ge\exp(l^a)$ de §1.

## 7. De la comparación múltiple a la hoja

Ordenemos las parejas de evaluación por $x_1\le\cdots\le x_k$, conservando el emparejamiento de destinos $y_i$. Sea $\varphi$ cualquier test de módulo y constante Lipschitz a lo sumo uno en la norma máxima. Al convolucionarlo con el producto de $k$ densidades suaves idénticas, de soporte en $[-v^{-1},v^{-1}]$ y obtenidas por escala de una densidad fija, resulta $\varphi^{(v)}$ de error uniforme $\le v^{-1}$, con las mismas cotas del test y sus derivadas segundas de módulo $\le C v^2$ por la norma integral de las derivadas de la densidad. Esto es uniforme en la dimensión, también para dos derivadas respecto de una misma variable.

Aplicamos (Horizonte finito) con
$$
 \varphi_B(z)=\varphi^{(v)}
        \big(z-(U_i(B,x_i))_{i\le k}\big).
$$
Aquí $U_i(B,x_i)$ es el horizonte reanclado de N297 en $x_i$. El test puede depender de $B$ justamente por la uniformidad exterior de los pasos anteriores. Sea $\Delta_B$ la diferencia de medias condicionales de este test, de módulo a lo sumo dos. Se tiene $\mathbb E_B|\Delta_B|\le C u^{-1/5}$.

Usamos las rampas de [N310, §7.2](horizonte.md). Para las curvas de pendientes $a_j=j/(k+1)$ se añaden las pendientes $jW$ en $[x_j-1,x_j]$ y $-2W$ en $[x_j,x_k+1]$, con $W=v^4$, derivada cero fuera y anclaje en cero. La energía es $\le C v^{11}$. La densidad $Z_\phi$ del cambio de las curvas de entrada tiene norma dos $\le e^{C v^{11}}$, pues se desplazan incrementos gaussianos de varianza dos por unidad, como en N310 §5. Entonces
$$
 \left|\mathbb E_B Z_\phi\Delta_B\right|
    \le \|Z_\phi\|_2(2\mathbb E_B|\Delta_B|)^{1/2}
    \le C e^{C v^{11}}u^{-1/10}.
$$
Con el cambio de ley las curvas siguen siendo independientes del campo respectivo. Cada vector al que se aplica $\varphi^{(v)}$ es ahora la salida desde el horizonte inclinado, menos los valores de entrada inclinados en las abscisas $x_i$.

Recordemos la verificación de la evaluación para precisar qué errores preceden al cambio de ley. Se trabaja con curvas originales y rampas añadidas. Una trayectoria $p_i\le\cdots\le p_1=x$ pierde frente a la diagonal en $x_i$ al menos
$$
 W\min(r_*,1),\qquad r_*=\max\{(x_i-p_i)_+,(x-x_i)_+\},
$$
en su parte de rampas, por N310 §§7.2 y 8.1. Para $r_*\ge1$ el exceso del término ordinario de la lista, incluido el campo, está acotado por $C v^3$ con excepción de probabilidad $C_m v^{-m}$ para todo $m$. En efecto los supremos a la izquierda de diferencias de curvas vecinas tienen cola exponencial de parámetro $1/(2(k+1))$, se permiten $v^2$ por vecino, el horizonte no inclinado tiene deriva $\le1$ y el campo descuenta al menos $4|x|$ salvo costo $O(v^3)$. Para $r_*\le1$, la parte positiva del exceso ordinario frente a la diagonal está acotada por
$$
 C v^{1+1/20}r_*^{9/20}
 +C v^{1/20}(r_*^{1/4}+T^{-1/40})
 +C v(r_*+T^{-2/3})
$$
con la misma convención de excepciones, por el módulo de las curvas y el módulo del campo en la carta centrada en la pareja. Estos controles son los de N310, §§4 y 7.2. La absorción del término lineal en $Wr_*/4$ y de cada potencia sublineal en otro $Wr_*/4$ paga $O(v^{-15/11}+v^{-19/15})$ más los términos de red. Esto se aplica también al supremo de la lista sin campo con extremo fijo $x_i$. En ambos supremos la diagonal es admisible en el evento de acceso. Restarlos cancela el reanclaje y el valor de la rampa diagonal. Resulta error $O(v^{-1})$ en norma máxima respecto de la hoja en las parejas prefijadas, incluyendo en las excepciones los fallos de acceso. El alcance es $T\ge v^{1200}$, que queda asegurado por la elección final. La comparación permite el valor con piso en las evaluaciones finales.

Se retira ahora la regularización de $\varphi$, en las dos leyes ya inclinadas, a costo total $2/v$. Por lo tanto
$$
 d_{\rm BL}\le C/v+C e^{C v^{11}}u^{-1/10}.
$$
No se paga por la inversa de la probabilidad de la concentración ni se multiplica el error del suavizado por la norma de una densidad.

Finalmente tomamos $l=\lceil\exp(v^{12})\rceil$, de modo que $u=l^{1/1500}$ y $v\le u^{1/10}$ para $v$ suficientemente grande. El segundo término es $O(v^{-1})$ y $T\ge\exp(\exp(v^{13}))$ implica $T\ge\exp(l^a)$ para cualquier exponente $a$ fijo y $v$ grande. Esto demuestra (Hoja finita) bajo los insumos de §1. En particular se puede tomar $v=(\log\log T)^{1/13}$ para una sola hoja. No se afirma esta misma potencia para la ley del campo a varios tiempos.


## Fuentes locales y control de versiones

Fechas de modificación de Chile según VERSIONES.tsv. Se recalculó cada SHA-256 sobre los archivos leídos. Las fuentes primarias externas verificadas en N310 se indican junto a las fórmulas que las requieren.

| Fuente | Líneas | Fecha | SHA-256 |
|---|---|---|---|
| [N293 · alternativas/finito_barreras.md](../alternativas/finito_barreras.md) | 5–15 | 2026-12-15T03:33:52-03:00 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| [N288 · alternativas/finito_entrada.md](../alternativas/finito_entrada.md) | 7–28, 30–44 | 2026-12-15T03:25:44-03:00 | `1c10fb64b78cdb49f81304dc97609b7608f7c2746dac0fd71ec6774e5160347b` |
| [N001 · prueba/60_compacidad.md](../prueba/60_compacidad.md) | 5–30, 97–117, 121–196 | 2026-12-14T18:25:20-03:00 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| [N168 · prueba/61_conversion.md](../prueba/61_conversion.md) | 5–67 | 2026-12-14T23:02:18-03:00 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| [N156 · prueba/74_osbd.md](../prueba/74_osbd.md) | 5–20, 38–43 | 2026-12-14T22:45:07-03:00 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
| [N229 · prueba/70_interfaces.md](../prueba/70_interfaces.md) | 5–32, 44–58 | 2026-12-15T00:52:20-03:00 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| [N297 · prueba/72_unicidad.md](../prueba/72_unicidad.md) | 5–250 | 2026-12-15T03:47:20-03:00 | `6343eccc7c41dc280954790e4f6afa5ebb2972aa96a2fd17b30f70e369d669d0` |
| [N310 · lecturas/horizonte.md](../lecturas/horizonte.md) | 7–30, 102–183, 246–385 | 2026-12-15T03:54:10-03:00 | `a19bd033d8727e0191f594f6360c95862afd25157eb0197e9eebf08cdaec640f` |
