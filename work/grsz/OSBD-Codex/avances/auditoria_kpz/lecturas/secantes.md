# Segunda lectura independiente de los momentos y las secantes

14 de diciembre de 2026, Santiago. Lectura matemática de un segundo agente, sin usar dictámenes anteriores. Los números de línea cuentan desde uno, incluidas las líneas en blanco. Las versiones examinadas se identifican al final.

**Dictamen.** Concedidos los enunciados indicados de los capítulos 01–10, se verifican (Pasado), (Orden), (Lista), (Flujo-pares), (Adelantamientos), (Bloque-umbral), (Secantes) y (Separación) con $L(m)=\log^{3/2}(2+m)$. La versión de los tres últimos con $L=1$ es una implicación bajo el supuesto de cuarta norma de 12, líneas 55–59. No se obtuvo aquí esa hipótesis. El argumento con logaritmos no requiere (CU), (IB), estimaciones de decorrelación, positividad de $\chi$ ni el paisaje.

Trabajo en la ley ordinaria de los gradientes enteros de equilibrio a tiempos deterministas, realizada bilateralmente. Para una terna uso el acoplamiento estacionario ordenado de los mismos relojes. Las constantes son uniformes en un compacto fijo de $I$, con ampliaciones interiores fijas. Son estimaciones para cada elección determinista de los parámetros, uniformes en ellos, sin afirmar un evento común para precios no numerables. Uso $c=v'(r)$, $r=-G'(c)$, $j=v(r)$ y $S_n=h_0-h_n$. Véanse 01, líneas 5–39, 03, líneas 5–28 y 67, y 06, líneas 198–204.

## N039, líneas 16–48. El potencial que termina en el pasado

Tomé $p\ge2$ par, $t>0$, $x=2+t+p$ y $D,T,b$ de 11, líneas 16–20. Anclo antes de $-T-1$ y uso los mismos tres destinos $F,G,R$ y el mismo fondo al evaluar ambos potenciales. El test es $(F-G-jt)^{p-1}$. En el comienzo, para cada fila la parte común de las integrales se cancela exactamente por 09, líneas 7–17. El sobrante tiene longitud $|A_i^F-A_i^R|$. Al trasladar el origen temporal a $z$, el tiempo de inserción es $-(T+z)$ y las edades terminales son $0,t-z$. Por 08, líneas 64–70, la suma esperada de las longitudes es a lo sumo $C(t+D)(1+T-D)^{-1/4}$. Es una cota uniforme en $-D\le z<0$.

Comprobé la uniformidad tanto para $p$ mucho mayor que $t$ como para $t$ arbitrariamente grande a orden fijo. Se tiene $b\le C p^2\log x\le Cx^3$, $t+D\le2D$ y $T-D\ge T/2$. En la parte truncada del comienzo resulta
$$
 C(Cx^7)^{p-1}D^{-24}\le C(Cx^7)^{p-1}x^{-24000(p+1)} .
$$
Es acotado incluso al multiplicar por $p^2$, pues $x\ge p+2$ y $C$ está fijo. La constante interior puede depender del compacto y del umbral de truncamiento.

Para la excepción basta controlar las actividades en el corte sobre $[-4T,0]$, la salida de los tres conos, el conteo en la fila cero y las actividades **previas** en sus marcas de $(0,t]$. Por 01, líneas 9 y 113–119, y 07, líneas 88–92, el costo es a lo sumo
$$
 C(T+t+1)e^{-d b}+Ce^{-dT}\le C T^{-50p}
$$
al elegir $C_*$ suficientemente grande. En particular al contar las marcas con actividad excepcional se aplica (Inserción) a la condición previsible. No se condiciona primero en el conteo. En el éxito se tiene $|Y_t|\le C(1+t)b^2$. En la excepción la suma de masas $L_*$ de los tres destinos controla tanto la longitud total como todas las respuestas. Por 08, líneas 51–55 y 72–77, y Hölder,
$$
 \|L_*(|Y_t|+2L_*)^{p-1}\|_2
 \le \|L_*\|_{2p}(\|Y_t\|_{2p}+2\|L_*\|_{2p})^{p-1}
 \le (Cp^2 T)^p.
$$
Tras multiplicar por $CT^{-25p}$ el error queda acotado uniformemente.

