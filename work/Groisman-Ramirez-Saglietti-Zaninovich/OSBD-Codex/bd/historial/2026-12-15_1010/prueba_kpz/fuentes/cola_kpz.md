# Cola izquierda de la semilla y de la recta por canales disjuntos

2026-12-15 06:57:05 -0300, Santiago de Chile. Propuesta v1 para revisión adversarial. Modelo bilateral clásico de deposición balística con adhesión lateral en la recta, bajo la ley ordinaria de los relojes de Poisson independientes de tasa uno. Al volver a una columna se emplea el mismo reloj. No se usa la identificación del paisaje.

Insumos del 15 de diciembre. Para las listas, la corrección afín, el alcance, el cono y la dualidad uso [01](../capitulos/01_relojes.md) §§1–3, huella `b51f213a0d4a`. Las unidades y los momentos de la altura son (795)–(796) de [109](../../avances/109_exponentes.md) v1 §§2–3, `c70330127fcd`. Para las piezas sólo uso (908)–(909) de [124](../../avances/124_ventanas.md) v1 §§1–4, `64e3dc656e44`, que se apoyan en los primeros cuatro apartados de [091](../../avances/091_tramos.md) v1, `25cdf6a43ba7`. Se requiere la cola de una sola losa al exponente $3/2$ y el control transversal simultáneo a nivel de esa losa. El último apartado de este informe se refiere al alcance de la mejora.

## 1. Resultado

Sea $q$ en un compacto interior con margen, $\chi=c(q)=v'(q)$, $\xi(i,s)=i-\chi s$ y
$$
 Z^*_{s,t}(i,j)=H_{s,t}(i,j)+q(j-i)-(t-s)v(q)
$$
sin piso, conservando $-\infty$ en falta de acceso. En una losa de longitud $T$, para $A\ge1$, $0<\delta<1$ fijos y ancla determinista $a\in\mathbb R$, sea $\mathcal W$ la ventana de consultas
$$
       0\le s<t\le T,\quad t-s\ge\delta T,\quad
       |\xi(i,s)-a|,|\xi(j,t)-a|\le A T^{2/3}.
$$
Existen constantes $C,c_1,\epsilon>0$ tales que para $T$ grande y $1\le z\le\epsilon T^{2/3}$,
$$
 \boxed{\displaystyle
    \mathbb P\left\{\inf_{\mathcal W} Z^*_{s,t}(i,j)\le -zT^{1/3}\right\}
           \le C\exp\{-c_1\min(z^3,zT^{1/3})\}.} \tag{L1}
$$
En particular, para una pareja prefijada a distancia transversal $O(T^{2/3})$ vale la misma cota. Para leer la semilla con $H^+$ el suceso de déficit sólo se reduce. Toda evolución con entrada $f$ de valor finito en $i$ a la fecha inicial admite la oferta desde $i$ y por tanto
$$
 h_j(t)-f_i+q(j-i)-(t-s)v(q)\ge Z^*_{s,t}(i,j).
$$
La cota superior se transfiere a la recta recién iniciada, incluida la horizontal $q=0$, y a las lecturas reancladas de (796), incluso condicionalmente al dato inicial independiente en un corte prefijado. La uniformidad en $q$ significa una misma cota para cada precio, sin tomar el supremo aleatorio sobre los precios.

El núcleo del argumento es alcanzar a la vez dos exponentes. En términos de un entero $m$ y $b=(T/m)^{1/3}$, el objetivo de déficit será un múltiplo fijo de $M=mb$. El exponente buscado es $\min(m^2,mb)$. En el primer régimen usamos $m$ canales disjuntos que se abren desde las puntas, y en el segundo bastan $\lfloor b\rfloor$ canales paralelos. El cambio de construcción en $m=b^3$ es posterior al cambio de exponente en $m=b$.

## 2. Dos estimaciones para una sola pieza

Dados duración $s$, partida $x$ y llegada $y$ con $|y-x-\chi s|\le A_0 s^{2/3}$, escribamos
$$
             D_s=(sv(q)-q(y-x)-H^+_{0,s}(x,y))^+ .
$$
Por (908) para todo $w\ge0$ y $s$ suficientemente grande,
$$
 \mathbb P\{D_s>w\}\le C e^{-c_2 w^{3/2}/\sqrt s},
 \qquad
 \mathbb E e^{D_s/b}\le \exp\{C(1+s/b^3)\},\quad b>0 .
 \tag{L2}
