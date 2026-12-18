# Revisión adversarial de [245] · Último tramo de tamaño polinómico

**14 de diciembre de 2026. Dictamen favorable a las dos afirmaciones de §1 y a la banda (2).** Revisé [245](245_cortes_en_toda_franja_final_de_tamano_polinomico.md), SHA-256 de prefijo 90ad8dd370100d8d. No encontré una corrección matemática necesaria. El cambio decisivo respecto de [235] es separar el control de la esperanza recortada de [213, (2)] de los sucesos que deben cumplirse simultáneamente en todas las ventanas. La cota de fallo original de [213, §1] por sí sola no justificaría la conclusión para $p$ arbitrario y $\sigma$ pequeño.

En todo el dictamen se considera la ley ordinaria de los relojes. El tiempo, el centro nominal, los tamaños y $q$ son deterministas. La segunda estimación vale en un mismo evento para todas las entradas, incluidas las elegidas mirando los relojes, y la cuenta se hace por entrada y por regla extrema. La estimación de ternas permite todas las elecciones dentro de sus ventanas y tiene su propio costo $O(q^{3-\epsilon})$.

## 1. Sustitución del tamaño mínimo en la prueba de ternas

Verifiqué los usos de [234, §§2–5](234_tres_ramas_hasta_una_escala_variable.md), 3c79021eab564029, y de [233, (1)](233_tres_caminos_en_una_franja.md), d2cb479901239fb8. Escribo $J_0$ para el entero de la razón fija $\lambda=2^{-J_0}$ de [234], reservando $J$ para la subdivisión creciente de [245, §3]. Primero tomo $q=\lambda^m$. En los niveles diádicos $l=0,\ldots,3J_0m$ se cumple
$$
       q^{-\sigma}\le K_*=q^3K\le K_l\le\ell^\nu,\qquad
       \ell\ge q^{-(3+\sigma)/\nu}.
$$
Para un margen inicial $a_0<\min(1/10,\sigma/20)$, el cociente entre el radio $Cq^{-a_0}W_l$ y $K_l$ es $O(q^{\sigma/3-a_0})$. En [226, (1)](226_puentes_y_localizacion_condicionada.md), 31a8734cf948851f, esto deja margen para la diferencia de radios en los tramos hasta el destino y en los puentes de avance $3K_l/2$, con ambas ventanas vecinas y sus redondeos. Las fracciones requeridas son $1/2$ y $2/3$. El tamaño de cada puente local es a lo sumo $3K/4$.

La unión de los fallos de la banda preliminar admite cualquier potencia fija tomando el orden de cola suficientemente alto después de fijar $a_0$. Para los excesos de [234, (3)], el costo del máximo sobre radios enteros se controla a orden $h>4$ por la suma convergente $\sum_{j,k\ge0}(1+j+k)^{-h/2}$, sin factor de tamaño. Los excesos de una paridad siguen usando intervalos disjuntos. La suma de coeficientes de los vecinos sigue siendo $(2^{2/3}+2^{1/3})/3<1$. En [234, (4)–(5)] se conservan la pérdida de $O(1+a_0m)$ franjas en los bordes y la estimación exponencial por paridad, pues se mantienen los momentos de todo orden con constantes uniformes. Se reduce $a_0$ también según la fracción admisible $\beta$ de franjas malas.

En el ensayo de [233] la duración es $(1-\lambda^3)\ell K_l$, el tamaño es $K_l$ y el ancho final es $\lambda^2W_l$ por el mismo factor fijo de ventana que al comienzo. Se cumple el umbral de [233] para todos los ensayos al tomar $q$ pequeño **después** de fijar $J_0$. Las franjas de ensayo son deterministas y disjuntas y se une sobre sus sublistas sin condicionar en los radios. Así se conserva la cota
$$
       C q^6+2^m\lambda^{(3-\epsilon_0)(1-\beta)m}
                     \le C' q^{3-\epsilon}
$$
al elegir $(3-\epsilon_0)(1-\beta)>3-\epsilon/2$ y $1/J_0<\epsilon/2$.

