# Dictamen independiente sobre la geometría del artículo

**Favorable.** Verifiqué la nueva prueba del lema 5 de principio a fin y su uso en §6.1. El argumento de dos paradas trabaja en la ley ordinaria al iniciar la segunda prueba. La cadena de testigos funciona incluso para cajas repetidas porque sólo requiere intervalos ordenados, con inicio libre de las condiciones anteriores. La estimación débil de los conectores en (12) alcanza con los nuevos rangos de escalas. No encontré una objeción que impida (16), (17) o (25). Abajo consigno precisiones de medibilidad, cortes y uniformidad que conviene hacer explícitas.

**Versión y alcance.** 15 de diciembre de 2026, Santiago de Chile (UTC−03). Revisión adversarial interna del borrador de Prueba_varianza_sublineal.md. Se revisaron el modelo y los insumos de §§1 y 3, la totalidad de §5 y su enlace con §6.1. Se cotejó también la aplicación de la separación en §§6.2–6.3. Identifico el texto por prefijos SHA-256 porque el borrador se estaba ampliando.

| Segmento de la fuente | Prefijo SHA-256 |
|---|---|
| Líneas 1–202 del borrador leído, hasta el final de §3.2 | c2c99b6d7fecc606 |
| Desde el título de §5 hasta el título de §6.2, ambos incluidos | caf9dddcc7c14060 |
| Desde el título de §6.2 hasta el de §7, ambos incluidos | a3c3c85f425ecef1 |

Las numeraciones aquí son las del artículo. No usé resultados de dictámenes anteriores ni supuse las afirmaciones análogas de los avances. La revisión no abarca el argumento de influencias del resto del artículo ni constituye arbitraje externo.

## 1. Qué se necesita antes de §5

El modelo es BD lateral bilateral en $\mathbb Z$ con relojes independientes de tasa uno, una misma realización por columna incluso en los retornos, y actualización $h_i\gets\max(h_i+1,h_{i-1},h_{i+1})$. La ley principal es la ordinaria y el dato de la cota de varianza es el plano. El lema geométrico se refiere a los premios de caminos entre puntos, a los máximos con ambos sitios libres en ciertas franjas y a los máximos con destino fijo desde la recta $-ri$. En una marca, permanecer en la propia columna da uno y saltar hacia el lugar de la marca da cero. Se puede omitir una marca. La posición es la posterior al salto. Un tramo temporal $(a,b]$ no cobra en $a$ y puede cobrar en $b$. La falta de acceso da $H=-\infty$.

**Conos y entradas.** En (3), las últimas $n$ marcas de un camino con terminal fijo tienen como máximo $3^{n-1}$ palabras de sitios, porque el último sitio es el terminal. Desde origen fijo el número se acota por $3^n$. Al exigir marcas distintas en orden temporal, la integral factorial es $t^n/n!$, también para visitas repetidas a una columna. Así la longitud $L_t$ tiene cola exponencial uniforme para $l\ge6\mathrm e t$ y momentos $\le C_p(t+t^p)$. Para $t\le1$ la misma serie da la cota $C_pt$ para el momento de orden $p$. Una aclaración útil es que la cantidad de marcas efectivas de la exploración inversa puede ser mayor que $L_t$. Todas están en el cono espacial de radio $L_t$ porque cada sitio del soporte inverso tiene una continuación al terminal. A duración finita ese recinto contiene sólo finitas marcas casi seguramente. Ésta es la justificación de la no explosión que se usa al detener la exploración.

El frente desde un origen avanza en cada sentido esperando la primera marca de la columna exterior correspondiente. Al rastrear el frente inverso desde un destino se usa primero el propio destino y luego la sucesión de extremos. Para cada sentido las esperas son exponenciales independientes, lo que da las marginales de Poisson y acceso a cualquier punto intermedio. No hace falta independencia entre las dos fronteras.

**Actividad y concentración.** El mapa de §1.2 sobre el par de gradientes es creciente y conserva la suma. Aplicarlo al mínimo coordenado de dos entradas y comparar con el mínimo de sus salidas muestra que la distancia uno del par no aumenta. Por homogeneidad espacial y compensación en los dos relojes incidentes se obtiene (5), con integrabilidad por (3) para las entradas empleadas. En el plano la media de un gradiente es cero y $D(t)=\mathbb E|\eta_0(t)|\le2b'(t)$ porque $a_0\ge\eta_0^+$. Comparando dos edades por (5), $D(t)\le D(u)+D(u+t)$, y promediando $u$ entre cero y $1+t$ resulta una cota uniforme por $b(s)\le Cs$. Una nueva aplicación de (5) a la recta y el plano da (6). Hasta aquí no se usa (1) ni la concentración que se pretende obtener.

Para $W_t(r;y)=\max_x\{H_{0,t}(x,y)+r(y-x)\}$ se tiene $m_r(t)\le C(1+|r|)t$ por longitud de listas y $m_r(t)\ge t\max(1,|r|)$ por permanencia o alcance favorable. La selección del óptimo de la losa final es independiente de las marcas de la losa inicial. Tomar su origen como destino de ésta da superaditividad. Esto implica (9), incluida la expresión como supremo sobre los tiempos reales al dividir en tramos iguales con resto de media no negativa. Cada $m_r(t)$ es par y convexa en $r$ y las cotas sobre los alcances dan constante de Lipschitz uno para $v$ al pasar al límite. En un compacto interior de direcciones las pendientes minimizantes están acotadas por coercividad. Si $c\in\partial v(r)$, la desigualdad de apoyo equivale a $v(r)-rc=g(c)$. Recíprocamente un apoyo de $-g$ en un punto interior da el minimizador de $v(r)-rc$ por $v(r)=\max_{|x|\le1}(g(x)+rx)$. Esta última fórmula se obtiene tomando un apoyo de la convexa finita $v$ en cada $r$.

