# Una tasa de potencia en la norma uniforme del campo

Estudiamos si las correcciones de la prueba de identificación permiten comparar el campo de OSBD con el paisaje antes de tomar límites. Esta propuesta parte de [N340](../lecturas/potencia_matriz.md), en particular sus cálculos para un número fijo de consultas. La expansión alrededor del máximo en una malla gruesa y la supresión de las actualizaciones interiores de la hoja para evaluar los pesos son fruto de una discusión con el autor de esa nota. Se explicitan los cambios respecto de la demostración para listas de tamaño fijo. La validez queda sujeta a la revisión de ambas pruebas.

## 1. Enunciado

Usamos la notación de [N293 §§1–2](finito_barreras.md) y [N319 §1](finito_campo.md). Se observa el modelo a tiempo ordinario con los relojes de Poisson. El precio $r$ varía en un compacto de $I$, la fase común $\theta$ en $[0,1)$. Son parámetros deterministas y la uniformidad es exterior. $A$ es el núcleo de OSBD centrado en la recta a precio $r$, crudo con valor $-\infty$ sin acceso. $A^{\rm fin}$ usa el piso $H^+$ antes de centrar, sólo en la lectura. $\widetilde A$ es su interpolación de [61](../prueba/61_conversion.md). $R$ es el paisaje dirigido estándar. Se usan los mismos factores $\sigma,\tau$ a ambos extremos de una consulta.

**Hoja.** Hay $a,C,u_0$ fijos tales que para cada $u\ge u_0$, $T\ge u^a$ y lista de $k\le u$ parejas deterministas $|x_i|,|y_i|\le u$ se cumple
$$
 d_{\rm BL}\left(\operatorname{Ley}((A^{\rm fin}_{0,1}(x_i;y_i))_{i=1}^k),
                  \operatorname{Ley}((R_{0,1}(x_i;y_i))_{i=1}^k)\right)
                       \le C/u .
 \tag{Hoja de potencia}
$$
Los tests tienen módulo y constante Lipschitz a lo sumo uno para la norma máxima. No se exige separación entre abscisas ni entre destinos.

**Campo.** Para cada $1\le p<\infty$ y compacto $\mathcal K$ en el interior $s<t$, existen $C,\rho>0$ tales que
$$
   W_p\big(\operatorname{Ley}(\widetilde A|_{\mathcal K}),
                  \operatorname{Ley}(R|_{\mathcal K})\big)
                          \le C T^{-\rho}
                          \tag{Campo de potencia}
$$
en norma uniforme. En el mismo acoplamiento se controla el supremo de la diferencia con $A^{\rm fin}$ en norma $p$. El núcleo crudo coincide con ese campo con piso en todo el compacto salvo probabilidad $C e^{-cT}$. No se afirma integrabilidad del crudo sin restringir al acceso.

No se utilizará aquí (Matriz-potencia) de N340 como caja negra. Sus constantes pueden depender del tamaño de la matriz. Se usan la exploración y las fórmulas de integración, pero codificando a lo sumo tres consultas completas a la vez.

## 2. Parámetros y controles exteriores

Sea $l$ entero grande. Escribimos como en N340 §§2–4
$$
 \begin{gathered}
 d=1/l,\qquad \ell=d^{2/3},\qquad v=\ell^{-\epsilon},\qquad
 \gamma=d\lceil v^{-200}/d\rceil,\quad L=v^{600},\quad V=v^{610},\\
 q=\ell^{0.998},\quad h=\ell^{0.992},\quad r_0=\ell^{0.974},\quad
 \alpha=\ell^{0.497},\quad\eta=\ell^{0.494},\quad\beta=\ell^{0.485}.
 \end{gathered}
$$
El parámetro $v$ de tamaño en esta prueba es distinto de la velocidad $v(r)$. Trabajamos con $k\le v$, $|x_i|,|y_i|\le v$ y $T\ge\ell^{-A_*}$. Se ordenan las consultas por $x_i$ creciente en sentido débil.

Las potencias en los prefactores $C v^C$ de los controles hasta §6 tienen exponentes que no dependen de cuán pequeño se tome $\epsilon>0$. Usaremos $e$ para costos a lo sumo $C_N\ell^N$ a cualquier orden fijo necesario. Como en N340, primero se fija $\epsilon$ pequeño, luego se puede pedir cada uno de un número finito de órdenes, tomando $l,A_*$ suficientemente grandes. En particular $e$ se puede sumar sobre números polinómicos fijos de sucesos. La precisión exigida a los controles de geometría interna de la representación se especifica en §7.

Se usa la familia de campos que a tiempo $s$ componen un pasado $R_{0,s}$ y un futuro $A_{s,1}$ independientes, con las respectivas hojas directas a tiempos extremos. En un paso $\gamma\le s<t=s+d\le 1-\gamma$, sean
$$
 \begin{aligned}
 H_i(x)&=R_{0,s}(x_i;x),\qquad G_i(z)=A_{t,1}(z;y_i),\\
 m_i&=\sup_z \big(H_i(z)+G_i(z)\big),\\
 X_i(P)&=\sup_{x,z}\big(H_i(x)+P(x;z)+G_i(z)\big),
                     \qquad P=A_{s,t},\ R_{s,t}.
 \end{aligned}
