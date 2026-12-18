# Correlación de los costos con relojes en ambos exteriores

**13 de diciembre de 2026.** Ampliamos el test de [134, (1)] a los relojes alejados en los dos sentidos. Luego sumamos a distintas distancias antes de imponer las visitas en todo un intervalo. En cada fibra sólo se fija la información que es idéntica en todas las realizaciones pertinentes de esa fibra.

## 1. Enunciado

Tomamos la ley determinista de [133, §1], con $M$ filas, tiempo $M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le\ell^P$, y $J$ un intervalo de $H$ filas, con márgenes $\ge c_0M$. Sean $c,c_0,P,c_1,c_2,\zeta>0$ fijos. Suponemos
$$
   \ell^{c_1}\le H\le\min(M\ell^{-c_2},\ell^{2-\zeta}).
$$
Sean $l<\min J$ y $g>\max J$ filas deterministas. El test $Y$, de módulo $\le1$, es medible respecto de **todos los relojes de las filas $\le l$ y $\ge g$** en el intervalo total. Usamos la canónica inferior, último cruce en cada frontera, $V_J$ su duración en $J$, $D_J$ la pérdida por las visitas en $J$ impuestas en la caja entera con el cero conjunto en inviabilidad. Con $D=\sqrt\lambda$, $p=(1+D)^{-2}$, $p'=dp/d\lambda$, $q_h=h/\ell$, $s_h=\sqrt\ell h^{1/3}$ y $\kappa_D$ de [03, (7)], se tiene
$$
  \left|\mathbb E\!\left[Y\left(
       D_J-\kappa_D p H-\kappa_D p'(V_J-\lambda H)
                         \right)\right]\right|
     \le C_\epsilon \ell^\epsilon q_H(H^{-2/3}+\ell^{-5/6}) .      \tag{1}
$$
No hace falta una separación de potencia de $l,g$ respecto de $J$. Conviene distinguir esta cota de la que tendría un test que pudiera leer marcas de $J$.

## 2. El conteo de omisiones con dos exteriores

En [133, (1)] usamos un intervalo $I$ de $h_I\le\ell^{3/2}$ filas y un retardo $r\le h_I$ que crece como potencia, con
$$
         l+r\le\min I,\qquad g-r\ge\max I,\qquad r\le c_0M/4 .
