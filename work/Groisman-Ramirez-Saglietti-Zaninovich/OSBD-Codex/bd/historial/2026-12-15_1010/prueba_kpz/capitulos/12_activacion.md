# 12 · Obligar a que aumente un máximo de clase

Completamos la demostración de la proposición 19. El objetivo es cobrar cada contacto a un aumento de uno de los máximos monótonos del §11.3. Si ninguno aumenta a la vista, cambiaremos los relojes en un tubo anterior al contacto. La posibilidad de que ambas clases hayan ganado ya antes de la ventana elegida quedará descartada por el lema 18.

## 1. Una ventana anterior al contacto

Empezamos por $D_i$. Elegimos
$$
        0<d_0<d_1<d_2<1,\qquad
        \max_{q\in K}|q|<p<R(d_0).
$$
Por simetría y el orden de las velocidades de apoyo,
$$
                   (p-\sigma q)d_0-v(\sigma p)+v(q)\ge\Delta>0
                                  \qquad(\sigma=\pm1).
$$
En efecto, en el segmento de $\sigma q$ a $p$ la pendiente de $v$ es a lo sumo $c(p)<d_0$. Para un tramo de duración $s$ y llegada $y$ sea $E_s(y)$ la parte positiva del mayor exceso sobre la forma afín hacia $y$ a precios $q,p,-p$. Para cada lista del tramo con desplazamiento $n$ y premio $A$,
$$
 \begin{aligned}
   A+qn-sv(q)&\le E_s(y)-\Delta s\,\mathbf1_{\{|n|\ge d_0s\}},\\
   \mathbb E e^{\theta E_s(y)}&\le C e^{C\theta^2s}
                                   \qquad(0<\theta\le\theta_0).
 \end{aligned}
 \tag{12.1}
$$
Basta comparar al precio del signo del desplazamiento y usar (1.9) con la cota superior para la media, y (7.1) en la regla de pares.

Con $h=h_0+z$, $h_0$ grande, fijamos
$$
 \begin{aligned}
   L&=h^{11/10},\quad \mathcal R=\lceil e^{\sqrt h}\rceil,\quad t_*=a_1h,\\
   B&=L+2a_2h,\quad m=\lfloor\mathcal R/B\rfloor,\quad S_0=mB+t_* .
 \end{aligned}
$$
Las constantes $a_1,a_2$ serán suficientemente grandes según $d_0,d_1,d_2$. Un error admisible es una contribución a $\Lambda(D_i\le z)$ de a lo sumo
$$
                    C\mathcal A\,w(z)e^{-d h}.
 \tag{12.2}
$$
Por §11.6, las pruebas que consultan las últimas $O(h)$ unidades y fallan con probabilidad $\le Ce^{-d h}$ cuestan errores, al igual que $B_k(u-\ell)>\epsilon h$ a distancias temporales $\ell=O(h)$ con $\epsilon>0$ fija. Para pruebas en las últimas $2\mathcal R$ basta una probabilidad de fallo
$$
                      \le C\exp(-d\mathcal R h^{-1/5}),
 \tag{12.3}
$$
pues $\log w(C\mathcal R)\le C'\mathcal R h^{-50}$. Esto admite una unión de cualquier potencia fija de $\mathcal R$. Lo mismo vale para la envolvente con umbral y duración de orden $\mathcal R$. Se usan estas cotas para pruebas con $i,u$ prefijados y en la edad disponible.

Excluimos $B_i(u)>h$ con coste de error. Para $u-a<S_0$, por (11.5) con $|h_i-h_j|\le C h$, los niveles están en un intervalo de largo $C h$ alrededor de $G-F$. La suma de pesos por corte es $\le C h e^{C\sqrt h}\Omega(X)$. Tras integrar y dividir por $\mathfrak M$ queda $\le C(1+\mathcal R)^C$. Aquí se utiliza el peso terminal en la edad efectiva, pues $w(C S_0)$ sería demasiado grande.

## 2. Bloques de velocidad interior

En las demás edades elegimos una óptima $\chi$ hasta $i$ en $u$ desde las alturas en $u-S_0$. Cada prefijo da la altura verdadera y cada pieza realiza el núcleo. Fuera de errores afirmamos lo siguiente.

* En el tramo final de duración $t_*$, el sitio inicial $y_*$ dista $\le d_0 t_*$ de $i$. También permite llegar a $j$ y el premio del tramo es $\le C h$.
* En los $m$ bloques consecutivos de duración $B$ que preceden a ese tramo, a lo sumo $m/4$ tienen velocidad de módulo $\ge d_0$. Las posiciones en los cortes están en radio $C\mathcal R$ de $i$.