En §3.1, el adjunto $R_i$ utiliza el valor antiguo de $A_i$ para las dos posiciones vecinas. El aumento máximo en la lectura es a lo sumo el de una marca en $i$ y sólo importan los $i$ del soporte finito. Compensación y (6) dan $0\le p_i\le M$, $\sum_i p_i=\partial_s V_s(A)$. En particular $M$ se elige para un compacto fijo de precios, independiente de la cantidad de entradas de la lista. Para ambos signos de $\theta$ la cuerda en $[0,M]$ da
$$
      e^{\theta p_i}-1\le p_i(e^{\theta M}-1)/M
                       =\theta c_\theta p_i .
$$
Al leer el ambiente hacia atrás, las marcas no leídas son frescas y la deriva de $\exp(\theta V_{c_\theta(t-u)}(A(u)))$ es no positiva. Se puede detener a la enésima marca efectiva, con soporte y valores acotados hasta la parada. Por el cono y Fatou se retira la detención. En el extremo final $V_0$ es la lectura con la recta prescrita. Como $|c_\theta-1|\le C|\theta|$ y $m_r$ tiene derivada acotada por $M$, se obtiene (10). La desigualdad para $\theta<0$ no se invierte en este razonamiento.

Para (11), la suma de exponenciales $Z(t)$ de §3.1 es submultiplicativa por composición, suma sobre el corte y traslación en la primera losa. La falta de acceso aporta cero a la exponencial. El máximo está dominado por la suma, de modo que $Z(t)^k\ge e^{\theta m_r(kt)}$ por Jensen. A precio fijo, en el evento $|n|>Dt$ viable se tiene $L_t>Dt$, hay a lo sumo $1+2L_t$ orígenes y cada premio afín es $\le C L_t$. Integrando (3) con $\theta>0$ pequeño se hace esa contribución $\le e^{-t}$ a $D$ fijo grande, uniformemente en el compacto de precios. En el resto se usa (10) por destino. Al comparar con $e^{\theta tv(r)}$ se obtiene
$$
  0\le tv(r)-m_r(t)\le C\{\log(2+t)/\theta+\theta t\},\qquad t\ge1.
$$
La elección de §3.1 da el sesgo y la cola de (11) tras aplicar (10) a ambos signos fuera de la zona de sesgo. Dentro de esa zona basta elegir grande el exponente del prefactor polinómico.

**Conector de dos puntos (12).** Para $\ell=\sqrt t$ se minimiza $m_r(\ell)-rc\ell$. El precio minimizante permanece en un compacto uniforme para $c\in J\Subset(-1,1)$, pues la función es $\ge(1-|c|)|r|\ell$ y su valor en cero es $\le C\ell$. En cada ambiente el máximo afín tiene derivadas laterales dadas por los desplazamientos mínimo y máximo de los óptimos. Los cocientes de diferencias están acotados por $L_\ell$ y se puede tomar la esperanza de dichas derivadas. Por minimización encierran $c\ell$ en media. Una moneda independiente con parámetro determinista mezcla los extremos para obtener un desplazamiento $D$ de media $c\ell$. Si esas dos medias coinciden basta una elección fija.

El premio es $W_\ell(r)-rD$. Al construir las últimas $k=\lfloor(t-t^{4/5})/\ell\rfloor$ losas hacia atrás, la historia explorada fija el destino de la siguiente. La pareja de desplazamiento y premio tiene la misma ley condicional en todos los pasos por traslación, relojes frescos y monedas frescas. Esto justifica la independencia incluso cuando se vuelve a un sitio. El módulo de ambas variables se acota por la longitud de la lista máxima. Después de dividir por $\ell\ge1$ sus momentos exponenciales a parámetro pequeño son uniformes por (3). Taylor y el centrado dan logaritmo de transformada $\le C\theta^2$ para $|\theta|$ pequeño.

