# Control de la tangente y de la telescopía de varianzas

**Dictamen favorable para (PA1)–(PA14), con las hipótesis diferenciadas en la fuente.** No veo un fallo en la orientación, el transporte de los premios, la condición de separación, la normalización ni el orden de los límites. El criterio cualitativo basta para la ley del paisaje en las unidades de secantes. El criterio sumable es suficiente para deducir además la curvatura clásica. En la adenda doy una vía con **un único precio de equilibrio** que conserva la comparación escalar de esta fuente antes de extraer el campo. Se trata de una propuesta adicional, pendiente de revisión.

2026-12-15 07:29:05 -0300, Santiago de Chile. Examiné [paisaje_adaptado.md](../fuentes/paisaje_adaptado.md), v1, SHA-256 `ff296644b1ab622a952923ab7636fb87ca701e75467bb9290dd592fd053e0c85`. El modelo es BD clásico bilateral con adhesión lateral en toda la recta, mismos relojes de tasa uno en cada visita. Centros de precio y fechas deterministas, gradiente de equilibrio de media $p$, perfil anclado en cero, futuro independiente. Las comparaciones en ley son marginales en el precio. Los máximos aleatorios enviados al límite se toman con la semilla cruda.

Es un control independiente de la propuesta de revision_energia. Revisé anteriormente [112](../../avances/112_tangente.md) v1 y [106](../../avances/106_compresibilidad.md)–[107](../../avances/107_browniano.md) v1 y participé en algunos insumos de la cadena de 106. No atribuyo a este dictamen una segunda demostración independiente de (773), de los teoremas externos de referencia o de la comparación de campos de [113](../../avances/113_referencia.md)–[118](../../avances/118_identificacion.md) v1. Comprobé los datos que esas notas requieren y el enlace con las fórmulas nuevas.

## La ecuación escalar en un hueco

Leí (743) de [102](../../avances/102_respuesta.md) v1 §1 y (773), (775)–(776) de 106 v1 §§1–3. En (773) se desplaza el **segundo** grupo una unidad a la derecha y se compensa por $+p$. No se desplazan los premios. Con la notación de §8.1 se cumple
$$
 X_{j+1}-d_{j+1}=Y_j-d_j,\qquad
 d_{j+1}=d_j-p,\qquad d_m=0 .
$$
Estos signos son necesarios para conservar el precio físico compensado $p k$ al retirar el hueco. La traslación espacial da $\mathbb E X_j=\mathbb E Y_j$ sin pedir independencia de los dos grupos.

Condicionalmente al perfil, sea $w=X_j-d_j$. Para la normal estándar con distribución $\Phi$ y densidad $\varphi$,
$$
 \mathbb E_\xi(w+\sqrt s\,\xi)^+
       =w\Phi(w/\sqrt s)+\sqrt s\,\varphi(w/\sqrt s).
$$
La derivada en $s$ es $\rho_s(w)/2$, la segunda está acotada por $C s^{-3/2}$. Se puede derivar primero sobre intervalos compactos en $s>0$ y tomar después las cotas indicadas. Para la diferencia de los dos máximos con la misma varianza basta el cambio $t=d_j-\sqrt s\,\xi$. El integrando antes de promediar en las alturas está dominado por $|Y_j-X_j|$, integrable para los grupos finitos por (13.1). La prueba
$$
 \phi(v)=\rho_s(d_j-\sqrt n\,v)
$$
tiene norma máxima $\le C/\sqrt s$ y constante de Lipschitz $\le C\sqrt n/s$, independientes de $d_j$, de los premios y de las posiciones.

