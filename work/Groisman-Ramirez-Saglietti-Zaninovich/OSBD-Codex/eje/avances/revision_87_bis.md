# Segunda revisión de las cotas del paisaje para [87]

**13 de diciembre de 2026. Dictamen favorable.** Verifiqué la prueba de [revisión de 87, §4](revision_87.md) para [87, (5) y (8)](87_tasa_del_campo_en_un_dominio_creciente.md), en las versiones de prefijos SHA-256 cb977788d2ffaab6 y 6f965dc4c61a8fb4 respectivamente. Se puede incorporar. En (5) hay que mantener explícita la **norma euclídea**. Para la composición basta la [Definición 10.1, III de DOV](https://arxiv.org/pdf/1812.00309v7#page=54) y la cota (5) recién probada. El Lema 10.8 es prescindible.

Contrasté los insumos en [Dauvergne, Ortmann y Virág, *The directed landscape*, v7](https://arxiv.org/pdf/1812.00309v7). En §2 incluyo una justificación independiente de la cota de dos puntos empleada y en §5 explico cómo partir directamente del paisaje en tiempos diádicos. Esta última opción evita incluso la dependencia indirecta de la construcción del paisaje continuo respecto de la prueba impresa de la Proposición 10.5.

## 1. Dominio y alcance de los insumos

En [DOV, prueba de la Proposición 10.5 después de (105)](https://arxiv.org/pdf/1812.00309v7#page=58) el alcance de las colas temporales es $\epsilon^3/b^3$ y los radios temporales asignados al [Lema 2.8](https://arxiv.org/pdf/1812.00309v7#page=17) son $b^3/\epsilon^3$. Además el producto propuesto para las coordenadas espaciales, tiempo inicial y duración permite tiempo final $3b$, que sale de la caja de radio $2b$. Confirmé ambas discrepancias también en la [versión HTML](https://arxiv.org/html/1812.00309v7). Esto afecta la inferencia escrita desde (104)–(105). La demostración revisada evita ese paso.

Con $p=(x,s;y,t)$, $h=t-s>0$ y $J(p)=\mathcal L(p)+(x-y)^2/h$, los datos necesarios son los siguientes.

* La [Definición 1.4](https://arxiv.org/pdf/1812.00309v7#page=5) da en tiempos fijos una hoja de escala $h^{1/3}$. Por la [Definición 1.2](https://arxiv.org/pdf/1812.00309v7#page=3), trasladando las dos puntas por igual, se obtiene
$$
 J(p)\ \stackrel{\rm ley}=\ h^{1/3}
 \big[\mathcal A_1((y-x)/h^{2/3})+((y-x)/h^{2/3})^2\big].
$$
  El [Teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15) da cola superior de orden $\exp(-c m^{3/2})$ e inferior de orden $\exp(-c m^3)$ en las unidades $h^{1/3}$. Para $m\ge1$ se pueden mayorar juntas por $C e^{-c m^{3/2}}$.
* El [Lema 10.4](https://arxiv.org/pdf/1812.00309v7#page=56) se formula en el conjunto de tiempos diádicos del [Lema 10.3](https://arxiv.org/pdf/1812.00309v7#page=55), con coordenadas espaciales reales. Requiere las propiedades I–III en esos tiempos. Se cumplen en la restricción del paisaje y en la propia construcción diádica. Para $p,p'$ distintos, sean $\tau=\|(s,t)-(s',t')\|_2$ y $\chi=\|(x,y)-(\phi(s),\phi(t))\|_2$, donde $\phi$ es la función afín con $\phi(s')=x'$, $\phi(t')=y'$. La cota usada es
$$
 \Pr\{|J(p)-J(p')|>u\tau^{1/3}+v\chi^{1/2}\}
      \le C e^{-c u^{3/2}}+C e^{-c v^2},\qquad u,v>0 .         \tag{B1}
$$
  La recta se prolonga fuera de $[s',t']$ cuando hace falta. Para tiempos idénticos se manda $u$ a infinito y queda sólo la segunda cola. Para pares iguales se usa diferencia cero directamente. Así se evita el caso degenerado de umbral cero con el signo no estricto de la fuente.

## 2. Comprobación directa de la cota de dos puntos

La comparación temporal de la prueba impresa del Lema 10.4 usa como intervalo auxiliar el inicio del primero y el final del segundo. Este intervalo puede ser inválido para dos intervalos disjuntos en cierto orden. Doy una deducción de (B1) que cubre también esos pares y sólo usa composición en tiempos diádicos y las cotas espaciales de las hojas.

En tiempos fijos, al mover una sola punta espacial una distancia $d>0$, el incremento de $J$ tiene cola en módulo $\le C e^{-c u^2}$ al nivel $u\sqrt d$. Para la salida se usa la identidad del proceso en la primera viñeta de §1 y el [Lema 2.4 de DOV](https://arxiv.org/pdf/1812.00309v7#page=16). El factor $h^{1/3}$ cancela el $h^{-1/3}$ de la raíz de la distancia. Para la entrada se usa además la inversión del [Lema 9.1](https://arxiv.org/pdf/1812.00309v7#page=46). Verifiqué en [Dauvergne y Virág, *Bulk properties of the Airy line ensemble*, Lema 6.1](https://arxiv.org/pdf/1812.00311#page=29) que para la primera línea la cota se extiende a todo $d>0$. Moviendo las dos puntas sucesivamente se obtiene en (B1) el término con $\chi$, al comparar $p$ con $(\phi(s),s;\phi(t),t)$.

Escribamos $X_{ab}=J(\phi(a),a;\phi(b),b)$ para tiempos diádicos $a<b$. Para $a<b<c$ y $d_1=b-a,d_2=c-b$ se cumple
$$
 X_{ac}-X_{ab}-X_{bc}
   =\sup_{z\in\mathbb R}
       \left\{Y(z)-\big(d_1^{-1}+d_2^{-1}\big)z^2\right\}\ge0,
                                                                    \tag{B2}
$$
donde $Y(z)$ suma el incremento de $J$ en el primer tramo al mover su salida de $\phi(b)$ a $\phi(b)+z$ y el del segundo al mover su entrada del mismo modo. En particular $Y(0)=0$. La identidad se obtiene expandiendo los dos cuadrados de la composición. Los términos lineales en $z$ se cancelan por la pendiente común de $\phi$ y las pérdidas constantes suman la del tramo entero.

Sea $d$ la duración de cualquiera de las piezas que se desee agregar. Como $d_1^{-1}+d_2^{-1}\ge 1/d$, el lado derecho de (B2) dividido por $d^{1/3}$ queda acotado por
$$
     \sup_{w\in\mathbb R}\{\widehat Y(w)-w^2\},\qquad
               \widehat Y(w)=d^{-1/3}Y(d^{2/3}w).
$$
Los incrementos de $\widehat Y$ sobre cualquier distancia $l>0$ tienen cola $\le C e^{-c u^2}$ al nivel $u\sqrt l$ por la cota espacial y unión, sin exigir independencia. En cualquier intervalo unitario su oscilación tiene cola $\le C e^{-c u^2}$ al nivel $u\ge1$. En efecto en cada nivel diádico $k\ge0$ se ensayan los $2^k$ enlaces vecinos con umbrales $u(k+1)2^{-k/2}$. Sus fallos suman $\le C e^{-c' u^2}$ para $u$ grande y las cotas suman $O(u)$. Se usa continuidad espacial, cambiando constantes. Para $n\ge0$ entero se aplica esta cota en cada uno de los intervalos $n\le |w|\le n+1$ y la de un incremento de $0$ a $\pm n$. Para $m\ge1$ queda
$$
 \Pr\left\{\sup_w(\widehat Y(w)-w^2)>m\right\}
     \le C\sum_{n\ge0}\exp\!\left(-c\frac{(m+n^2)^2}{1+n}\right)
     \le C'e^{-c' m^{3/2}} .
$$
La última desigualdad separa $n\le\sqrt m$ y $n>\sqrt m$, o usa $(m+n^2)^2/(1+n)\ge c(m^{3/2}+n^3)$.

Al agregar un tramo de longitud $d$ en cualquiera de los dos extremos, la diferencia en $X$ es su valor $X$ de ese tramo más la ganancia de (B2). Por §1 y esta última cota, su módulo supera $u d^{1/3}$ con probabilidad $\le Ce^{-c u^{3/2}}$. Ahora se amplía cada uno de $[s,t]$ y $[s',t']$ al intervalo $[\min(s,s'),\max(t,t')]$ sobre la misma recta. Cada extensión positiva tiene longitud $\le\tau$ y las nulas se omiten. Por unión se obtiene el término temporal de (B1) en ambos órdenes de los intervalos. Esto justifica (B1) sin recurrir a la Proposición 10.5 ni al Lema 10.8.

## 3. Unión sobre mallas y paso a todos los puntos

Pongo $b=2^j$, $j\ge1$, $\delta=2^{-n}$, $n\ge0$, $N=j+n$, y tomo la caja $[-2b,2b]^4$. Sólo se usan duraciones positivas. Repito las tres pruebas de la revisión.

1. En los puntos de paso $\delta$, la cota $m h^{1/3}N^{2/3}$ para $|J|$ falla con probabilidad $\le C e^{-c m^{3/2}N}$ por punto, por §1.
2. En la misma malla, para pares distintos a distancia máxima $\le4\delta$ y duraciones $\ge b\delta^{1/3}$ se tiene
$$
     \tau\le C\delta,\qquad
     \chi\le C\delta\left(1+\frac{|x'-y'|}{t'-s'}\right)
             \le C'\delta^{2/3}.
$$
   En (B1) se pueden usar $u=v=c_0 m N^{2/3}$ con $c_0$ absoluto suficientemente pequeño. El umbral es entonces a lo sumo $m\delta^{1/3}N^{2/3}$ y ambos fallos se acotan por $C e^{-c m^{3/2} N}$, pues $m,N\ge1$.
3. Para la malla de paso $\delta^2$ y tiempos idénticos en el par, la distancia espacial máxima $\le4\delta$ implica $\chi\le C\delta$. Con $v=c_0m N^{1/2}$ y $u\to\infty$ se paga $\le C e^{-c m^2N}$ al nivel $m\delta^{1/2}N^{1/2}$. El par idéntico se omite.

El número total de ensayos de esos tres tipos para $j,n$ es $\le C(b/\delta^2)^8\le C\,2^{16N}$. Para cada $N$ hay $N$ elecciones de $j,n$. Por tanto para $m$ grande la unión de fallos cuesta
$$
             C\sum_{N\ge1}N\,2^{16N}e^{-c m^{3/2}N}
                           \le C' e^{-c' m^{3/2}} .
$$
El máximo entre uno y el supremo numerable de los cocientes define una variable medible $M$ con esa cola, válida simultáneamente en los tres tipos de ensayos y en todas las escalas.

Para $p\in[-b,b]^4$ con $b\delta^{1/3}\le h/8$, redondeo las cuatro coordenadas al múltiplo de $\delta$ más cercano, con desempate determinista, obteniendo $p_n$. Se repite a cada nivel $k>n$. Los puntos permanecen en la caja ampliada y sus duraciones están entre $h/2$ y $3h/2$, ya que $2^{-k}\le\delta\le h/16$. En norma máxima la distancia entre $p_{k-1}$ y $p_k$ es $\le(3/2)2^{-k}$, y ambos pertenecen a la malla fina de paso $2^{-k}$. Aplicando la prueba 2 a los pares distintos,
$$
     |J(p)-J(p_n)|\le M\sum_{k>n}2^{-k/3}(j+k)^{2/3}
                    \le C M\delta^{1/3}(j+n)^{2/3}.              \tag{B3}
$$
Para puntos de cuatro coordenadas diádicas la suma necesaria es finita. Para el paisaje continuo se pasa al límite por continuidad.

## 4. Verificación de (5) y (8)

**Cota global.** Sea $r=2+\|p\|_2$, elíjase $r\le b<2r$ y $\delta$ la mayor potencia diádica de dos a lo sumo $(h/(8b))^3$. Vale $h\le\sqrt2\,r$. Por la prueba 1 y (B3),
$$
  |J(p)|\le C M h^{1/3}(j+n)^{2/3},\qquad
    j+n\le C'\big(\log r+\log(2r/h)\big).
$$
Ambos logaritmos están separados de cero, luego el factor $(j+n)^{2/3}$ está acotado por $C''\log^{2/3}(r)\log^{4/3}(2r/h)$. Es [87, (5)] con $C_*=C M$ y las colas indicadas. Aquí la norma importa. Si se usara en esa misma fórmula la norma del máximo sin cambiar el factor dos del logaritmo, para $p=(0,-T;0,T)$ la cota para $|J(p)|/(2T)^{1/3}$ tendería a cero casi seguramente. Su ley es Tracy–Widom GUE para cada $T$, lo que lo impide.

**Módulo local.** En [87, (8)] se tienen $p,p'\in[-4R,4R]^4$ de duraciones al menos $1/(5R)$ y distancias temporal $\rho$ y espacial $\xi$ de a lo sumo $C_0\Delta$ con $\Delta\asymp R^{-20}$. Se introduce $p''=(x,s';y,t')$. Sigue en el dominio y se compara $p$ con $p''$, después $p''$ con $p'$. Tomo $4R\le b<8R$.

* Para $\rho>0$ se elige $\delta\in[\rho,2\rho)$. Como $b\delta^{1/3}=O(R^{-17/3})\le(40R)^{-1}$, se admite (B3) para ambos puntos. Los redondeos están a distancia máxima $\le2\delta$. La prueba 2 y (B3) dan $C M \rho^{1/3}\log^{2/3}(1/\rho)$ porque $j+n=O(\log(1/\rho))$ en este rango.
* Para $\xi>0$ se toma $\delta\in[\xi,2\xi)$ y se redondea todo a paso $\delta^2$. Se conservan tiempos idénticos y la distancia máxima de los redondeos es $\le\xi+\delta^2\le2\delta$. La prueba 3 cuesta $C M \xi^{1/2}\log^{1/2}(16R/\xi)$. Por (B3) en el nivel $2n$ se añade $C M \xi^{2/3}\log^{2/3}(16R/\xi)$, absorbible porque $\sup_{0<\xi\le C_0\Delta}\xi\log(16R/\xi)=o(1)$.

Las diferencias de distancia cero se omiten. En todo el dominio convexo las derivadas temporales de $(x-y)^2/(t-s)$ están acotadas por $C R^4$ y las espaciales por $C R^2$. Al retirarla se añade $C(R^4\rho+R^2\xi)$. Exigiendo $CM\le R$ con fallo de potencia arbitraria y usando monotonía de los módulos cerca de cero se obtiene
$$
     O\big(R^{-17/3}\log^{2/3} R+R^{-9}\sqrt{\log R}+R^{-16}\big)
                                 =o(R^{-5}).
$$
Esto prueba las dos líneas de (8) simultáneamente para todos los pares, sin una unión sobre puntos aleatorios. Si se necesita únicamente el $o(R^{-5})$, la prueba 2 y (B3) aplicadas a la distancia máxima de las cuatro coordenadas ya bastan. La prueba 3 conserva la potencia espacial $1/2$ de (8).

## 5. Composición y orden lógico de las dependencias

**Para un paisaje dado.** La [Definición 10.1, III y (100)](https://arxiv.org/pdf/1812.00309v7#page=54) da en un solo evento de probabilidad uno la composición por máximo para todas las posiciones y todas las ternas de tiempos estrictamente ordenados. Así la [Definición 1.4, (3)](https://arxiv.org/pdf/1812.00309v7#page=5) basta tal como está enunciada. Por inducción en el número de cortes se alcanza el máximo de cualquier partición finita. Para toda lista óptima, al fijar uno de sus cortes, cada subsuma queda acotada por el valor directo a su lado por (100). La suma de esos valores directos tampoco puede exceder el total. Se sigue la igualdad en ese corte.

En el evento de (5) con $C_*\le R$, para las puntas originales de [87, §3] el valor total es $\ge-C R^3$. Para un punto intermedio con $|z|\ge R^4$ la suma de los dos valores directos es
$$
               \le -c z^2/R+C R^{4/3}\log^2(2+|z|).
$$
Se usa que cada duración es $\le8R$, cada desplazamiento es $\ge |z|/2$ y $h^{1/3}|\log h|^{4/3}$ está acotado en $0<h\le1$. La parte positiva dividida por $z^2/R$ es $O(R^{7/3-8}\log^2 R)=o(1)$ uniformemente. Así todas las listas óptimas se restringen al producto pedido en [87]. Esta localización cuantitativa sale de (5), sin la afirmación compacta adicional del [Lema 10.8](https://arxiv.org/pdf/1812.00309v7#page=60).

**Si se desea independizar también la existencia del paisaje de las líneas observadas de DOV.** El [Teorema 10.9](https://arxiv.org/pdf/1812.00309v7#page=60) se demuestra en la fuente tras la extensión a tiempos reales, que allí usa el Corolario 10.7. Hay un orden alternativo sin circularidad.

1. Se parte del [Lema 10.3](https://arxiv.org/pdf/1812.00309v7#page=55). Se dispone de composición y hojas en tiempos diádicos. Su construcción por productos de hojas independientes y la [Proposición 9.2](https://arxiv.org/pdf/1812.00309v7#page=47) preceden a la Proposición 10.5. La continuidad espacial vale simultáneamente para esos pares de tiempos por numerabilidad. Los §§1–3 anteriores valen en las mallas sin usar continuidad temporal.
2. En cada caja acotada con duración separada de cero, para dos puntos de cuatro coordenadas diádicas a distancia máxima $l>0$ pequeña se elige $\delta\in[l,2l)$. Por (B3) y la prueba 2 entre los redondeos, la diferencia de $J$ es $\le C M\delta^{1/3}(j+n)^{2/3}$, que tiende a cero con $l$ para $b$ fijo. Por agotamiento numerable se tiene extensión continua única al dominio $s<t$. Coincide con la función inicial en todos los tiempos diádicos por continuidad espacial. Es medible en la topología localmente uniforme por evaluaciones numerables. Se aplican (B3) y §4 a la extensión.
3. Para cualquier triple real $r<s<t$ y posiciones extremas, se aproximan los tiempos por triples diádicos en un entorno compacto de orden estricto. Por (5) la suma que se maximiza en $z$ es $\le-c z^2+C(1+M)\log^2(2+|z|)$ para $|z|$ grande, uniformemente en el entorno, con constantes dependientes de éste y de las posiciones. En $z=0$ la suma está acotada por debajo por continuidad. Se puede tomar un mismo compacto de maximización para todos los triples de la aproximación y su límite. Por continuidad uniforme en ese compacto pasa la igualdad con el máximo. El argumento es determinista en el evento simultáneo y sirve para todos los tiempos y posiciones.
4. Para una familia finita de intervalos abiertos disjuntos se eligen aproximaciones diádicas interiores disjuntas. Por continuidad las restricciones convergen conjuntamente en compactos espaciales. Sus leyes producto de hojas reescaladas convergen a las leyes producto de las escalas límites, por continuidad del escalamiento en duraciones positivas. Así se recuperan I y II de la Definición 10.1. La unicidad en ley se sigue del Lema 10.3 y la densidad del dominio inicial.

Por esta vía se puede justificar la extensión y la composición completa usando solamente los resultados diádicos y las estimaciones de las hojas. Si se toma directamente un paisaje que satisface la definición, lo único que hay que añadir a las cotas de la revisión original es la referencia a la composición simultánea y la especificación de la norma en (5).