Al redondear a $q'\in[q,q/\lambda)$ se mantiene $K\ge(q')^{-(3+\sigma)}$ y el tramo de disjunción se acorta. Con $a\le a_0/2$ se tienen $C_0 q^{-a}\le(q')^{-a_0}$ y $C_0 q^{2-a}\le(q')^{2-a_0}$ para $q$ pequeño. Es importante que esta parte no usa $K\le(q')^{-B}$, que no se deduce literalmente del límite superior original. El corolario usa una punta común en la ventana final y elegidos inferiores. Desde un encuentro los sufijos serían el mismo mínimo en posiciones al destino común por sustitución, con la misma lectura si hay marca. Tres antepasados distintos obligan entonces a la disjunción previa.

## 2. Banda de la franja final

Para la segunda afirmación vuelvo al $q$ original. En [235, §2](235_cambios_del_antepasado_de_una_lista.md), 7756452e01d1e09e, se cubre la ventana final por $O(q^{-2})$ ventanas deterministas de radio $W_*=q^2W$. Cambiar el centro inicial a $x-K$ para cada una cuesta $O(W)$, absorbido en $Cq^{-a}W$. En el último nivel previo, $2q^3\le2^{-l}<4q^3$, el avance restante está en $[2K_*,4K_*)$. El corte deseado tiene fracción $1-2^l q^3\in[1/2,3/4]$ de ese tramo. La diferencia de radios dividida por su avance vuelve a ser $O(q^{\sigma/3-a})$. Se paga por todas las ventanas y esos cortes a lo sumo $C_h q^{ah-2}(1+\log(1/q))$.

Para llegar a todos los tiempos se usa [226, (1)] mientras $2^{-j}K_*\ge8$, con radios iguales en ambas caras y parámetro $q^{-a}2^{j/3}$. La restricción sobre la diferencia de radios se cumple incluso cuando el radio supera el avance local. No se necesita la restricción adicional de [226, §2] para presencia. Sumando los costos queda
$$
         C_h q^{ah-2}\sum_{j\ge0}2^{j(1-h/3)}.
$$
Sirve $h>3$ con $ah>p+3$ para las dos uniones. Los aumentos de radio por nivel suman $O(q^{-a}W_*)$. En los últimos intervalos la posición es no decreciente y el centro aumenta menos de ocho columnas. Esto prueba (2), incluyendo ambos lados de las marcas. Las pruebas son simultáneas para todos los óptimos de semilla. Todo elegido de una entrada maximiza entre sus propias puntas, por lo que también queda cubierto.

## 3. Piso y tope construidos en los relojes

En [213, §2](213_dos_caminos_disjuntos_en_un_tubo.md), 36039550c9df71a6, se puede fijar $\delta>0$ suficientemente chico según el exponente de [209, (2)](209_campo_en_tiempos_fisicos.md), a5a137f18955c4ec, al grado $\nu$. Se disminuye el margen $a$ para tener además $4a<\sigma\delta/2$ y $23a/3<\epsilon$. Con $J=\lceil q^{-4a}\rceil$,
$$
 \log^2 K_*\le (B-3)^2\log^2(1/q)\le J\le K_*^\delta,\qquad
       Cq^{-a}\le \tfrac12 K_*^\delta .
$$
Se tiene $K_*^{-\delta}\le1/3$ y $K_*/(3J)\ge q^{-(\sigma-4a)}/6\to\infty$. Todos los tamaños nominales son $\le\ell^\nu$. El entero $J$ crece con $1/q$ incluso si $\sigma$ se fijó muy pequeño.

Sea $V=\ell k$ la duración de una prueba y $d$ su avance entero. Si $d\in[k/2,2k]$, [217, (3)](217_origen_corriente_y_varianza_en_ventanas.md), 6fa2a83e64696512, da
$$
 H^+-Vv+rd=-V D(c,d/V)+M k^{1/3}B_{ij},\qquad
 \|B_{ij}\|_h\le C_{h,\nu},\qquad c=1/\ell,\quad M=\sqrt\ell.
$$
Es una estimación ordinaria por pareja determinista y para todo orden fijo. El cambio de duración por avance a $V/d\asymp\ell$ en [60, §3](60_centro_fisico_y_topologia.md) admite el grado fijo ampliado $\nu+1$. El centro exacto es $V G(d/V)$ por [208, (3)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd. La estimación de semilla de [217, §2] no exige condicionar en una entrada estacionaria.

En el tercio medio $k=K_*/3$. De (2), $|d-k|/k=O(q^{\sigma/3-a})=o(1)$. En [208, (6)] se puede tomar como parámetro $\max(c,d/V)$, pues ambas direcciones están entre la mitad de ese valor y él mismo. El término principal después de multiplicar por $V$ es
$$
       Mk(\sqrt{d/k}-1)^2\le M(d-k)^2/k.
$$
El residuo aditivo es $\le C Mk\ell^{-2P}$ para $P>\nu+1$, omitiendo una potencia adicional favorable. Así $0\le V D(c,d/V)\le C q^{-2a}S_*$. En acceso $H=H^+$ por [59, §2](59_transferencia_osbd.md). La probabilidad de acceso e infracción del piso con constante algo mayor es $\le C_h q^{2ah}$ por pareja. Una pareja sin acceso nunca es la restricción usada en esta comparación.

En un paso $k=K_*/(3J)$. Para las bandas ampliadas por $W_*$ se cumple
$$
       |d-k|/k\le C q^{-a}J K_*^{-1/3}
                       \le C' q^{\sigma/3-5a}=o(1)
$$
por $a<\sigma/20$. El radio adicional cubre también $\lambda_0 W_*(3J)^{-2/3}$. Por $D\ge0$ basta acotar la cola superior de $B_{ij}$, y la infracción del tope $J^{2/5} M k^{1/3}$ cuesta $\le C_h J^{-2h/5}\le C_h q^{8ah/5}$. No se requiere acotar el módulo del costo de curvatura por paso.

La cantidad de pruebas del tercio y de sus pasos, sumando las ventanas y las parejas de columnas, es a lo sumo
$$
   C q^{-2}(1+J)(1+q^{-a}W_*)^2
     \le C' q^{-D_1},\qquad D_1=2+6a+4(B-3)/3 .
$$
Se puede tomar $h>5(p+D_1)/(8a)$ para las dos uniones. Los centros de las bandas y su ensanchamiento son deterministas. Este cálculo evita aplicar un momento puntual a una pareja ya seleccionada por los relojes. El número de pruebas no incluye ninguna potencia de la duración física $\ell K$.

## 4. Por qué no se suma el fallo del paisaje

Tras trasladar el comienzo de la franja final y restar $\lfloor x-K_*\rfloor$ a las columnas, el error de centro es menor que uno. Los centros de las ventanas de un paso están en la banda de [213, §1] por $Cq^{-a}W_*+1\le K_*^\delta W_*$. Las puntas de la franja están en $[-K_*^2,K_*^2]$ porque $q^{-a}W_*=o(K_*)$. La longitud relativa del tercio es $1/3$, el paso tiene longitud relativa $1/(3J)$ y sus unidades son
$$
        W_{\rm paso}=W_*(3J)^{-2/3},\qquad
        S_{\rm paso}=M k^{1/3}=S_*(3J)^{-1/3}.
$$

Para centros fijados, [213, (2)] controla la media y el segundo momento del máximo por paso recortado a $[-D_0,J^{2/5}]$. En su prueba, $k\ge K_*^{1-2\delta}$ y el radio $R'=k^{\epsilon_{209}}$ de [209] supera $K_*^{100\delta}$ al fijar $\delta$ como en [213]. El costo para dichos momentos en el fallo del campo es $O((1+D_0^2+J^{4/5})(R')^{-100})=o(1)$ uniformemente. La ley del paisaje en ese paso sólo interviene en la estimación de momentos. Se conservan entonces $\mathbb E\widehat U_i\le-3d_0$ y $\mathbb E\widehat U_i^2\le C$ para cada elección determinista de ventanas. No se exige el acierto de [209] en la muestra usada para todas las ventanas.