$$
Las leyes de los dos vectores son las de las consultas en el intercambio a $s$ y a $t$, por composición con fase común. Se conserva la inaccesibilidad en esa composición. Para dar sentido a tests acotados se puede rellenar por cero al final si alguna coordenada no es real, pues las excepciones se pagan en el acoplamiento con las cotas siguientes. Las curvas $H_i$, el futuro y los niveles auxiliares que introduciremos son independientes de la losa central $P$, manteniendo el acoplamiento interno de cada grupo de datos.

Para $P$ de cualquiera de los dos tipos se tienen los siguientes controles simultáneos salvo $e$.

1. Las alturas de $H_i,G_i$ en $[-4L,4L]$ son reales y de módulo $\le C v^C$. A distancias $\le b$, $q\le b\le1$, las oscilaciones de $H_i,G_i$ allí son $\le C v^C\sqrt b$, $\le C v^C b^{0.499}$ respectivamente.
2. En $m_i$ y $X_i(P)$ bastan las posiciones en $[-L/2,L/2]$. Para $|z|\le L$ se tiene $|(P H_i)(z)-H_i(z)|\le\alpha$ y sólo se requieren $|x-z|<q$. En particular $|X_i(P)-m_i|\le\alpha$.
3. Para todo $C_0$ fijo, sea $\mathcal B$ el evento de que en un intervalo de longitud $\le C_0 r_0$ en $[-2L,2L]$ varíe $H_k-H_1$ y que en él $H_i+G_i$ llegue a distancia $\le 10\beta$ de $m_i$ para algún $i$. Entonces, sin ninguna restricción previa sobre la exploración,
$$
                    \mathbb P(\mathcal B)\le C v^C r_0^{0.55}+e .
                    \tag{Pagar variación}
$$
Se puede tomar en su lugar el mayorante por uniones finitas de N340 §4.2.

Éstas son las afirmaciones de N340 §§3–4. Revisamos los cambios de alcance. La extensión de las posiciones hasta $v$ cabe en las cajas de radio $4L$ donde se usan las cartas a precio ajustado. En el piso diagonal exterior para el competidor en $y_i$ el descuento parabólico a duración $\ge\gamma$ se acota por $C v^{202}$, todavía absorbido en $C v^{300}$. El techo de N326 §6.2 desde un solo extremo es uniforme en la posición de ese extremo. Las uniones adicionales tienen a lo sumo $v$ términos. En (Pagar variación), si varía $H_k-H_1$ ha de variar $H_k-H_i$ o $H_i-H_1$. Se usa siempre una sola columna de OSBD, en una ventana de radio $V^{-30}$ que al variar la duración sigue dentro de la carta de semilla en que rige [N321](../lecturas/mejora_semilla.md). Esta comparación no requiere una tasa para varias semillas. Para $Q=(C_0+2)r_0$, el umbral $11\beta+C\ell^2$ sigue siendo $O(Q^{0.49})$, pues $0.974\cdot0.49=0.47726<0.485$. Basta por tanto (Celda-Airy) de [N326](../lecturas/separacion_airy.md), que se usa en la referencia tras transferir la columna por N340 §4.1. En la unión sobre $v$ etiquetas se agranda una potencia fija de $v$. Para $k=1$ o si todos los orígenes coinciden, el evento es vacío.

Salvo $e$ se tendrá oscilación $o(\eta)$ en longitud $2h$ y $o(\beta)$ en longitud $C_0r_0$ en la suma $H_i+G_i$. Usamos $0.992\cdot0.499>0.494$ y $0.974\cdot0.499>0.485$. Se fijan las constantes de longitud antes de tomar $\epsilon$ pequeño.

## 3. Una expansión con hasta tres niveles de integración

En $[-L,L]$ tomamos la malla fija $\mathcal N$ que lo divide en $\lceil 2L/r_0\rceil$ tramos iguales. Escribimos
$$
 R_0=\ell^{-1},\quad
 b_i=\operatorname{clip}_{[-R_0/2,R_0/2]}
            \max_{z\in\mathcal N}(H_i(z)+G_i(z)),\qquad B=2\beta .
$$
El recorte envía $-\infty$ al extremo inferior. En los sucesos buenos de §2 el recorte no actúa al tomar $\epsilon$ suficientemente pequeño y
$$
          0\le m_i-b_i\le\beta,\qquad
              |X_i(P)-b_i|\le\alpha+\beta<B .
              \tag{Base gruesa}
$$

Suavizamos el test Lipschitz por convolución con un producto de $k$ densidades suaves soportadas en $[-1/v,1/v]$, de una misma forma fija a escala $1/v$. El resultado $\varphi$ conserva módulo y constante Lipschitz, difiere en a lo sumo $1/v$ y cada derivada parcial de orden $p\le4$, con repeticiones admitidas, tiene módulo $\le C_p v^p$ por las normas integrales de las derivadas de las densidades. La constante no depende de $k$. El suavizado se paga sólo al comienzo y al final de todo el intercambio.

