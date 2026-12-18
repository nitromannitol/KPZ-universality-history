# Segunda revisión independiente de la tasa para la referencia browniana

**13 de diciembre de 2026. Dictamen favorable a (R1)–(R5) de [revisión de 82, §§5–6](revision_82.md)**, versión de prefijo SHA-256 a51a10afb24827fe. Rehice la comparación de tamaños y el paso desde el acoplamiento hasta la variación de las leyes. No encontré una implicación inválida en la alternativa. Se justifica [82, (1)](82_variacion_hoja_browniana.md) para cada $0<p<2/405$ fijo, con constante y umbral que pueden depender de $p$. La prueba para $\beta=2$ prescinde del Teorema 1.1 de Landon. La advertencia acerca de la demostración impresa de esa fuente es correcta.

## 1. Qué se puede objetar a la fuente

Verifiqué las fórmulas en [Landon, arXiv:2009.11176v1, pp. 1 y 5–7](https://arxiv.org/pdf/2009.11176v1#page=1) y en [la versión HTML, §§2–3](https://arxiv.org/html/2009.11176v1). El enunciado (1.3) y la normalización de (1.1)–(1.2) sí corresponden a la aplicación de [82, §2]. Las objeciones alcanzan a la prueba en la versión consultada.

* [Lan, (3.1), p. 6](https://arxiv.org/pdf/2009.11176v1#page=6) inicia cada proceso en $-1$. Con ese inicio, los tiempos negativos de (3.5) ni siquiera pertenecen todos al dominio. Usar el inicio $-N$ del enunciado en tamaño $N$ resuelve esa cuestión. En el [final de §3.8, pp. 19–20](https://arxiv.org/pdf/2009.11176v1#page=20), el tiempo $t_1$ es $K^{10^{-6}}$ con $K=N^{10^{-3}}$, o sea $N^{10^{-9}}$. El intervalo de (3.135) trasladado por $-3t_1/4$ es $[-t_1/4,t_1/4]$ y crece.
* En [Lan, (3.11), p. 7](https://arxiv.org/pdf/2009.11176v1#page=7) son incorrectos tanto el coeficiente principal como el orden del resto. Abajo obtengo para $r$ fijo un segundo término estrictamente positivo de orden $N^{-2/3}$. Aun corregida la constante principal, el resto impreso $O(r^{5/3}/N)$ no lo contiene.
* Con $x_1=\lambda_1^{(N)}+2N^{2/3}$ y $a_N(1)=N^{2/3}(2+\gamma(1/N))$, el evento [Lan, (3.14), p. 7](https://arxiv.org/pdf/2009.11176v1#page=7) exige $|x_1(0)-a_N(1)|\le N^{\xi-2/3}$. Para $\beta=2$ la configuración reflejada tiene la ley de [81, §1](81_conteo_y_brechas_gue.md). El centro $a_N(1)$ permanece acotado. A radio fijo suficientemente grande, [81, (2)] acota la intensidad por una constante uniforme. La probabilidad de la condición necesaria es a lo sumo la cuenta esperada en el intervalo reflejado, $O(N^{\xi-2/3})$. Esto tiende a cero para $0<\xi<2/3$ y refuta el [Lema 3.2, (3.15)](https://arxiv.org/pdf/2009.11176v1#page=7) tal como está escrito. En [Lan, (2.4), p. 5](https://arxiv.org/pdf/2009.11176v1#page=5) la tolerancia en unidades de borde tiene la escala correcta.

La contradicción del último punto no refuta (1.3). Para la aplicación se puede reemplazar la cita por la prueba de §§2–4 de este dictamen. No se certifica aquí una reparación de los restantes lemas de Landon ni un resultado para otros valores de $\beta$.

## 2. Leyes marginales, existencia del acoplamiento y rigidez

Fijemos $0<\epsilon<2/15$ y $D>0$. El objetivo de (R1) es controlar en un acoplamiento, para cada $M\ge m$ suficientemente grande,
$$
 \max_{i\le \lfloor m^{2/5}/8\rfloor}\ \sup_{|t|\le m/2}
   |X_i^{(m)}(t)-X_i^{(M)}(t)|\le C_\epsilon m^{-2/15+\epsilon}
$$
con fallo a lo sumo $C_{\epsilon,D}m^{-D}$. Primero se comparan $n$ y $j$ con $n\le j\le2n$. Escribo $\gamma$ para el cuantil de la semicircular en $[-2,2]$, $a_j(r)=j^{2/3}(2+\gamma(r/j))$ y $\widehat r_j=\min(r,j+1-r)$.

En las convenciones de [31, §2.1](31_pisos_en_el_maximo.md), el browniano hermitiano tiene varianzas $1$ en la diagonal y $1/2$ en las dos componentes de cada entrada fuera de la diagonal. La ley del proceso de valores propios en orden decreciente es la del conjunto ordenado $W^{(j)}$. Para su identificación desde cero se puede usar [Biane, Bougerol y O’Connell, Teorema 5.6](https://arxiv.org/pdf/math/0403171v2#page=25) con [su semigrupo (5.2)](https://arxiv.org/pdf/math/0403171v2#page=21), como se detalla en [revisión de 80, §2](revision_80.md). El Vandermonde da la deriva $\sum_{r\ne i}(W_i-W_r)^{-1}$ y la difusión de cada coordenada es uno.

Sea $x_i^{(j)}=-X_i^{(j)}$ en orden creciente con $X$ de [82, §2]. El cambio a la matriz estacionaria en tiempo logarítmico añade confinamiento de coeficiente $1/2$. El cambio adicional $r=t/j^{1/3}$ y el factor de espacio $-j^{1/6}$ conservan tanto la varianza del ruido como el coeficiente de repulsión, pues $j^{1/3}j^{-1/3}=1$. La traslación por $2j^{2/3}$ deja la deriva
$$
    j^{1/3}-\frac{x_i}{2j^{1/3}}+\sum_{r\ne i}\frac{1}{x_i-x_r}.
$$
La matriz en el tiempo logarítmico es gaussiana estacionaria con correlación $e^{-|r-r'|/2}$ en cada coordenada independiente. La ley de los valores propios es por tanto reversible. En un intervalo determinista, sumar las dos expresiones del incremento obtenidas con los ruidos directo e inverso cancela las integrales de deriva después de cambiar el signo del incremento inverso. El incremento es la semidiferencia de los de ambos ruidos. La reflexión en cada sentido da [82, (4)] con constantes absolutas incluso para un índice que crece con el tamaño. Esta cota es marginal y se aplica antes de imponer el éxito de cualquier acoplamiento.

Para fijar los ruidos comunes se pueden tomar incrementos de ruidos blancos independientes por índice en toda la recta, con los estados estacionarios iniciales independientes de ellos. En tamaño $j$ se integra desde $-j$. La deriva es localmente Lipschitz en la cámara abierta. La solución con esos ruidos se construye deteniendo cuando la norma supera $b$ o alguna brecha cae por debajo de $1/b$. Hasta esa detención hay unicidad y la ley coincide con la construcción matricial marginal. En ésta, en cada intervalo compacto, las trayectorias son acotadas y las brechas tienen mínimo estrictamente positivo casi seguramente. Al aumentar $b$ se obtiene la solución global hacia adelante. La construcción vale en todos los tamaños simultáneamente por intersección numerable. En tiempos comunes los incrementos de ruido coinciden exactamente aunque difieran los tiempos iniciales.

En cada tiempo fijo, $j^{-2/3}x_i^{(j)}-2$ son los valores propios crecientes de una GUE normalizada. Las entradas del triángulo superior son independientes y centradas, con $\mathbb E|h_{ir}|^2=1/j$ también en la diagonal. La matriz de varianzas es una proyección de rango uno con autovalores $1,0,\ldots,0$. Esto verifica [Erdős, Yau y Yin, arXiv:1007.4652v7, (2.2)–(2.4)](https://arxiv.org/pdf/1007.4652v7#page=5) y la gaussiana satisface [su (2.17)](https://arxiv.org/pdf/1007.4652v7#page=7). Los cuantiles son los de [su (1.3)](https://arxiv.org/pdf/1007.4652v7#page=3), con $r/j$ y extremo superior igual a dos.

En [EYY, Teorema 2.2, (2.25)](https://arxiv.org/pdf/1007.4652v7#page=8) tomo $L_j=\lceil A_0\log\log j\rceil$, menor que $\log(10j)/(10\log\log j)$ para $j$ grande. El costo $(\log j)^{L_j}$ es $j^{o(1)}$ y el fallo $C\exp(-c(\log j)^{\phi L_j})$ es menor que cualquier potencia inversa. Multiplicando por $j^{2/3}$ se recupera la escala de (R2). Para $n\le j\le2n$, la malla de paso $n^{-4}$ sobre $[-n,n]$ requiere $O(n^5)$ tiempos. La probabilidad de oscilación superior a $n^{-1}$ en alguna celda o coordenada es $\le Cn^6e^{-cn^2}$ por [82, (4)]. El costo $n^{-1}$ cabe incluso en el mínimo de las tolerancias de (R2), de orden $n^{\epsilon-1/3}$. En ambos tamaños, con fallo de potencia arbitraria, se obtiene (R2),
$$
 \sup_{|t|\le n}|x_r^{(j)}(t)-a_j(r)|\le C_\epsilon n^\epsilon\widehat r_j^{-1/3}
                      \qquad(1\le r\le j).
$$

## 3. Cálculo del campo exterior

Fijo $K=\lfloor n^{2/5}\rfloor$, $L=\lfloor K/8\rfloor$ y $T_j=4j^{2/3}$. Para $u_r=(3\pi r/2)^{2/3}$, $a=u_K$ y $g_j(v)=\sqrt{(1-v/T_j)_+}$, el cambio de variable en la semicircular da
$$
       r=\frac1\pi\int_0^{a_j(r)}\sqrt v\,g_j(v)\,dv .
$$
Así $a_j(r)\ge u_r$ para todos los índices. Para $r\le K$ se tiene $2u_r\le T_j/2$ y la misma integral hasta $2u_r$ es al menos $2r$, de modo que $a_j(r)\le 2u_r$. En ese rango
$$
 r=\frac{2a_j(r)^{3/2}}{3\pi}
       \left(1-\frac{3a_j(r)}{10T_j}
                      +O\big((a_j(r)/T_j)^2\big)\right),
 \qquad
 a_j(r)=u_r+\frac{u_r^2}{5T_j}
                    +O\left(\frac{u_r^3}{T_j^2}\right).
$$
La corrección es $O(K^{4/3}n^{-2/3})=O(K^{-1/3})$. En (R2), para $i\le L$ el cuantil principal es $\le a/4$ y el error $O_\epsilon(n^\epsilon)=o(a)$. Para $L<i\le K$ se tiene $\widehat i_j=i\asymp K$. Se justifican así el dominio $|x_i|\le a/2$ en el primer grupo y (R3) en el segundo.

El objetivo de (R4) es acotar uniformemente por $C_\epsilon n^\epsilon K^{-2/3}$ la diferencia de las dos funciones
$$
 \begin{aligned}
 F_j(t,s)&=j^{1/3}-\frac{s}{2j^{1/3}}
                    -\sum_{r=K+1}^j\frac1{x_r^{(j)}(t)-s},\\
 H(s)&=\frac{2\sqrt a}{\pi}
            -\frac{s}{\pi}\int_a^\infty\frac{dv}{\sqrt v(v-s)}.
 \end{aligned}
$$
Para $|s|\le a/2$ e índices $r>K$, tanto $x_r^{(j)}-s$ como $a_j(r)-s$ son $\ge c r^{2/3}$. Basta usar $a_j(r)\ge u_r$ y $n^\epsilon=o(a)$. Sustituir las partículas en la suma de (R4) por sus cuantiles cuesta a lo sumo
$$
 C_\epsilon n^\epsilon
 \left(\sum_{r>K}r^{-5/3}
       +j^{-4/3}\sum_{l=1}^{j}l^{-1/3}\right)
       \le C'_\epsilon n^\epsilon K^{-2/3}.
$$
El segundo sumando contempla la pérdida de rigidez cerca del extremo opuesto. La suma en los cuantiles difiere de la integral sobre $[K,j]$ en a lo sumo $1/(a_j(K)-s)\le2/a$ por monotonía.

Sean $a_*=a_j(K)$ y $T=T_j$. En la expresión integral de $F_j$ se sustituye $j^{1/3}=\pi^{-1}\int_0^\infty g_j(v)v^{-1/2}dv=\sqrt T/2$ y se descompone $\sqrt v/(v-s)=1/\sqrt v+s/(\sqrt v(v-s))$. La parte restante es
$$
    \frac1\pi\int_0^{a_*}\frac{g_j(v)}{\sqrt v}\,dv
        -\frac{s}{\sqrt T}
        -\frac{s}{\pi}\int_{a_*}^{\infty}
                     \frac{g_j(v)}{\sqrt v(v-s)}\,dv .
$$
Los cambios de corte a $a$ cuestan en conjunto $O((a_*-a)/\sqrt a)=O(a^{3/2}/T)$. En el primer término se puede sustituir $g_j$ por uno al mismo costo por $0\le1-g_j(v)\le v/T$.

El término de confinamiento requiere conservar la primera corrección de la cola. Por partes, con término de borde nulo en cero e infinito y derivada integrable en $T$,
$$
 \frac1\pi\int_0^\infty \frac{1-g_j(v)}{v^{3/2}}\,dv
     =\frac1{\pi T}\int_0^T\frac{dv}{\sqrt v\sqrt{1-v/T}}
     =\frac1{\sqrt T}.
$$
En $F_j-H$ la contribución principal de esta corrección es $+s/\sqrt T$, que cancela $-s/\sqrt T$ para ambos signos de $s$. La parte omitida hasta $a$ es $O(\sqrt a/T)$. Para $v\ge a$ la diferencia entre los dos integrandos antes del factor $s/\pi$ se acota por $2|s|/(T v^{3/2})$. El costo total, ya multiplicado por $|s|$, es $O(a^{3/2}/T)=O(K n^{-2/3})=O(K^{-2/3})$. Las estimaciones son uniformes en ambos signos de $s$ y en el tiempo del acierto de (R2), lo que prueba (R4).

## 4. Contracción del máximo y comparación de todos los tamaños

La derivada del campo común es
$$
 -H'(s)=\frac1\pi\int_a^\infty\frac{\sqrt v}{(v-s)^2}\,dv
           \ge \frac{8}{9\pi\sqrt a}\ge cK^{-1/3}.
$$
Se usó $v-s\le 3v/2$. La diferenciación se justifica con el mayorante $4v^{-3/2}$. Es esencial que (R4) sea uniforme para evaluar cada sistema en su propia partícula.

Sean $w_i=x_i^{(n)}-x_i^{(j)}$ y $V=\max_{i\le L}|w_i|$. Al restar las ecuaciones desaparecen los incrementos de ruido y queda una ecuación con derivada continua en $[-n,n]$. El coeficiente de $-(w_i-w_r)$ en la parte $r\le K$, $r\ne i$, es el inverso del producto de las dos diferencias de posiciones. Es positivo por el orden común. Si $V>b$ con $b=C_\epsilon^\prime n^\epsilon K^{-1/3}$ de (R3), para cada índice activo $i$ se tiene
$$
 \operatorname{sgn}(w_i)(w_i-w_r)
       \ge V-|w_r|\ge0\qquad (r\le K).
$$
Para $L<r\le K$ se usó (R3). Por (R4) y la derivada de $H$, cada derivada activa de $|w_i|$ es a lo sumo $-cK^{-1/3}V+C_\epsilon n^\epsilon K^{-2/3}$. La desigualdad se transmite al máximo finito incluso con empates. La función $(V-b)_+$ es absolutamente continua y su derivada es cero casi en todas partes de su conjunto de ceros. Integrando desde $-n$, donde $V\le C_\epsilon n^\epsilon$, se obtiene
$$
 V(t)\le b+C_\epsilon n^\epsilon
       \left(e^{-c(t+n)K^{-1/3}}+K^{-1/3}\right)
       \le C'_\epsilon n^{-2/15+\epsilon}
              \qquad (|t|\le n/2).
$$
Aquí $K^{-1/3}\asymp n^{-2/15}$ y $nK^{-1/3}\asymp n^{13/15}$. La prueba utiliza únicamente el signo de la interacción interior y permite brechas arbitrariamente pequeñas.

Para $M>m$ se duplican los tamaños desde $m$ y, si hace falta, se añade un último paso hasta $M$ con razón menor que dos. En cada comparación el menor tamaño $n$ cumple $\lfloor\lfloor n^{2/5}\rfloor/8\rfloor=\lfloor n^{2/5}/8\rfloor$ y los rangos de índices y tiempos contienen los de (R1). Los errores se suman con razón $2^{-2/15+\epsilon}<1$ y las probabilidades de fallo con razón $2^{-D}<1$. Para $M=m$ basta la identidad. Se obtiene (R1), uniformemente para cada par determinista. En particular puede tomarse $\epsilon=1/30$ y $D=2$ para deducir [82, (3)] con $\alpha=1/100$ tras absorber constantes. No hay hipótesis de independencia entre aciertos de tamaños distintos.

## 5. Revisión de la tasa en variación con las nuevas escalas

Fijo $0<\varepsilon<1/30$ y $1\le R\le m^{2/105}$. Uso $\Lambda=\log m$, $k=\lceil C'_0(1+R)^3\Lambda\rceil$, $U=C'_1(1+R)^2\Lambda$, $\delta=m^{-2/15+\varepsilon/2}$ y $h=\delta^2/\Lambda^2$ como en [revisión de 82, §6](revision_82.md). Primero se toma $C'_0$ para que el costo de [80, (4), (7)](80_hoja_por_dos_semiejes.md) sea $O(m^{-2})$. Luego se ajusta $C'_1$ a las constantes de [81, (1)] y finalmente se aumenta $m$. En ambos tamaños $j=m,M$ se cumplen las siguientes condiciones.

* $32(R+1)\le m^{1/3}$, $k+1=O(m^{6/105}\Lambda)\le\lfloor m^{2/5}/8\rfloor$ y $U=O(m^{4/105}\Lambda)\le m^{2/3}$. Además $(k+1)/(U/2)^{3/2}=O(\Lambda^{-1/2})$, con lo que hay margen para el piso $k+1$.
* Para $v\in I^+=[-2R-1,2R+1]$ los tiempos $t_j(v)=j^{1/3}\log(1+2vj^{-1/3})$ y $2v$ están en $[-8R,8R]\subset[-m/2,m/2]$. La diferencia $O(R^2m^{-1/3})$ dividida por $h$ es $O(\Lambda^2m^{-3/105-\varepsilon})=o(1)$. El error $(RU+R^3)m^{-1/3}$ dividido por $\delta$ es $O(\Lambda m^{-15/105-\varepsilon/2})=o(1)$.

Para los $X_i$ de ambos tamaños, la cota de norma por $U$ en $[-8R,8R]$ usa [81, (1)] en cero a radio $U/2$ y [82, (4)] en el intervalo entero. La cota de oscilación por $\delta/10$ a distancia $h$ usa los intervalos solapados de longitud $2h$. El fallo conjunto se acota por
$$
 C e^{-c U^{3/2}}
     + C(k+1)\left(e^{-cU^2/R}
              +(1+R/h)e^{-c\delta^2/h}\right).
$$
Es menor que toda potencia inversa de $m$ porque los exponentes positivos en las exponenciales dominan $c\Lambda^{3/2}$ y los factores externos son polinómicos. En (R1) con $\epsilon=\varepsilon/4$ y $D=2$ el error a tiempo común es $o(\delta)$. La identidad de [82, (5)] se obtiene racionalizando $2j^{2/3}(\sqrt{\theta_j}-1-vj^{-1/3})$ con $\theta_j=1+2vj^{-1/3}$. Por las dos oscilaciones y las cotas deterministas anteriores, las líneas $A_i^{(m)},A_i^{(M)}$ distan a lo sumo $\delta$ en $I^+$ para $i\le k+1$ con fallo $O_\varepsilon(m^{-2})$. En cada marginal sus módulos son $\le C U$ salvo fallo de orden arbitrario.

En las brechas la corrección parabólica se cancela. Como $\sqrt{\theta_j}\ge1/2$, una brecha $\le4\delta$ obliga, salvo los fallos marginales anteriores, a dos valores $X_i,X_{i+1}$ en $[-U,U]$ con brecha $\le 8\delta+2\delta/10<9\delta$ en una malla fija de paso $h$. Para $m$ grande $9\delta\le1$. La primera cota de [81, (1)] ya cuenta **todas** las parejas en el intervalo. En efecto, por [81, (2)] el determinante de Gram de la intensidad de parejas en $(z,w)$ es a lo sumo $CU^2|z-w|^2$, al reemplazar el segundo vector por la diferencia e integrar su derivada. Se integra en una banda de largo $O(U)$ y ancho $O(\delta)$. La unión sobre tiempos deterministas cuesta por tamaño
$$
      C(R/h)U^3\delta^3\le C'(1+R)^7\Lambda^5\delta .
$$

## 6. Verificación de la transferencia a los puentes y conclusión

La condición sobre los datos $e_j$ de [82, §4] se interpreta en la marginal correspondiente. En tiempo físico positivo, la transformación por el Vandermonde deja puentes independientes condicionados al orden al fijar ambos extremos. Dadas las líneas inferiores, sólo la siguiente entra como piso. Se puede entonces retener sólo las puntas de las primeras $k$ líneas y la curva $k+1$ en $I^+$ por la torre de expectativas. Al escalar el tiempo por $2j^{-1/3}$ y la altura por $j^{1/6}$ la varianza de cada puente por unidad es exactamente dos. Restar una función afín conserva la ley de puentes con las nuevas puntas. El evento de aceptación es abierto y tiene probabilidad positiva para puntas estrictas por soporte de los puentes. Por ejemplo, se pueden sumar al piso las interpolaciones de las diferencias de las puntas con él. Esto da curvas continuas separadas en todo el intervalo. La construcción con puentes de puntas nulas da núcleos medibles en los datos.

Para datos a distancia $\le\delta$, la traslación afín en los márgenes de longitud uno preserva la restricción a $I=[-2R,2R]$. En cada línea el logaritmo de la densidad de las dos alturas interiores $x,y$ con puntas exteriores $a,b$ tiene por parte dependiente de las puntas
$$
   -\frac{(x-a)^2+(b-y)^2}{4}+\frac{(b-a)^2}{4(4R+2)}.
$$
Dadas $x,y$ los puentes libres en cada tramo se identifican exactamente. Por tanto, sobre caminos de norma $\le C_1U$, cambiar las puntas a distancia $\le\delta$ cuesta $\le CkU\delta$ en el logaritmo de la densidad conjunta. Se toma como origen el sistema de mayor probabilidad de aceptación $p_{\rm or}$, y se lleva la ley del otro a sus coordenadas. Sobre el conjunto bueno del origen, con brechas $>4\delta$ incluido el piso, la imagen cumple el orden exigido en destino porque cada brecha se acorta a lo sumo $2\delta$. Allí la razón de las densidades condicionadas de destino y origen es al menos
$$
             e^{-CkU\delta}\,\frac{p_{\rm or}}{p_{\rm des}}
                      \ge e^{-CkU\delta}.
$$
Esta cota local proporciona masa común suficiente aunque la aceptación sea minúscula. La variación entre las proyecciones se acota por $CkU\delta+2\nu_m(B_m)+2\nu_M(B_M)$ con los fallos marginales de [82, §4]. Al integrar sobre la ley acoplada de los dos datos, cada $\nu_j(B_j)$ usa sólo su propia marginal. Fuera de la proximidad de datos se paga dos. No se impone el éxito del acoplamiento al remuestrear.

Por [80, (7)] y $kU\delta\le C(1+R)^5\Lambda^2\delta$, el error total entre los dos núcleos es
$$
 C_\varepsilon m^{-2}+
 C\left((1+R)^7\Lambda^5+(1+R)^5\Lambda^2\right)
                                      m^{-2/15+\varepsilon/2}.
$$
A $m,R$ fijos se pasa a $M\to\infty$ por [DOV, Teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=3) contra ensayos continuos acotados por uno. Por regularidad de las leyes en el espacio polaco de funciones continuas estos ensayos dan la norma de variación completa. La traslación diagonal de los argumentos preserva ambas leyes y las potencias de $\Lambda$ caben en $m^{\varepsilon/2}$. Se obtiene (R5) en $[-R,R]^2$,
$$
 \|\operatorname{Ley}(P_m)-\operatorname{Ley}(\mathcal S)\|_{\rm var}
      \le C_\varepsilon(1+R)^7 m^{-2/15+\varepsilon},
$$
también para $\varepsilon$ mayor por debilitamiento.

**Alcance.** La cota uniforme es válida hasta $R=m^{2/105}$, donde el lado derecho puede ser trivial. Para $R=m^p$ con $0<p<2/405$ basta elegir $0<\varepsilon<\min(1/30,2/15-27p)$ para obtener una cota $C_p m^{-20p}$ con constante determinista. Esto controla la ley del núcleo browniano completo de una franja. No identifica la ley conjunta de franjas que comparten filas ni da variación total para alturas discretas. Dentro de este alcance, la alternativa depende de la rigidez GUE citada, la ley de Dyson, las cotas locales de [81] y el paso a la hoja de [80]. No encontré una corrección adicional que requiera otra revisión para deducir (R1) o (R5) de esas entradas.