En el fondo de Poisson fresco y para la lista fija de centros, los pasos son independientes. Con $\theta=J^{-2/5}$ se cumple $\theta\widehat U_i\le1$, luego $\mathbb E e^{\theta\widehat U_i}\le1-3d_0\theta+C\theta^2\le e^{-2d_0\theta}$ para $J$ grande. La probabilidad de que la suma recortada sea $\ge-d_0J$ es a lo sumo $\exp(-d_0J^{3/5})$. Ésta es la prueba creciente en el fondo. La prueba de §3 del presente dictamen reemplaza el último párrafo de [213, §2] sobre el tope simultáneo. Tampoco se usa el fallo $K_*^{-100\epsilon_{209}}$ de la construcción del piso en [235, §3].

## 5. Inserciones y selección de los caminos

Para una pareja determinista de extremos de la franja y una regla extrema se ordenan los certificados por cantidad de cobros, luego por la integral de la posición con el signo correspondiente y finalmente por un orden boreliano de listas. La integral es función de la lista y de la partida. Por [235, §§1 y 3] se realiza el mínimo o el máximo puntual, pues una diferencia estricta de posiciones persiste en un intervalo de duración positiva casi seguramente. Se descartan las simultaneidades y las marcas en los cortes prefijados. De hecho, si las posiciones son idénticas, las marcas de avance son forzadas y toda marca de la columna actual durante una permanencia debe cobrarse, ya que omitirla permitiría aumentar el premio sin cambiar el recorrido.