En cada paso expandimos $\varphi(X(P))$ en $b$. Los desplazamientos se toman recortados a $[-B,B]$. Esto sólo cuesta $O(e)$ en esperanza por (Base gruesa). El grado cero es común. Por Taylor unidimensional sobre el segmento, el resto después del grado tres tiene módulo $\le C k^4 v^4 B^4$. Quedan a lo sumo $C k^3$ monomios
$$
               \psi(b)\prod_{i\in D} 
           \operatorname{clip}_{[-B,B]}(X_i(P)-b_i)^{p_i}.
$$

La potencia se aplica después del recorte. Aquí $D$ es un conjunto de índices distintos, los $p_i$ enteros positivos suman $p\in\{1,2,3\}$, y $\psi$ es una derivada de grado $p$ con su coeficiente de Taylor. En norma máxima
$$
             \|\psi\|_\infty\le C v^p,\qquad
             \operatorname{Lip}(\psi)\le C k v^{p+1}.
$$
Usamos exactamente, para cada potencia,
$$
 \big(\operatorname{clip}_{[-B,B]}(X-b)\big)^m
 = B^m-\int_{-R_0}^{R_0}
       m(a-b)^{m-1}\mathbf1_{\{|a-b|\le B\}}\,\mathbf1_{\{X\le a\}}\,da .
$$
La fórmula es válida para desplazamientos negativos y exponentes pares. Los valores aislados de los niveles no afectan la integral.

Al multiplicar, el término sin pruebas de salida se cancela entre las dos leyes. Para cada conjunto no vacío $S\subset D$ se debe comparar
$$
 \begin{aligned}
    \mathbb E\int_{[-R_0,R_0]^S}
       &\psi(b) W(b_S,a)
           \prod_{i\in S}\mathbf1_{\{X_i(P)\le a_i\}}\,da,\\
   W(b_S,a)&=(-1)^{|S|}B^{p-\sum_{i\in S}p_i}
           \prod_{i\in S} p_i(a_i-b_i)^{p_i-1}
                       \mathbf1_{\{|a_i-b_i|\le B\}} .
 \end{aligned}
 \tag{Integral}
$$
De aquí en adelante las comparaciones de listas dependen sólo de $S$ con $|S|\le3$. El peso satisface
$$
               \sup |W|\le C B^{p-|S|}\le C,\qquad
            \int |W(b_S,a)|\,da\le C B^p .
            \tag{Peso}
$$

## 4. Exploración de los niveles de un monomio