El principal de (773) es entonces $\chi C_j'(s)$. Taylor de $C_j$ entre $s$ y $s+\chi$, no de $C_{j+1}$, da (PA13). Para $s_j=1+(m-1-j)\chi$ la suma de las diferencias **con signo** es exactamente $C_m(1)-C_0(1+m\chi)$. Se tiene $\sum s_j^{-1/2}\le C\sqrt m$, $\sum s_j^{-1}\le C\log(2+m)$ y $\sum s_j^{-3/2}\le C$ por los extremos de (775). Deshacer una normal de varianza uno en cada extremo cuesta a lo sumo $2\mathbb E|\xi|$. El caso $m=0$ es identidad. Así se obtiene (PA14) aún con $m$ mucho mayor que $n$.

Para premios reales se redondean simultáneamente todos los de ambos grupos dentro de la prueba del intervalo, una vez en esa comparación. Sólo se comparan las dos expresiones finales con los premios reales correspondientes, por Lipschitz del máximo. Con premios aleatorios se procede bajo la ley condicional dados esos premios, exigiendo independencia del perfil. Esto se conserva en la iteración porque sólo se arrastran normales externas y posiciones deterministas. No hay cambio de ley de la altura según el ganador.

## Listas, tamaño de malla y tasa cualitativa

En 102 §1 no se pide que cada grupo tenga diámetro pequeño. Basta que estén en la caja e inicialmente separados por $\lceil n^{4/5}\rceil$. Al contraer cada hueco sin modificar los demás, el sitio más a la izquierda queda fijo y todos los demás permanecen en el intervalo inicial de representantes. La separación del hueco que se trata es mínima al final de la contracción. El costo de (PA14) se suma una vez por hueco. Retirar el perfil común de la primera posición o restituir el nivel browniano en esa posición conserva la esperanza por linealidad, aunque la ventana toque los dos lados del ancla.

Para el argumento cualitativo con una lista de largo fijo, las posiciones macroscópicas distintas tienen huecos $\gg n^{4/5}$ a partir de cierto $n$. Se puede admitir un error $o(1)$ en (773) en la bola unidad de pruebas acotadas Lipschitz, uniforme en los grupos y premios **a ese precio** si se busca convergencia puntual. Con varianza final $\epsilon n$, el coste de $O(n)$ sumandos es $o_\epsilon(\sqrt n)+O_\epsilon(n^{-1/2})$. Se retira esa varianza en las dos puntas a coste $O(\sqrt{\epsilon n})$. Fijar primero $\epsilon$ y mandarlo después a cero es esencial. Se identifican las probabilidades de ortantes usando el ancla con premio variable. La derivada derecha en cero de la media de $\max(z,M)$ es $\mathbb P(M\le0)$ y la izquierda es $\mathbb P(M<0)$. En el límite, la ausencia de átomos del máximo se sigue por unión sobre las normales marginales de varianza positiva, sin necesitar una densidad conjunta.

En §8.3 los premios de malla deben leerse como los del perfil **compensado** $h_i+pi$, que son los de (778) de 107 v1 §1. En cada celda se mueve el premio mayor al extremo izquierdo de la celda y se añade después $p$ por el nuevo índice al mirar la altura sin compensar. Con $k=O(n^{2\tau})$ celdas y $b=\lceil n^{1-\tau}\rceil$, el máximo de los $k$ errores de agrupación tiene primera norma $\le C k^{1/8}\sqrt b$ en cada ley por (13.1) y la desigualdad maximal normal. La suma de errores del primer término entre corchetes de (PA14), dividida por $\sqrt n$, cuesta $O(n^{2\tau-1/2})$.

En los términos de respuesta el exponente peor es $5\tau/2-d_0=-\tau/2$ más el término $n^{-\tau}\log(2+n)$ si $d_0=3\tau$. El residual del perfil y de las varianzas restituidas cuesta $O(n^{\tau-1/10})$ porque se usa el máximo de sumas parciales y el largo total $O(k n^{4/5})$. Así $\tau=d_0/3<1/18$ cabe en el error $C n^{-\tau/4}$. También en el cambio de amplitud para (PA4) se tiene $(\tau-d_0)/2=-\tau$. Se distingue la elección antigua de $\tau$ en 107 de esta alternativa. El precio vecino sólo se usa allí para la compresibilidad o para la forma, nunca para cambiar de perfil en el interior de (PA13).

