# 146 · Coste exacto en el exponente de la cola izquierda

15 de diciembre de 2026, versión 1. BD clásico bilateral de tasa uno en la recta, ley ordinaria de los relojes independientes, sin renovar los procesos en retornos. Elaboramos la prueba de prueba_kpz/fuentes/cola_kpz.md v1, (L1)–(L5), con su dictamen en prueba_kpz/controles/cola_kpz.md, y la combinamos con 141 v1. Usamos 001 v2 §1, 002 v2 §4, 109 v1 §§2–3, 124 v1 §§1–4, 142 v1 §1 para el techo promediado y para los pisos 140–141 v1. Es un control de los niveles en escala de fluctuación con constantes uniformes. No usamos la identificación del paisaje.

## 1. De una consulta a una ventana de cuatro coordenadas

Sea $q$ en un compacto interior de precios, $\chi=v'(q)$, $\xi(i,s)=i-\chi s$ y
$$
       Z^*_{s,t}(i,j)=H_{s,t}(i,j)+q(j-i)-(t-s)v(q).
$$
Conservamos $-\infty$ sin acceso. Para $A\ge1$, $0<\delta<1$ fijos y un ancla determinista $a$ consideremos la ventana $\mathcal W$ de extremos
$$
        0\le s<t\le T,\quad t-s\ge\delta T,\quad
             |\xi(i,s)-a|,|\xi(j,t)-a|\le A T^{2/3}.
$$
Para $T$ grande, $1\le z\le\epsilon T^{2/3}$ con $\epsilon>0$ suficientemente pequeño y $d=zT^{1/3}$,
$$
 \begin{aligned}
     E&=\min(z^3,d),\\
     e^{-C E}&\le\mathbb P\{\inf_{\mathcal W}Z^*_{s,t}(i,j)\le-d\}
                              \le C e^{-c E}.
 \end{aligned}
 \tag{1065}
$$
La estimación es simultánea en la ventana para cada precio y ancla, con constantes uniformes. El suceso incluye que falte una conexión. El piso sigue de (1023) aplicado a la semilla de duración completa entre los enteros más próximos a la línea central en ambos extremos, pues el núcleo con piso domina al genuino. El ínfimo de (1065) pregunta por el peor premio. Exigir el déficit para todas las consultas será otra cuestión.

## 2. Una pieza con confinamiento

Para $|y-x-\chi s|\le A_0 s^{2/3}$, sea $D_s=(s v(q)-q(y-x)-H^+_{0,s}(x,y))^+$. Por (908), para $w\ge0$ y $s$ grande,
$$
       \mathbb P(D_s>w)\le C e^{-c w^{3/2}/\sqrt s},\qquad
        \mathbb E e^{D_s/b}\le\exp\{C(1+s/b^3)\}\quad(b>0).
 \tag{1066}
$$
Se toma el parámetro de (908) proporcional a $w^{3/2}/\sqrt s$, ajustando el prefactor para niveles acotados. Desde $w=d_0s$ con $d_0$ fijo pequeño hasta el techo determinista $C_{A_0}s$ basta la cota en $d_0s$ reduciendo el exponente. Se integra para obtener un momento exponencial uniforme de $D_s^{3/2}/\sqrt s$, y se usa $w/b\le(c/2)w^{3/2}/\sqrt s+C s/b^3$.

Sea $\widetilde H$ el máximo restringido al tubo de radio $s^{2/3}$ alrededor de la cuerda que une las puntas, incluyendo ambas caras de los saltos, y $\widetilde D_s$ el mismo defecto con $\widetilde H^+$ en lugar del núcleo con piso. Afirmamos que
$$
         \mathbb P(\widetilde H=-\infty)\le C e^{-c_0 s^{2/3}},
            \qquad\mathbb E e^{c_0\widetilde D_s/s^{1/3}}\le C .
 \tag{1067}
$$
Para $z_0\le z'\le s^{2/3}$ dividimos en $r=\lceil\sqrt{z'}\rceil$ partes de duración $u=s/r$ con posiciones enteras intermedias más próximas a la cuerda. Cada desplazamiento difiere de $\chi u$ en $\le A_0s^{2/3}/r+1\le(A_0+1)u^{2/3}$. Aplicamos (908)–(909) en cada pieza con parámetro $\alpha z'$, admisible si $\alpha$ es fijo pequeño y $z_0$ fijo grande, pues $z'r\le2s$.