En la terminal $t$ de $F$ sólo cambia $F$ en el test. En la terminal $z$ de $R$ pueden variar **ambas** coordenadas del test. Al cruzar cero el potencial de $F$ pierde la respuesta de $G$ y al cruzar $z$ no pierde ninguna coordenada del test. Sólo interviene la inserción en cero espacial en esos bordes, por 09, líneas 36–48. Para cada uno la diferencia entre las evaluaciones del test se acota por $2(p-1)f(|Y_t|+2f)^{p-2}$ y el intervalo tiene longitud a lo sumo $f$. Se recuperan así las dos actividades contra el test original, con el costo de 11, líneas 36–40.

Revisé la posibilidad de que la contracción mueva un reloj a través de una lectura del peso. Para $F$ sólo hay áreas del par $F,G$ con $u<0$. Para $R$ sólo hay pares $R,F$ o $R,G$ con $u<z$. En cada caso las dos coordenadas del peso son posteriores a la operación. En $(0,t)$ el potencial de $F$ tiene una sola coordenada activa y la contribución es cero. Por 09, líneas 53–72 y 98–122, las áreas truncadas, en sus dos orientaciones, cuestan en total
$$
 C p b^3\,\mathbb E(|Y_t|+4b)^{p-2}.
$$
El número de pares es absoluto. No aparece una constante elevada a $p$ delante de la esperanza.

Fuera del truncamiento uso $I_{ak}\le f_i^2$ de 09, líneas 33 y 55, y
$$
 \|m_i^2(|Y_t|+2m_i)^{p-2}\|_2
 \le \|m_i\|_{2p}^2(\|Y_t\|_{2p}+2\|m_i\|_{2p})^{p-2}
 \le [Cp^2(1+t)]^p .
$$
La cuenta con $f$ es la misma. Por las colas de $K_i,m_i$ y Cauchy–Schwarz, las filas del recinto y los bordes cuestan $CpT^2[Cp^2(1+t)]^p e^{-db}$ tras reducir $d$. Si $i<-4T$, un área positiva exige $X_a>0$ para el primer índice del área. Por 09, líneas 24–33, requiere acceso original desde $i$ a la fila cero en duración $\le T+t$. Las raíces de las colas de Poisson para $|i|>4T$ suman $\le Ce^{-dT}$ por Chernoff. A la derecha el costo es cero. Estos restos admiten el factor adicional $p^2$ de 11, línea 48. En efecto $Cp^2(1+t)\le Cx^3$, $T\ge x^{100000(p+1)}$ y $b\ge C_*p\log T$. El conjunto de estimaciones prueba (Pasado) incluidos $p=2$, $z=-D$ y el límite de cotas cuando $z$ se acerca a cero por la izquierda.

## N039, líneas 50–69. Promedio y potencias de $p$

La integral de $f-j$ es la corriente centrada menos la martingala compensada. Por 10, líneas 38–47, estacionariedad temporal e isometría, su promedio en $[-D,0]$ tiene norma segunda $\le CD^{-1/2}\log^{3/2}(2+D)$. Contra $Y_t^{p-1}$ se paga además $[Cp^2(1+t)]^{p-1}$ por 08, líneas 51–55. El producto es acotado incluso con el factor $p$ de la derivada, pues $\log(2+D)\le C(p+1)\log x$. Fubini vale por los momentos crudos. No se precisa independencia del promedio y la observación.

La compensación da, en forma integrada, la identidad de derivada
$$
 m'_p=p\,\mathbb E[(f-j)Y_t^{p-1}]
 +p(p-1)\mathbb E\!\left[f^2\int_0^1(1-u)(Y_t+uf)^{p-2}\,du\right].
$$
El mismo corte de borde controla el segundo término. Para $y\ge4pb$, $(y+4b)^{p-2}\le \mathrm e\,y^{p-2}$, y para $0\le y<4pb$ sirve $(8pb)^{p-2}$. Con $m_0=1$ queda
$$
 m'_p(s)\le Cp^2 b^3\big[m_{p-2}(s)+(8pb)^{p-2}\big],\qquad 0<s\le t,
$$
usando la monotonía del umbral en $s$. El coeficiente $p^2 b^3$ es $\le Cp^8\log^3 x$ y $8pb\le Cp^3\log x$. Por tanto $Q=C_0p^4\log^{3/2}x$ domina $8pb$ y $Q^2$ domina $2Cp^2 b^3$, también para todos los órdenes pares inferiores. Suponiendo la cota en el orden anterior e integrando se obtiene
$$
 m_p(t)\le t\,Q^p(2+t)^{(p-2)/2}\le Q^p(2+t)^{p/2}.