## Escalas, localización y piso gaussiano

Usé los capítulos [01](../capitulos/01_relojes.md) §§1,3 y [03](../capitulos/03_equilibrio.md) §§1–2 en sus versiones de la reconstrucción, [13](../capitulos/13_raiz.md) §1 `b38eb503128c` y [14](../capitulos/14_cruce.md) §§5–6 `1ee0a1d3db66`. En (PA2), al sumar las ofertas desaparece exactamente $Hzi/B=zi/n$. La media del máximo da $Q_H(z)-z(m-Tc(q))/n$. La misma corrección en la prueba afín tiene signo $+s(Tc(q)-m)/n$. Se requieren los tres precios afines $q,q\pm4H$ aun cuando sólo se tome una entrada de equilibrio. En cada uno de estos precios las escalas son comparables por (14.4)–(14.6). La norma del máximo centrado en esas unidades se toma de (14.8), sin su piso de varianza.


La envolvente de cada entrada centrada tiene la suma geométrica indicada en §2 al usar $b>2l$. La banda $V-4|y_i|$ para la parte afín garantiza además una oferta $D_0$ en un origen de radio $\le (V-D_0)/4$. Por ello puede ponerse un piso artificial $-L$ en la prueba truncada sin imponer acceso desde el cero. El máximo restringido y el completo sólo difieren en la fuga de un ganador o si el completo es menor que ese piso. En el primer caso el módulo del error cuesta a lo sumo $L$ más el valor absoluto del máximo completo. Se pagan ambas excepciones en cualquier norma usando órdenes superiores. Restar el máximo de perfil nulo antes de aplicar la distancia acotada Lipschitz hace innecesaria una cota determinista uniforme en la losa. La aplicación pide convergencia a $p=q+Hz$ a escala real $n$, por eso una mera convergencia puntual a precio fijo no alcanza para **esa** justificación de (PA3).

Rehice el cálculo de proyección en (PA6). Para $y<0$ la covarianza con el extremo derecho es cero y la del izquierdo tiene signo positivo en $N_L$. Resulta $-\rho_L^2d_L(y)$ también en esa mitad. La pendiente total de la función convexa promediada varía en $\le 2L$. Derivar la convolución da $C_jL^{(j+1)/2}$ en los órdenes anunciados. Para el radio fijo la segunda diferencia de $Q_H$ está separada de cero por (14.4). En $|z|\le1$ el cociente normal usado en Cauchy es una constante por
$$
            \exp\{-(s-2z)^2/(2\rho^2)+z^2/\rho^2\}.
$$
Así el promedio triangular positivo fuerza un piso en el centro, con constante admisible una vez elegido $L_0$.

Al ampliar $L$, los dos coeficientes negativos de las derivas son no crecientes en la posición. Para $z\ge0$ se asigna al máximo con ambas derivas el menor ganador, para $z<0$ el mayor. Se conserva la suma de términos sin deriva y el término que se mueve al ganador favorecido sólo aumenta. El piso de la derivada segunda se conserva al sumar las diferencias simétricas por convexidad en la segunda variable. En la suma de duplicaciones la peor potencia del primer error es $24-28=-4$ y la del segundo $-6+3=-3$. Las cotas sobre $[-1/2,1/2]$ están justificadas pues $4L^{-6}<1/2$. Se recupera la derivada primera con las diferencias a paso fijo y la convergencia de la segunda. Se puede asimismo usar §7 para la conclusión cualitativa, con coste $O(L^{-13/2})$ de las secantes y $O_D(L^{-6})$ del resto en la derivada, ambos $o(r)$.

## Dos conclusiones distintas a partir del error escalar