Para una lista factible fija $\xi$ de inserciones, las posiciones que dan los centros se conocen antes de muestrear el fondo $\eta$. El evento de que $\xi$ resulte elegida en $\eta+\xi$ es decreciente en $\eta$, ya que quitar puntos ajenos a la lista preserva su factibilidad y el orden de los competidores restantes. El evento de suma recortada se calcula en $\eta$ sin la lista insertada y es creciente por la opción de omitir marcas. La asociación de [213, §4] acota su intersección por la probabilidad de elección multiplicada por $\exp(-d_0 J^{3/5})$. La condición de banda de la lista se decide con $\xi$ y las puntas de la franja. Las condiciones globales de piso, tope y confinamiento de otros caminos se retiran antes de aplicar asociación.

Para justificar esa retirada, considérese en la muestra original un rival sin cobros comunes durante el tercio y próximo en todos sus cortes. Después de borrar la lista elegida en la franja, ese rival en el tercio usa solamente el fondo. El premio centrado de cada paso del rival en unidades del paso es menor o igual que el tope probado en la muestra original. El máximo en el fondo para ese paso domina este premio, y ambos recortes preservan la desigualdad. Al sumar se telescopan los avances efectivos del rival. Si su premio centrado del tercio es al menos $-d_0 J S_{\rm paso}$, se verifica necesariamente la prueba creciente en el fondo. Los máximos por paso no tienen que empalmar entre sí.

Al integrar por Mecke la masa de elección es a lo sumo uno para la pareja y la regla, porque se enumera una sola vez cada lista cronológica y hay a lo sumo una elegida en cada muestra. Esto retira el posible costo por la cantidad de listas aunque la duración física sea enorme. La unión restante cuesta a lo sumo
$$
     C q^{-2} K_*^4 e^{-d_0J^{3/5}}
       \le C q^{-2-4(B-3)}\exp(-d_0 q^{-12a/5})
       =O(q^p).
$$
Se incluyeron las dos reglas. No se aplicó la variante para una entrada independiente de [213, §5].

## 6. Cuenta y cuantificadores

Dentro del mismo dato y la misma ventana, dos elegidos con posiciones distintas en $T-s$ permanecen disjuntos desde allí. Si se encontraran, compartirían el prefijo extremo desde esa entrada al estado común, por sustitución. La afirmación incluye la posición posterior a cada marca y excluye cualquier cobro común. Sus restricciones a la última franja son los extremos de semilla entre sus respectivas puntas. El premio centrado del segundo en el tercio está por encima del piso de §3 y
$$
        d_0 J S_{\rm paso}
           =d_0 3^{-1/3}J^{2/3}S_*
           \ge d_0 3^{-1/3}q^{-8a/3}S_*
           > C q^{-2a}S_*
$$
para $q$ chico. Luego en algún corte del tercio la distancia supera $\lambda_0 W_{\rm paso}$.

Para $m\ge1$ representantes ordenados, uno por posición inicial de esa franja, el orden por destino permite sumar las diferencias entre vecinos en cada corte. Por (2),
$$
  (m-1)\lambda_0 W_*(3J)^{-2/3}
                \le (J+1)2Cq^{-a}W_* .
$$
Se obtiene $m\le C' q^{-a}J^{5/3}$. El caso vacío es inmediato. Sumando las ventanas resulta $C q^{-2-23a/3}\le C q^{-2-\epsilon}$. Todas las excepciones se definieron en los relojes mediante bandas y parejas deterministas, listas elegidas por una regla prefijada y pruebas de semillas. Ninguna une sobre precios ni condiciona en que una pareja sea la seleccionada por un perfil. No se obtiene una cota independiente del número de entradas para la unión de sus posiciones.

El ejemplo $K=(m/2)^{3/2}$, $q=m^{-1/5}$ verifica $q^{-7}=m^{7/5}\le K\le m^{8/5}=q^{-8}$ para $m$ grande, manteniendo además la hipótesis $K\le\ell^\nu$. El margen $a$ y los órdenes de momento dependen de los parámetros fijos de §1. El argumento no da uniformidad al enviar $\sigma$ a cero o $B$ a infinito.

Cotejé los [dictámenes de 213](revision_213.md), [217](revision_217.md), [234](revision_234.md) y [235](revision_235.md) en las versiones indicadas. El paso nuevo se apoya en los resultados locales del eje. Se mantienen los alcances de las comparaciones de [213, §6], [234, §6] y [235, §5] con la línea de densidad fija, sin usar su control interior de ramas ni una estimación uniforme de sus constantes al variar la pendiente.