$$
En efecto, hasta $w=d_0s$ con $d_0>0$ pequeño basta (908) a nivel proporcional a $w^{3/2}/\sqrt s$, usando probabilidad uno en niveles acotados. Desde $d_0s$ hasta el techo determinista $C_{A_0}s$ se usa la cota en $d_0s$ reduciendo el coeficiente del exponente. La primera desigualdad da un momento exponencial uniforme de $D_s^{3/2}/\sqrt s$ con parámetro $c_2/2$. La segunda se sigue de
$$
           w/b\le (c_2/2)w^{3/2}/\sqrt s+C s/b^3.
$$

Sea $\widetilde H$ el premio máximo restringido al tubo determinista
$$
       |X(r)-x-(y-x)r/s|\le s^{2/3},\qquad 0\le r\le s,
$$
incluyendo las dos caras de cada salto. Se conserva $-\infty$ sin acceso restringido y se usa el piso sólo en el defecto $\widetilde D_s$ definido como $D_s$ con $\widetilde H^+$ en lugar de $H^+$. Para constantes según $A_0$ y el compacto,
$$
 \mathbb P\{\widetilde H=-\infty\}\le C e^{-c_3 s^{2/3}},
 \qquad
           \mathbb E e^{c_3\widetilde D_s/s^{1/3}}\le C .
 \tag{L3}
$$

Para probarlo, fijemos $z_0\le z\le s^{2/3}$ y dividamos en $r=\lceil\sqrt z\rceil$ subintervalos de duración $u=s/r$ con posiciones intermedias enteras más próximas a la cuerda. Cada desplazamiento difiere de $\chi u$ en $\le A_0 s^{2/3}/r+1\le(A_0+1)u^{2/3}$. En cada pieza aplicamos (908)–(909) con parámetro $\alpha z$, $\alpha>0$ fijo pequeño. Es admisible porque $zr\le 2s$ y elegimos $z_0$ grande después de $\alpha$. Con fallo total $\le Cr e^{-c_4\alpha z}$ hay en todas acceso y sendas óptimas de diámetro transversal en $\xi$ a lo sumo
$$
           C u^{2/3}(\alpha z)^{1/3}\le C\alpha^{1/3}s^{2/3}.
$$
Elegimos $\alpha$ para que el último coeficiente sea $\le1/4$. Desde la fila redondeada inicial de cada pieza, el movimiento restante de la cuerda en $\xi$ cuesta $\le A_0 s^{2/3}/r$. Con $z_0$ grande la suma de ambos errores y el redondeo cabe en el tubo. El déficit total se acota por
$$
           C r u^{1/3}(\alpha z)^{2/3}\le C' s^{1/3} z
$$
por aditividad de la corrección. Así obtenemos un fallo $\le C e^{-c_5z}$ para acceso y ese nivel. Tomar $z=s^{2/3}$ da la primera cota de (L3). Para la segunda se integra hasta allí aumentando $C'$ para cubrir el máximo determinista de $\widetilde D_s$ con piso. La prueba estima una variable que sólo depende de las marcas del tubo, aunque sus comparadores usen todos los relojes.

## 3. Dos puntas fijas y reservas de acceso

Sea $|y-x-\chi T|\le A_0T^{2/3}$ y $p(t)=x+(y-x)t/T$. Para enteros $m\ge1$ y $b=(T/m)^{1/3}\ge b_0$, $M=mb$, probaremos
$$
  \mathbb P\{Z^*_{0,T}(x,y)<-C_0 M\}
                \le C e^{-c_6\min(m^2,M)}. \tag{L4}
$$
Todos los cortes y las posiciones de empalme serán deterministas, redondeando siempre al entero más próximo con la misma convención.

Reservamos al inicio y al final tiempos de longitud $\tau=K M$ cada uno. Las puntas interiores de los canales estarán a distancia $\le K_0 M$ de $p(\tau)$ y $p(T-\tau)$ respectivamente, para una constante $K_0$ fijada en las construcciones de abajo, independiente de $K$. Elegimos $K$ grande según $K_0$ y el margen de $\chi$, y después $b_0$ grande para asegurar $\tau/T=K/b^2\le1/8$. La velocidad de cada empalme de una punta exterior con la correspondiente punta de canal pertenece a un compacto de $(-1,1)$, pues
$$
            |(y-x)/T-\chi|\le A_0 T^{-1/3}
