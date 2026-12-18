# Intercambio cuantitativo hasta el último intervalo

**15 de diciembre de 2026. Objetivo B.** Se pasa de errores para entradas individuales a cotas para las acciones conjuntas del horizonte, con la entrada incluida. Se comparan dos tipos de transiciones. En las losas cortas se prueba el perfil de salida para una sola entrada. En los tramos restantes se usa solamente una coordenada de salida. Se permite error aditivo en cada comparación. No se pide un acoplamiento de entradas distintas ni una tasa para columnas hacia atrás.

## 1. Hipótesis y conclusión

Trabajamos en las unidades de [376] en duración uno. La referencia $R$ es el directed landscape. Sea $0<\epsilon<1/10$ fijo. Escribimos
$$
      n\ge2,\quad d=1/n,\quad \lambda=d^{2/3},\quad u=n^{\epsilon/1000},
          \qquad L=u^{10},\quad I=[-4L,4L],\quad J=[-L,L].
$$
El otro campo $A$ puede depender de $n$. Se piden composición por supremo e independencia conjunta de los núcleos en intervalos consecutivos de la malla de paso $d$. Basta tenerlos en esa malla. Admitimos núcleos continuos reales, o constantes en productos de celdas de particiones deterministas localmente finitas en cada espacio, con valores reales o $-\infty$. En este último caso cada partición es en intervalos, que pueden incluir puntos aislados. Los espacios de los núcleos llevan los borelianos de la convergencia en compactos en el caso continuo y de las coordenadas en el caso de celdas.

Sean $B_i$ brownianos independientes como en [376, (2)], independientes de los campos, con derivas arbitrarias $0<a_1<\cdots<a_k<1$, y $U=U^B$. Sean $y_i$ deterministas con $|y_i|\le u$. Se considerarán los núcleos en pasos $[s,t]$ de longitud $d$ y en restos $[t,1]$ de longitud $w=1-t>0$. Para cualquier núcleo $P$ de esas clases con duración $v$, sea $b=v^{2/3}$.

* **Geometría.** Con fallo $\le C_D n^{-D}$ para todo $D$ fijo, uniformemente por intervalo, se pide para $A$, con cota superior a la vez en $x,z\in\mathbb R$ y cota inferior en $z\in I$, con $0<c\le1$ fijo, reduciéndolo si hace falta, y $r=|x-z|/b$,
$$
 \begin{aligned}
       P(x;z)&\le\sqrt b\left[u(1+|x|+|z|)^{1/4}
                                   -c\min(r^2,u^4 r)\right],\\
       P(z;z)&\ge-\sqrt b\,u(1+2|z|)^{1/4}.                        \tag{1}
 \end{aligned}
$$
  Pedimos que las acciones y composiciones que se usan existan como supremos con valores reales o $-\infty$ casi seguramente, incluso en la excepción. Para la referencia (1) se sigue de [289, (2)] en las unidades de cada duración. En las cajas de lado $b$ se suma Markov con un momento $p$ arbitrariamente grande. La suma de los pesos inversos cuesta $O(b^{-2})$ para $p>8$.

* **Comparación individual.** Para toda función $f$ continua en $I$, inactiva fuera, con $\|f\|_\infty+[f]_{1/3}\le n^2$ en $I$, sea $X_P(f)$ la restricción de $Pf$ a $J$ recortada a $[-n^3,n^3]$, llevando $-\infty$ al borde inferior. En cada paso se pide distancia acotada Lipschitz $\le\delta_1$ entre las leyes de $X_P(f)$ en los dos modelos, para la norma uniforme. En cada resto sólo se pide lo mismo, con error $\delta_2$, para cada variable escalar $X_P(f)(y_i)$. Usamos tests de módulo y constante de Lipschitz a lo sumo uno. El espacio de las salidas recortadas en $J$ puede tomarse como la suma de $C(J)$ y el espacio finito dimensional de las funciones por celdas. Para una sola comparación se usa la partición del núcleo correspondiente.

