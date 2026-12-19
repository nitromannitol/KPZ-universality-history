# Revisión independiente de [329] · Máximo afín y constantes explícitas

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [329](329_maximo_afin_con_constantes_explicitas_uniformes_a_la_izquierda.md), SHA-256 `be71d8d7d0e40c5148a586fc1f2a33fbe2e17e00b4caf8aa85c919526b450bf5`. Comprobé la precisión sobre las entradas de §2 añadida tras `a57d86d7492b86c9`. Se sostienen (1)–(8) en sus rangos. La comparación de edades controla la actividad sin introducir un equilibrio. El cambio de tiempo da el sentido necesario para ambos signos y la cota de sesgo cubre cada $t>0$. Las probabilidades son puntuales en cada precio determinista, con constantes comunes cuando se acota por arriba el precio.

## 1. Geometría y dominación

Las versiones cortas son prefijos SHA-256. Usé [59, §§1–2](59_transferencia_osbd.md), `ee11e302642973a4`, para la regla de semilla y [208, (1)–(3)](208_forma_dual_y_curvatura_media.md), `e6d08132f68154dd`, para los límites en primera media, la ley del alcance y la dualidad. El control de forma se obtiene de [56, (2)](56_forma_de_visitas.md), `86a13225ca7f4fb1`, y [67, §2](67_defecto_medio.md), `d6081b91cbc7703c`. La comparación de las visitas con el libre da $\lambda\le g(\lambda)\le\lambda+2\sqrt\lambda$ para toda $\lambda>1$. Por tanto $1\le G(c)\le1+2\sqrt c$ para todo $0<c<1$, y $1\le v(r)\le3+r^+$, tomando $c\downarrow0$ por abajo. No hay un umbral asintótico oculto en esos números.

Cotejé también [C, §2, líneas 95–187](../../notas/C/OSBD_covarianzas_KPZ.md), `980be04acc11db79`, [223, §2](223_desviaciones_en_distancias_arbitrarias.md), `f4464f9da82fc0ba`, y la [revisión del tomo III, §§9 y 37](../../avances/objetivo_2/forma/revision.md), `02cb90f8783215c3`. La fuente C trabaja con premios reducidos por $1+|r|$ y una cota de actividad mediante equilibrio. [329] demuestra su propia cota en unidades físicas. El cambio de tiempo coincide con la construcción de C, con nuevas estimaciones al invertirlo y en la suma sobre orígenes. La desigualdad (Gauss) y las tasas de equilibrio de la línea superior son prescindibles. Los límites de [208] se apoyan en comparaciones de semilla, accesibilidad y conteo anteriores a [329].

En la ley ordinaria la altura en $i$ desde $h_j(0)=-rj$ satisface
$$
 h_i(t)+ri=\max_{n\ge0}\{H_{0,t}(i-n,i)+rn\}.
$$
El premio por $n$ avances lleva el signo positivo de $rn$. La primera fila puede quedar vacía. Cada avance cobra una marca de la fila de llegada. Un origen inviable se excluye con $-\infty$. Sustituir $H$ por $H^+$ en el máximo cambiaría la prueba.

Fijados destino $i$ y horizonte $T$, sea $M_i(T)$ el mayor número de marcas cobrables. Si hay al menos $k$, las últimas $k$ marcas dan una palabra leída hacia atrás con dos decisiones por paso, permanecer o retroceder. Para una palabra fija las filas de las $k$ marcas están determinadas. El volumen factorial de tiempos ordenados es $T^k/k!$ aun con filas repetidas. Así $\Pr(M_i(T)\ge k)\le(2T)^k/k!$. Se puede esperar en el destino y, para $0\le t\le T$,
$$
                  0\le h_i(t)+ri\le (1+r^+)M_i(T).