$$
La base $p=2$ usa $y^0=1$. A $t=0$ la corriente es cero. Para $q\ge2$ real el siguiente par es a lo sumo $2q$, de modo que la constante final sigue independiente de $q$.

## N039, líneas 71–106. Los signos y la malla

En el acceso desde $(0,-t)$ hacia $(n,0)$, $t=n/c$, la comparación exacta es
$$
 S_n-rn\le h_0(0)-h_0(-t)-jt+tG(c)-H_{-t,0}(0,n).
$$
Uso $H^+$ sólo para el momento en el éxito y pago la falla aparte por la cola del alcance. La estimación de todos los órdenes se toma de la **cola** de 05, líneas 3–10. Una cota con constante arbitraria para cada $q$ fijo sería insuficiente. Sustituyendo $t\asymp n$ en el compacto, una cola $C(2+n)^A e^{-d\min(y^2/n,y)}$ se integra por comparación con $C'(\sqrt{n(E+\log(2+n))}+E+\log(2+n))$ para $E$ exponencial de media uno. Como $\|E\|_q\le C q$, el costo queda dentro de (Orden).

Para el signo contrario se elige $\delta>0$ fijo y $D_0$ entero con $D_0(c-2\delta)>1$ en todo el compacto. Por 07, líneas 103–108, el origen a tiempo $-D_0n$ es estrictamente negativo salvo fallo de probabilidad $\le Ce^{-d n^{1/4}}$ ampliando $C$ para tiempos pequeños. Sea $-u$ la marca de transición $0\to1$ y $l=\lfloor u\rfloor$, $m=l+1\le D_0n$. Hasta esa transición, excluida, se cobra a lo sumo $h_0(-l)$ por monotonía. Después, incluyendo la transición, basta anteponer la espera desde $-m$ en cero para obtener un premio $\le H_{-m,0}(0,n)$. Aquí el máximo afín trasladado se normaliza como
$$
 W_m^{(n)}(r)=\max_k\{H_{-m,0}(n-k,n)+rk\}.
$$
Por tanto el premio de la segunda parte es $\le W_m^{(n)}(r)-rn$, incluso para $r<0$. El costo determinista tras centrar es $j(m-l)=j$. Esto demuestra (Entrada). Se aplica 01, líneas 93–99, con unión sobre los $m$ deterministas. No se emplea la ley de $W_m$ condicionada en la transición.

En cada falla, Hölder y 07, líneas 88–92, cuestan $\le C q n\exp(-dn^{1/4}/q)$ en norma $q$. Al dividir por $q^3\sqrt n$ queda el factor acotado $(n^{1/4}/q)^2\exp(-dn^{1/4}/q)$. Para el máximo temporal de (Entrada) y después para el espacial, las normas de incrementos se trasladan por estacionariedad. La orientación hacia el pasado sólo invierte el signo del incremento centrado. En una longitud redondeada hacia arriba a potencia de dos, cada prefijo se descompone en a lo sumo un bloque por escala. A nivel $k$ la unión en norma $q$ cuesta $2^{k/q}$ y la raíz de la longitud ahorra $2^{-k/2}$. Para $q\ge4$ la serie está dominada por $\sum_k2^{-k/4}$, para $2\le q<4$ se usa $4$. Así se cubren los dos signos y ambas orientaciones.

En (Lista), $q=\lceil(\log N)^{B+2}\rceil$ deja un costo por incremento $\le C_{K,A,B}\sqrt{1+l}(\log N)^{4(B+2)+3/2}$. Con un exponente algo mayor en el umbral, Markov da $\le 2^{-q}$ eventualmente. La unión sobre $N^A$ cumple lo anunciado. La afirmación se limita a las listas deterministas o independientes especificadas en 11, línea 106.

## N042, líneas 3–30. Generador y paso al infinito

Los términos de $b_0 a_k$ proceden de los relojes $-1,0,k-1,k$. Para $k=1$, en cero el cambio es
$$
 (b_0-B_0)(a_1+A_0)-b_0a_1
 =-B_0a_1+b_0 A_0-B_0 A_0 .