En (PA8), $h/\sqrt h\le r\to0$ asegura $H=h/r\le\sqrt h$. La convexidad encierra $Q'_H$ entre secantes a paso $r^2$, con pérdida $2e(H)/r^2+Cr^2$. Tras Taylor el denominador es $2r f_H''(0)+O(r^2)$, separado de cero a escala $r$. No se usó continuidad de una densidad de $v''$. En (PA9) la diferencia centrada mata el término cúbico. La cota superior de orden cuatro y (PA3) cuestan respectivamente $O(r^2)$ y $O(e(H)/r^2)$, uniformes en $l\in[1/2,1]$. El mismo factor $H/U(q,H)$ permite tomar diferencias de logaritmos, que son sumables bajo (PA10).

La primitiva indicada tiene derivada $A_h$ y converge uniformemente a $c$ al integrar $2s(c(t)+o(1))$ en $s\in[0,h]$ y dividir por $h^2$. Queda $g''(c(q))=-1/A(q)$, con el signo debido a la convención del gradiente. Para $e(H)\le C H^\eta$ se comprueba $H^\eta=r^4$ en la elección alternativa y el exponente de la comparación de radios es $2\eta/(4+\eta)$. Una cota $C/h$ para la constante de Lipschitz de $A_h$ sigue del techo de $A$ ya probado. El balance a paso $h$ da el módulo anunciado. En el ejemplo de §6 se usa $\int_0^{3D}|\log t|\,dt<\infty$ para los centros próximos a cero y la cota de la derivada de $a$ en el intervalo para los restantes. La oscilación de $a(h)$ excluye el límite de $c(h)/h$.

## Del equilibrio al campo de cuatro coordenadas

Con (PA8) la ecuación de $\lambda$ se controla en compactos de $t,\lambda>0$, con $z$ acotado. El factor $t\lambda^{-2}$ y la diferencia de las dos derivadas decrecen con $\lambda$ y el último factor es positivo. Evaluar a ambos lados de $t^{1/3}$ da (PA11). En §5 el precio $p=q-u/B$ da entrada $+u y_i$ en las unidades fijadas y media $tQ_H(-u)+u(j-c(q)tT)/n$. La distancia al ancla propia es $O_{t,u,y}(n)$ por (PA8). El coste de recentrar es $O(B)$ antes de dividir, por (13.1). El control de los orígenes de (14.8) y de las normas permite pasar los máximos y sus medias en listas finitas. Para incrementos de salida, la traslación espacial y la estacionariedad temporal se usan en la ley de los gradientes, por lo que se resta el nivel de anclaje.

La cota en la recta de orígenes con cualquier descuento lineal fijo usa (655) de [091](../../avances/091_tramos.md) v1 §2, además de sus §§4–6. Se paga la deriva del eje, acotada en las unidades de la duración para los parámetros fijos. El límite sobre compactos y luego el agotamiento de orígenes permiten conservar el techo sin un costo por origen. El piso para $P_t(y;y)$ usa (622) de [089](../../avances/089_fijacion.md) v1 §§1–2 y la continuidad para los compactos. Esto basta para recortar las entradas con deriva. Es correcto usar la lectura sin piso para composición e independencia y (657) al interpolar.

En la aplicación de 113 v1 §3, a duración $d$ se usa $Q_{1/B_{dT}}$ o, equivalentemente, $d(B/B_{dT})Q_{1/B}(zB/B_{dT})$. El cambio $z=2bm$ da $Q'(z)=bm$ y $[Q(z)-zb(m+y_0-x_0)]/a=-m^2-2m(y_0-x_0)$ en el límite. Tras sumar la parábola queda el resto acotado $(y_0-x_0)^2$. Las constantes en el límite no dependen de $m,d$ aunque los umbrales físicos sí puedan depender de ambos. La normalización del flujo es $(2ua/b)^2/(4a)=u^2$ y la varianza espacial es $\chi b/a^2=2$. Se satisfacen los datos de 113 v1 §§1–5 para la reducción posterior hasta (853) en [116](../../avances/116_transicion.md) v1 §§1–4 y (873) en 118 v1 §6. No se requiere (854). Con (PA10) el cociente $B/T^{1/3}$ tiende a $(2v''(q))^{1/3}$ y da las dos unidades de la fuente.