Para cada vector de niveles deterministas $a$ se explora como en N340 §5, **usando sólo los índices de $S$**. La malla tiene paso $h'=2L/\lceil2L/h\rceil$. Al visitar $p'$ se marca si $H_i(p')+G_i(p')\ge a_i-\eta$ para algún $i\in S$. En ese caso se avanza $r'=\lceil r_0/h'\rceil h'$, de lo contrario un solo paso de malla. Se empieza en $-L$ y se sale por la derecha. Para cada marca se permiten salidas en $[p'-h',p'+r'+h']\cap[-L,L]$, de unión $C$. Se consideran las componentes $J_j=[l_j,r_j]$ de la unión de los $[p'-4h',p'+r'+4h']$ y los tramos $K_j=[l_j+h',r_j-h']$. Las salidas de $C$ en $J_j$ están a distancia al menos $2h'$ del complemento de $K_j$.

Por los controles de §2 y el argumento de N340 §5.1, en la lista verdadera basta imponer las pruebas de salida con $z\in C$. Fuera de $C$ en la ventana hay una posición visitada sin marca a distancia $\le h'$. Allí el margen $\eta$ domina las oscilaciones y $\alpha$. Fuera de la ventana los aportes no aumentan el máximo ya localizado. Si no hay marcas, ambos indicadores conjuntos son uno en esos controles.

Fijamos $M=12000$. Para cada nivel la probabilidad de más de $M$ marcas y un producto de indicadores igual a uno es $\le C\ell^5+e$. En efecto, $m_i\le a_i+\alpha$ para todo $i\in S$ en ese caso salvo $e$. Se aplica (Listas) de N340 §5.2 con a lo sumo tres etiquetas. Las posiciones originales de éstas pueden tener módulo hasta $v$, lo que sólo modifica una potencia fija en la cota simultánea de las oscilaciones de los puentes. El umbral $D$ de esa prueba sigue siendo $\le\ell^{-0.001}$ para $\epsilon$ pequeño. En particular conservamos el factor $O(\ell^{0.006})$ de la razón de colas para cada una de las mil celdas. Se integra contra el módulo del peso en el cubo de niveles de volumen $\le C\ell^{-3}$. El costo de descartar las listas de más de $M$ marcas en (Integral) es por tanto $\le C v^C\ell^2+e$.

Ahora las componentes $J_j$ son a lo sumo $M$, de longitudes entre $r_0$ y $C_M r_0$. Cada lista de marcas especifica todos los nodos visitados, con $O_M(1)$ de ellos dentro de las componentes por N340 §5.1. Además $\mathcal N$ aporta sólo $O_M(1)$ nodos dentro de las componentes porque su paso es $\ge r_0/2$. La cantidad de listas es polinómica en $\ell^{-1}$ con exponente fijo. Nos restringiremos a las listas con entre una y $M$ marcas.

## 5. Actualizaciones omitidas en la hoja

Fijado el monomio y $S$, se elige índice base $i_*\in S$, por ejemplo el menor. Si el grado es uno, necesariamente es la única consulta del monomio. Con la representación bilateral de [Dauvergne y Virág v4, teorema 14.2](https://arxiv.org/pdf/2104.08210v4#page=108), levantamos el pasado entero a un ensamble de Airy con primera curva $H=H_{i_*}$ en las unidades de la losa. El resto de las líneas y el exterior de $H$ en los $J_j$ se leen antes del remuestreo para cada lista prefijada. El mismo ensamble sirve para todas las listas de ese $S$. Para cada $i\le k$ escribimos
$$
                       M_i(z)=H_i(z)-H(z).
$$
Es cero para orígenes iguales. Usamos el sentido de lectura creciente si $x_i>x_{i_*}$ y decreciente si $x_i<x_{i_*}$, en el que $M_i$ es no decreciente.

En los segmentos exteriores vale (Propagar) de N340 §7. En el orden de lectura, para nodos sucesivos $u,w$ del exterior sin interior de $J_j$ entre ellos,
$$
                     M_i(w)=\max(M_i(u),K_i(u,w)),
$$
con $K_i(u,w)$ exterior. Antes de todas las ventanas hay un nodo inicial en que $M_i$ es exterior. Esto usa tanto los incrementos de última pasada sobre las líneas inferiores como la recuperación del nivel absoluto por un promedio hacia el infinito **anterior** a todas las ventanas. Los nodos que necesitamos son los de $\mathcal N$, los visitados y las dos puntas de cada ventana, con una cantidad finita a cada $l$. No se pide un costo cuantitativo para la convergencia de las fórmulas de DV.

Definimos $\overline M_i$ por la misma actualización en los segmentos exteriores, pero **copiando** el valor de entrada de cada $J_j$ en todo el intervalo, incluido el extremo de salida. En cada segmento exterior, para cada punto que se necesite se usa la fórmula desde la punta precedente en el sentido de lectura. En particular en cada $J_j$ la constante $\bar M_{ij}$ que resulta es exterior. Estos valores dependen de la lista prefijada. A cada nodo, y también en todos los puntos interiores de los $J_j$, se tiene
$$
       0\le M_i(z)-\overline M_i(z)
                \le W_J:=\sum_j\Delta_{J_j}(H_k-H_1).
                \tag{Omitir}
$$
En efecto el máximo con $K$ es creciente y 1-Lipschitz. En el recorrido de cada componente se pierde a lo sumo la variación de $M_i$ allí, acotada por la de $H_k-H_1$ por cruce, aun para las lecturas hacia la izquierda. En §2, $W_J\le C_M\beta$ simultáneamente para todas las listas consideradas. Para los términos de grado uno, $\bar M_{i_* j}=0$ exactamente.

Tomamos ahora $\bar b_i$ definido como $b_i$ sobre $\mathcal N$ pero con $H+\overline M_i$ en lugar de $H_i$. Entonces
$$
          \|\bar b-b\|_\infty\le W_J .
$$
La evaluación del vector $\bar b$ completo requiere solamente el exterior y $H$ en los $O_M(1)$ puntos interiores de $\mathcal N$. Sigue estando disponible el valor **verdadero** de $b_i$ para $i\in S$ mediante la codificación de N340 §§7–9, con los nodos interiores de $\mathcal N$ añadidos a los de la exploración. Mantendremos estos últimos $b_i$ verdaderos en $W$, hasta la cuantización fina.

## 6. Costo previo a enumerar las listas

Para cada lista verdadera con una a $M$ marcas cambiamos en (Integral) la derivada a $\psi(\bar b)$. Además, en el producto sobre $S$ se sustituyen los tests por
$$
          (P H)(z)+\bar M_{ij}+G_i(z)\le a_i
               \qquad(i\in S,\ z\in C\cap J_j).
               \tag{Pruebas reducidas}
$$
Conservamos el indicador de la lista verdadera y $W(b_S,a)$. La decisión de lista depende sólo de $H_i,G_i$, $i\in S$, y de $a$. El cambio no altera los $J_j$.

En los controles de §2, si $W_J=0$ no hay error. Para $z\in C\cap J_j$ la lectura de $P H_i$ y la de $P H$ sólo usan $x$ a distancia menor que $q$, dentro de $J_j$. Allí (Omitir) da igualdad. La derivada tampoco se modificó. Consideremos entonces $W_J>0$ y $W(b_S,a)\ne0$. En toda marca hay un $i\in S$ con valor de $H_i+G_i$ al menos
$$
              a_i-\eta\ge b_i-B-\eta
                       \ge m_i-\beta-B-\eta\ge m_i-4\beta .
$$
Cada componente contiene una marca. En una de ellas debe variar $H_k-H_1$. Por consiguiente estamos en el evento $\mathcal B$ de (Pagar variación), con una constante de longitud que depende sólo de $M$. El evento mayorante ha perdido toda dependencia en los niveles y en la lista.

En grado $p\ge2$ se acota la diferencia por el costo completo usando (Peso), $\le C v^C B^p \mathbf1_{\mathcal B}$ una vez integrada en $a$. Para $p=1$ las pruebas reducidas son las correctas porque sólo se usa la curva base. Así se gana una potencia de $\beta$ por la diferencia de la derivada, $\le C v^C\beta$. En ambos casos, el error en esperanza para el conjunto de listas de este término es
$$
       C v^C\beta^2 r_0^{0.55}+e
                     = C v^C\ell^{1.5057}+e.
                     \tag{Resto de la hoja}
$$
Se usó una única lista por muestra y vector de niveles en la integral de (Peso). El mayorante de §2 no se paga por lista. Los fallos de los controles previos cuestan $e$ por la cota de los tests, (Peso) y la uniformidad de las oscilaciones. En particular se ha evitado imponer o codificar la condición $W_J=0$.

## 7. Comparación de cada lista por barreras

Queda comparar las integrales modificadas en §6 con el indicador de cada lista concreta de entre una y $M$ marcas. Esta parte usa el costo de potencia de (Masas), no sólo el de (Una). Fijamos una lista determinista y un índice base como antes. Los dos experimentos tienen la misma ley del exterior. La comparación será a costo $O(\ell^N)$ por lista para cada orden prefijado necesario. La única potencia de $T$ que se necesita pagar después de enumerar se escoge una vez fijados esos órdenes.

### 7.1. La medida común y el número de variables

Usamos N340 §8 en las ventanas $J_j$. Recapitulamos las identidades. Si $K_j=[u_j,w_j]$, $a'_j=H(l_j)$, $b'_j=H(r_j)$, se fijan
$$
       c_1=a'_1,\qquad c_{j+1}=c_j+a'_{j+1}-b'_j .
$$
Se sortean las desviaciones libres de los conectores de longitud $h'$ y se representa $H=c_j+f$ sobre $K_j$, con $f$ bajo la medida $\mu$ de un movimiento browniano bilateral de difusión dos más nivel Lebesgue. Sobre los conectores se reconstituye $H$ mediante las cuerdas y las desviaciones. Se exige el orden de Gibbs en $J_j$ y se pondera por la densidad (Puentes unidos) de N340 §8.2, función sólo de las $2n$ puntas de $f$ en los $K_j$, donde $n\le M$. Bajo la medida así obtenida, incluidos los conectores y el exterior, se recupera la ley entera del ensamble y los incrementos añadidos entre las ventanas son puentes libres dadas las puntas.

Por (Trasladar salida) de N340 §8.3,
$$
                       (P H)(z)=c_j+(P f)(z)
                       \qquad (z\in C\cap J_j)
$$
salvo los fallos allí acotados bajo la representación que devuelve el ensamble. En particular los huecos no se recortan. En ellos, el desplazamiento $c_j$ y los cortes de los conectores hacen que las cuerdas no compitan a distancia $\ge q$. Esto convierte (Pruebas reducidas) en
$$
     (P f)(z)\le\min_{i\in S}(a_i-G_i(z)-c_j-\bar M_{ij}),
                    \qquad z\in C\cap J_j .
                    \tag{Salida de la lista}
$$
El lado derecho está fijado por los datos exteriores, incluidos los niveles de integración. La elección del índice base determina el mismo ensamble en ambas leyes. Las constantes $\bar M_{ij}$ están acotadas por $C v^C$ en los controles por (Omitir), usando los verdaderos valores de $H_i$ y $H$. Podemos descartar exteriores con exceso, falta de acceso del futuro en la ventana o tamaño de las puntas de $H$ mayor que la cota, con costo $e$. Estos descartes son exteriores. No se exige la validez de los controles de la losa central dentro del test.

Se codifican en cajas de paso $\xi$ las siguientes cantidades, aparte de datos exteriores.

* Las $2n$ puntas de $f$ y los valores de $H$ en los nodos interiores visitados o pertenecientes a $\mathcal N$.
* Para $i\in S$ solamente, los valores de los aproximantes (Corridos) de $M_i$ en los extremos de los $J_j$ y en los mismos nodos interiores.

El número de variables es acotado por **una constante absoluta**, porque $M=12000$ y $|S|\le3$. Los $k$ valores que se usan para evaluar la derivada se calculan desde la primera familia y los datos exteriores sin añadir una variable codificada por cada consulta.

### 7.2. Error de sustituir por los códigos

Sea $N$ un exponente grande fijo. Tomamos $D_1,D_4$ tales que los números de listas y de nodos de ambas mallas estén acotados respectivamente por $\ell^{-D_1},\ell^{-D_4}$. Es suficiente tomar $N>D_1+D_4+30$. Se puede aumentar $N$. En N340 §§8.1, 8.3 y 10.1 elegimos los cortes de aceptación y puntas con fallos $\le C\ell^{2N}$ en la representación original para cada lista. Las alturas de codificación, incluyendo los nuevos nodos, quedan en un intervalo de radio $\ell^{-D_3}$ con margen, por los controles, salvo $e$ y los fallos de los aproximantes. Los exponentes se toman fijos y se dejan márgenes al ampliar los cortes. En las puntas la densidad está acotada por una potencia de $\ell^{-1}$ y sus derivadas logarítmicas por $C\ell^{-D_6}$ con $D_6$ fijo, antes de fijar el paso.

Para cada lista se determinan los aproximantes de los $M_i$ a precisión $\xi$ salvo probabilidad $\le\ell^{2N}$ por N340 §7.2, en la ley verdadera. El paso $\xi=\ell^{D_5}$ se elige con $D_5>4N+D_6$ y el representante de la densidad se toma dentro de la caja de puntas, que respeta todos los cortes de esas puntas. Se tiene razón entre máximo y mínimo a lo sumo $1+\ell^{2N}$ para $\ell$ pequeño. La ley de todos estos errores y la definición de los aproximantes se pueden tomar independientes de $a$ para la lista determinista. En particular en §7.1, cuando una restricción adicional tiene costo $\ell^{2N}$ por los cortes de los conectores, se entiende incluida en el presupuesto de estos fallos, sin pedirle una cota rápida en todos los órdenes.

* La función $\psi(\bar b)$ se evalúa con error $\le C k v^{p+1}\xi$, pues todos los valores de $H$ usados tienen error $\le\xi$ y se usa $\overline M_i$ exterior. Los máximos y el recorte por niveles son 1-Lipschitz en norma máxima.
* Para $i\in S$, en los nodos de las dos mallas se reconstruye $H_i$ con error $\le3\xi$ mediante los códigos y (Propagar), como en N340 §10.2. Fuera de $J$ la fórmula usa la punta precedente en la orientación correspondiente y el valor $K_i$ exterior. El máximo de malla gruesa $b_i$ se recupera con el mismo error. No se condiciona en el acierto de los aproximantes.
* El indicador de lista puede cambiar sólo si alguno de los niveles $a_i$, $i\in S$, está a distancia $\le3\xi$ del valor de prueba $H_i(p')+G_i(p')+\eta$ en un nodo visitado, salvo los fallos presupuestados. El peso $W$ puede saltar si algún $a_i$ está a distancia $\le3\xi$ de $b_i\pm B$. Los centros verdaderos no dependen de $a$. En el resto de los niveles las partes polinómicas de $W$ cambian en $O(\xi)$ por la cota $B<1$ y el grado a lo sumo tres. Dentro del cubo de integración el volumen de las franjas excepcionales es $\le C\ell^{-D_4-3}\xi$. Se puede usar la cota burda porque ya se eligió el grado de precisión.
* (Salida de la lista) no se ha cuantizado. Es un test único válido como está, incluso si el núcleo es escalonado.

Las sustituciones cuestan $\le C\ell^N$ por lista bajo cada ley. En esta cuenta se puede usar $\epsilon<1/10$, $k\le v$, $\sup|W|\le C$, $\sup|\psi|\le Cv^3$ y volumen de niveles $\le C\ell^{-3}$. La aproximación relativa del peso de los puentes actúa antes de expandir indicadores. El error de geometría de la losa o de los datos se ha pagado con la cota de los tests en la ley verdadera. Los únicos requisitos que quedan en la integral son las decisiones codificadas, los cortes y las pruebas de entrada y salida.

### 7.3. Signo de las pruebas, alturas y comparación

Recordamos por qué basta (Masas) de N293. A código y exterior fijados, todos los pesos son numéricos. La prueba de salida ya tiene el signo superior. Para las pruebas de entrada se toma un piso común $-\ell^{-D_3}$ sólo en los $K_j$, aumentando $D_3$ si hace falta. Bajo la representación verdadera el costo de este piso es $e$. Se mantienen el piso y el orden de Gibbs en todas las expansiones.

Se usan dos diferencias de semirrectas por cada intervalo codificado. En las variables de nivel de $H$ o $f$ se conservan las pruebas inferiores. Las de (Corridos) se conservan como pruebas superiores del máximo corrido. Por la fórmula de N340 §7.1, también son pruebas inferiores sobre $H$. En los conectores $H$ es afín no decreciente en la altura interior. Por tanto cualquier prueba se puede pasar a una cota inferior en esa punta, o verificar sólo por el exterior y la desviación del conector. Lo mismo vale para el orden sobre la segunda curva. El orden estricto y el débil dan igual integral por la normal de coeficiente triangular de N340 §9.1 antes de desarrollar. Se usan las semiabiertas compatibles con cada signo, sin hipótesis sobre átomos de $M_i$.

Al recortar las alturas de pruebas inferiores se procede en el orden de N340 §9.2. Se expanden primero sólo las variables distintas de las puntas de $f$. En cada término, exigencias por arriba de $\ell^{-D_3}$ sobre $f$ implican un exceso real de $f$ dentro de los $K_j$, incluidas las restricciones heredadas de los conectores. Se pueden declarar imposibles a costo $e$ después de cualquier número polinómico prefijado de estos términos. En efecto todavía se mantienen la caja de puntas y el orden, y la densidad aproximada en esa caja es a lo sumo dos veces la verdadera. Las cajas de puntas son disjuntas. Sobre $K_j$, el control de $f$ usa el desplazamiento $c_j$ y las alturas reales $H$, sin dividir por la probabilidad de una caja. Las cotas inferiores por debajo del piso se absorben en éste. Se desarrollan entonces las cajas de puntas, de niveles ya acotados. Esta cuenta tampoco precisa una cota del número de niveles de la última pasada por el ensamble de Airy que se utilicen para aproximar los máximos corridos.

Quedan combinaciones con signo de las pruebas de (Masas) de N293. Los conjuntos de prueba se leen en conjuntos numerables densos con extremos de intervalos y de celdas, como en N340 §9.3, con al menos un nodo inferior de piso y uno superior de salida para el paso al límite por masa finita. El campo crudo actúa sobre el perfil entero, incluidos los huecos, sin extenderle un piso de prueba. En las coordenadas de duración uno de la losa central el total de cada diferencia de masas es a lo sumo
$$
                     C\sqrt\ell\,(Td)^{-\zeta}.
$$
El factor $\sqrt\ell$ viene del nivel Lebesgue de $\mu$. Se ha tomado $A_*$ suficientemente grande para que las posiciones y alturas de las pruebas, tras dividir por $\ell$ y $\sqrt\ell$ respectivamente, estén dentro de $(Td)^\zeta$. El máximo número de restricciones no interviene.

Como el número de variables codificadas es acotado, el número de cajas, el número de sumandos de las diferencias, todas las cotas de los coeficientes, el tamaño de los tests y el volumen de niveles son polinómicos en $\ell^{-1}$ con exponentes fijos. Se elige $A_*$ para dejar costo $O(\ell^N)$ tras multiplicar y sumar estos factores por lista. Es importante que el volumen de niveles sólo tiene dimensión tres aun cuando el test inicial actúe en $k$ coordenadas. Los recortes y la sustitución por códigos se cobraron antes, una sola vez, no por cada sumando.

## 8. Suma y extremos

La estimación anterior se integra antes de sumar sobre las $\le\ell^{-D_1}$ listas, reteniendo el indicador de la lista a través de sus valores codificados. En la prueba de (Resto de la hoja) se usaron las listas verdaderas y se cobró su error global **antes** de esta etapa. Por §§3–7 el costo del paso interior en el test suavizado es
$$
 C v^C\left(\beta^4+\ell^2+\ell^{1.5057}
                          +\ell^{N-D_1}\right)+e .
$$
Los factores de $v$ para las perturbaciones finas se pueden incluso absorber en $\ell^N$ como en §7. Las otras potencias de $v$ son fijas antes de elegir $\epsilon$, incluyendo la suma sobre los $\le C k^3$ monomios y las derivadas del test. Se elige $\epsilon$ suficientemente pequeño para §§2–6 y para que el costo sea $O(\ell^{1.503})$. Con ello se pueden hacer todas las elecciones posteriores de §7. Hay a lo sumo $l=\ell^{-3/2}$ pasos y $\epsilon$ se puede tomar menor que $0.003$. Por tanto el costo interior es $O(1/v)$.

En los dos pasos de longitud $\gamma$ se dejan comunes respectivamente la losa larga de OSBD y la del paisaje. La losa breve, desde el punto fijo $a_i$ de la consulta, da techo $C v^2\gamma^{1/3}-8\gamma^{-1/3}|z-a_i|$ y, sobre la diagonal, piso $-C v^2\gamma^{1/3}$, como en N326 §7. La larga da techo $C v^2$ y piso $-C v^4$ en esa opción diagonal porque su duración es al menos $1/2$ y la parábola allí cuesta $O(v^2)$. Así se excluye $|z-a_i|\ge v^{-40}$.

En esa ventana se toma una carta de la losa larga ajustada a la pareja fija de consulta, de precio a distancia $\le C v T^{-1/3}$ del original como en N340 §3.1. Por (Módulo) de esa nota el error en altura, incluida la conversión de precio, es
$$
        C v\big(v^{-40\cdot0.499}+T^{-c_*}
                             +v^{-40}+T^{-2/3}\big)\le C v^{-18}.
$$
El término de conversión variable usa sólo la diferencia de desplazamientos en filas. Para el paisaje se usa la oscilación compensada y el costo de la parábola $O(v\cdot v^{-40})$. Todos los controles de este párrafo y el anterior son simultáneos salvo $e$. En consecuencia cada vector en el paso extremo está a distancia máxima $\le C(v^{-18}+v^2\gamma^{1/3})$ del vector de la losa larga común. Los dos pasos cuestan $O(1/v)$ en conjunto. Volver al test original cuesta $2/v$. Se puede tomar el piso en todos los puntos de la lista final porque a duración uno el acceso simultáneo falla con probabilidad exponencial en $T$, al permanecer las direcciones en el cono interior. También se puede condicionar al acceso.

Dado $u$ grande elegimos $l=\lceil u^{3/(2\epsilon)}\rceil$, de modo que $u\le v\le2u$. Basta tomar $a>A_*/\epsilon$ para que $T\ge u^a$ implique $T\ge\ell^{-A_*}$. Esto prueba (Hoja de potencia). Todas las potencias son de existencia.

## 9. Campo de cuatro variables

Damos los cambios al argumento de [N319 §§2–5](finito_campo.md), porque la hipótesis de tiempo exponencial de (Ventana) ya no es admisible. Fijemos $\delta=1/24$, $\lambda>\max(7,1+p/3)$, $n$ grande, $d'=1/n$, radio $D=n^\delta$, paso espacial $n^{-3}$ y tiempos de paso $d'$. Supondremos
$$
         S=T/n\ge n^A,\qquad A\ge a\lambda
$$
con $A$ suficientemente grande fijo. En particular se puede usar (Hoja de potencia) con $u=n^\lambda$ en cada losa. En unidades de esa losa las coordenadas de la red de radio $2D$ tienen módulo $\le 2D n^{2/3}\le u$ y hay $\le C n^{6+2\delta}\le u$ consultas para la matriz de todas las parejas.

En los dos campos redondeamos como en N319 §2. El error de supremo es $O(n^{-1/3+\delta})$ en cada norma fija, usando $T^{-1/40}\le n^{-1}$ al aumentar $A$. La composición de las consultas redondeadas se puede restringir a posiciones intermedias en $[-D,D]$ salvo fallo $O_m(n^{-m})$ para cada $m$ fijo por N319 §3. Allí se usan (Tramo) en los prefijos y sufijos completos, (Global) en la referencia y acceso en el compacto fijo. Los errores por una fila en el descuento se absorben por $S\ge n^A$.

En cada losa, redondear la posición intermedia mueve cada coordenada a lo sumo $n^{-7/3}$ en unidades propias. Se cubre el cuadrado de radio $2Dn^{2/3}$ por cuadrados fijos solapados, recentrando precio y fase como en N319 §4. Se tiene $|r'-r|\le C D n^{2/3}S^{-1/3}$, todavía en el compacto ampliado. En la carta local usamos (Módulo) de N340 §3.1, con umbral $n^\delta$, de modo que el error total en unidades de esa losa es
$$
        C n^\delta(n^{-(7/3)0.499}+S^{-c_*})
           + C D n^{2/3}(n^{-7/3}+S^{-2/3})
                \le C n^{-1+\delta}.
$$
El último sumando paga el cambio de centrado al desplazarse las filas. La red de $S$ puede ser mucho más fina que el paso usado. Se aplica el mismo módulo en el paisaje por simetría de la hoja compensada y restitución de la parábola. El costo de fallo es $O_m(n^{-m})$ para cada $m$, por momentos de todo orden en las cartas, unión polinómica y acceso exponencial en $S$. Al volver a las unidades de campo se multiplica por $n^{-1/3}$ y se suman $O(n)$ errores. Resulta $C n^{-1/3+\delta}$ para todas las consultas redondeadas a la vez. Se puede calcular la composición de la red con los valores con piso en este evento.

Por dualidad finita y restitución de las leyes originales con la tabla de códigos, N319 §5, se acopla cada matriz con costo esperado en la distancia uniforme truncada a uno $\le C n^{-\lambda}$. El producto de las tablas se levanta a las leyes completas de los dos campos. En este acoplamiento la suma de dichos costos es menor que uno salvo probabilidad $O(n^{1-\lambda})$. En el suceso bueno, para cada cadena el efecto de la diferencia entre matrices en unidades del campo es a lo sumo $n^{-1/3}$, y lo mismo para los máximos. En los demás sucesos se usan los momentos uniformes de todo orden en el compacto ampliado de consultas, antes de exigir ningún control sobre las matrices. Hölder con $p'>p$ tal que $(\lambda-1)(1/p-1/p')>1/3$ deja el costo $O(n^{-1/3+\delta})$ en norma $p$ del supremo, también para los valores con piso.

Eligiendo $n=\lfloor T^{1/(1+A)}\rfloor$ se cumplen todas las condiciones y se obtiene (Campo de potencia) con $\rho=(1/3-\delta)/(1+A)>0$. El fallo de acceso del campo crudo se estima en el compacto de las consultas iniciales, con duración separada de cero. La tasa se refiere al campo de cuatro variables a un mismo precio, no a una realización simultánea para toda la familia de precios.

## 10. Dependencias que conviene poner a prueba

1. Se emplean las estimaciones de N340 §§3–5 y la representación §§7–9. La división de casos de su §6 y la regularización del umbral de compatibilidad no intervienen. El ancla de la expansión es un máximo de la red de paso comparable a $r_0$ fijada antes de la lista.
2. Hay que conservar $b_i$ verdadero para los factores de $W$ en $S$. La derivada entera se puede cambiar a $\psi(\bar b)$ porque cuando el grado es uno se conserva la coordenada base exacta en la prueba de salida. Una pérdida sólo de orden $\beta$ en la rama con variación no sería sumable.

3. Cada término de la expansión de Taylor necesita a lo sumo tres etiquetas para la decisión de lista, incluyendo los pesos de integración y los indicadores de salida. Las demás intervienen en $\overline M_i$ como datos exteriores y en $H$ leído en una sola red gruesa común. Se usan las dos direcciones de (Propagar) para los niveles, con un solo ensamble en cada término.
4. (Pagar variación) y (Listas) se pagan en el conjunto de las listas bajo los campos verdaderos. Las aproximaciones de códigos se pagan por lista sin multiplicar por los códigos. Las restricciones inferiores demasiado altas se quitan con la caja de puntas aún sin expandir y el orden impuesto. Sólo después se absorben en la precisión de (Masas) las potencias de la expansión completa.
5. Las escalas para leer el campo en §9 requieren una carta a precio ajustado con un módulo de error polinómico, como en N340 §3.1. El control de ventana de N314 con $u$ una potencia de $n$ exigiría un tiempo demasiado largo.