$$
El signo del término de salto simultáneo es negativo. Las expectativas de los valores absolutos de todos los cambios son finitas por 07, líneas 88–92. La compensación en un intervalo de longitud uno se aplica sin restricción de dominio para funciones no acotadas, sumando los cambios integrables. Para $k\ge1$ la contribución de $B_{-1}$ tiene media $\mathbb E B_0 a_{k+1}$ por traslación. Sumando las ecuaciones estacionarias de $1$ a $N$ queda
$$
 0=\mathbb E[B_0(a_{N+1}-a_1)+b_0(A_0-A_N)-B_0A_0].
$$
Si $A_0>0$ entonces $\eta_0^2>0$ y $B_0=b_0$. El término local $(b_0-B_0)A_0$ se anula exactamente.

La factorización en 12, línea 30, es válida para cada terna fija por 03, línea 28. Las proyecciones en bandas de radio fijo son independientes a suficiente separación. El error en los productos es uniforme en la separación por Cauchy–Schwarz y traslación. Basta enviar primero $N$ a infinito y después el radio. Ningún paso posterior requiere tasa.

**Alternativa que elimina la factorización.** En 12, línea 28, trasladar el segundo término y promediar para $1\le N\le M$. Se obtiene
$$
 \mathbb E B_0 a_1=
 \mathbb E\!\left[B_0\,\frac1M\sum_{N=1}^M a_{N+1}
 -A_0\,\frac1M\sum_{N=1}^M b_{-N}\right].
$$
Las medias espaciales tienden a $\alpha,\beta$ casi seguramente por las densidades deterministas en ambos semiejes de 03, líneas 18 y 67. Por Jensen y (Gradiente) tienen cuartas normas acotadas, luego convergen también en $L^2$. Cauchy–Schwarz da
$$
 \mathbb E B_0 a_1=\alpha\,\mathbb E B_0-\beta\,\mathbb E A_0
 =\alpha\beta(u_b-u_a).
$$
Así basta la estacionariedad conjunta con las densidades marginales y la integrabilidad indicada. El paso al infinito es puntual en la terna y entrega una igualdad exacta.

## N042, líneas 32–51. Parejas y transporte

En una clase, $K_i-K_{i-1}$ es la masa en $i$ y $K_i$ baja en el envío de esa clase. Las etiquetas mayores salen primero y al llegar quedan detrás de las que ya estaban en la clase de la fila siguiente. En los dos extremos de la losa las fronteras tienden a $\pm\infty$ en los semiejes correspondientes, por densidad positiva. La monotonía temporal las encierra entre esos extremos para todos los tiempos. Cada etiqueta permanece en un intervalo finito de filas durante la losa y se sigue sin explosión.

Con $b$ delante de $a$ en igualdad de fila, examiné también el caso de que ambas clases salgan en la misma marca. Toda $a$ que sale arrastra a todas las $b$ de su fila, que siguen delante al llegar. Una $a$ que alcance una $b$ queda detrás. El cambio de orden se produce exactamente al llegar una $b$ desde $i$ a una $a$ presente en $i+1$. Son $B_i a_{i+1}$ cambios, con ambos factores previos. La pareja no puede invertir otra vez su orden.

En $\mathcal H$, al usar para la primera pendiente el camino óptimo de la segunda hacia cero se obtiene $K_0^a(0)\ge K_z^a(-T)$. Para la tercera se usa el camino de la segunda hacia $2n$ y la resta invertida da $K_{2n}^b(0)\le K_z^b(-T)$. Por el extremo izquierdo abierto de cada intervalo de etiquetas, las $a$ finales de $(0,n]$ salieron de filas $>z$, y las $b$ finales de $(n,2n]$ de filas $\le z$. Cada pareja de las dos listas cambió de orden durante la losa.

En el transporte $D_{i,k}$ se cuentan **todos** los adelantamientos de la losa sin imponer $\mathcal H$, que depende de los destinos. Trasladar las filas sólo cambia el nombre de las etiquetas al volver a anclar. Tonelli y estacionariedad dan $\sum_i\mathbb E D_{i,k}=\sum_j\mathbb E D_{0,j}=T\mathbb E B_0 a_1$, la última igualdad por compensación de las marcas de cero. Sumando sobre las $n$ filas finales de las $a$ se obtiene (Adelantamientos). El destino final se utiliza después de contar los saltos, sin tratarlo como información previsible.