---

# Adenda propuesta. Un perfil puntual, sin pasar primero a una métrica límite

La respuesta a la pregunta sobre precios **fijos** es afirmativa. Ya [112](../../avances/112_tangente.md) v1 §§2–5 y [118](../../avances/118_identificacion.md) v1 §6 bastan. Aquí pruebo algo más específico para la fuente nueva. **Su propia ecuación escalar (PA3) vale en un solo precio, usando únicamente el principio de invariancia en ese precio.** Esto conserva la prueba de la tangente de §§3–4 anterior a la extracción del campo. Se puede incluso empezar con una sola sucesión como en (817). El argumento adapta la comparación de densidades de 112 §3 a la salida de BD a tiempo finito. Hay que truncar una de las densidades y controlar los máximos globales para componer.

## A. Hipótesis y resultado puntual

Mantenemos las estimaciones de los capítulos 01 §1, 03 §§1–2, 13 §1 y 14 §§5–6 ya citados, en particular el techo de (13.1) también para la recta a edad finita. En (PA1), supongamos a lo largo de la sucesión considerada que el perfil compensado **a precio $q$** cumple
$$
     Z_q(i)/B\ \text{en }i/n\ \Longrightarrow\
            g=\sqrt\chi\,\mathcal W
               \quad\text{en }C_{\rm loc}(\mathbb R),\qquad 0<\chi<\infty.
     \tag{U1}
$$
El precio puede ser fijo o depender de la sucesión, en un compacto interior. Tomamos $\gamma=\sqrt\chi$ en $f_H$, sin ninguna hipótesis sobre perfiles a los precios vecinos. Probaré
$$
          \sup_{|z|\le1}|Q_H(z)-f_H(z)|\longrightarrow0.
     \tag{U2}
$$
La misma conclusión vale con cualquier radio fijo en la deriva.

Para $k\ge1$ entero fijo, $x=i/n$, $y=l/n$, sea
$$
 \begin{aligned}
 K_k(x,y)
   &=\frac{H_{0,kT}(i,km+l)+q(km+l-i)-kTv(q)}{B},\\
        S_k f(y)&=\max_x\{K_k(x,y)+f(x)\},\\
 g_u(x)&=g(x)+ux,\qquad M_{k,H}(u)=\mathbb E S_k g_u(0).
 \end{aligned}
 \tag{U3}
$$
Se interpola la salida en $y$ y se toman los máximos en la red. El mismo entero $m$ por losa evita correcciones al componer. En ley $S_{k+1}=\widetilde S_k S_1$ con la segunda aplicación independiente, trasladando en espacio $m$ sitios los relojes posteriores a $T$. Por (1.3) es exacto en la red. En particular $M_{1,H}(u)=f_H(-u)$.

## B. Localización sin estimaciones sobre la semilla

Para $a$ en un compacto se tiene
$$
 \begin{aligned}
 \max_x\{K_k(x,y)+a x\}
     &=\frac{W_{kT}(q-a/B;km+l)-kTv(q-a/B)}B\\
     &\quad +kQ_H(-a)+a\left(y+\frac{k(m-Tc(q))}{n}\right).
 \end{aligned}
 \tag{U4}
$$
La primera línea cuesta $C_p k^\Theta$ en norma $p$ a $y$ fijo por (14.7), (14.8) y la comparación de escalas a duración $T$. Aquí $\Theta=1/(2+\alpha)<1/2$. Su oscilación máxima en $|y|\le R$ cuesta $C_{p,R}$ por (13.1) aplicado a la recta a su propio precio. Además $Q_H$ y su derivada están acotadas en compactos por (14.4).

Por tanto, a $k,R$ fijos y cada $D>0$ fijo, en toda la ventana de destinos de radio $R$ se tiene simultáneamente
$$
     K_k(x,y)\le V-D|x|,\qquad
     \max_x K_k(x,y)\ge -V ,
     \tag{U5}