Sea $g$ un test boreliano de $B$ de módulo a lo sumo uno. Sea $\varphi$ en $\mathbb R^k$ de clase $C^2$, con el valor y todas las derivadas parciales de primer y segundo orden acotados en módulo por uno. Se permite elegir $\varphi$ mediblemente en función de $B$. Al evaluar en un vector con algún $-\infty$ se pone el test igual a cero. Para $P=A,R$, sea $Z_P=((P_{0,1}U_i)(y_i))_{i=1}^k$. Entonces
$$
 \boxed{\displaystyle
 \left|\mathbb E g(B)\{\varphi(Z_A)-\varphi(Z_R)\}\right|
    \le C_\epsilon k^4\left(n^{-1/3+\epsilon}
                   +n\delta_1+n^{2/3+\epsilon}\delta_2\right).}      \tag{2}
$$
La constante puede depender de $c$ y de las de fallo de (1). Es uniforme en las derivas, las separaciones de las posiciones y las listas. Como siempre, el resultado para $n$ acotado se obtiene aumentando la constante. Para (2) basta trabajar con $k\le n$ porque para $k>n$ la cota es trivial.

La prueba desarrolla el intercambio de [Dauvergne y Zhang v3, §§3–4](https://arxiv.org/pdf/2412.13032v3#page=19) en la variante de N297 y reúne las elevaciones de todas las celdas de un índice. En la carpeta de la auditoría interior, consultada en lectura el 15 de diciembre, se usaron [la prueba de unicidad](../../avances/auditoria_kpz/prueba/72_unicidad.md), versión 6343eccc7c41dc28 líneas 1–216, verificada como LU1–6, y [la propuesta de una elevación](../../avances/auditoria_kpz/lecturas/horizonte.md), a19bd033d8727e01 §9, sin suponer la validez de ningún paso cuantitativo anterior. No se usa ni (3) de [376] ni una convergencia de OSBD para probar (2).

## 2. Intercambio y restricciones de las máximas

Tomamos $B,A,R$ independientes. Para cada paso de $s$ a $t=s+d$ ponemos la referencia antes de $s$ y $A$ después de $t$. Escribimos
$$
 H_i=R_{0,s}U_i,\qquad G_i(z)=A(z,t;y_i,1),\qquad
 V_i(P)=\sup_z\{(PH_i)(z)+G_i(z)\},
$$
donde $P$ es la losa de ese paso, de una u otra ley. En duración cero se usa la identidad, de modo que en el último paso $V_i(P)=(P H_i)(y_i)$. El exterior incluye $B$, la referencia anterior y el núcleo posterior. Al condicionarlo ambas leyes de la losa se conservan. Por composición los tests de estos vectores telescopan en media desde $A$ hasta $R$.

Por [Busani, Seppäläinen y Sorensen, v8, definición D.1](https://arxiv.org/pdf/2203.13242v8#page=63) y su [teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7), los $H_i$ reanclados tienen conjuntamente la ley del horizonte de parámetros $a_i/2$. En efecto, el mapa (D.1) en dos curvas $C_1,C_2$ reancla
$$
        C_1(x),\qquad C_1(x)+\sup_{\xi\le x}(C_2-C_1)(\xi).         \tag{3}
$$
La recursión del apéndice D da [376, (2)] al desplegar los supremos, pues se anulan las constantes intermedias. Cada marginal reanclada es browniana de varianza 2 y deriva $a_i$. En la proyección $i<j$ se puede usar (3) con curvas independientes de derivas $a_i,a_j$, también independientes del núcleo posterior. Esa proyección no se usa después de condicionar en el exterior.

Llamaremos rápido a un error de probabilidad o de media con la cota de fallo de (1). Se admiten uniones polinómicas. Aparte de (1), salvo error rápido, para $h_i=H_i-H_i(0)$ se tiene
$$
 \begin{aligned}
   |h_i(x)|&\le |x|+u(1+|x|)^{3/4},\\
   |h_i(x)-h_i(z)|&\le u\sqrt b
                     &&(x,z\in I,\ |x-z|\le b),\\
   [h_i]_{1/3,I}&\le n^{1/4},
 \end{aligned}                                                       \tag{4}
$$
con $b=\lambda$ y también $b=w^{2/3}$ si $w>0$. La primera estimación se obtiene por reflexión en coronas diádicas, la segunda en intervalos de longitud $2b$ y la tercera por los momentos de todo orden del módulo Hölder browniano en intervalos unitarios más la primera estimación para distancias mayores que uno. Los momentos locales se obtienen, por ejemplo, sumando en mallas diádicas los máximos de los incrementos vecinos multiplicados por $2^{j/3}$ en la malla de paso $2^{-j}$.

Sean
$$
                  q=\lambda u^4,\qquad \alpha=\sqrt\lambda\,u^5 .
$$
Para $w>0$ definimos, en el exterior,
$$
 m_i=\sup_{z\in J}\{h_i(z)+G_i(z)\},\qquad
 E_i=\{z\in J:h_i(z)+G_i(z)>m_i-\alpha\}.
$$
Si (1) del resto y (4) no se cumplen se puede omitir el exterior por error rápido en los tests acotados. Bajo esas condiciones $m_i$ es real.

Precisamos las restricciones que valen además con (1) del paso. Primero en $V_i(P)$ se puede exigir $z\in J,x\in I$ para el punto intermedio y el de partida. Para verlo, al dividir el descuento de (1) por las unidades, su valor absoluto para una distancia $l$ es al menos $c\min(l^2,u^4 l)$ pues $b\le1$. Si $|z|>L$ o $|x|>4L$, una de $|x-z|,|z-y_i|$ es al menos una constante por $\max(|x|,|z|)$. Se absorben así los errores de (1), el crecimiento de (4) y el precio de tomar $x=z=y_i$. Para el último paso se omite la segunda distancia y se toma $z=y_i$.

Segundo, para $z\in J$ se puede exigir $x\in I$ al calcular $(PH_i)(z)$, por la misma comparación con $x=z$. En $I$, (1) cuesta a lo sumo $C\sqrt\lambda\,u^{7/2}$ sobre el descuento. A distancia $r\lambda$ de $z$, (4) da una variación $\le (1+r)u\sqrt\lambda$ por subdivisión. Por lo tanto se puede exigir $|x-z|\le q$, y
$$
               |(PH_i)(z)-H_i(z)|<\alpha/4.                       \tag{5}
$$
La misma prueba funciona para cualquier entrada continua en $I$, inactiva fuera, cuyo módulo a paso $\lambda$ sea $\le2u\sqrt\lambda$. Se usa que el descuento domina a la variación para $r\ge u^4$, mientras el supremo de $(1+r)2u-cr^2$ es $O_c(u^2)$.

Así para $w>0$ en $V_i(P)$ se puede exigir $z\in E_i$. Se tiene
$$
             |V_i(P)-H_i(0)-m_i|\le\alpha/4.                      \tag{6}
$$
En el último paso se usa $m_i=h_i(y_i)$ y vale la misma cota. No se requiere que se alcancen los supremos.

## 3. Una sola entrada y cancelación de primer orden

En $w>0$ tomemos en $I$ la partición en celdas cerradas de ancho $q$ desde el borde izquierdo, con una última pieza posiblemente menor. Para el pegado se admite compartir las fronteras. Una celda es activa para $i$ si encuentra algún punto de $E_i$ a distancia a lo sumo $q$ de ella. Hay conflicto si en una celda activa para ambos índices $i<j$ la diferencia $H_j-H_i$ no es constante. Todo se decide en el exterior.

En ausencia de conflicto formamos una entrada $F$ continua sobre $I$ iniciada en cero a la izquierda, copiando en cada celda los incrementos del menor índice activo y usando incrementos cero sin actividad. En todo $[z-q,z+q]$ con $z\in E_i$ tiene los incrementos de $H_i$. En longitud $\lambda$ se usan a lo sumo dos piezas, por lo que (5) rige para $F$. La suma de sus incrementos a paso $\lambda$ da $\|F\|_\infty\le C L u/\sqrt\lambda$. Además en distancias $\le\lambda$ se usa $2 n^{1/4}$ para la seminorma de exponente $1/3$ por (4), y en las mayores basta $2\|F\|_\infty/\lambda^{1/3}$. Esto satisface la hipótesis de comparación para $n$ grande.

En esas condiciones y salvo el fallo de (1) del paso,
$$
 V_i(P)=H_i(0)+
       \sup_{z\in E_i}\{X_P(F)(z)-F(z)+h_i(z)+G_i(z)\}.             \tag{7}
$$
En efecto se cancelan las constantes del pegado en cada supremización local y el recorte queda inactivo por (5). Como función de $X_P(F)$ la lista del lado derecho es 1-Lipschitz en norma uniforme. Siempre se trata de cantidades finitas para esa expresión bajo el control del exterior. El test compuesto tiene constante a lo sumo $k$. Condicionando **sólo** en el exterior, el precio de comparar por (7) en exteriores sin conflicto es a lo sumo $k\delta_1$ más un error rápido en la media total.

Los controles anteriores son medibles. En cada intersección de intervalos se pueden tomar supremos en listas densas agregando los puntos frontera admitidos y los puntos aislados. El umbral estricto en $E_i$ permite hacerlo después de imponerlo, al refinar por las particiones de las funciones a trozos. Para formar la entrada se usan sólo pruebas de supremos y de constancia en celdas deterministas. En la comparación de (7) se refina por las dos particiones de la losa y el resto. Para datos exteriores admisibles los tests de salida son así borelianos, aun si la referencia y $A$ tienen regularidades distintas.

En caso de conflicto, y siempre en el paso final, se expande el test en $m^0=(H_i(0)+m_i)_{i\le k}$. Cada incremento se expresa en (6) por una función de la salida de la entrada individual $h_i$ restringida a $I$, a saber
$$
        \left[\sup_{z\in J}\{X_P(h_i)(z)+G_i(z)\}-m_i
                                                 \right]_{[-\alpha,\alpha]} .
$$
El corchete proyecta al intervalo indicado. En el paso final sólo se evalúa en $y_i$ y se omite $G_i$. La expresión es de módulo y constante de Lipschitz a lo sumo uno para $n$ grande. Por comparación individual, la diferencia de los términos constantes y lineales cuesta a lo sumo $k\delta_1$ más un error rápido. Se puede aplicar Taylor directamente al vector de incrementos recortados. Fuera del acierto del paso se paga la diferencia de los tests acotados. Esto conserva la cancelación aun multiplicando por el indicador exterior y el factor $g$. El segundo orden cuesta $C k^2\alpha^2$ por la probabilidad de conflicto, usando probabilidad uno en el último intervalo.

## 4. Elevar a la vez todas las celdas de separación

Supongamos $w>0$, $a=w^{2/3}$. Se demostrará
$$
       \Pr(\text{conflicto})\le
            C k^2\left(u^{44}\lambda/a+u^{20}\delta_2/\alpha\right)
                          +O_D(n^{-D}).                            \tag{8}
$$
Para el par $i<j$, en el prefijo sea $\mathcal B$ la unión de todas las celdas donde varía $H_j-H_i$. Si es vacía, ponemos $\psi=0$. En otro caso tomamos $\psi$ entre cero y $2\alpha$, igual a $2\alpha$ a distancia $\le q$ de $\mathcal B$, cero a distancia $\ge2q$ y lineal en la distancia entre esos dos radios. Sólo usamos su restricción a $I$. Tanto $h_i$ como $h_i+\psi$ en $I$ son admisibles para la comparación de resto bajo (4), pues la constante de Lipschitz de $\psi$ es $\le2\alpha/q$.

Condicionemos ahora únicamente en el prefijo con $B$, antes de observar el resto. Para $P'$ el núcleo del resto sea
$$
         D_{P'}=X_{P'}(h_i+\psi)(y_i)-X_{P'}(h_i)(y_i).
$$
Siempre $0\le D_{P'}\le2\alpha$. Bajo (1) para el resto y (4) las dos proyecciones a $[-n^3,n^3]$ son inactivas. Además el supremo sin elevación sobre $I$ se obtiene restringiendo a $J$, por el descuento de §2. Si hay conflicto para este par, queda un punto activo para $i$ con elevación $2\alpha$, de modo que $D_{P'}\ge\alpha$ en el experimento con $A$.

Para comparar las esperanzas condicionales se aplica la hipótesis escalar a cada uno de los dos términos. Bajo los controles indicados ambos valores están en $[-C L^2,C L^2]$ por (1), (4) y el competidor $y_i$. Podemos recortar cada valor a ese intervalo, pagar el fallo en media y usar como test el recorte dividido por $C L^2$. La cota de fallo es rápida para los dos restos, también después de la división por $\alpha$. Por tanto
$$
 \Pr(\text{conflicto para } i,j)
      \le 2\Pr(D_{R_{t,1}}>0,\ \text{se cumple (4)})
                  +C u^{20}\delta_2/\alpha+O_D(n^{-D}).
$$
No hay un factor por el número de celdas en el término de $\delta_2$. No se necesitó una cota del módulo de la columna de $A$.

## 5. Costo en la referencia

Escribamos $G(z)=R(z,t;y_i,1)$. Si $u^{44}\lambda/a\ge1$ la cota es trivial. De lo contrario $q/a\le u^{-40}$. Bajo (1) de la referencia y (4), $D_{R_{t,1}}>0$ exige un punto de $I$ a distancia $\le2q$ de una celda de $\mathcal B$ donde $h_i+G$ esté a menos de $2\alpha$ de su supremo sobre $I$. El punto se encuentra a distancia $\le a u^4$ de $y_i$. En efecto con $r=|x-y_i|/a$ el incremento de $h_i$ es a lo sumo $(1+r)u\sqrt a$ y en la referencia se tiene el descuento de (1) y errores de orden $u^{7/2}\sqrt a$. Para $r\ge u^4$ éstos y $2\alpha$ se absorben. Hay $O(a/\lambda)$ posibles celdas, todas en el interior, pues la franja tiene largo $O(a u^4)$ y el ancho de celda es $\lambda u^4$.

Consideremos una de esas celdas con extremo derecho $z$. Para su costo sólo usamos la pareja (3) y $G$ independiente. La columna de referencia reescalada es en ley
$$
                  G(x)=\sqrt a\,\mathfrak A((y_i-x)/a)
$$
con $\mathfrak A$ la curva superior parabólica de Airy, por [Dauvergne, Ortmann y Virág, definiciones 8.1, 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54). Por estacionariedad después de sumar el cuadrado, con $b_0=(y_i-z)/a$, se tiene para $|v|\le1$ la igualdad de procesos en ley
$$
      \frac{G(z+av)-G(z)}{\sqrt a}
        \ \stackrel{\rm ley}=\ 
        \mathfrak A(1-v)-\mathfrak A(1)+2(b_0-1)v .
$$
En $[0,2]$ la ley de $\mathfrak A-\mathfrak A(0)$ está dominada por una constante veces la ley browniana de varianza dos por [Dauvergne, Wiener densities, v4, corolario 1.3](https://arxiv.org/pdf/2302.00097v4#page=4). Al restar el valor en uno e invertir se obtiene como mayorante una constante veces la ley bilateral con deriva de módulo $\le C u^4$. Se usa esta dominación una vez en la ventana completa.

En $[z-3q,z+2q]$ las oscilaciones de $C_1,C_2,G$ son a lo sumo $\alpha$ salvo error rápido. Para $G$ se usa que $u^4 q/\sqrt a=o(\alpha)$ en el rango actual, y $\alpha/\sqrt q=u^3$. Por el punto próximo al máximo y por el aumento del máximo corrido en (3) se exige entonces
$$
 \begin{aligned}
   C_1(x)-C_1(z)+G(x)-G(z)&\le4\alpha &&(x\in I),\\
   C_2(x)-C_2(z)-C_1(x)+C_1(z)&\le2\alpha &&(x\le z).
 \end{aligned}                                                       \tag{9}
$$
En efecto el récord hasta $z$ se alcanzó en la celda. El perfil próximo al máximo es el del **menor** índice de la pareja.

Restrinjamos (9) a las dos ramas desde $z$ de longitud $a u^{-12}$, dentro de $I$. En el mayorante browniano son independientes. Al llevarlas a duración uno y dividir por $\sqrt a\,u^{-6}$ todas las derivas son acotadas. Con
$$
                     h=5\sqrt{\lambda/a}\,u^{11}
$$
basta exigir a derecha que dos brownianos de varianza dos a distancia inicial $h$ conserven su orden. A izquierda, denotando por signos menos las respectivas ramas de incrementos reescalados, se exige
$$
                          C_2^--h<C_1^-<-G^-+h .
$$
Las cotas son $C h$ y $C h^3$. En efecto, para $m=2,3$ curvas independientes sin deriva desde posiciones $(j-1)h$, la densidad de llegada en $b_1<\cdots<b_m$ sin tocarse es el determinante con entradas $(4\pi)^{-1/2}\exp(-(b_i-(j-1)h)^2/4)$. Se obtiene alternando los destinos y cancelando las trayectorias que chocan por intercambio en el primer encuentro. Al extraer las gaussianas queda el Vandermonde en $\exp(h b_i/2)$. Sus diferencias aportan un factor $h$ cada una, con coste adicional a lo sumo $C\exp(C\sum|b_i|)$ para $h\le1$. Las derivas acotadas aportan a lo sumo otro factor de esa forma por el cociente de las densidades de llegada y la invariancia de los puentes. Integrar da $C h^{m(m-1)/2}$.

Por celda resulta $C u^{44}(\lambda/a)^2$ más el error rápido. La suma sobre las celdas y luego los pares demuestra (8).

## 6. Suma y aplicación exacta

Escribamos $w=md$, $1\le m<n$. Entonces $\lambda/a=m^{-2/3}$. El último paso se cobra entero al segundo orden. Sumando §3 y (8), el costo para el test, salvo error rápido, es a lo sumo una constante por
$$
   k n\delta_1+
   k^4\alpha^2\left(1+u^{44}\sum_{m=1}^{n-1}m^{-2/3}
                          +n u^{20}\delta_2/\alpha\right).
$$
Al sustituir $\alpha=n^{-1/3}u^5$ el costo sin errores de transición queda $O(k^4 n^{-1/3}u^{54})$ y el de las comparaciones escalares es $O(k^4 n^{2/3}u^{25}\delta_2)$. Esto prueba (2). $\square$

En las hipótesis de [376, §1] se tiene (1) por el mismo argumento de cajas de la referencia. Los supremos con entradas del horizonte son finitos por las cotas parabólicas a cada duración fija y el crecimiento lineal de las entradas. En ambos modelos, para una entrada continua sobre $I$ e inactiva fuera, los supremos sobre listas finitas crecientes densas en $I$ dan por continuidad la ley del perfil completo en $J$ desde [376, (1)]. Por tanto $\delta_1=\delta_2=0$. Con listas fijas y $n\to\infty$, usando los tests trigonométricos reescalados y factores borelianos de $B$ se obtiene directamente [376, (3)] con $B$ incluso antes de proyectar a $U^B$. Esto da una prueba de ese paso sin usar el teorema de caracterización ni sus lemas de intercambio.

Para el modelo discreto, (2) es una implicación. Faltan las cotas de comparación individual uniformes en las ventanas y entradas del §1 y el paso cuantitativo desde las acciones hasta la lámina. Una convergencia cualitativa para cada entrada fijada no suministra esos errores.