## N042, líneas 53–86. Escalas y alcance del resultado

Supongo $\|S_m-rm\|_4\le C\sqrt m L(m)$ para uno de los dos $L$ enunciados. Si $l<rm$ aplico Markov al complemento del indicador, si $l>rm$ al propio indicador y en $l=rm$ uso uno. La suma de las raíces de los residuos de 08, líneas 20–25, queda dominada por
$$
 C\sum_{l\in\mathbb Z}\left(1+\frac{|l-rm|}{\sqrt m L(m)}\right)^{-2}
 \le C'\sqrt m L(m).
$$
En 08, líneas 29–38, para $t\ge m^2 L(m)^2$ el radio real $R_0=(mt/L(m)^2)^{1/3}$ es $\ge m$. Para $R=\lceil R_0\rceil\le2R_0$ ambos sumandos son $\le C(m^2 L(m)^2/t)^{1/3}$. Para $0\le t<m^2L(m)^2$ se usa $\lambda_m(t)\le1$ y se ajusta la constante para el denominador $1+t$. Ambos desempates sirven.

Con $h=\min(\alpha,\beta)\in(0,1]$, $n=\lceil C_0 h^{-2}L(1/h)^2\rceil$, la unión sobre los cuatro bloques da probabilidad de falla
$$
 \frac{C L(n)^4}{h^4n^2}\le C C_0^{-2}(1+\log C_0)^6 .
$$
Aquí $L(n)/L(1/h)\le C(1+\log C_0)^{3/2}$ para $C_0\ge1$. Se elige primero $C_0$ para que la falla cueste $\le1/4$. Con $T=C_1n^2L(n)^2$ se usa el bloque de longitud **$2n$**. Como $L(2n)/L(n)$ es acotado, la probabilidad de orígenes distintos en la pendiente intermedia es $\le CC_1^{-1/3}$. Se toma $C_1$ fijo para que sea $\le1/4$. En la intersección de probabilidad al menos $1/2$ se tienen masas $\ge\alpha n/2,\beta n/2$. Esto incluye el caso de separaciones muy dispares. Sin independencia,
$$
 \frac{\alpha\beta n^2}8\le nT\alpha\beta(u_b-u_a),\qquad
 u_b-u_a\ge\frac{1}{8C_1 n L(n)^2}\ge d h^2 L(1/h)^{-4}.
$$
Para $0<\Delta\le1$ y $r,r+\Delta$ en el compacto se incluye su envolvente convexa en $I$. Con precio intermedio $r+\Delta/2$ se tiene $v'(r)\le u_a\le u_b\le v'(r+\Delta)$. Como $L(2/\Delta)\le C L(1/\Delta)$ y $\sup_{0<\Delta\le1}\Delta\log^6(2+1/\Delta)<\infty$, resulta (Separación). La derivada se usa sólo en el alcance de (Inversas). La cota inferior obtenida no implica curvatura uniforme a escala lineal. Eliminar los logaritmos mediante la hipótesis de 12, líneas 55–59, sigue pendiente aparte.

## Fuentes matemáticas utilizadas

Archivos de la carpeta de pruebas. Todas las fechas de modificación son del 14 de diciembre de 2026, hora local UTC−03. Identificadores del inventario y SHA-256 comprobados contra los archivos.

| Versión | Archivo | Hora | SHA-256 |
|---|---|---|---|
| N017 | `01_modelo.md` | 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | `03_equilibrio.md` | 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N025 | `05_semilla.md` | 18:47:41 | `97d1f8a88caf421aafc15850ac41c9ca46c32a2cab6ce8fa75eec44d342df11c` |
| N030 | `06_velocidad.md` | 18:54:04 | `854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012` |
| N031 | `07_encaje.md` | 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N033 | `08_umbral.md` | 19:01:49 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| N036 | `09_intercambio.md` | 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N037 | `10_ruido.md` | 19:05:08 | `b82efe7e6875045f731137608df3de772fb11b0df95e1aec03d9aaaabf4e1dba` |
| N039 | `11_momentos.md` | 19:09:52 | `0f729054bc455110c8613ef7893c4c0394b6c72ec5e51ad4f34eb17ac961e081` |
| N042 | `12_secantes.md` | 19:12:29 | `e412e98c7777514d430e1542f05a4691df061e0d2649c51cc628879414a65566` |