$$
con $V\ge1$ de todos los momentos uniformes, tomando $a=0,\pm D$. Una oferta con valor de núcleo $\ge -V$ se encuentra en $|x|\le 2V/D$. Para cualquier entrada con $|f(x)|\le J+(D-1)|x|$ y $J$ de todos los momentos uniformes, se controlan todos los máximos y sus radios en cada norma, comparando con esa oferta. Para el interpolado se amplía una unidad la ventana de destinos. En particular sirve con $f=Z_q/B$, $g$, $g_u$ y $g+u d_L$ a $u$ acotado, uniformemente en $L$, por las coronas de §2 de la fuente. En estos casos basta elegir $D>|u|+2$.

La consecuencia que usaremos es la siguiente. Para dos sucesiones de entradas independientes de la losa, ambas con dicha cota y la misma ley límite local, las leyes de sus salidas para $S_k$ difieren en distancia acotada Lipschitz por $o(1)$ en cualquier compacto, y las medias en cero por $o(1)$. En efecto se restringen las entradas a un intervalo fijo añadiendo una oferta de piso constante muy negativa. Los errores de recorte tienden a cero uniformemente por (U5), como en §2 de la fuente. Dada la losa, la transformación recortada es 1-Lipschitz de un compacto de origen a otro de llegada en las normas uniformes. Se integra la comparación de pruebas acotadas Lipschitz, usando truncación de las lecturas para las medias. No se supone ajuste de $K_k$.

Escribamos $Y=S_1g$, $Y_u=S_1 g_u$. La salida de $Z_q/B$, reanclada, tiene exactamente la ley de la entrada por equilibrio y traslación, incluso interpolando. Por (U1) y la comparación anterior,
$$
                      Y^\circ\Longrightarrow g .
     \tag{U6}
$$

## C. Inclinar en las pruebas de la salida discreta

Fijemos $u$ real. Al inclinar la ley con la densidad
$$
 A_L(g)=\exp\{u[g(L)-g(-L)]/\chi-u^2L/\chi\},
$$
el núcleo conserva su ley y su independencia, y $g$ adquiere la ley de $g+u d_L$. Se verifica completando cuadrados en los incrementos gaussianos de cualquier partición que incluya $-L,0,L$. Para cada compacto de destinos, $S_1(g+u d_L)$ coincide con $Y_u$ en él salvo error de probabilidad que tiende a cero al crecer $L$, uniformemente en la sucesión, por (U5). Como la densidad a $L$ fijo es integrable y su ley no depende de la escala, (U6) implica ajuste local de $Y_u^\circ$. En efecto la probabilidad de salir de un compacto de ajuste de $Y^\circ$ bajo la primera densidad se acota por truncación de ésta. Se hace primero grande $L$ para controlar la discrepancia en la ventana de interés.

Bajo la ley inclinada por $A_L(g)$ las variables $Y(\pm L)-g(\pm L)$ tienen primera norma acotada independientemente de $L$. En la realización con entrada $f=g+u d_L$, en cada destino de la red $y$ se traslada el origen a $y$ y se resta $f(y)$. La ley de los incrementos aleatorios es la original y la deriva restante es de Lipschitz $|u|$. Se aplica (U5) en torno a cero, con las mismas constantes por traslación espacial. Fuera de la red se interpolan los dos destinos vecinos, con coste de las oscilaciones de $f$ en dos pasos de malla.

Sea $\mathcal Y$ cualquier límite de $Y_u^\circ$. Fuera de la excepción $|Y(\pm L)-g(\pm L)|>D$ en alguna de las dos puntas, y si $A_L(g)\le N$, vale
$$
         A_L(g)\le e^{2|u|D/\chi}\min\{A_L(Y^\circ),N\}.
$$
No se precisa ninguna cota exponencial para la salida de BD. Para una prueba continua local $0\le F\le1$ multiplicamos por $F(Y^\circ)$ y promediamos. El coste de las excepciones bajo la ley inclinada es
$$
             C_u/D+\mathbb E[A_L(g)\mathbf1_{\{A_L(g)>N\}}].