$$
Probaremos
$$
 \left|\mathbb E\big[Y\{N_I-p h_I-p'(V_I-\lambda h_I)\}\big]\right|
              \le C_\epsilon\ell^\epsilon q_{h_I} r^{-2/3}.        \tag{2}
$$

Fijemos $h\in I$ y el tiempo $z$ del pivote de [132]. Conservamos la fibra $\mathcal F_n$ y añadimos al test exterior $\mathcal G_n$ la identidad de los relojes desde $g$ inclusive en la parte de la fibra que cumple [132, (3)]. Se trata de la misma condición sobre la lista finita de alternativas de los tableaux, y no de un condicionamiento adicional sobre la alternativa realizada. La familia de informaciones $\mathcal F_n$ no cambia.

Veamos por qué [132, (8)] subsiste con este test. Los terminales variables en el pasado y en el futuro se limitan a las filas físicas $h+1,\ldots,h+n-1$. Como $n\le r^{2/3}\ell^{-\rho}$ con $\rho>0$, en el pasado se conocen por inversión todos los relojes desde $g$ ya que sólo se necesitan terminales con índice $\ge g-1\ge h+n$. En el futuro, se invierte en el orden de filas reflejado, con $C_i$ en vez de $A_i$. Los relojes desde $g$ se conocen a partir del perfil temporal completo desde $g$ y de los datos de inversión de terminales fijos de esas filas. Si esos relojes difieren entre dos alternativas con [132, (3)], sus perfiles desde $g$ difieren en algún corte.

En [132, (2)] reflejado, la opción de terminal variable en $i$, $h+1\le i\le h+n-1$, incluye la última fila expulsada de índice físico $i-1$. Como en [132, §2], en la realización ensayada una opción así está a distancia a lo sumo $2H_1$ del mínimo pues $|C_i-C'_i|\le2H_1$ entre las dos alternativas, $H_1=K_1D\sqrt n$. En consecuencia en la duplicación desde $g$ hasta $i-1$ la brecha en el extremo de la palabra futura, en tiempo físico $z$, es
$$
  G^{\rm ref}_{i-1}(z)\le C_{i-1}-C_i+2H_1\le D+4H_1.
$$
En efecto el término que se resta de $C_{i-1}$ en la brecha es el máximo del perfil desde $g$ más la longitud de las expulsadas $g-1,\ldots,i-1$ desde el corte hasta el final de la lectura, y la opción anterior da al menos $C_i-2H_1$ en ese máximo.

Por [124, §3] y Greene, como en [132, (4)], hay en el futuro dos cadenas de peso $\ge C_{i-1}-5H_1$ disjuntas en marcas desde $i-1$ hasta $g-1$. A ambas se les antepone un mismo prefijo hasta $i-2$ en el tiempo $z$. La regularidad [132, (6)], que incluye el índice $h-1$, da $A_{i-2}+C_{i-1}\ge L-1-D-2H_1$ por el pivote. Cada déficit es $\le10H_1$. La frontera $i-2$ está a distancia $\le2n+2$ de $h$ y la disjunción a su derecha abarca al menos $r'=\lfloor r/2\rfloor$ filas, pues $g-i+1\ge r-n+2$. Por tanto el fallo del test nuevo implica $\mathcal A_{h,n,r'}$ de [131, §2], también en la realización original si se cumplen sus regularidades. Para los fallos anteriores se reduce asimismo la longitud de disjunción a $r'$.

Usamos los radios de [133, §§2–3] con $r'$ en vez de $r$. Acabamos de probar la inclusión necesaria para [133, (2)] y se aplican [131, (2)–(3)] a la misma disyunción de lados que allí. El precio de los fallos se integra antes de elegir los relojes de prueba. En el mayor radio bueno el test $Y$ vale lo mismo en la parte de la fibra con [132, (3)] por las dos condiciones de identidad. Se lo prolonga con módulo uno a lo sumo exactamente como en [133, §3], luego se promedia en la fibra entera. Por ello [133, (3)–(4)] conserva su cota. El regreso de Mecke no altera el test porque la fila de la marca insertada está entre $h$ y $h+n_0<g$ y es $>l$. Los errores terminales en [133, §4] son en primera media y no usan la ley condicional dado el test. Queda (2).

## 3. Costo individual

Para cada $i$ con $l+r\le i\le g-r$ dentro de $I$ se tiene
$$
       |\mathbb E[(c_i-\kappa_D{\bf1}_{O_i})Y]|
                        \le C_\epsilon\ell^\epsilon/(\ell s_r).    \tag{3}
$$
Explicamos la modificación de [134, (2)]. En la desintegración temporal de [04, §3] con la fila $i$ omitida imponemos al elegir el radio bueno el test (F) en **ambas** caras. Se toma $m=\lfloor r/4\rfloor$ en las dos, con el ajuste entero permitido en [134, §1]. En la cara de $A$ se lee hasta $i-1-m\ge l$ y en la de $C$ se lee desde $i+1+m\le g$. La segunda aplicación de la fórmula de inversión es en los órdenes invertidos. Para esta lectura de relojes no se necesita trasladar el desempate de la canónica a la canónica inferior reflejada. Sólo se usa que el perfil recuperado fuera de la ventana queda fijo al poder omitir del ínfimo todos los instantes interiores. La unidad del salto privado en el centro se conserva en los datos.

Las letras expulsadas y los terminales de ambas caras ya están en los datos anidados de [04, §3]. Al fallar el nuevo test (F) en la cara derecha, la última prueba de esa sección reflejada da dos cadenas disjuntas en el tercio central de las primeras $m$ filas posteriores a $i$. Se completan por el mismo prefijo de la cara izquierda y se usa en $O_i$ la cancelación de pendientes de $A+C$ en torno a $s$, con error $K\sqrt W$ para radio temporal $W$ y una unidad en la caída. Es el mismo suceso geométrico de [04, (R2)–(R3)] al otro lado. En esas dos cotas se autoriza una banda a uno u otro lado, con el test canónico local de la omisión y, si las anclas existen, la sustitución entre ellas. No se usa un test exterior en dichas probabilidades y se mantienen la orientación de $O_i$ y su media originales. Se suman las dos posibilidades en el precio del fallo de (F). Las estimaciones de pisos y retornos de [20, (4)–(5)] son ya para las dos caras. Esto conserva el cálculo por radio y la contribución cuando no hubo ninguno admisible de [20, §2], con los márgenes y la extensión a retardos inferiores a $\ell$ de [134, §1]. Queda (3).

## 4. Descomposición por distancia al exterior

Para $I$ como en §2, de (2)–(3) se sigue
$$
 \left|\mathbb E\!\left[Y\left(
      \sum_{i\in I}c_i-\kappa_D p h_I-\kappa_D p'(V_I-\lambda h_I)
                             \right)\right]\right|
      \le C_\epsilon\ell^\epsilon q_{h_I}r^{-2/3}.                 \tag{4}
$$
En efecto $r\le h_I\le\ell^{3/2}$ implica $1/s_r\le r^{-2/3}$. En la suma de las filas se paga el término de duración una sola vez, con el mismo $Y$.

Sea $h_0=\lceil\ell^{c_1/4}\rceil$. Dividimos $J$ en dos mitades lo más iguales posible. Desde el borde exterior de cada mitad separamos primero $h_0$ filas, luego $h_0,2h_0,4h_0,\ldots$ filas, agregando al último bloque entero lo que sobre de la mitad. Para $\ell$ grande quedan varios bloques en cada mitad. Cada bloque después del inicial está a distancia al menos un tercio de su tamaño de ambos exteriores. Si su tamaño $h$ excede de $L_0=\lfloor\ell^{3/2}\rfloor$, lo subdividimos en $\lceil h/L_0\rceil$ piezas lo más iguales posible, de longitudes entre $L_0/3$ y $L_0$. En cada pieza, o en el bloque sin dividir, podemos usar (4) con $r=\lfloor h_I/4\rfloor$. La pérdida sumada por los bloques de tamaño $\le L_0$ es $\le C_\epsilon\ell^\epsilon H^{1/3}/\ell$ por suma geométrica. En los mayores es $\le C_\epsilon\ell^\epsilon q_H\ell^{-1}$.

En los bloques iniciales usamos $c_i\le K{\bf1}_{O_i}$ salvo fallo arbitrario, $\Pr(O_i)\le K/\ell$ y $|V_I-\lambda h_I|\le K\ell h_I$ por [01, §5] y [08, (2)]. Como $|p'|\le C/\ell^2$, esto cuesta $\le K h_0/\ell\le K' H^{1/3}/\ell$. Las excepciones son integrables por momentos del total. Las duraciones son aditivas con los cortes de la misma canónica. Así obtenemos (1) con $\sum_{i\in J}c_i$ en lugar de $D_J$. El precio en primera media del cambio a $D_J$ es $\le C_\epsilon\ell^\epsilon q_H\ell^{-5/6}$ por [128, (3)] en la extensión de [138, §1]. Esto prueba (1).
