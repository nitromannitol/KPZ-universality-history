# 103 · De la respuesta a una separación efectiva

15 de diciembre de 2026, versión 1. Modelo, equilibrio minimizante, relojes y precios físicos enteros de 102 v1 §§1–5, incluidas las convenciones de 097 v1 §1. Usamos 001 v2 §§1–4, 002 v2 §§2–4, 013 v2 §1, 084 v1 §8, 086 v1 §2 y §§7–13, 088 v1 §6, 090 v1 §6 y 091 v1 §1. Desarrollamos revisiones/browniano.md v1 §§4–6 y 13 y revisiones/control_browniano.md del 15 de diciembre. Acortamos la creación de un exceso y las pruebas de borde de la caja. La comparación servirá sólo para ensayos exteriores, sin pretender comparar las dos leyes en todos los sucesos.

## 1. Transferencia

Fijemos $D_0,C_0$ como en 102 §5, $h=C_0\log n$. Para cada $\tau>0$ hay constantes $C_\tau,\kappa_\tau>0$ con la siguiente propiedad. Para cada $k,u$ del volumen de 102 consideremos una condición medible $E(k,u)$ que no cambia al reemplazar los relojes en
$$
        |x-k|\le C_\tau h,\qquad u-C_\tau h\le t\le u.
$$
Puede depender de los relojes anteriores, en particular de los gradientes de equilibrio antes de esa caja, del resto de los relojes y de datos deterministas. Admitimos aleatoriedad auxiliar independiente. Sea $E_*$ un suceso ordinario que se verifica si, para algún $k,u$ del volumen, se tiene $E(k,u)$ y la separación de los dos mínimos de 097 §1 ocurre en la arista $(k,k+1)$ y a tiempo de $[u-h,u]$. Entonces, extendiendo la condición como se quiera fuera del volumen,
$$
 \int_{-\infty}^0\mathbb E\sum_k H_k(u)\mathbf1_{E(k,u)}\,du
   \le C_\tau n^{-\kappa_\tau}
            +C_\tau(1+h)^4 e^{\tau h}\mathbb P(E_*).
 \tag{752}
$$
La letra $H_k(u)$ tiene aquí el sentido de densidad de 102 §3. El exponente $\kappa_\tau$ puede ser pequeño. Si $\mathbb P(E_*)\le C n^{-\kappa}$ con $\kappa>0$ ya fijado, se elige $\tau C_0<\kappa/2$. Es importante que el evento ordinario conserve su cota al hacer esa elección.

## 2. Pruebas baratas a ambos lados del corte

Trabajamos en el recorte de 102 §5, sobre $J_k$ y (751), en la medida $du\,d\mathbb P$ con suma sobre $k$. Para cualquier $L\ge1$ fijo, el fallo de una prueba de los relojes de $[u-Lh,u+Lh]$ con probabilidad ordinaria $\le C e^{-c_0h}$ a $k,u$ fijos cuesta aquí $\le C'n^{-\kappa'}$ para algún $\kappa'>0$. Admitimos factores polinómicos en $h$, incluido el $C h^2$ de (751). Lo mismo vale para $B_i^*(u-l)>\epsilon h$ con $|i-k|,l\le Lh$, $l\ge0$, $\epsilon>0$ fijo y tolerancia espacial positiva tan pequeña como se quiera en la envolvente de 085 §5.

Para justificar la prueba de relojes movemos el corte a $u'=u+Lh<0$. Elegimos $z$ estrictamente entre $Q_k-P_k$ y $Q_j-P_j$, $j=k+1$. Las continuaciones óptimas del primer grupo desde $k$ y del segundo desde $j$ conservan sus clases estrictas. De fallar la desigualdad en una posición intermedia, la continuación alternativa desde ella ya la refutaría al inicio. Por eso las dos rutas no se encuentran, quedan ordenadas y a fecha $u'$ dan posiciones $k'<j'$ con la desigualdad estricta de (574). El déficit de cada oferta respecto de su propia lectura permanece $\le h$, pues la altura verdadera en la posición intermedia domina la del tramo usado.