Escribiendo $b_0=t-k\ell$, se tiene $t^{4/5}\le b_0<t^{4/5}+\ell$. Las desviaciones de las dos sumas mayores que $\delta b_0$ cuestan
$$
   4\exp\{-d_\delta\min(b_0^2/(k\ell^2),b_0/\ell)\}
             \le4e^{-d'_\delta t^{1/10}} .
$$
La media del premio acumulado es $k(m_r(\ell)-rc\ell)\ge (t-b_0)g(c)-C_J t^{3/4}\sqrt{\log t}$ por (11). En el evento bueno el punto que resta alcanzar desde cero está a distancia $\le\delta b_0$ de $cb_0$. Con $\delta$ pequeño según $J$ se alcanza monótonamente en el intervalo inicial fresco con probabilidad de fallo exponencial en $b_0$. La pérdida de forma al reservar ese intervalo es $O_J(t^{4/5})$. El evento de falta de una buena conexión en los relojes originales fuerza el fallo para toda elección de las monedas. Resulta (12) en la ley ordinaria. Sólo se necesita una cota inferior. No se usa ninguna estimación uniforme al llegar al borde de las direcciones.

## 2. Cuantificadores y control de los apoyos

Fijo un compacto $J\Subset(-1,1)$ y otro compacto interior que contiene un entorno de $J$. Todas las perturbaciones de dirección pequeñas y los redondeos de trayectos largos se mantienen en este último. La medida $\nu$ de la derivada derecha $R=-g'_+$ es localmente finita por concavidad. Sus masas en los compactos ampliados y las pendientes allí son uniformemente acotadas. Para los intervalos cerrados del artículo se cumple exactamente
$$
  2m=R(c+d_0)-R((c-d_0)-),\qquad d_0=\rho^{500}.
$$
La convención del límite izquierdo es necesaria si hay un átomo en el extremo izquierdo. No cabe descartar átomos antes de probar (17).

La negación de una constante uniforme $\epsilon>0$ y un umbral uniforme de $\rho$ en (17) da una sucesión determinista $c\in J$, $\rho\downarrow0$ con $m\ge\rho$ y $b/m\to0$, permitiendo que $c$ y $m$ cambien. No se presupone $m\to0$. Los $o(1)$ se refieren a esa sucesión y los uniformes son uniformes de **probabilidades para parámetros deterministas**. No se piden sucesos simultáneos en todas las franjas de la recta. Para obtener una contradicción final se elige primero $q>0$ fijo suficientemente pequeño, luego $\delta=2^{-k}$ fijo suficientemente pequeño, después un miembro de la sucesión suficientemente avanzado y por último $T\to\infty$ a esos parámetros ya fijos.

En los extremos $r_\pm$ el error $v(r)-rc-g(c)$ está entre cero y $C d_0$ por apoyo a distancia $d_0$ y Lipschitz. La cota superior se extiende al intervalo por convexidad. Para $y\in[c,c+\rho]$, $R(y)\le r_++b$, y para $y\in[c-\rho,c]$, $R(y)\ge r_--b$. Al integrar $g'=-R$ casi en todas partes se obtiene la segunda línea de (18) con los dos signos. La ventaja de usar $r_\xi$ en la dirección correcta es que en esta línea sólo se paga la masa $b$ de la corona.

Para cualquier tramo se tiene
$$
 W+r(X_{\rm fin}-X_{\rm ini})
   = Z_r+t(g(c)+rc),\qquad
 \max_\xi Z_{r_\xi}=Z_{r_0}+m|\Delta y|.
 \tag{G1}
$$
El primero es el signo requerido por la entrada $-ri$. La segunda fórmula no requiere que $r_0$ sea una pendiente exacta. La aditividad de $Z_r$ en los cortes sigue de la regla de contar la marca de corte en el primer tramo.


## 3. Réplicas y elección del ancho, §§5.1–5.2

### El primer índice exitoso en (19)

Para probar la uniformidad basta suponer que a lo largo de una subsucesión hay parámetros deterministas con probabilidad al menos $p>0$. La longitud $t$ puede ser muy corta. Una traslación temporal a $[0,t]$ cambia el centro transversal por una constante que se corrige con una traslación espacial entera hasta un error de a lo sumo uno. Se obtienen copias exactas de la prueba original con centros próximos a $-\xi 30ks$, $1\le k\le M=\lceil\rho^{-1/2}\rceil$. Como cada radio es $8s$ y las separaciones son $\ge30s-2$, las regiones de marcas son disjuntas en espacio y tiempo. Las listas sólo requieren las marcas usadas en las posiciones inmediatamente posteriores a cada uso. No necesitan inspeccionar columnas de fuera. La reutilización de una columna en intervalos temporales disjuntos conserva esta independencia.

Para el primer índice exitoso $K$, con $K=0$ si no hay éxito, la probabilidad de fallo es $\le e^{-pM}$ y $\mathbb E K\le 1/p$. El destino del conector es el entero más próximo a $c(t+D)$, $D=s/\rho^2$. Si el extremo de salida tiene coordenada transversal $y_1$, la variación del conector es $a=y_{\rm fin}-y_1$, con $|y_{\rm fin}|\le1/2$. Por elección del lado de las copias,
$$
  30Ks-8s-2\le \xi a\le30Ks+8s+2,\qquad
                       |a|/D\le C M\rho^2\le\rho .
$$
En particular el conector va hacia el lado de $r_\xi$. El signo opuesto podría costar $2m|a|$ y rompería el argumento. La ruta elegida y su salida se determinan antes de mirar la losa final. Condicionado en la primera losa, (12) se aplica con dirección $c+a/D$, en un compacto interior uniforme. Por (18),
$$
    Z_{r_\xi}(\text{conector})\ge-b|a|-C D^{4/5}
$$
con probabilidad de fallo $o(\rho^l)$ para cada $l>0$ fijo. En la banda $\rho^{-20}\le s\le\rho^{-120}$,
$$
  \frac{D^{4/5}}{ms}\le\rho^{7/5},\qquad
  \frac{d_0(t+D)}{ms}
          \le 4\rho^{499}s^2+\rho^{497}\le4\rho^{259}+\rho^{497}.
$$

Sea $F$ el fallo de réplicas o del conector. En el éxito, (G1) da para el premio afín de destino fijo un exceso sobre $(t+D)v(r_\xi)$ de al menos
$$
          ms/1000-C bKs-C D^{4/5}-C d_0(t+D).
$$
En $F$ basta un premio afín no negativo desde el mismo destino. El exceso medio se minora por
$$
 (1-\mathbb P(F))ms/1000-Cbs/p-C D^{4/5}-C d_0(t+D)
                                -C(t+D)\mathbb P(F).
$$
Esta expresión es positiva finalmente, pues $b/m\to0$, $t+D$ es a lo sumo polinómico y el fallo es superpolinómicamente pequeño. Contradice $m_{r_\xi}(t+D)\le(t+D)v(r_\xi)$. Usar el peor índice $M$ en vez de la esperanza de $K$ no sería suficiente con el mero dato $b=o(m)$. Para $r_0$ basta que un exceso del promedio fuerce uno en alguno de los signos.

### Control dentro de la franja y lado inferior de (20)

Sea $l\le2s/\rho^3$ determinista. Todas las rutas desde un inicio fijo permanecen a distancia $\le6s/\rho^3$ de él salvo el fallo de los dos alcances de Poisson. En cada edad entera de corte y para cada destino de ese recinto se mayoran los premios afines del prefijo y del sufijo por los correspondientes máximos libres en el inicio. Un sufijo puede empezar en un sitio elegido con todo el ambiente. Al tener el máximo sobre todos los orígenes, no se necesita ninguna independencia de esa elección. La unión es sobre tiempos de corte y destinos, en número a lo sumo polinómico en $\rho^{-1}$.

La ventaja determinista sobre la referencia de (G1) es $\le C d_0 l=o(ms)$. En (11) el exponente a tolerancia de orden $ms$ se controla por
$$
              \min((ms)^2/(2s/\rho^3),ms)\ge s\rho^5/2 .
$$
Este término domina cualquier logaritmo de $\rho^{-1}$. En duraciones menores que uno sirve el conteo de listas de §1, y en duración cero el premio corregido es cero. Así se obtiene simultáneamente $Z_{r_\pm}\le ms/8$ para todos los tramos considerados. En un corte con variación transversal $u$ desde el inicio, tomar en el prefijo el signo de $u$ y en el sufijo el promedio da para toda la ruta
$$
                    Z_{r_0}\le ms/4-m|u|.
$$
Por tanto un premio $\ge-Ams$ obliga a $|u|\le (A+1/4)s$. Entre dos cortes, con probabilidad que tiende a uno todos los orígenes del recinto admiten menos de $s/2$ saltos en duración uno, también por (3). Sumando el desplazamiento de la recta, que es a lo sumo uno, se obtiene el radio $(A+1)s$ para $s$ grande. Esta cota vale para cualquier camino en el evento simultáneo a esa duración.

Para $l\le c_1ms$ una ruta quieta en cero cumple $Z_{r_0}\ge-l(g(c)+cr_0)\ge-ms$ con $c_1$ pequeño en el compacto. Su desvío es $\le|c|l\le3s$ al disminuir $c_1$, ya que $m$ está acotado. Si $c_1ms<l\le s/\rho^3$, la tolerancia geométrica junto al redondeo en $cl$ cuesta
$$
  C l^{4/5}+O(1)=o(ms),\qquad
                \frac{(2s/\rho^3)^{4/5}}{ms}\le2^{4/5}\rho^{3/5}.
$$
Además $l\ge c_1 ms\to\infty$. Por (12) y Lipschitz se obtiene una ruta con $Z_{r_0}\ge-ms/2$ con fallo $o(1)$ uniforme, y por el confinamiento está dentro del radio $3s$. Basta esta cota en cada entero permitido para deducir que todas las probabilidades $P_s(l)$ superan $q$. No se invoca monotonía de $P_s$.

### Lado superior de (20) y (21)

Se entiende por ancho diádico $s=2^j$ con $j$ entero. Así $s^3$ es entero en el rango y los anchos candidatos son finitos. En $l=s^3$ se superpone dentro de la franja de radio $3s$ un proceso independiente de intensidad $\alpha=2(m+1)s^{-2}$. La densidad de la ley aumentada frente a la original es $e^{-\alpha V}(1+\alpha)^Q$ para $Q$ el conteo original de la zona. Su segundo momento es $e^{\alpha^2 V}\le C_J$ porque $V\le (6s+2)s^3$ y $m$ es acotado. En el éxito de $P_s(l)$ la selección de la lista se hace antes del agregado. El conjunto que ocupa esa lista, medido por tiempo y conteo de sitios, tiene volumen $l$. Los retornos corresponden a intervalos de tiempo disjuntos de la misma columna. Condicionalmente la cantidad de permanencias cobrables nuevas es Poisson de media $\alpha l=2(m+1)s$. Supera $ms(1+1/1000)$ salvo probabilidad $\le C e^{-d s}$, incluso si $m$ tiende a cero. La nueva trayectoria tiene el mismo desplazamiento y queda en el radio original. En la ley aumentada esta probabilidad de exceso está acotada por $C_J$ veces la raíz de la probabilidad original de (19). Así $(1-Ce^{-d s})P_s(s^3)=o(1)$.

Para el mayor ancho diádico $s_{\max}>\rho^{-120}/2$ se tiene $N(s_{\max})/s_{\max}^4\le2\rho^{120}$. El minimizador $s$ de ese cociente satisface $1/s^4\le 2\rho^{120}$, de donde $s\ge2^{-1/4}\rho^{-30}$. El ancho $s'=\delta s$ permanece en la banda a cada $\delta=2^{-k}$ fijo una vez que $\rho$ es pequeño. Por minimización,
$$
             N(s')\ge \delta^4 n,\qquad
             \frac{D'}{\delta^4 n}<\rho/\delta^3,\qquad D'=s'/\rho^2,
             \qquad n=N(s).
$$
La segunda desigualdad usa el lado inferior de (20). Esta separación deja espacio para las prolongaciones de §5.3.


## 4. Dos prolongaciones en tiempos elegidos, §5.3

### Conexión desde cualquiera de los extremos

Fijado $D'\le l\le \delta^4 n/2$, elijamos $m_0=\lfloor l-D'\rfloor$ y $D''=l-m_0$. Entonces $D'\le D''<D'+1$ y $0\le m_0<N(s')$. Dejamos la losa de duración $D''$ junto al extremo donde está fijado el sitio, y miramos primero la otra. Si $m_0>0$, por definición del primer entero de cruce raro, en esta otra losa la probabilidad del cruce con premio $\ge-ms'$ en el precio medio supera $q$. Para trasladar el evento de $P_{s'}$ se mueve el origen temporal y se elige un desplazamiento espacial entero que deje el centro transversal a distancia $\le1$ de $y_{\rm fijo}=x_{\rm fijo}-ct_{\rm fijo}$. La coordenada transversal cambia a lo sumo $6s'$ entre los extremos del cruce, por lo que ambos precios dan $Z_{r_\xi}\ge-7ms'$. En $m_0=0$ se elige en el otro extremo un entero próximo al valor de la recta de referencia. No se necesita allí un cruce de duración positiva.

Los dos sitios que debe unir la losa de duración $D''$ ya están determinados antes de ver sus marcas. Si el sitio fijado es el inicial se parte de éste hacia la entrada del cruce, y si es el final se parte de la salida del cruce hacia el fijado. En ambos casos se evalúa el premio en el sentido físico del tiempo. El desplazamiento corregido $a$ de la conexión cumple $|a|\le 3s'+1\le \rho D''$. Con (18) para el signo de $a$ y luego cualquiera de los precios,
$$
  D''\{g(c+a/D'')-g(c)\}+r_\xi a\ge -(2m+b)|a|.
$$
Aquí se admite la diferencia de precios $2m$ porque sólo se conecta a distancia transversal $O(s')$. Por (12), $Z_{r_\xi}\ge-(2m+b)|a|-C(D'')^{4/5}$ para el mismo óptimo de premio entre puntos, con fallo uniforme $o(1)$. La última pérdida es $o(ms')$ por la banda de $s'$ y $D''<s'/\rho^2+1$. Como $b/m\to0$, un $A$ fijo grande controla el déficit en el precio medio. El confinamiento previo se aplica a este inicio fijo después de condicionar en el cruce, pues $D''\le2s'/\rho^3$. Su centro difiere a lo sumo $3s'+1$ de $y_{\rm fijo}$. Se obtiene (22) con $C_1$ independiente de $\delta$ y probabilidad $\ge q(1-o(1))\ge q/2$. No se necesitan dos óptimos distintos para los dos precios. La ruta que maximiza $H$ sirve para ambos una vez fijados los extremos.

### Dos lecturas sucesivas del suceso de exceso

Se fija $\delta$ con $2C_1\delta<1/10$. En una caja de duración $3n$ y una malla finita determinista se eligen de antemano un intervalo de comienzos, uno de finales y un signo. Se permiten los dos intervalos iguales. El número de opciones de intervalos y signos es $O(\delta^{-8})$, sin factor dependiente del número de nodos. Se ignora una pareja si no permite un tramo de duración positiva. Sea $a$ el borde izquierdo del intervalo de comienzos menos $D'$, y $b'$ el borde derecho del de finales más $D'$. Se pueden completar los relojes fuera de la caja con una continuación independiente. Como $D'/(\delta^4n)\to0$, todo final permitido $v$ y todo comienzo permitido $u$ satisfacen
$$
       \{b'-v,u-a\}\subset [D',D'+\delta^4 n/4]\subset[D',\delta^4 n/2].
$$
Aquí cada una de las dos duraciones pertenece al intervalo indicado.

Sea $A$ la existencia de una ruta de radio $4s$ y premio $Z_{r_\xi}>ms/4$ en los nodos permitidos. Se para en el primer final $v$ que lo realiza. El suceso de parar en $v$, la ruta elegida y su posición final son medibles hasta ese instante. Dado lo leído, las marcas de $(v,b']$ son frescas, algo que se comprueba sumando sobre los posibles $v$ deterministas. Con probabilidad condicional $\ge q/2$ la prolongación de (22) conduce al suceso $B$ de existencia de una ruta con inicio permitido en la malla, fin en $b'$, radio $5s$ y premio $>ms/4-C_1ms'$. Así
$$
                         (q/2)\mathbb P(A)\le\mathbb P(B).
$$

En este punto es esencial **volver a evaluar $B$ sin el historial del primer paso**. La existencia en $B$ no exige la primera elección ni el primer exceso. Se mira desde $b'$ hacia atrás hasta el último comienzo posible $u$ de una ruta de $B$. El suceso de detenerse en ese $u$ y el sitio inicial elegido sólo necesitan las marcas de $(u,b']$. Las consultas negativas sobre comienzos posteriores tampoco miran fuera de este intervalo. Quedan frescas las marcas de $(a,u]$, contando una eventual marca del corte en la parte anterior. Se aplica (22) con sitio final prescrito. Para el suceso $C$ de cruce entre los tiempos ahora fijos $a,b'$, de radio $6s$ y premio $>ms/4-2C_1ms'$, resulta
$$
                (q/2)\mathbb P(B)\le\mathbb P(C).
$$
No se ha aplicado una propiedad de independencia condicional a un tiempo que depende del tramo que aún se quiere usar. En cada desigualdad la parada corresponde a una lectura distinta y a un evento diferente. Es irrelevante que los intervalos de comienzos y finales coincidan.

El nuevo umbral es mayor que $ms/1000$, el radio no excede $8s$ y $b'-a\le3n+2D'\le4s^3$ finalmente. Se aplica (19) a $C$ y luego se suma sobre los intervalos y signos. Así $\mathbb P(A)=o(1)$ con una cota independiente de la malla, a $\delta,q$ fijos. Para pasar a los extremos reales en (23) basta extender un tramo de radio $3s$ a nodos vecinos anteriores al comienzo y posteriores al final, conservando las marcas usadas. El cambio en la corrección y en el radio tiende a cero por acotación de $r_\xi$ y $|c|$. El umbral es estricto y hay holgura hasta $4s$. Las mallas crecientes incluyen los bordes de la caja. La unión creciente se toma antes de enviar $\rho$ a cero, con la misma cota uniforme. Se obtiene (23).

**Precisión de medibilidad.** La inclusión en sucesos de malla con radio ampliado basta para la cota. Para justificar literalmente la medibilidad del evento original también en contactos con el borde, se puede condicionar en la lista finita de marcas del recinto y enumerar sus sublistas con el sitio inicial posible. Para una sublista dada los instantes de uso están determinados. La existencia de tiempos de comienzo y fin que respeten la caja, la posición en cada parte lineal, la convención de marcas y el exceso estricto se reduce a un sistema finito de desigualdades lineales, débiles o estrictas, en esos dos tiempos. Se prueban ambos extremos de cada parte lineal, incluyendo el límite anterior a un salto. Eliminar las variables comparando las cotas inferiores y superiores, con desigualdad estricta si alguno de los dos límites es estricto, da condiciones medibles en los tiempos de las marcas. Las sublistas vacías se tratan del mismo modo. Esto evita depender de una igualdad injustificada entre la prueba original y su aproximación con radio aumentado.

## 5. Cadena de testigos y cortes de una ruta larga, §5.4

### Por qué se multiplica la probabilidad con cajas repetidas

La caja de una celda $(k,b_1)$ tiene radio transversal $3s$ y centro
$$
           z=\lfloor c(k+1)n+b_1s\rfloor-c(k+1)n .
$$
En el intervalo central se traslada el origen temporal a $(k+1)n$ y el espacial al entero $\lfloor c(k+1)n+b_1s\rfloor$. La nueva coordenada transversal es exactamente $y-z$. Por tanto la existencia de una ruta de radio $3s$ con premio $Z_{r_0}\ge-4h=-ms$ en todo el intervalo central tiene probabilidad $P_s(n)\le q$, incluyendo la igualdad en el umbral. El otro tipo de testigo es el exceso estricto de (23) en cualquier subintervalo de la caja, de probabilidad $\le q$ para $\rho$ suficientemente pequeño. Los dos eventos pueden ser dependientes. Su unión tiene probabilidad $\le2q$ uniforme sobre las celdas deterministas.

Sea $\mathcal B_1,\ldots,\mathcal B_l$ una lista **fija** de cajas sin exigir disjunción espacial ni temporal. En una malla determinista común que incluya los extremos centrales, sea $T_1$ el primer final de un testigo posible en $\mathcal B_1$, con $T_1=\infty$ si no lo hay. Si se realiza una cadena ordenada, todos los testigos de la sublista de índice dos en adelante admiten comienzos $\ge T_1$. No se exige compatibilidad espacial entre los testigos, ni que sean fragmentos de una trayectoria común en esta cota superior. Para $T_1=t$ finito, el evento de la sublista con comienzos $\ge t$ sólo usa las marcas posteriores a $t$ porque cada prueba tiene posiciones libres y usa $(a,b]$. La decisión $T_1=t$ usa únicamente el pasado hasta $t$. Por tanto, si $P_l$ denota la probabilidad de la cadena y $P_{l-1}^{\rm cola}$ la de la sublista sin restricción sobre el comienzo, se tiene
$$
 \begin{aligned}
 P_l
 &\le\sum_t\mathbb P(T_1=t)
       \mathbb P(\text{cadena de la sublista con comienzos}\ \ge t)\\
 &\le\mathbb P(T_1<\infty)\,P_{l-1}^{\rm cola}
 \le 2q\,P_{l-1}^{\rm cola}.
 \end{aligned}
$$
La segunda desigualdad vale porque se puede completar el ambiente anterior a $t$ con relojes independientes y quitar la restricción. Por inducción se obtiene $(2q)^l$. El factor no procede de multiplicar probabilidades de ocupación de cajas. Si se aceptaran intervalos superpuestos, repetir una caja y el mismo testigo daría un contraejemplo a tal multiplicación. El orden de los intervalos y el uso del extremo abierto por la izquierda son esenciales.

Para los testigos reales extraídos de una ruta se conservan sin cambio los cruces centrales. Sus extremos son enteros ya que $n$ es entero. Para cada exceso estricto de radio $\le2s+2$ se redondean **ambos** extremos hacia arriba en la misma malla diádica creciente. Esto preserva el orden incluso si dos tramos comparten un extremo y el primero usa allí una marca. El segundo no usa la marca de su instante inicial. Como cada lista es finita, a malla suficientemente fina su primera marca usada sigue siendo estrictamente posterior al nuevo inicio. Al prolongar el final se espera, omitiendo los anillos que haya. Los extremos de las cajas son enteros, por lo que no se sale de ellas. La variación de corrección es $o(1)$ a parámetros fijos y la de radio queda cubierta por la holgura entre $2s+2$ y $3s$. Para una cadena finita se usa una malla común suficientemente fina. La unión creciente de tales mallas mantiene la cota $(2q)^l$. No se habría podido redondear cada inicio hacia abajo y cada final hacia arriba como en (23), porque eso puede hacer que dos intervalos consecutivos se superpongan.


### Del camino al número de testigos

Un camino desde cero en $[0,T]$ se divide en etapas completas de duración $2n$ o en las que el desplazamiento transversal respecto de su inicio llega a módulo $s$, y en un posible resto. Los cortes pueden depender de toda la realización. La división es determinista una vez dada la ruta y no se usa la ley de una losa condicionada en esos cortes. Por continuidad por la derecha, el primer tiempo en el conjunto de salida, si existe, pertenece a él. En un salto el exceso de desvío es de a lo sumo uno, y si se llega por movimiento de la recta es cero. Hay finitas etapas, pues cada salida sin saltos exige tiempo al menos $s$ y la ruta tiene finitos saltos. Si hay $M$ etapas completas, $T\le2n(M+1)$.

Al comenzar una etapa en una celda, $0\le y(a)-b_1s<s$ y $0\le b_1s-z<1$. Así toda la etapa está dentro del radio $2s+2$. Su tiempo inicial está en $[kn,(k+1)n)$ y el final no supera $(k+3)n$. Si su premio corregido en $r_0$ supera $-2h$, las alternativas siguientes cubren todos los casos.

* En una salida por desvío, (G1) da $\max_\xi Z_{r_\xi}>-2h+ms=2h>h$.
* Si dura $2n$, contiene el intervalo central entero incluso cuando el último extremo coincide con el final de éste. Si el tramo central tiene $Z_{r_0}\ge-4h$, da el primer tipo de testigo. Si su premio es menor que $-4h$, por aditividad los otros dos tramos suman más de $2h$. Uno tiene premio mayor que $h$ y proporciona el segundo tipo por (G1). Un tramo de longitud cero aporta cero y no puede ser el de exceso.

Para contar cobros grandes, dentro de cada etapa o resto se fragmenta cada vez que $Z_{r_0}$ medido desde el reinicio anterior supera estrictamente $h$. Entre marcas decrece con tasa $g(c)+cr_0\ge v(r_0)-C d_0\ge1-Cd_0>0$ por (18). El aumento en un uso es a lo sumo $1+|r_0|<h$ para $\rho$ pequeño, ya que $h=ms/4\ge\rho^{-19}/4$. El primer exceso sólo puede producirse en una marca y el fragmento tiene premio $\le2h$ y testigo por (G1). El último fragmento que no cerró vale a lo sumo $h$.

Si se cerraron $d\ge1$ fragmentos, la cota $2hd+h\le -2h+5hd$ vale también en $d=1$. Se cuentan sólo esos $d$ testigos, omitiendo cualquier testigo de la etapa que pudiera solaparse con ellos. Si $d=0$ en una etapa completa con premio $>-2h$, se cuenta sólo el testigo garantizado arriba. En caso contrario no hace falta contar ninguno. Se verifica así para el número $D$ retenido en cada pieza
$$
       Z_{r_0}(\text{etapa})\le-2h+5hD,\qquad
       Z_{r_0}(\text{resto})\le h+5hD .
$$
El tratamiento de marcas en los cortes asegura que los intervalos retenidos son compatibles con la cadena ordenada anterior.

### Unión sobre itinerarios y contradicción final

La celda inicial está fijada por $(0,0)$. Entre comienzos de etapas el índice temporal varía en cero, uno o dos y el transversal cambia a lo sumo en dos por la cota $s+1$. Incluyendo el posible resto, aun si es vacío, hay a lo sumo $15^M$ listas. Si el total $Z_{r_0}>-Mh$, se exigen más de $(M-1)/5$ testigos. Para $M$ grande se retienen los primeros $l=\lfloor M/10\rfloor$. Una distribución de esas cantidades en las $M+1$ piezas determina una lista de cajas con repeticiones. Hay $\binom{M+l}{l}\le2^{M+l}$ distribuciones. No se multiplican las probabilidades de etapas elegidas. Se aplica la cota de cadenas para cada lista fija y después la unión.

La probabilidad de algún recorrido infractor para un $M$ dado es a lo sumo
$$
  15^M 2^{M+l}(2q)^l=30^M(4q)^l
       \le (4q)^{-1}\big[30(4q)^{1/10}\big]^M .
$$
Se puede fijar desde el comienzo $0<q<1/(4\cdot30^{10})$. La suma desde $M\ge T/(2n)-1$ tiende a cero al hacer $T\to\infty$ después de fijar $n,h$. En el evento complementario, para $T\ge4n$ toda ruta desde cero cumple $Z_{r_0}\le-Th/(4n)$. Por otra parte, con destino entero más próximo a $cT$, (12) y Lipschitz dan una ruta de $Z_{r_0}\ge-C_J T^{4/5}-O_J(1)$ con probabilidad tendiente a uno. Como $h/(4n)>0$ está fijo, hay contradicción. No se necesitaría ni sería lícito afirmar un margen uniforme positivo en $\rho$ para $h/(4n)$.

## 6. De (17) al módulo y a la sucesión de §6.1

Tomemos $\rho_{k+1}=\rho_k^{500}$ a partir de un $\rho_0$ común suficientemente pequeño y $M_k(c)=\nu(I(c,\rho_k))$. Por (17),
$$
       M_{k+1}(c)\le\max\{2\rho_k,(1+\epsilon/2)^{-1}M_k(c)\}.
$$
Fijando $\kappa\in[(1+\epsilon/2)^{-1},1)$, eligiendo $C$ que domine $M_0$ y $2\rho_k/\kappa^{k+1}$ para todo $k$, se obtiene $M_k(c)\le C\kappa^k$ uniformemente en el compacto. Así desaparecen los átomos y las dos derivadas de $g$ coinciden en cada punto interior. Para $\rho_{k+1}\le |x-y|\le\rho_k$,
$$
 |g'(x)-g'(y)|\le M_k(x),\qquad
 \log(\mathrm e+|x-y|^{-1})\le C_{\rho_0}500^{k+1}.
$$
Por tanto (16) vale con $\gamma=\log(1/\kappa)/\log500>0$. Nótese el sentido de la segunda desigualdad. Para las separaciones mayores basta acotación de las derivadas en un compacto ampliado. El lema 5 se obtuvo sin emplear la hipótesis de forma variable.

En §6.1 la hipótesis de variación entra al elegir $c_1>0$ con $R(c_1)>0$, posible por paridad, diferenciabilidad y concavidad. Además $R(0)=0$. Como $0\in\partial v(0)$ y $c_1\in\partial v(R(c_1))$, para $0<a\le r\le2a<R(c_1)$ la monotonía de las pendientes de apoyo da $0\le c\le c_1$ a todo $c\in\partial v(r)$. La dualidad en ese compacto interior y la diferenciabilidad de $g$ implican $R(c)=r$. No se deduce ni se necesita unicidad del apoyo de $v$ en un precio.

Para $p=r_j$, $q=r_{j+1}$ y $h=p-q$, sean $c_2,c_3$ apoyos en precios de $[q,p]$ separados por al menos $h/2$, ordenados de menor a mayor. No pueden coincidir. Por (16),
$$
          h/2\le C[\log(\mathrm e+1/(c_3-c_2))]^{-\gamma},
        \qquad c_3-c_2\ge e^{-C' h^{-1/\gamma}} .
$$
La convexa $v$ es Lipschitz y absolutamente continua. Casi en todo $0\le z\le h/4$ las derivadas $v'(p-z)$ y $v'(q+z)$ son esos apoyos y cumplen la separación. En el cuarto siguiente la diferencia es no negativa por convexidad. Integrando,
$$
 \begin{aligned}
 A_j&=v(p)+v(q)-2v((p+q)/2)\\
    &=\int_0^{h/2}\!\big(v'(p-z)-v'(q+z)\big)\,dz
      \ge (h/4)e^{-C' h^{-1/\gamma}} .
 \end{aligned}
$$
Con $h=a/((j+1)(j+2))$, el cociente $\log^+(1/A_j)/(3/2)^j$ está acotado por comparación de un polinomio con una exponencial. Basta $\log B$ mayor que 16 veces ese supremo para obtener (25) a todo $j$. Se puede agrandar $B$ posteriormente.

**Control del uso de (25).** En §6.2, comparar máximos a precios $q,p$ y al promedio en la ventana final de duración $s$ exige (11) sólo en $[a,2a]$. Para el óptimo de edad $S$ a $q$, al restar el máximo anterior a su corte la pérdida es $\le2e$, con $e=sA_j/10$. Los destinos posibles del prefijo se controlan por el alcance retrospectivo de duración $s\le S$ y una unión de $O(1+S)$ lecturas. Cuando $S-s<1$ sirve (3). La cola $\min(e^2/S,e)$ domina un múltiplo de $s^2 A_j^2/S$, porque $e\le CS$ uniformemente. En el óptimo de precio $p$ la pérdida es $\le e$, y las dos cotas superiores al precio medio cuestan $2e$ más. Así
$$
       (p-q)(k_p-k_q)/2\ge sA_j-5e=sA_j/2.
$$
Si $s A_j$ es grande, $k_p-k_q>1$. Las posiciones iniciales de los óptimos hacia $i$ e $i-1$ en esa ventana quedan en orden inverso a sus terminales. Sólo se puede saltar hacia el sitio de la marca y no se puede cruzar sin encontrarse. Intercambiar las continuaciones después de ese encuentro da $Y_S^q\le Y_s^p$. El signo es coherente con $\eta_i=h_{i-1}-h_i$. La caja de radio $\lceil5S+5\rceil$ con prueba de alcanzar el borde desde los terminales basta para detectar la coincidencia de las lecturas locales y las de la recta.

En §6.3, $s_j=n B^{\beta_j}$, $\beta_j=(3/2)^j$, y $s_j\le S\le s_{j+1}$ dan por (25)
$$
   s_j^2 A_j^2/S\ge n B^{(2-1/8-3/2)\beta_j}=n B^{3\beta_j/8}.
$$
El prefactor polinómico de (26) se absorbe dejando exponente $nB^{\beta_j/3}$. En la clase diádica del menor $R\ge s_{j+1}$,
$$
         (R/2)^{2/9}\le n^{2/9}B^{\beta_j/3}\le n B^{\beta_j/3}.
$$
Esto verifica el margen frente al exponente $1/5$ de (24) tras agrupar los índices. La reflexión espacial da el otro signo con una traslación de la arista. La prueba en una marca de una celda usa el pasado estricto de ésta, por lo que (4) permite sustituir la suma de fallos observados por las pruebas a tiempos deterministas. Estas comprobaciones confirman que la conclusión de §6.1 alcanza para el paso siguiente.

## 7. Precisiones editoriales recomendadas

1. Explicitar que los anchos diádicos son potencias enteras de dos y que los $o(1)$ uniformes de los cruces se refieren a probabilidades con parámetros fijos. La elección de una franja después de observar el ambiente requeriría otro argumento.
2. Para la medibilidad de los excesos entre tiempos reales, una frase sobre eliminación de las dos variables de tiempo en desigualdades lineales evita confundir la inclusión por mallas con una igualdad de eventos de radio exacto.
3. Mantener separadas las dos discretizaciones. En (23) puede agrandarse el intervalo por ambos lados. Para una cadena de testigos se necesitan los dos redondeos hacia arriba, con holgura en el radio, dejando intactos los extremos centrales. Convendría exhibir la desigualdad de inducción de §5 de este dictamen.
4. Conservar el orden de elecciones $q,\delta,\rho,T$ y la definición del segundo evento de §5.3 sin condiciones heredadas del primer recorrido. Así se ve directamente que ningún uso de los conectores o de la independencia presupone una respuesta sobre una ruta elegida por todo el ambiente.

Estas precisiones no exigen cambiar los exponentes ni las conclusiones del segmento revisado.