Para $s=t_*$ o $s=mB$ y destino fijo $y$ al final del tramo correspondiente, cada óptima desde las alturas verdaderas cumple, fuera de errores,
$$
                         A+qn-sv(q)\ge-\Delta s/8.
 \tag{12.4}
$$
Por el cono bastan partidas en radio $D_0s$ de $y$ con $D_0$ fijo grande. Probamos la de desplazamiento entero más próximo a $sc(q)$. Su premio corregido es $\ge-\epsilon s$ por (1.11) y §7.1 salvo fallo exponencial en $s$. En la entrada de ese tramo la diferencia con la recta anclada en $y$ es $\le(\gamma D_0+\epsilon)s$ salvo el fallo de la envolvente de umbral $\epsilon s$. Comparamos ganadora con prueba y elegimos $3\epsilon+2\gamma D_0<\Delta/8$. Esto precisa la pequeñez de $\gamma$ en el capítulo 11. Para $s=mB$ se ensayan todos los $O(h)$ sitios en radio $D_0 t_*$ de $i$ antes de elegir $y_*$.

En el último tramo (12.1) y (12.4) excluyen velocidades de módulo $\ge d_0$ salvo fallo exponencial en $h$. Con $d_0+1/a_1<d_1$, hay un conector monótono hacia $j$ desde cada sitio permitido salvo fallo del mismo orden. El cono da la cota de premio y, en la ventana completa, la de posiciones. En el tramo largo, a secuencia fija de posiciones de los cortes los $E_B(y)$ de los bloques sucesivos son independientes. Por (12.1) con $\theta$ pequeño fijo, la probabilidad de que sumen más de $\Delta mB/8$ es $\le C e^{-d mB}$. La unión sobre $(C\mathcal R)^{m+1}$ secuencias conserva (12.3) pues $\log\mathcal R=o(B)$. Sumando la primera línea de (12.1) y usando (12.4) se obtiene la segunda afirmación.

## 3. Dos pruebas sobre un bloque

Fijados los sitios extremos $x,y$ del bloque $[v,v+B]$ con $|c|=|(y-x)/B|\le d_0$, redondeamos las posiciones de la cuerda a enteros $x',y'$ en los cortes $v+a_2h,v+B-a_2h$. En ese intervalo central de duración $L$, la nueva velocidad $c'=(y'-x')/L$ tiene $|c'-c|\le1/L$, $|c'|\le d_1$. Llamaremos $\mathcal B$ a la región de relojes a distancia $\le h+2$ del eje corto en el intervalo central.

**Primera prueba.** Pedimos $K_{v,v+B}(x,y)\le Bg(c)+h$. En el intervalo central usamos una malla de paso uno desde su inicio, agregando el final si hace falta. En cada fecha de malla y sitio en radio $h+5$ del eje pedimos los pisos de forma con error $h$ desde el inicio largo y hacia el final largo. Ambas velocidades tienen módulo $\le d_2$ al elegir $a_2$ grande, pues difieren de $c$ en $\le(h+6)/(a_2h)$. Por (1.11), §7.1 y unión polinómica el fallo cuesta $\le Ce^{-d h^{9/10}}$, ya que $h^2/B\asymp h^{9/10}$.

Si $x,y$ son posiciones de $\chi$, en todo el intervalo central y en radio $h+3$ del eje, incluso a ambos lados de cada marca, resulta
$$
               |h_k(t\pm)-h_x(v)-(t-v)g(c)|\le C_1 h .
 \tag{12.5}
$$
En efecto se llega desde $x$ por la fecha de malla anterior y se continúa hacia $y$ a través de la siguiente, prolongando por esperas. La variación de forma respecto de la duración por $g(c)$ es $O(h)$ por la desviación transversal y la Lipschitzianidad local. Para el techo se usa $h_y(v+B)=h_x(v)+K_{v,v+B}(x,y)$. No hace falta que la óptima vieja haya seguido el eje.

**Segunda prueba.** En el intervalo central se prohíbe la pareja disjunta de la segunda línea de (10.1) a velocidad $c'$ con una constante $C_*$ que se fijará abajo. También se prohíbe una lista de más de $C_2L$ marcas que parta durante ese intervalo en radio $h+4$ del eje y termine dentro del intervalo. Esto último cuesta en probabilidad $\le Ce^{-d L}$ por el cono con $C_2$ grande, esperando desde el inicio en cada uno de los $O(L)$ sitios posibles. Pedimos que la probabilidad de la unión prohibida dados los relojes del intervalo exteriores a $\mathcal B$ sea $\le e^{-1.4B_h}$ con $B_h$ de (10.1). Por Markov y el lema 18 la prueba falla con probabilidad
$$
                       \le C e^{-0.3 B_h}\le C e^{-d h^{9/10}}.