$$
A $L,D,N$ fijos pasamos al límite usando (U6) en la prueba truncada de la derecha. A la izquierda se reemplaza la salida inclinada por $Y_u^\circ$ a coste de la fuga fuera de $[-L,L]$ para los destinos de la prueba y el ancla. Primero enviamos $N\to\infty$ a $L$ fijo. Después $L\to\infty$ y queda
$$
      \mathbb E F(\mathcal Y)\le
             e^{2|u|D/\chi}\mathbb E F(g_u)+C_u/D .
     \tag{U7}
$$
La constante del último error no depende de la ventana de $F$.

La ley de $\mathcal Y$ es invariante bajo traslación y reanclaje. En la red esta propiedad vale exactamente para $Y_u$ por estacionariedad de los incrementos de $g_u$, independencia y traslación de los relojes. Se aproximan las traslaciones reales por las de la red usando el ajuste. Para $J$ traslaciones suficientemente separadas, con soporte de cada prueba extendido hasta incluir su propio punto de anclaje, apliquemos (U7) al módulo de la diferencia de su promedio y $\mathbb E F(g_u)$.

El miembro izquierdo domina $|\mathbb E F(\mathcal Y)-\mathbb E F(g_u)|$ y el derecho está acotado por $e^{2|u|D/\chi}/\sqrt J+C_u/D$ por independencia de los incrementos brownianos. Enviando primero $J$ y luego $D$ a infinito obtenemos
$$
                       Y_u^\circ\Longrightarrow g_u .
     \tag{U8}
$$

## D. Aditividad aproximada y determinación de la media

Para usar (U8) en una nueva losa hay que controlar la salida en **toda** la recta. En cada bloque $j\le |x|\le j+1$, $j\ge0$ entero, tenemos
$$
     \left\|\sup_{j\le |x|\le j+1}|Y_u^\circ(x)-ux|\right\|_p
                          \le C_{p,u}(1+\sqrt j).
$$
En efecto, en cada uno de los dos intervalos se parte de la fila de red más próxima a su extremo de menor módulo y se resta el valor de $g_u$ en esa fila. El campo resultante en la ventana de radio dos tiene las normas acotadas de (U5) por traslación. La parte browniana que se restó cuesta $C_p(1+\sqrt j)$ y $Y_u(0)$ cuesta $C_{p,u}$. Por suma sobre todos los enteros $j$ con orden auxiliar $b>2p+2$, se obtiene
$$
     \left\|\sup_x (|Y_u^\circ(x)|-(|u|+1)|x|)^+\right\|_p
                        \le C_{p,u}.
$$
Así (U8) y la comparación después de (U5) se aplican a $\widetilde S_k$ con entradas $Y_u^\circ$ y $g_u$. La adición de constantes al perfil no altera los ganadores. Se deduce a $k$ fijo
$$
        M_{k+1,H}(u)=M_{1,H}(u)+M_{k,H}(u)+o(1),
         \qquad M_{k,H}(u)=k f_H(-u)+o(1).
     \tag{U9}
$$

En $S_k g_u(0)$ la media dada la losa domina la lectura afín de (U4) con $a=u$. Para el techo usamos el mayor de los afines $a=u\pm 1/\sqrt k$ más $\sup_x(g(x)-|x|/\sqrt k)$. Este último término cuesta $C_\chi\sqrt k$ por escala y envolvente lineal. Por (U4) y la cota local de $Q'_H$, para $u$ acotado,
$$
         |M_{k,H}(u)-kQ_H(-u)|
                          \le C(k^\Theta+\sqrt k+k/n).
     \tag{U10}