Salvo fallo de probabilidad $\le Cr e^{-c\alpha z'}$ hay acceso y óptimas en todas las piezas con diámetro en $\xi$ a lo sumo
$$
             C u^{2/3}(\alpha z')^{1/3}\le C\alpha^{1/3}s^{2/3}.
$$
Para $\alpha$ pequeño esta cota más el movimiento de la cuerda en $\xi$, $\le A_0s^{2/3}/r$, y el error de redondeo caben en el tubo tomando $z_0$ grande. El déficit total se acota por $C r u^{1/3}(\alpha z')^{2/3}\le C's^{1/3}z'$. Tomamos $z'=s^{2/3}$ para la falta de acceso y aumentamos $C'$ para cubrir también el máximo determinista del defecto con piso al integrar la cola. Esto prueba (1067) para una variable que sólo usa las marcas en el tubo.

## 3. Una conexión y sus dos extremos

Sea $|y-x-\chi T|\le A_0 T^{2/3}$. Para un entero $m\ge1$, $b=(T/m)^{1/3}\ge b_0$ y $M=mb$ probaremos
$$
         \mathbb P\{Z^*_{0,T}(x,y)<-C_0 M\}
                           \le C\exp\{-c\min(m^2,M)\}.
 \tag{1068}
$$
Reservamos al inicio y al final tiempos de largo $\tau=K M$ cada uno. Las posiciones de los canales que construiremos en $[\tau,T-\tau]$ quedarán en sus fechas extremas a distancia $\le500 M$ de la recta $p(t)=x+(y-x)t/T$. Fijamos $K$ grande según el margen de $\chi$ y luego $b_0$ para que $\tau/T=K/b^2\le1/8$. La velocidad de cada empalme con una de las puntas $x,y$ queda en un compacto interior por $|(y-x)/T-\chi|\le A_0T^{-1/3}$ y la corrección $\le500/K$. Los alcances de Poisson dan acceso en todos los empalmes salvo fallo de probabilidad $\le C m e^{-c\tau}\le C e^{-c'M}$, pues habrá a lo sumo $m$ canales. En acceso el premio físico no negativo permite pagar $C_K M$ en cada extremo. Los empalmes pueden ser dependientes.


## 4. Abrir canales cuando $m\le b^3$

En la primera mitad del intervalo interior tomemos
$$
         a_j=2^{-j}(T-2\tau)/2,\qquad
         s_j=a_j/m,\qquad w_j=s_j^{2/3},\qquad j\ge0 .
$$
Sea $J$ el mayor índice con $s_J\ge b^{3/2}$, que es $\ge1$ al tomar $b_0$ grande pues $s_0\asymp b^3$. Así $b\le w_J<2^{2/3} b$. Sea $\omega$ continua con valores $w_j$ en $\tau+a_j$ para $0\le j\le J$, lineal a trozos entre esas fechas y constante $w_J$ en $[\tau,\tau+a_J]$. Reflejamos en $T/2$ para la otra mitad. Tomamos $m$ canales con centros
$$
                      p(t)+8i\,\omega(t),\qquad 1\le i\le m.
$$
Los extremos redondeados satisfacen la cota de §3 por $8m w_J+1\le500 M$.

En cada capa $[\tau+a_j,\tau+a_{j-1}]$, $1\le j\le J$, usamos $m$ piezas de duración $s_j$ y en la capa constante $m$ de duración $s_J$. Se refleja la partición en el otro lado. En cada canal fijamos de antemano las posiciones enteras más próximas al centro en los cortes y tomamos los tubos de (1067) entre ellas. Cada desplazamiento difiere de $\chi s_j$ en a lo sumo
$$
         A_0T^{-1/3}s_j+8i(w_{j-1}-w_j)/m+1
                                                \le (A_0+10)w_j .
$$
En la capa constante se omite el segundo sumando. Los centros distan al menos $8w_j$, el redondeo los cambia a lo sumo en uno y el radio de cada tubo es $w_j$. Así las marcas de canales distintos son independientes. Las piezas de un canal también son independientes por la partición temporal. La regla de llegada usa sólo las marcas dentro del tubo cuando se restringen las rutas a él.

En cada canal el fallo de algún acceso restringido tiene probabilidad $\le C m\sum_{j=1}^J e^{-c w_j}\le C'm e^{-c'b}$ por la progresión geométrica desde $w_J$, contando también las capas constantes. Para los defectos con piso,
$$
              \log\mathbb E\exp\left(\frac{c_0}{b}\sum\widetilde D\right)
                    \le C m\sum_{j=1}^J s_j^{1/3}/b\le C'm .
$$
Basta (1067) y Jensen con potencia $s_j^{1/3}/b\le 2^{-j/3}$. Por Markov, superar un múltiplo grande de $M$ cuesta probabilidad $\le e^{-c m}$. En acceso en todas las piezas basta concatenar. Por $m\le b^3$ el fallo en cada canal tiene probabilidad $\le C e^{-c\min(m,b)}$. Para $m,b$ grandes la independencia da un fallo conjunto de probabilidad $\le e^{-c' m\min(m,b)}$. Para $m$ acotado basta aumentar la constante a la derecha de (1068). Al sumar el fallo de los empalmes de §3 se obtiene (1068) en este rango.

## 5. Canales paralelos cuando $m\ge b^3$

En este rango las faltas de acceso de las piezas cortas ya no se pueden pagar con la misma unión. Usamos $\lfloor b\rfloor$ canales de centros $p(t)+200 i m$, $1\le i\le\lfloor b\rfloor$, dentro de los márgenes de §3. Dividimos $[\tau,T-\tau]$ en $n=\lceil(T-2\tau)/m\rceil$ piezas iguales de duración $s$. Se tiene $m/2\le s\le m$ y $n\le2 b^3\le2m$. Las posiciones redondeadas en cada corte tienen desplazamientos entre cortes a distancia $\le(A_0+1)s^{2/3}$ de $\chi s$.

Restringimos cada pieza a la banda de radio $50m$ alrededor de su línea. Salvo probabilidad $\le Ce^{-cm}$ hay acceso y el cono entero de listas desde la partida prescrita queda en la banda, pues la probabilidad de más de $20s$ marcas sucesivas es exponencialmente pequeña y la línea se mueve a lo sumo $s$. Para el acceso se usa el margen interior.

Por tanto el defecto local con piso $D_s^{\rm loc}$ coincide con el de (1066) salvo en ese fallo. Como ambos están acotados por $Cs$, aumentando $b_0$,
$$
      \mathbb E e^{D_s^{\rm loc}/b}
                \le \exp\{C(1+s/b^3)\}+C e^{-cm+C s/b}
                \le \exp\{C'(1+s/b^3)\}.
$$
No se condiciona en la igualdad de los dos defectos. Las piezas son independientes en el tiempo. El logaritmo del momento de la suma a parámetro $1/b$ es $\le C'(n+T/b^3)\le C''m$. Superar un múltiplo grande de $M$ cuesta entonces probabilidad $\le e^{-cm}$, y el fallo de acceso en el canal tiene probabilidad $\le C n e^{-c m}$. Las bandas son disjuntas y $\lfloor b\rfloor\ge b/2$. Resulta un fallo conjunto de probabilidad $\le e^{-c' mb}$, que prueba (1068) al reponer los dos empalmes.

## 6. Recuperar la ventana

Para una pareja fija tomamos $m=\lfloor(z/(2C_0))^{3/2}\rfloor$. Cuando $z$ supera una constante y $\epsilon$ es suficientemente pequeño en el rango indicado, $m\ge1$, $b\ge b_0$, $C_0 M\le d/2$, $m^2\asymp z^3$ y $M\asymp d$. Por (1068) se tiene el techo de (1065) para la pareja. A nivel acotado se ajusta el prefactor.

Para la simultaneidad fijamos $0<\eta<\delta/32$ y usamos
$$
          h=\eta\max(T/z^3,d),\qquad
          E=\min(d^3/T,d)\asymp_\eta \min(h,d^{3/2}/\sqrt h).
$$
En efecto si $d\le\sqrt T$, entonces $T/z^3=T^2/d^3\ge d$ y $d^{3/2}/\sqrt h=E/\sqrt\eta$. En el otro caso $h=\eta d$. Tenemos $\eta\sqrt T\le h\le\delta T/32$ y $T/h\le z^3/\eta$.

Tomamos una malla temporal de paso $h$ y transversal de paso $h^{2/3}$ en la ventana ampliada en dos pasos, redondeando a la fila más próxima. Para cada consulta tomamos dos puntas interiores de malla en $[s+h,s+2h]$ y $[t-2h,t-h]$ a distancia transversal $\le h^{2/3}+1$ de las puntas exteriores respectivas. La duración intermedia es $\ge\delta T/2$. El número de parejas de malla a considerar es polinómico en $1+T/h$ y por tanto en $z$. Reducimos $\epsilon$ según $\delta$ para que $d/3$ esté en el rango de la cota a puntas fijas en duración intermedia, trabajando con $z$ suficientemente grande. La ventana tiene radio acotado en unidades de esa duración, y el exponente correspondiente es comparable a $E$. El coste de pedir todos los premios intermedios $\ge-d/3$ en probabilidad de fallo es $\le C e^{-c E}$, ya que $E\ge z$ absorbe el polinomio.

En cada punta de malla aplicamos (908) en un intervalo determinista de largo $2h$ hacia atrás o hacia delante, separación mínima $h$ y radio transversal $O(h^{2/3})$. Se permite extender la ley fuera de la losa para la estimación marginal. El parámetro de (908) se toma $\lambda\min(h,d^{3/2}/\sqrt h)$ con $\lambda>0$ pequeño para quedar en el rango y pagar $\le d/4$ por enlace. A $z$ grande el nivel es al menos uno. Por otra unión el fallo tiene probabilidad $\le C e^{-c E}$. Basta concatenar en los cortes de malla. La pérdida total es $\le d/3+2d/4<d$, con margen incluso para un ínfimo no alcanzado. Esto demuestra (1065), sin tratar como independientes los enlaces entre consultas.

## 7. Lecturas y centros

Para las lecturas puntuales $Y$ de 141 §3 y los mismos niveles, fuera de un conjunto de entradas de probabilidad $\le\gamma$ fijado para todos los niveles, se tiene
$$
       e^{-C E}\le\mathbb P\{Y-Tv(q)\le-d\mid\mathcal G\}
                                             \le C e^{-c E}.
 \tag{1069}
$$

En efecto el piso es (1023). Para el techo se usa la única oferta desde el ancla determinista o desde la partida de la semilla. Al condicionar en cualquier entrada independiente el ambiente futuro conserva su ley y no hay excepción de entradas para ese techo. En la semilla con piso o en la recta la ley de la entrada es trivial.

También a la derecha, con la excepción de entrada de 141 §3 si es necesaria,
$$
       e^{-C z^{3/2}}\le\mathbb P\{Y-Tv(q)\ge d\mid\mathcal G\}
                                             \le C e^{-c z^{3/2}} .
 \tag{1070}
$$
El piso es de nuevo (1023), el techo para la semilla se obtiene de (908) en acceso y $q(y-x)<Tv(q)$ sin acceso por el margen de $g(\chi)>0$. Para las demás entradas el argumento de (983) da, fuera de la excepción,
$$
           |S_i|\le C_\gamma T^{1/3}+T^{-1/3}|i-l_0|
                                             \quad(i\in\mathbb Z)
$$
con $S_i$ de 141 §3. En (907), con la ventana centrada en la llegada y nivel $\lambda z^{3/2}$ para $\lambda>0$ fijo pequeño, se paga $\le d/4$ y se descuenta al menos
$$
                c'\lambda^{1/3}\sqrt z\, T^{-1/3} (|i-l_0|-1)
$$
del premio de cualquier ruta nacida en $i$. Esto absorbe el término variable de la entrada para $z$ grande y el fijo cabe en $d/2$. El fallo cuesta $\le C e^{-c z^{3/2}}$ y se ajusta el prefactor para $z$ acotado. Se puede combinar con (1069) tomando excepciones de tamaño $\gamma/2$.

Para promediar en el tránsito estacionario la excepción fija basta para los pisos y el techo izquierdo es uniforme. Para el techo derecho hay que controlar también las entradas excepcionales. Por (1024), salvo fallo $\le C e^{-c z^{3/2}}$, en cada radio $2^j\sqrt z\,T^{2/3}$, $j\ge0$, se tiene
$$
                  |S_i|\le \eta 2^j z T^{1/3}
$$
con $\eta>0$ fijo pequeño. En efecto el exponente en cada radio es al menos $c_\eta 2^j z^{3/2}$ porque $\sqrt z\le T^{1/3}$. El primer radio cuesta a lo sumo $d/4$ y en las coronas siguientes se absorbe el error por el descuento de (907) eligiendo $\eta$ pequeño después de $\lambda$. Así, para las lecturas del plano, afín, semilla y tránsito estacionario, se tienen ambos órdenes de cola también después de promediar las entradas. El coste de cambiar $Tv(q)$ por la media es $O(T^{1/3})$ por (796), de modo que los órdenes se conservan para $z$ superior a una constante reduciendo el extremo del rango si hace falta. No se identifican constantes asintóticas en los exponentes. El cambio de régimen en (1069) es en $z=T^{1/6}$ y la segunda construcción geométrica de §5 comienza después, en $m=b^3$.