$$

Para cada secuencia de sitios en los cortes fijada de antemano, los fallos en los bloques de velocidad interior son independientes. La probabilidad de que en al menos $m/4$ de ellos falle alguna prueba es $\le2^m(Ce^{-d h^{9/10}})^{m/4}$. Aun sumando las $(C\mathcal R)^{m+1}$ posibilidades queda (12.3), ya que $\log\mathcal R=o(h^{9/10})$ y $m\asymp\mathcal R h^{-11/10}$. Fuera de errores podemos elegir sobre $\chi$ el primer bloque de velocidad interior que satisface ambas pruebas. Sólo se usó independencia a secuencia prefijada.

## 4. Sustitución y ganancia

Sustituimos los relojes de $\mathcal B$ en el bloque elegido por Poisson ordinario independiente. Indicaremos la imagen con primas. Dado todo el ambiente viejo, la travesía de la primera línea de (10.1) entre $x',y'$ usa sólo relojes nuevos, incluidas las aristas de la regla de pares. Por la segunda prueba, la probabilidad condicional de conseguirla sin incurrir en la unión prohibida es
$$
                      \ge e^{-1.1 B_h}-e^{-1.4 B_h}\ge e^{-1.2 B_h}.
 \tag{12.6}
$$
El prefijo hasta $x$, los conectores de $x$ a $x'$ y de $y'$ a $y$ de la primera prueba, y el resto de $\chi$ desde $y$ permanecen disponibles. El premio nuevo del bloque excede al viejo en al menos $S-C h$ por esa prueba y $|c'-c|\le1/L$. Cambiando el tramo final de longitud $t_*$ llegamos también a $j$ con pérdida $\le C h$. Así
$$
                         h'_i(u),h'_j(u)\ge h_i(u)+S-C h.
$$
El futuro de $u$ no cambió. Se conserva $J_i$, también el peso, y el nivel $l$ de (11.5) elegido en el ambiente anterior sigue cumpliendo (11.4). Como $D_i\le z\le h$,
$$
           M_l^{F\prime}(u)\ge F+S-C_3h,\qquad
           M_l^{G\prime}(u)\ge G+S-C_3h .
 \tag{12.7}
$$