$$
y la corrección de velocidad adicional es $\le K_0/K$. El alcance de Poisson da acceso simultáneo salvo fallo de probabilidad $\le C m e^{-c\tau}\le C e^{-c' M}$, ya que habrá a lo sumo $m$ canales. En acceso el premio físico no negativo basta para que cada empalme cueste $\le C_K M$ respecto de la tangente. No se necesita independencia entre esos empalmes. Queda encontrar al menos un buen canal en $[\tau,T-\tau]$. En las dos construcciones el número $K_0$ se elige, por ejemplo, como $500$.

## 4. Canales que se abren para $m\le b^3$

En la primera mitad del intervalo interior pongamos
$$
       a_j=2^{-j}(T-2\tau)/2,\qquad
       s_j=a_j/m,\qquad w_j=s_j^{2/3},\qquad j\ge0 .
$$
Sea $J$ el mayor índice con $s_J\ge b^{3/2}$. Existe y es $\ge1$ para $b_0$ grande, pues $s_0\asymp b^3$. Así $b\le w_J<2^{2/3}b$. Definimos una función continua $\omega$ en el intervalo interior. Vale $w_j$ en $\tau+a_j$ para $0\le j\le J$, se interpola linealmente entre estas fechas, es constante $w_J$ desde $\tau$ hasta $\tau+a_J$, y se refleja en $T/2$ en la otra mitad. Las líneas centrales de los canales son
$$
                         p(t)+8 i\,\omega(t),\qquad 1\le i\le m.
$$
Los extremos redondeados están a distancia $\le 8m w_J+1\le K_0 M$ de la cuerda inicial.

Cada capa $[\tau+a_j,\tau+a_{j-1}]$, $1\le j\le J$, se divide en $m$ piezas de duración $s_j$. También la capa constante se divide en $m$ piezas de duración $s_J$. Se hace la misma división al otro lado. En cada pieza tomamos la cuerda entre las posiciones redondeadas del canal en los dos cortes, y usamos el tubo de (L3) sobre esa cuerda. Los desplazamientos difieren de $\chi s_j$ en a lo sumo
$$
           A_0T^{-1/3}s_j+8i(w_{j-1}-w_j)/m+1
                                             \le (A_0+10)w_j .
$$
En las capas constantes se omite el segundo sumando. Se aplica (L3) con margen ampliado fijo. En la capa $j$ las líneas centrales distan al menos $8w_j$, el redondeo altera cada una en a lo sumo uno y el radio de cada tubo es $w_j$. Así los conjuntos de marcas de los canales son disjuntos. Las distintas piezas de un mismo canal también dependen de restricciones independientes, por la partición temporal. Todos los intervalos de uso son abiertos a izquierda y cerrados a derecha. No se renuevan columnas en los retornos.

En un canal, la probabilidad de que falle algún acceso restringido es
$$
      \le C m\sum_{j=1}^J e^{-c w_j}\le C' m e^{-c' b}.
$$
La duplicación del índice $J$ se incluyó en la constante. La suma está dominada por los primeros términos desde ese extremo porque los $w_j$ crecen en progresión geométrica al retroceder. Para la suma de los defectos con piso $\widetilde D$ de las piezas se tiene
$$
           \log\mathbb E\exp\left(\frac{c_3}b\sum\widetilde D\right)
                  \le C m\sum_{j=1}^J s_j^{1/3}/b\le C' m .
$$
En efecto se usa (L3) y Jensen a potencia $s_j^{1/3}/b\le 2^{-j/3}$. Por Markov, superar un múltiplo grande de $mb$ tiene probabilidad $\le e^{-c m}$. En acceso en todas las piezas se puede concatenar y el déficit queda bajo esa suma.