$$
Aquí $C$ no depende de $k$. Combinamos con (U9), dividimos por $k$, enviamos la sucesión a infinito para cada $k$ fijo y finalmente $k\to\infty$. Esto prueba la convergencia puntual de (U2). Se hace uniforme en cualquier compacto de derivas por la cota de $Q'_H$ y la de los radios de ganadores de $f_H$ de (U5) a $k=1$ o por la convexidad y las cotas de valores en un intervalo ligeramente mayor.

## E. Tangente e identificación con esta hipótesis

Si (U1) vale para toda escala en un único precio fijo $q$, se puede usar §4 de la fuente con el error de (U2) en ese precio. Todavía bajo sólo (U1) en una sucesión, sean $h=1/B$ los pasos de esa sucesión. Para cada $r>0$ fijo, el mismo dato vale a paso $H=h/r$, pues la unidad de espacio se multiplica por $r^2$, la de altura por $r$ y la ley browniana es invariante bajo este cambio. Por ello (U2) se aplica a cada uno de estos pasos mayores con la misma $q$ de cada término.

Las cotas de (PA7) valen con constantes independientes del $r$ fijo una vez avanzado suficientemente en cada sucesión, pues $L_0$ se elige antes del umbral para (U2). Con $r$ fijo pequeño el error de (U2) acaba por ser $\le r^4$. Se obtiene (PA8) tomando primero el límite superior en la sucesión y luego $r\downarrow0$. Así (PA11) vale también. Sólo ahora importa el ajuste del núcleo de 091 v1 §§4–6. Para $t>0$ fijo, (U1) se conserva en las unidades de $tT$ por (PA11), el cambio de escala browniano y el ajuste del perfil. Se aplica (U8) a esa duración y (U2) da la media al destino central en las unidades de $tT$. Otra opción es repetir (U3)–(U8) con la única duración $tT$, manteniendo las unidades de $T$ y eligiendo el centro entero más próximo a $tTc(q)$. La prueba de (U9)–(U10) usa entonces múltiplos de esa duración y el centro $tQ_H(-u)$ en (U10).

En las unidades de $T$ se obtiene por tanto salida reanclada $g_u$ y media $tu^2/4$. El máximo sobre compactos converge por la independencia, el ajuste y (657). Se retira el recorte por (U5), también a la duración $tT$ fija en estas unidades, y por el techo y el piso del límite del §5 de la fuente. Esto da (PA12) y permite aplicar 113–118 hasta (873) en las unidades de secantes. Se han utilizado estimaciones uniformes de rectas cercanas. No se ha supuesto convergencia browniana de ninguno de sus equilibrios.

## F. Ventana de precios alrededor del único precio

Incluso para $\widehat q=q+z/B$ con $z$ acotado se obtiene la ley del núcleo en las unidades con el **mismo** $\chi$ de (U1), por recálculo de los centros. En efecto (PA11) da $\widehat B/B\to1$. Extrayendo $z\to z_0$ y escribiendo $d=z_0/(2b)$, las nuevas esquinas corresponden en las coordenadas originales a
$$
                (x+ds,s\,;\, y+dt,t).
$$
El cambio de premio al pasar del centro antiguo al nuevo, dividido por $aB$, es
$$
 \frac{z[b(y-x)+Q'_H(z)(t-s)]-Q_H(z)(t-s)}{a}+o(1)
             \longrightarrow 2d(y-x)+d^2(t-s).
$$
El error es uniforme en compactos y se usa (657) para redondeos e interpolación. Es precisamente la cizalla que conserva la ley de la referencia de 113 v1 §4. Se puede, por tanto, identificar el campo para cualquier elección determinista en esa ventana sin solicitar una ley móvil del equilibrio. Si se desean las unidades con $\chi(\widehat q)$ en vez de $\chi$, basta su convergencia al mismo número.

Para precios con $B|\widehat q-q|\to\infty$ esta comparación ya no es local en las coordenadas de la ley límite. La convergencia puntual sola no aporta al argumento una tasa o el control de esos centros alejados. Tampoco suministra (PA10). La versión uniforme en compactos de precios para BD sigue teniendo el insumo de (773) uniforme que exhibe la fuente.