$$
Se obtienen todos los momentos exponenciales en cada horizonte fijo y dominación de los incrementos y de los gradientes en las filas necesarias. Esto justifica la compensación local y la continuidad de las medias de los tamaños de salto, por ausencia de marcas en tiempos deterministas. Los valores previos a las marcas se usan al compensar. En tiempo cero basta la derivada derecha. La finitud del cono y la finitud local de los relojes permiten aplicar los argumentos de orden de las actualizaciones a las filas de la recta entera.

## 2. Actividad, edades y superaditividad

La traslación espacial da $\mathbb E\eta_i(t)=r$. La actualización de la altura en $i$ añade $f(\eta_i)=1+\eta_i^+$, por lo que $m'_r(t)=\mathbb E f(\eta_i(t))$. En gradientes, $i$ retiene $g_0(x)=\min(0,x)-1$ y el vecino $i+1$ recibe $f(x)$. Son funciones no decrecientes y
$$
 |g_0(x)-g_0(y)|+|f(x)-f(y)|=|x-y|.
$$
Para las dos entradas con gradientes conjuntamente invariantes por traslación, preparadas independientemente del futuro como en §2, el acoplamiento con relojes comunes conserva la invariancia conjunta. Al sonar $i$ se pierde en la discrepancia absoluta de $i$ exactamente $|\Delta f(\eta_i)|$. Al sonar $i-1$ se gana a lo sumo $|\Delta f(\eta_{i-1})|$. Las esperanzas coinciden por traslación. La fórmula integrada de compensación da absoluta continuidad y contracción en primera media. Estas condiciones se cumplen tanto para las dos rectas como para la copia preparada en una losa previa de duración determinista. La restricción explícita incorporada en §2 resuelve la duda de alcance. La mera invariancia por traslación permitiría, por ejemplo, una recta de pendiente aleatoria sin primer momento, y tampoco implica independencia de los relojes futuros.

Para $r\le0$ el orden de los gradientes da $m'_r\le m'_0$. Para $r\ge0$ el orden se invierte y $0\le m'_r-m'_0\le\mathbb E(\eta_i^r-\eta_i^0)=r$ por la constante de Lipschitz uno de $f$. El efecto de una pendiente negativa grande desaparece en este paso.