Toda ruta nueva que supere el máximo antiguo de su grupo usa una marca de $\mathcal B$. Sean $k_1$ su sitio justo antes del primer uso y $k_2$ su sitio justo después del último, en tiempos $t_1\le t_2$. Ambos están en radio $h+3$ del eje. El prefijo anterior y la continuación estrictamente posterior existían en el ambiente viejo. Si $A_0$ es el premio entre esos dos usos inclusive, el exceso sobre el máximo antiguo se acota por
$$
         A_0+h_{k_1}(t_1-)-h_{k_2}(t_2)
                        \le A_0-(t_2-t_1)g(c')+C_4 h.
 \tag{12.8}
$$
En efecto comparamos con la llegada vieja a $k_2$ seguida de la misma continuación con el mismo premio terminal, y usamos (12.5). Se incluye el recorrido completo entre marcas extremas, con todas sus salidas y retornos, aunque las marcas extremas no rindan premio. Si coinciden se cuentan sólo una vez. Para dar al fragmento un extremo inicial abierto se lo retrocede arbitrariamente poco dentro del intervalo central y se espera hasta $t_1$. Casi seguramente no hay marcas en la fecha inicial para ninguna de las opciones prefijadas. Hay margen para el radio $2h$ de (10.1).

Por la prohibición de listas largas y (12.8), $F'\le F+C_5 B$, $G'\le G+C_5 B$. Con (11.5), $|h_i-h_j|\le C h$ y (12.7) queda
$$
 \begin{aligned}
       |l-(G'-F')|+|Q_j-P_i-(G'-F')|&\le C_6 B,\\
        M_l^{F\prime}(u)&\ge F'-C_6 B,\qquad M_l^{G\prime}(u)\ge G'-C_6 B .
 \end{aligned}
 \tag{12.9}
$$

## 5. Exclusión de dos clases ya altas

Supongamos que en $u-S_0$ los dos máximos de clase del nuevo ambiente alcanzan respectivamente
$$
                  F+S-(C_3+1)h,\qquad G+S-(C_3+1)h .
$$
Sigamos desde cada ganador una continuación óptima a su grupo. Se conservan clases opuestas hasta $u$ por §11.3. En la regla clásica no se puede usar una marca común, pues terminarían en el mismo sitio tras ella. En la regla de pares suprimimos las permanencias derechas de premio cero. Sólo podrían compartir una marca mediante dos saltos opuestos, ya que los sitios antes y después deben ser distintos entre las rutas. Pero ambas continuaciones son óptimas para el precio combinado de los dos grupos, con premio de G reducido en $l$. Dos permanencias y un intercambio de sufijos aumentarían en uno el premio total ante ese precio común, lo cual es imposible.

Como $S/h\to\infty$, ambos ganadores mejoran el máximo antiguo de cada grupo. Por (12.8) los dos fragmentos entre usos extremos son certificados disjuntos de la segunda línea de (10.1) con $C_*>C_3+C_4+2$, contra la prohibición. Las constantes que fijan $C_3,C_4$ son anteriores a $C_*$. Por (12.7) al menos un máximo de clase aumentó más de $h$ durante la ventana $[u-S_0,u]$, admitiendo vacío inicial. Aunque los recortemos por abajo a su propio valor terminal menos $C_7B$, con $C_7>C_6+2$, por (12.9) alguno de los dos incrementos es $\ge1$.

## 6. Conteo en la imagen

En una realización ordinaria contemos a $i,u$ si tiene edad suficiente y para algún nivel de la clase de residuos se cumplen $J_i$, (11.4), la primera línea de (12.9) sin primas y un incremento recortado $\ge1$ de al menos una clase. El éxito de (12.6) implica esta condición en la imagen. Para $i,u$ fijos hay $\le C(1+\mathcal R)^3$ opciones de bloque y extremos enteros en radio $C\mathcal R$. Cada opción determinista sustituye relojes en una región fijada de antemano y conserva la ley ordinaria con el peso del futuro estricto. Tras aplicar (12.6) sumamos sobre todas las opciones omitiendo el requisito de elección. Por tanto la masa vieja a controlar, multiplicada por $e^{-1.2B_h}$, es a lo sumo ese número de opciones por la masa contada en la realización ordinaria.

En ella hay $\le C(1+B)$ niveles posibles en toda la evolución por el intervalo alrededor de $G-F$ de (12.9). A nivel y corte fijos hay a lo sumo una fila y $\omega_i\le e^{C\sqrt B}\Omega(X)$. La variación de cada máximo recortado es $\le C_7 B$ por monotonía. La integral de sus incrementos sobre ventanas móviles de largo $S_0$ es $\le C_7 B S_0$ pues cada unidad de variación se cuenta a lo sumo durante ese tiempo. Todo es medible por los conos finitos hacia las etiquetas en el horizonte dado. La cuenta ponderada queda así bajo $C B^2 S_0 e^{C\sqrt B}\Omega(X)$.

Promediando, dividiendo por $\mathfrak M$ y sumando el borde inicial y (12.2),
$$
       \Lambda_a(D_i\le z)
        \le C(1+\mathcal R)^C e^{1.2B_h+C\sqrt B}
                             +C'\mathcal A w(z)e^{-d h}.
 \tag{12.10}
$$
Fijamos $h_0$ grande con $C'e^{-d h_0}<1/2$. El primer término dividido por $w(z)$ está acotado uniformemente porque
$$
                  \log(1+\mathcal R)+B_h+\sqrt B=o(h/\log^{100}h).
$$
Tomando supremos queda $\mathcal A\le C''+\mathcal A/2$ con $\mathcal A$ finita. Esto prueba (11.2) y (11.3) para $D_i$.

## 7. El traslado

En el caso $D'_i$ aún tenemos (11.3) con el factor $\mathcal A$ correspondiente a este déficit. Tomemos $L$ grande fijo. Las edades menores que $L$ se pagan por §11.5. Para el resto, conservando los precios del futuro de $u$, sea $k$ el menor ganador del máximo ordinario $\max_j(h_j(u-L)+b_{i,j})$ en el perfil anterior. Su oferta se conserva o mejora en el máximo trasladado del perfil de $u$ si $k\le i$. Cuando $k>i$ basta una marca en $k+1$ durante ese intervalo. El ganador queda fijado dados los dos extremos de la información en (11.3), así que el fallo condicional tiene probabilidad $\le e^{-L}$.

Exigimos además largo máximo hacia $i$ durante ese intervalo $\le C_0 L$ y $B_i(u-L)\le L$. Por (11.3) con el factor pendiente la masa de las excepciones bajo $D'_i\le z$ es $\le C\mathcal A w(z)w(C L)e^{-d L}$. En éxito $h_i(u)-h_i(u-L)\le C L$ y el déficit ordinario del perfil anterior con esos mismos precios es $\le z+C L$. Su coste se controla por (11.2) ya probado, trasladando la fecha inicial a $a+L$ como en §11.5. Así
$$
                     \mathcal A\le C_L+C\mathcal A w(C L)e^{-d L}.
$$
Al fijar $L$ suficientemente grande se cierra el caso trasladado y queda demostrada la proposición 19.