Por $m\le b^3$, la probabilidad de fallo de un canal queda acotada por $C e^{-c\min(m,b)}$. Para $m,b$ suficientemente grandes la probabilidad de que fallen todos es, por independencia,
$$
                  \le e^{-c' m\min(m,b)} .
$$
Cuando $m$ es acotado se aumenta el prefactor final de (L4), pues el exponente es entonces acotado. Al sumar el fallo de las reservas queda (L4) en este régimen.

## 5. Canales paralelos para $m\ge b^3$

Ahora $T=m b^3$ con $b^3\le m$. Usamos $\lfloor b\rfloor$ canales de centro
$$
                   p(t)+200 i m,\qquad 1\le i\le\lfloor b\rfloor .
$$
Se satisfacen los márgenes de §3. Dividimos $[\tau,T-\tau]$ en $n=\lceil (T-2\tau)/m\rceil$ piezas de igual longitud $s$. Se tiene $m/2\le s\le m$, $n\le2 b^3\le2m$. Las posiciones redondeadas en los cortes tienen desplazamientos a distancia $\le (A_0+1)s^{2/3}$ de $\chi s$.

En cada pieza permitimos exactamente las marcas de una banda de radio $50m$ alrededor de la línea del canal. Desde la partida prescrita, salvo probabilidad $\le C e^{-c m}$, hay acceso y todo el cono de listas de esa pieza queda en la banda. En efecto por (1.2) es exponencialmente improbable una lista de largo mayor que $20s$, y la línea se mueve a lo sumo $s$. Para el acceso se usa el alcance con margen interior. Por tanto el defecto con piso $D_s^{\rm loc}$ de esa pieza coincide con el ordinario fuera de tal fallo. Como ambos están acotados por $C s$, (L2) da, aumentando $b_0$,
$$
          \mathbb E e^{D_s^{\rm loc}/b}
              \le e^{C(1+s/b^3)}+C e^{-c m+C s/b}
              \le e^{C'(1+s/b^3)} .
$$
Este momento es para la ley ordinaria de los relojes de la banda. No se condiciona en la igualdad con el máximo sin restricción.

Los momentos se multiplican entre piezas. El logaritmo del momento de la suma con parámetro $1/b$ es $\le C'(n+T/b^3)\le C''m$. Por tanto salvo fallo $\le e^{-c m}$ el coste de la suma es $\le C_1mb$. El fallo de algún acceso en el canal está bajo $C n e^{-c m}$. Así el canal falla con probabilidad $\le e^{-c'm}$ para $m$ grande. Las bandas son disjuntas y $\lfloor b\rfloor\ge b/2$. De aquí la cota $e^{-c''mb}$ de fallo conjunto y (L4) al reponer los dos empalmes.

La reducción del número de canales evita propagar las faltas de acceso de muchas piezas cortas. Sólo se concatenan $O(b^3)\le O(m)$ piezas por canal, de duración comparable a $m$ y con fallo exponencial en $m$. En este régimen cobrar a parámetro $1/b$, en lugar de $1/s^{1/3}$, es esencial para alcanzar el exponente $mb$.

## 6. Pasar a las cuatro coordenadas

Primero en duración $T$ entre dos puntas prefijadas con $|y-x-\chi T|\le A_0 T^{2/3}$, para $d=zT^{1/3}$ elegimos
$$
                    m=\left\lfloor (z/(2C_0))^{3/2}\right\rfloor .
$$
Para $z$ sobre una constante y $\epsilon$ pequeño en $z\le\epsilon T^{2/3}$ se cumple $m\ge1$, $b\ge b_0$, $C_0 M\le d/2$, $m^2\asymp z^3$, $M\asymp d$. Aplicar (L4) da (L1) para esa pareja. Para $z$ acotado ajustamos la constante.

Para la simultaneidad sea $E=\min(d^3/T,d)$ y fijemos
$$
            h=\eta\max(T/z^3,d),\qquad 0<\eta<\delta/32.
$$
Podemos tomar $\epsilon<1$, luego $h\le\delta T/32$, $h\ge\eta\sqrt T$ y $T/h\le C_\delta z^3$ fijando $\eta$ según $\delta$. Además
$$
                 \min(h,d^{3/2}/\sqrt h)\asymp_\delta E .
$$
En efecto, si $d\le\sqrt T$, entonces $T/z^3=T^2/d^3\ge d$ y $d^{3/2}/\sqrt h=E/\sqrt\eta$. En el otro caso $h=\eta d$.

Tomamos fechas de malla de paso $h$ y coordenadas transversales de malla de paso $h^{2/3}$ en la ventana ampliada en dos pasos, redondeando a la fila más próxima. Para cada consulta elegimos la primera punta interna a tiempo en $[s+h,s+2h]$ y la segunda en $[t-2h,t-h]$ con coordenadas transversales a distancia $\le h^{2/3}+1$ de las respectivas puntas exteriores. La duración intermedia es $\ge\delta T/2$ y las puntas se encuentran en una ventana de radio fijo en unidades de esa duración. El número de parejas de malla es polinómico en $1+T/h$, luego en $z$. Reducimos $\epsilon$ según $\delta$ para que $d/3$ esté en el rango de la estimación entre dos puntas fijas en la duración intermedia. Esta estimación, con margen ampliado, controla simultáneamente todas las conexiones intermedias salvo coste $C e^{-c E}$, pues $E\ge z$ absorbe el polinomio.

Para cada punta interna y la ventana de las posibles puntas exteriores correspondientes, usamos (908) en un intervalo determinista de largo $2h$ hacia atrás o hacia delante, con distancia temporal mínima $h$ y radio transversal $O(h^{2/3})$. Se puede prolongar la ley ordinaria fuera del intervalo original para esta estimación marginal. El parámetro de (908) se toma igual a
$$
             \lambda\min(h,d^{3/2}/\sqrt h)
$$
con $\lambda>0$ fijo suficientemente pequeño para quedar en el rango y pagar $\le d/4$. Sólo se necesita tratar $z$ grande, luego el nivel es al menos uno. Con otra unión polinómica el fallo de cualquiera de los enlaces cuesta $\le C e^{-c E}$. En los éxitos se concatenan las tres conexiones genuinas en sus cortes deterministas de malla, con pérdida total $\le d/3+2d/4<d$. Esto prueba (L1). La malla se fija sin mirar el ambiente y no se han tratado como independientes los intervalos de los enlaces.

## 7. Alcance de la cola cúbica

La cota de (L1) es cúbica hasta $z$ de orden $T^{1/6}$. La pérdida de ese exponente después es forzada incluso a una pareja prefijada. Para $d=zT^{1/3}\ge C T^{1/3}$ y $d\le\epsilon T$ con $\epsilon$ pequeño, imponemos silencio en la columna final $y$ durante las últimas $\tau=2d/v(q)$ unidades de tiempo. Se tiene $\tau\le T/2$, pues $v(q)\ge1$. El suceso tiene probabilidad $e^{-\tau}$ y es independiente de la losa previa. Por (796), con probabilidad al menos $1/2$ al elegir $C$ grande, la recta cumple
$$
             W_{T-\tau}(q;y)\le (T-\tau)v(q)+d=Tv(q)-d .
$$
En silencio su altura en $y$ no cambia. La semilla sin piso, una vez corregida por $q(y-x)$, está bajo esa lectura en duración $T$. Para el piso en falta de acceso usamos $q(y-x)\le Tv(q)-d$ para $T$ grande, pues $v(q)-q\chi=g(\chi)\ge1-|\chi|$ por concavidad y el margen de $\chi$ es fijo. En consecuencia para ambas lecturas $Y$ de (796), recta y semilla,
$$
              \mathbb P\{Y\le Tv(q)-d\}\ge \tfrac12 e^{-2d/v(q)} .
 \tag{L5}
$$
La misma prueba vale para el tránsito de equilibrio o la entrada de recta de edad previa arbitraria si se promedia sobre la entrada. Se usa (14.8) de [14_cruce.md](../capitulos/14_cruce.md) §§5–6, huella `1ee0a1d3db66`, con (795) para la lectura en duración $T-\tau$. Pasar de su ancla característica a la de duración $T$ cuesta en primera norma $\le C\sqrt{1+\tau}$ por (13.1) de [13_raiz.md](../capitulos/13_raiz.md) §1, `b38eb503128c`. El coste total se absorbe con $d$ al elegir $C$ grande.

Para $z/T^{1/6}\to\infty$ en el rango, $d/z^3\to0$. Esto excluye un techo $C'e^{-c' z^3}$ con $c'>0$ uniforme más allá del orden indicado. Para $z\ge T^{1/6}$ los exponentes de (L1) y (L5) coinciden salvo constantes. Para $z$ grande fijo o creciente, el cambio de centro a la media en las lecturas puntuales de (796) sólo modifica las constantes, al costar $O(T^{1/3})$. El piso complementario de orden $e^{-C z^3}$ para $z\le T^{1/6}$ se investiga por separado. Aquí no se usa como hipótesis ni se identifica una constante de desviación.