Salvo coste $O(n^{-6})$ pedimos $|k'-k|,|j'-k|\le C_Lh$ y $|h_{k'}(u')-h_{j'}(u')|\le C_L'h$. Basta el cono (562) y luego (72) en esos sitios deterministas, con constantes suficientemente grandes para pagar el volumen de 102. En consecuencia $D_{k'}\le(1+C_L')h$ en (574) con $d=j'-k'$. Enumeramos las $O_L(h^2)$ posibilidades de los desplazamientos relativos a $k$. Para cada una integramos en $u'$ y sumamos en $k'$ descartando toda restricción de selección. La prueba está ahora en las últimas $2Lh$ unidades de pasado. Por (581), con las constantes ya cerradas en 086 y peso uno, el coste total de los fallos está acotado por
$$
       C_L h^2 w(C_L''h)^2 e^{-c_0 h/2}+O(n^{-6}).
$$
Como $\log w(C_L''h)=o(h)$, el resultado subsiste con factores polinómicos en $h$. Para la envolvente se aplica directamente (582) al corte original con $D_k\le h$, usando las pendientes auxiliares de 086 §9.1 con margen pequeño. En las aplicaciones basta $i=k$ y se puede consultar un radio arbitrario de orden $h$ disminuyendo ese margen. El argumento del corte desplazado evita asumir independencia entre la elección del contacto y las pruebas.

## 3. Una estimación para los dos perfiles futuros

Escribamos $c=v'(r)$. Dados $R_0\ge1$ y $0<\delta<1/100$ fijos, salvo el coste de §2 se tiene simultáneamente para $|x-k|\le R_0h$
$$
 \begin{aligned}
      |P_x-P_k-r(x-k)|&\le\delta h,\\
      |Q_x-Q_j-r(x-j)|&\le\delta h .
 \end{aligned}
 \tag{753}
$$
Esto asegura el acceso a cada familia. En premio compensado un tramo de duración $t$, desplazamiento $d$ y premio físico $Q_{\rm tr}$ vale $Q_{\rm tr}+rd-tv(r)$.

Por (551), la continuidad de $-g'$ y la dualidad, podemos fijar $\lambda>0$ tal que las velocidades a distancia a lo sumo $3\lambda$ de $c$ queden en un compacto interior y allí $|g'(y)+r|\le\delta/(10(R_0+1))$. Todo esto es uniforme en el compacto de pendientes. Para $t=Lh$ y $L$ fijo grande, con fallo exponencial en $h$, todo tramo desde la ventana con $|d-ct|\ge\lambda t$ tiene premio compensado $\le-\epsilon t$ para algún $\epsilon>0$ uniforme. En efecto elegimos un precio $r\pm b$ con el signo de $d-ct$ y $b>0$ tan pequeño que
$$
        v(r\pm b)-v(r)\mp bc\le b\lambda/4.
$$
Usamos (564) a esos precios con tolerancia $b\lambda t/4$ para cada destino del cono de radio $Ct$, acotando el alcance por (562), y tomamos $\epsilon=b\lambda/2$. Elegimos $L$ para que $\epsilon L>20$ y $(R_0+1)/L<\lambda$.

Por §2 el perfil compensado $h_x(u)+rx$ está a distancia $\le\delta h/10$ de su valor en $k$ en radio $3Ct$, con $C$ fijo grande. En todo destino $y$ del cono a $u+t$ la altura compensada verdadera es por lo menos $h_k(u)+rk+tv(r)-2h$. Para verlo se parte del entero más próximo a $y-ct$ y se usa (10) con tolerancia $h$, redondeo con error acotado y el control del perfil. Así toda ruta desde la ventana con déficit $\le2h$ respecto de su lectura de grupo debe tener $|d-ct|<\lambda t$ en el tramo inicial. De lo contrario reemplazar ese tramo por la altura verdadera en $y$ mejora en más que el déficit.

Para $P$, usemos desde $k$ la continuación de déficit $\le h$ y retengamos lo que hace después de $u+t$. Para el mismo $y$ los núcleos iniciales desde $x$ y $k$, compensados, difieren en a lo sumo $\delta h/2$ por (10) con tolerancia $\delta h/10$ y la cota de $|g'+r|$. Esto da el piso para $P_x-rx$. Si falla el techo, la oferta de $x$ tiene también déficit $\le2h$ por el control del perfil y (751). La misma comparación desde su propio $y$ da la contradicción. Para $Q$ se toma $j$ por referencia. Todas las pruebas sobre los núcleos de duración $t$ se hacen para los pares deterministas en los radios indicados. Las uniones cuestan polinomios en $h$, y los fallos exponenciales, incluso con constantes dependientes de $R_0,\delta$, se cobran por §2.


## 4. Una caja con un máximo alto

Vamos a rehacer relojes antes de $u$. Reservamos la duración final $\delta h$ para un ajuste en cuatro columnas, donde $\delta$ se fijará en función de $\tau$ y del compacto, con independencia de los parámetros del resto de la caja. Antes tomamos $t=K_0h$ y escribimos $w_0=u-\delta h$, $v_0=w_0-t$.

**Exceso a bajo coste.** En relojes independientes de $[v_0,w_0]$ hay con probabilidad $\ge e^{-\tau h/4}$ un camino terminado en cero, con origen libre, confinado en radio $C_1t$ y con premio compensado $\ge5h$. Para probarlo usemos (640) con $A=D=1$ y probabilidad $p>0$. Fijemos una duración $s$ grande. Entre extremos de desplazamiento entero más próximo a $cs$ la ganancia compensada por bloque es al menos $b=d s^{1/4}$ con probabilidad $\ge p$, por (654). Aumentamos $s$ para tener $7|\log p|/b<\tau/8$ y ponemos $K_0=7s/b$ aumentando previamente $s$ para que $K_0\ge1$. En $\lfloor t/s\rfloor$ bloques concatenamos esas conexiones con extremos deterministas, trasladándolas para llegar a cero y esperando el tiempo sobrante. Se gana al menos $7h-b-s\sup_K v\ge5h$ para $n$ grande con probabilidad $\ge e^{-\tau h/8}$. Descontamos las listas que salen del radio $C_1t$ por (562) con $C_1$ grande. La prueba de exceso confinado sólo usa los relojes de ese radio. Así no se requieren cotas de tasa de desvío a niveles que tienden a cero.

**Opciones deterministas.** En esos mismos relojes auxiliares tomamos el rectángulo $[-Dt,Dt]\times[v_0,w_0]$, con filas enteras, $A_0>C_1+10$ grande y $D>30 A_0$. Sea $M_*$ el máximo del premio compensado entre caminos de duración completa confinados en el rectángulo, con ambos extremos libres. El exceso asegura $M_*\ge5h$. Para cada posible destino entero $y$ del rectángulo existe la opción de trasladar los relojes auxiliares por $k-y$ y reemplazar los originales únicamente allí. El número de opciones es $\le C_\tau h$.

Hay que controlar los recorridos que mezclan relojes nuevos y viejos. Para cada opción determinista ensayamos el ambiente combinado en la banda a distancia $\le8A_0t$ de cada borde espacial a uno y otro lado. En esa banda pedimos lo siguiente.

* Que no exista, desde un sitio de la banda a distancia $\le6A_0t$ del borde, prefijo de lista hacia adelante o atrás de largo $\lfloor A_0t\rfloor+1$ **contenido** en la banda mayor.
* Que toda ruta de duración completa contenida en la banda mayor tenga premio compensado $\le\delta h$.

Cada ensayo lee sólo la banda mayor. Para salir a partir de la menor harían falta más saltos que la cota de largo. Una ruta que toca el borde en cualquier fecha queda en la banda mayor por las dos cotas de largo, aplicándolas a ambos lados del toque y prolongando por espera. Se incluye el margen de una columna para un salto entre los dos lados. Se obtiene así el techo para la duración completa de dicha ruta.

A opción fija el ambiente combinado es Poisson ordinario. Por (562), (564) y unión sobre los sitios de las bandas, el fallo cuesta en esa ley $\le C e^{-c_0 h}$. Por Markov, la probabilidad de fallo en el relleno dada la realización vieja es $\le e^{-c_0h/3}$ salvo un evento de ésta de coste exponencial en $h$. Esta última prueba sólo usa los relojes viejos de ese intervalo y se paga por §2 para todas las opciones. Fijado un ambiente viejo satisfactorio, se ensayan a la vez todas las opciones con los mismos relojes auxiliares. En coordenadas auxiliares sólo se consultan las dos bandas de borde, disjuntas del centro $[-C_1t,C_1t]$. El fallo conjunto cuesta $\le C_\tau h e^{-c_0 h/3}$ incluso al imponer el exceso central por independencia. No se pide independencia entre opciones.

En éxito elegimos el menor destino $y_*$ que realiza $M_*$ y la opción $k-y_*$. Se dispone entonces de un camino confinado que termina en $k$ con valor $M_*$. Los que atraviesan un borde tienen valor $\le\delta h$ por las pruebas mixtas. Esta elección sólo se usará para probar existencia de una opción exitosa.

**Vuelta a las alturas.** En la realización vieja pedimos largo $\le A_0 t$ en la duración $t$ para listas desde y hacia el radio $10Dt$ de $k$, y techo de premio compensado $\delta h$ para todas las conexiones viejas de duración completa hacia ese radio. Pedimos también que el perfil $h_x(v_0)+rx$ difiera de $h_k(v_0)+rk$ en a lo sumo $\delta h$ en radio $20Dt$. Estas tres condiciones se pagan por §2. Sea
$$
          C_*=h_k(v_0)+rk+t v(r)+M_*.
$$
Para la opción elegida en la realización nueva se tiene
$$
    h'_k(w_0)+rk\ge C_*-\delta h,\qquad
    h'_x(w_0)+rx\le C_*+\delta h\quad(|x-k|\le 8Dt).
 \tag{754}
$$
El piso usa el camino confinado. Para el techo se distinguen las rutas confinadas, las que tocan un borde y las que sólo usan el exterior. Las primeras se controlan por $M_*$ sin límite adicional de largo, las restantes por los techos de banda o los viejos. Todos los orígenes necesarios quedan dentro del radio de control del perfil.


## 5. Elección exacta de los dos ganadores

En las últimas $\delta h$ unidades se reemplazan sólo los relojes de $k-1,k,j,j+1$. Exigimos en el ambiente viejo largo de las listas $\le C_2\delta h$ desde y hacia el radio $8Dt$, con $C_2$ absoluto grande, por §2. Tomamos $A_0>C_2+10$ desde el principio. Toda influencia a fecha $u$ queda en radio $4Dt$ de $k$. El rectángulo trasladado está en radio $2Dt$. Si una ruta sale de él antes de $w_0$, su tramo restante hasta $w_0$ está en el alcance de la prueba mixta desde el borde. Para una ruta que usaba un reloj viejo suprimido sirve la cota de largo vieja, admitiendo esperas hasta el instante del uso. En el intervalo final se usa la cota vieja desde la última utilización de las cuatro columnas o desde la posición de entrada en ese intervalo. El argumento cubre la aparición y la pérdida de caminos.

El techo viejo y el último largo dan en la realización original
$$
    \max(h_k(u)+rk,h_j(u)+rj)\le C_*-5h+C_3\delta h .
$$
En la nueva realización imponemos silencio en $k-1,j+1$ durante el ajuste. Toda otra fila del radio afectado, aparte de $k,j$, tiene a $u$ altura compensada $\le C_*+C_3\delta h$ por (754). Ninguna mejora de las dos filas centrales puede atravesar los silencios. En ambos cálculos $C_3$ depende sólo de $C_2$ y del compacto, pues cada marca del último tramo aporta a lo sumo $1+\sup_K|r|$ antes de descontar tiempo.

Usemos (753) con $R_0=8DK_0$. El entero $D_*=P_j-P_k$ satisface
$$
      P_j-P_k\le D_*<Q_j-Q_k,\qquad |D_*|\le C_4\delta h,
$$
por $J_k$ y (753) para $n$ grande. Nos basta que las alturas finales compensadas en $k,j$ superen $C_*+(C_3+5)\delta h$ y que $h'_k(u)-h'_j(u)=D_*$ sin compensar. En el radio afectado las dos vencen a las demás por (753), y entre ellas el empate para el primer grupo favorece a $k$ mientras el segundo prefiere estrictamente a $j$. Fuera del radio se conserva el perfil original y basta comparar la mejor oferta vieja con la de referencia por (751) y la ganancia de $5h$.

Con relojes frescos de las cuatro columnas dividimos el tiempo de ajuste en cuatro partes iguales. Sólo admitimos las marcas que se indican.

* En la primera parte, $\lceil C_5\delta h\rceil$ marcas en $k$. Por (754) la altura de $k$ supera la de las dos vecinas y el umbral requerido con margen para $|r|+2$, tomando $C_5$ grande según $C_3,C_4,K$.
* En la segunda, una marca en $j$, que elige estrictamente a $k$ como predecesor y copia su altura.
* Si $D_*\ge0$, silencio en la tercera. Si $D_*<0$, dos marcas en $j$ en su primera mitad y una en $k$ en la segunda. Esta última copia estrictamente desde $j$, pues la ventaja era dos. Las dos columnas quedan otra vez a igual altura.
* En la última parte, $|D_*|$ marcas en $k$ si $D_*\ge0$ y en $j$ si $D_*<0$. Son permanencias de premio uno en la columna activa.

La separación efectiva ocurre al copiar en la segunda parte si $D_*\ge0$, y al copiar en la tercera si $D_*<0$. En cada caso las dos rutas tienen un predecesor común y no vuelven a coincidir, por la elección mínima consistente a todos los cortes. Los silencios de las dos columnas vecinas impiden que una oferta exterior altere la copia.


Por la fórmula de Poisson la probabilidad de la palabra es $\ge e^{-C_6\delta h}$ con $C_6$ independiente de $K_0,\delta$. En efecto cada cuenta exigida es a lo sumo un múltiplo fijo de la duración de su subintervalo para $n$ grande, y el número de subintervalos y columnas está acotado. Elegimos $\delta$ con $C_6\delta<\tau/4$ antes de elegir $s,K_0,A_0,D$ y finalmente $R_0,L$ y los márgenes de §2. Así, fuera de excepciones viejas de coste de potencia, la suma sobre opciones de las probabilidades de éxito condicionales es $\ge e^{-\tau h}$. Se usó que el exceso central y las pruebas de banda tienen probabilidad conjunta $\ge\tfrac12e^{-\tau h/4}$, y que la palabra final utiliza un intervalo independiente.

## 6. Coste de las imágenes

En la realización original se acota $H_k(u)$ por $C h^2$ en el recorte, pagando sus excepciones y las de §2. Multiplicamos el indicador restante por $e^{\tau h}$ y por la suma de probabilidades recién obtenida. Para cada opción determinista la condición $E(k,u)$ se conserva en la imagen. Tras quitar las demás restricciones viejas, la ley de esa imagen es la ordinaria porque sólo se usaron reemplazos en regiones prefijadas. En ella retenemos $E_*$ y la existencia de la separación en la arista y el intervalo indicados. El número de opciones está acotado por $C_\tau h$.

Por Tonelli podemos hacer el último conteo para una sola muestra ordinaria. Su separación es única y permite una arista y un conjunto de valores de $u$ de longitud a lo sumo $h$. Esto prueba (752). La demostración evita atribuir al ambiente de la opción elegida por $y_*$ la ley ordinaria. Tampoco transfiere por sí sola la probabilidad de un fallo en un ensayo que lea el interior reemplazado.