Para la entrada plana, $b(t)=\mathbb E|\eta_i^0(t)|=2(m'_0(t)-1)$. Arrancamos una copia plana en $-s$ y otra en cero. La primera usa el tramo anterior independiente y ambas comparten los relojes desde cero. Su discrepancia en cero tiene primera media $b(s)$. En tiempo $t$ la contracción y la desigualdad triangular dan $b(t)\le b(t+s)+b(s)$. A $t$ fijo y al crecer $R$,
$$
 \frac1R\int_0^R b(t+s)\,ds
 =2\left(\frac{m_0(t+R)-m_0(t)}R-1\right)\longrightarrow 2(v(0)-1).
$$
La misma cuenta con $t=0$ trata el otro término. Se promedian desigualdades deterministas de medias, sin seleccionar edades aleatorias ni cambiar un límite por una derivada. Se sigue $b(t)\le4(v(0)-1)$, de donde $m'_0(t)\le2v(0)-1\le5$ para cada $t$. Esto da $1\le m'_r\le L=5+r^+$.

Para el signo del sesgo se elige el origen $-N$ que optimiza el máximo afín de la última losa de duración $s$, desempatando por el menor $N$. Es medible porque los orígenes viables son finitos. Condicionalmente a la última losa, la altura en la fila $-N$ de la primera, de duración $t$, tiene media $m_r(t)+rN$ por independencia y traslación. Concatenar da $m_r(t+s)\ge m_r(t)+m_r(s)$. La integrabilidad sigue del conteo de marcas. Se envía el múltiplo entero de $t$ a infinito a precio fijo por [208, (2)]. Resulta $t\le m_r(t)\le tv(r)$, con la primera cota también por la vertical.

## 3. El cambio de tiempo para cada signo

Para una lista finita $A$, actualizar la altura en $i$ dentro del máximo $F_A$ equivale a pasar de $A$ a $R_i A$ con los premios antiguos en ambos miembros derechos. El incremento es no negativo, nulo fuera del soporte de $A$ y a lo sumo $f(\eta_i)$. Así $0\le p_i(s,A)\le m'(s)$ y $\partial_s V_s(A)=\sum_i p_i(s,A)$ por compensación de las finitas filas del soporte. Aunque el soporte inverso pueda crecer después, la afirmación es para cada lista fija y la función $V_s$ es determinista. La derivada es continua por la dominación de §1.

Fijemos cualquier $\theta\ne0$ real y finito. La función $(e^{\theta x}-1)/(\theta x)$ es positiva y continua en $1\le x\le L$. Sus extremos acotan $c_s$ por arriba y lejos de cero uniformemente en $s$. Por ello $\tau$ alcanza todo $[0,\infty)$, incluso si $|\theta|L$ es grande. Por convexidad, para $M=m'(s)$,
$$
        e^{\theta p_i}-1\le \frac{p_i}{M}(e^{\theta M}-1).
$$
Cuando $\theta<0$ ambos lados son no positivos. Se conserva el sentido porque se usó la cuerda de la función convexa sin dividir una desigualdad por $\theta$. Sumando se obtiene $\mathcal A e^{\theta V_s}\le c_s\partial_s e^{\theta V_s}$. Con $s(u)=\tau^{-1}(t-u)$ vale $s'(u)=-c_{s(u)}$, exactamente el factor que cancela la cota de la deriva.

Los relojes leídos desde el destino hacia atrás tienen incrementos independientes a tasa uno. El soporte justo antes del siguiente salto de la exploración es predecible. Hasta la marca activa número $N$ las listas desde $A_0$ tienen soporte en $[-N,0]$ y premios finitos entre cero y $N$. En ese conjunto finito y el intervalo compacto de tiempos auxiliares la compensación es integrable. A horizonte fijo el número de marcas activas es finito casi seguramente por finitud del alcance y de cada cuenta local. El proceso exponencial detenido es positivo, luego Fatou conserva la cota superior de la esperanza incluso para $\theta<0$. Al terminar, $V_0(A_t)=\max_i(A_{t,i}-ri)=W_t(r)$ por composición hacia atrás, mientras $V_s(A_0)=m(s)$. Esto prueba (6) para ambos signos. En cero hay identidad.

Para $\theta>0$ y $s=\tau^{-1}(t)$, la desigualdad $1-x/2\le x/(e^x-1)\le1$ implica $0\le s-t\le\theta m(s)/2$. Si $\Delta=m(s)-m(t)$,
$$
        0\le\Delta\le\frac{\theta L}{2}\big(m(t)+\Delta\big).
$$
Sólo para $\theta L<2$ se despeja $\theta\Delta\le Lm(t)\theta^2/(2-L\theta)$. Es (7).

Para $\theta=-a<0$, $x/(1-e^{-x})\ge1$ da $s\le t$. Si $aL<2$, de $1-e^{-x}\ge x-x^2/2$ se obtiene $t-s\le a m(s)/(2-aL)$. Con $\Delta=m(t)-m(s)$ resulta
$$
       (2-aL)\Delta\le aL(m(t)-\Delta),\qquad
                        2\Delta\le aL m(t).
$$
Para $aL\ge2$ la última conclusión es inmediata de $0\le\Delta\le m(t)$, sin emplear un denominador no positivo. La estimación de (6) tras centrar es $a\Delta$, lo que demuestra (8) para todo $a>0$.

Finalmente $z=\sqrt{2u/(Lm(t))}$ es finito para todo $t,u>0$. En (7) con $\theta=z/(1+Lz/2)<2/L$ el exponente de Markov es
$$
  \frac{u-2u-(Lz/2)u}{1+Lz/2}=-u.
$$
Para la cola inferior, (8) con $a=z$ da $u-2u=-u$. Esto comprueba también el factor $L/2$ del término lineal de (2).

## 4. El paso al límite y el sesgo explícito

El alcance hacia atrás $D_t$ se obtiene avanzando una fila en cada primera marca disponible en reversa. El algoritmo más temprano deja disponible cualquier continuación de uno más tardío. Son esperas exponenciales independientes de media uno en filas distintas, luego $D_t\sim\mathrm{Pois}(t)$. Basta contar a lo sumo $1+D_t$ orígenes viables. Se tiene $\|1+D_t\|_2=\sqrt{1+3t+t^2}\le t+2$.

Para $\theta>0$ el sumando de $Z_{t+s}$ desde $-n$ se mayora por la suma de productos de pesos sobre las filas intermedias $-j$, $0\le j\le n$. El precio se reparte como $rn=r(n-j)+rj$, y la inviabilidad da peso cero. Para cada par fijado los dos factores son independientes por el corte temporal determinista y el primero tiene la ley trasladada de $n-j$ avances. Por Tonelli se suma sobre los pares de enteros no negativos y se obtiene $Z_{t+s}\le Z_t Z_s$. No se necesita independencia entre orígenes de una misma losa. La cota por $(1+D_t)e^{\theta W_t}$ y §1 aseguran finitud. Por Jensen,
$$
         \theta m(jt)/j\le j^{-1}\log Z_{jt}\le\log Z_t.
$$
Enviando $j$ entero a infinito con $r,t,\theta$ fijos, el extremo izquierdo converge a $\theta t v(r)$. Cauchy–Schwarz en la suma inicial acota el extremo derecho por $\log(t+2)+\tfrac12\log\mathbb E e^{2\theta W_t}$. El uso de (7) en $2\theta$ exige $\theta<1/L$. Tras dividir por $\theta$ queda
$$
 0\le tv(r)-m(t)\le A_t/\theta+Lm(t)\theta/(1-L\theta).
$$
El parámetro $1/(L+\sqrt{Lm(t)/A_t})$ pertenece al intervalo abierto para todo $t>0$. Da $LA_t+2\sqrt{Lm(t)A_t}$ y prueba (1). Ningún límite en un precio móvil fue necesario.

En el acierto común de (2) el exceso sobre $tv(r)$ es a lo sumo $\sqrt{2Lm(t)u}+Lu/2$. El déficit es a lo sumo $LA_t+2\sqrt{Lm(t)A_t}+\sqrt{2Lm(t)u}$. Usando $m(t)\le Ut$ y $\sqrt2\le2$ se verifican (3) y el costo $2e^{-u}$, sin independencia de los signos.

## 5. Alcance para la selección de precios

Las constantes $5+r_*^+$ y $3+r_*^+$ sirven para todo $r\le r_*$, incluidos precios deterministas que cambien arbitrariamente con la duración. El enunciado es puntual. Para una malla determinista de $N$ precios el fallo de (3) simultánea es a lo sumo $2Ne^{-u}$ aun en los mismos relojes. Una elección en esa malla se puede evaluar en el acierto común. Para un minimizador aleatorio fuera de ella haría falta controlar también el paso al continuo.

Como comprobación de unidades para la aplicación, [208, (3)] toma $r=\lambda b_\lambda-g(\lambda)$, con $b_\lambda$ un apoyo superior. Para $\lambda\ge4$, la concavidad y $g(1+)\ge1$ dan $b_\lambda\le(g(\lambda)-1)/(\lambda-1)$, y $b_\lambda\ge1$ se sigue de $g(\mu)\ge\mu$ enviando $\mu$ a infinito. Por tanto
$$
 -2\sqrt\lambda\le r\le\frac{g(\lambda)-\lambda}{\lambda-1}
               \le\frac{2\sqrt\lambda}{\lambda-1}\le\frac43.
$$
En ese rango pueden usarse $L=19/3$ y $U=13/3$ sin conocer desde qué entrada el precio resulta negativo. Esto fija el alcance de las constantes. [329] por sí sola no certifica el costo de una implementación aleatoria ni autoriza insertar directamente el minimizador empírico en un evento puntual.
