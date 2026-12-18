# Revisión adversarial de [234] · Tres ramas hasta una escala variable

**14 de diciembre de 2026. Dictamen favorable a (1)–(5) y al corolario de la punta común.** Revisé [234](234_tres_ramas_hasta_una_escala_variable.md), SHA-256 de prefijo 3c79021eab564029. No encontré una brecha. En el corolario se conserva la ventana final de (1) y se cuentan los antepasados de los caminos inferiores. La cota de (1) admite la selección de todos los extremos y caminos dentro de las ventanas una vez observados los relojes. Los centros, la escala y los tiempos de las ventanas son parámetros deterministas. La ley es la ordinaria de los relojes.

## 1. Ventanas de partida y de llegada

Usé [226, §1, (1)](226_puentes_y_localizacion_condicionada.md), 31a8734cf948851f, y [233, §1, (1)](233_tres_caminos_en_una_franja.md), d2cb479901239fb8, con los alcances de los [dictámenes de 226](revision_226.md) y [233](revision_233.md). En particular, [226, (1)] permite cualquier parámetro de cola mayor o igual que uno. La condición adicional sobre el producto de ese parámetro y el ancho en [226, §2] pertenece a la estimación con discrepancia. Aquí sólo se usa la cota de la losa sin condicionar.

Para $r=2^{-Jm}$ y $n=3Jm$, los cortes $u_0=0$, $u_n=1-r^3$ dejan avances nominales $K_l$ hasta el destino. En particular
$$
  \ell\ge r^{-10/\nu},\qquad
  r^{-7}\le K_n=r^3K\le K_l\le\ell^\nu,\qquad
  W_n=r^2W .
$$
El último $q_n$ de (2) corresponde al corte de disjunción. El destino está a tiempo $T$. De $Tu_l$ a $T$ la duración es $\ell K_l$ y $Tu_{l+1}$ es el punto medio. Para $0\le l<n$ la diferencia de los radios de §2 dividida por $K_l$ se acota por
$$
         2(C_0+1)r^{-a} K_l^{-1/3}
             \le 2(C_0+1)r^{7/3-a}.
$$
Es menor que $1/2$ para $r$ chico. Lo mismo vale si $2^{-n}\in[r^3,C_*r^3]$, pues $W_n\ge r^2W$ sigue cubriendo el radio final una vez multiplicado por $r^{-a}$.

En el acierto simultáneo de las estimaciones de [226], todo camino con $q_l\le C_0r^{-a}$ se puede restringir a esta losa sin perder optimalidad. Al dividir por $W_{l+1}=2^{-2/3}W_l$ el factor de ambos radios es $2^{-1/3}$, con un factor adicional $W_n/W_l\le1$ para el radio final. Basta tomar
$$
       C_0\ge \max\left\{1,
       \frac{2^{-1/3}+14\cdot2^{2/3}}{1-2^{-1/3}}\right\}.
$$
Esto prueba la inducción de (2). El orden de cola $s>(p+1)/a$ sirve para obtener un fallo $O(r^p)$ después de sumar $O(\log(1/r))$ estimaciones. El solapamiento de esas losas es irrelevante para la unión. Las ventanas se fijan de antemano y el evento favorable cubre toda elección de los puntos intermedios.

## 2. El campo local de excesos y sus momentos

Para $1\le l<n$, el tiempo de $u_{l-1}$ a $u_l$ es el doble que el de $u_l$ a $u_{l+1}$. El avance del puente es $K'=3K_l/2$, el ancho es $W'=(3/2)^{2/3}W_l$ y se usa la fracción $2/3$ de [226]. Se cumple $3r^{-7}\le K'\le 3K/4\le\ell^\nu$. Por $W_{l-1}=2^{2/3}W_l$ y $W_{l+1}=2^{-2/3}W_l$, el cociente entre la diferencia absoluta de radios y $K'$ es $O(r^{7/3-a})$ incluso tras redondear $j,k$ hacia arriba. Así se cumplen todas las restricciones de [226] a la vez.

Con los parámetros fijados hay un número finito de columnas entre las ventanas extremas, y casi seguramente sólo una lista finita de marcas relevantes. Se puede calcular $U_l$ con esas marcas, tomando uno cuando no hay puentes. Los equilibrios auxiliares de la demostración de [226] ya se integraron. Para $z\ge 14(3/2)^{2/3}$ una violación de (3) con $U_l$ sustituido por $z$ exige un fallo de [226] para algún par $j,k$ con parámetro
$$
         \frac{z\sqrt{1+j+k}}{14(3/2)^{2/3}}\ge1 .
$$
Al orden $s>\max(4,p)$ la unión cuesta a lo sumo
$$
 C_s z^{-s}\sum_{d\ge0}(d+1)^{1-s/2}\le C'_p z^{-p}.
$$
Para $z$ menor basta aumentar la constante. Para obtener el momento $2h$ se elige $p>2h$. No aparece un factor creciente por el número de radios ni se postula una cola condicionada al acceso.

Cada $U_l$ es función de los relojes de $[Tu_{l-1},Tu_{l+1})$. Los intervalos de una paridad son disjuntos, con las marcas de los tiempos deterministas ausentes casi seguramente. Esto da independencia en cada paridad bajo la ley original. El evento (2) no se incluye en la definición del máximo ni se impone al estimar sus momentos.

En (2) se eligen los enteros superiores de los radios de los vecinos. El costo de ese redondeo es constante en la parte lineal y se absorbe en la raíz por un factor absoluto. Escribiendo
$$
 \sigma=\frac{2^{2/3}+2^{1/3}}3<1,\qquad
 \eta=\frac{1-\sigma}4,\qquad \theta=\sigma+2\eta<1,
$$
Young permite sumar $\eta$ a cada coeficiente vecino dejando $C U_l^2$, ya que $U_l\ge1$. Para la matriz $P$ de vecinos con filas de borde nulas se obtiene $q\le Pq+w$ con $w_0=w_n=C_0r^{-a}$ y $w_i=C U_i^2$ en el interior. Las potencias tienen normas de filas $\le\theta^j$ y $(P^j)_{li}=0$ si $j<|l-i|$. El resto $P^jq$ tiende a cero y la suma de los coeficientes en $(l,i)$ es $\le\theta^{|l-i|}/(1-\theta)$. Esto da (4) con $C_1$ absoluto, simultáneamente para todos los testigos de las ventanas.

## 3. Cantidad de franjas descartadas

Sirven, por ejemplo, $\epsilon_0=\epsilon/8$ y $\beta=\epsilon/16$. Se fija $\zeta>0$ por [233] para $\epsilon_0$ y se toma $D=2^{J\zeta}$. Si el término de borde de (4) supera $D/2$ en $l$, entonces
$$
     \min(l,n-l)<
     \frac{\log(4C_1)+a Jm\log 2-\log D}{|\log\theta|}.
$$
En la lista de extremos $0,3J,\ldots,3Jm$ esto afecta a lo sumo $C(1+am)$ puntos, cada uno incidente en hasta dos franjas. Al elegir $a$ pequeño y después $m$ grande la pérdida es $\le\beta m/2$ franjas. El argumento usa el paso $3J$ y un $C_1$ independiente de $a,J,m$.

Para la parte restante se toma $M=cD$ con $c$ como en §4. Si en un extremo $l$ la parte aleatoria de (4) supera $D/2$, algún $i$ satisface $U_i^2>M$ y
$$
              |l-i|<\frac{2}{|\log\theta|}\log(U_i^2/M).
$$
En una lista de paso $3J$ la cantidad de puntos en ese intervalo es a lo sumo $Y_i$ del texto con $C_\theta=4/(3|\log\theta|)$. El mayorante real sirve sin redondearlo. En particular más de $\beta m$ franjas malas exige $\sum_iY_i>\beta m/4$ una vez descontado el borde.

Elijo $B$ con $B\beta/8>6\log 2+1$ y luego $h\ge B C_\theta$ con $h\zeta\log 2>B+2$. Con el orden de momento ya fijo,
$$
   \mathbb E(e^{BJY_i}-1)
    \le e^{BJ} M^{-h}\mathbb E U_i^{2h}
    \le C_h c^{-h} e^{-(h\zeta\log 2-B)J}.
$$
El primer paso usa que en $U_i^2>M$ la razón elevada a $B C_\theta$ se puede aumentar a la potencia $h$. El último miembro es $\le e^{-J}$ para $J$ grande, uniformemente en los índices y tamaños admisibles una vez que $r$ es suficientemente pequeño. La uniformidad en $J$ de la constante de momento procede de la suma infinita de §2 y de [226]. Se puede cumplir cualquier umbral de $\ell$ para ese orden gracias a $\ell\ge r^{-10/\nu}$.

Una paridad debe sumar más de $\beta m/8$. Por (5) y la independencia dentro de esa paridad, la unión de las dos colas se acota por
$$
       2\exp\{-BJ\beta m/8+3Jm e^{-J}\}\le 2r^6
$$
para $J$ suficientemente grande. Se paga aparte el fallo de (2) con $p=6$. Ni (2) ni la franja de un ensayo posterior intervienen como condicionamientos en esta estimación.

## 4. Ensayos y paso a radios variables

Para $l=3Jk$, $h=l+3J$, $b=1-\lambda^3$ se tiene
$$
  T(u_h-u_l)=b\ell K_l,\qquad i(u_h)-i(u_l)=b K_l,\qquad
  W_h=\lambda^2 W_l .
$$
El parámetro de tamaño que entra en [233] es $K_l$. El avance físico de la franja es $bK_l$. Los radios $D W_l$ y $D\lambda^2 W_l$ son exactamente los de esa nota, $b\in[1/2,1]$ y la traslación de tiempos y centros es determinista. Se aumenta $J$ para que además $\lambda=2^{-J}$ sea admisible en [233] y $1/J<\epsilon/2$. Sólo con $J$ ya fijo se pide $r$ suficientemente pequeño para superar a la vez los umbrales de [233] en $\ell$ y $K_l$, por $K_l\ge r^{-7}$ y $K_l\le\ell^\nu$. Se puede hacer la elección de $a$ por la pérdida de borde antes de fijar los órdenes de cola de (2). No hay dependencia circular entre esos órdenes, $J$ y el umbral de $m$.

Cada evento de éxito de [233] es un evento de relojes de su franja, con ventanas deterministas. Las franjas se pueden leer semiabiertas, con sus posiciones en las dos puntas, y los eventos son independientes. Los radios buenos juzgados por (4) sí pueden depender de los relojes de varios ensayos. La implicación válida es determinista. En (2), la terna de (1) restringida a cualquier franja buena cae entre sus ventanas, es óptima por sustitución y conserva la disjunción en ambas puntas y en todas las lecturas interiores. Por tanto se requieren éxitos en al menos $\lceil(1-\beta)m\rceil$ franjas salvo la excepción ya acotada. Uniéndolos sobre sublistas deterministas, sin condicionar en cuáles son buenas, resulta
$$
    C r^6+2^m\lambda^{(3-\epsilon_0)(1-\beta)m}
       = C r^6+r^{(3-\epsilon_0)(1-\beta)-1/J}
       \le C' r^{3-\epsilon}.
$$

Para $r$ pequeño general se toma $r'=\lambda^{\lfloor\log r/\log\lambda\rfloor}$. Entonces $r\le r'<r/\lambda$, $K\ge(r')^{-10}$ y el intervalo de disjunción requerido para $r'$ está contenido en el de $r$. Dados factores fijos $F_0,F_1>0$, se cumple
$$
  F_0r^{-a/2}\le (r')^{-a},\qquad
  F_1r^{2-a/2}\le (r')^{2-a}
$$
en cuanto $F_0 r^{a/2}\le\lambda^a$ y $F_1 r^{a/2}\le 1$. Así se obtiene un único exponente positivo final $a/2$ y la pérdida $\lambda^{-(3-\epsilon)}$ es constante. Los $m$ acotados y los $r$ separados de cero se cubren por probabilidad uno, con constantes que pueden depender de los factores fijados. Esta uniformidad es por elección determinista de los parámetros de (1) y no requiere una tasa en $\lambda$ del paso al paisaje.

## 5. Punta común y empates

En la lectura de [59, §2](59_transferencia_osbd.md) se distingue el estado inmediatamente antes de una marca del inmediatamente posterior. Todo óptimo desde un perfil, fijado su origen, maximiza entre sus propias puntas. Desde un estado en que coinciden dos elegidos hacia una misma punta, el sufijo de cada uno es óptimo entre dicho estado y la punta. El precio de entrada y el premio acumulado por su prefijo quedan fijos al ensayar otra continuación. Si algún sufijo óptimo bajara la posición en siquiera un instante para uno de los elegidos, su sustitución contradiría la propiedad de mínimo en posiciones de [227, §2](227_bloque_corto_en_el_eje.md). Los dos sufijos tienen por ello idénticas posiciones aunque los prefijos provengan de perfiles diferentes.

En un contacto previo a la marca el sufijo dispone de ella, en un contacto posterior queda imputada al prefijo si se cobró. Una coincidencia entre lecturas de lados opuestos sin coincidencia en un mismo lado exigiría movimientos simultáneos a columnas diferentes. Eso se excluye casi seguramente. Dos caminos distintos en el corte no pueden haberse tocado desde el inicio hasta ese corte, incluyendo los extremos. Esto prueba el corolario para toda punta común en la ventana final y orígenes en la inicial. La tercera rama puede proceder de una entrada distinta, y el argumento cubre simultáneamente todas las elecciones admitidas. La condición de inferior importa para esta deducción a partir de tres posiciones distintas. La propia (1) admite cualquier empate si se verifica directamente la disjunción pedida.

## 6. Procedencia del argumento

Cotejé en lectura el 14 de diciembre de 2026 el [tomo VIII, caps. 179 §3 y 180 §2](../../avances/objetivo_2/manuscrito_saltos.md), 9566b0e75bf78ac0, y el [tomo IX, cap. 190 §§2–3](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7. Las revisiones de [VIII, §§8 y 14](../../avances/objetivo_2/saltos/revision.md), c6c8b8635ce08111, y [IX, §§1–2 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, son favorables en sus respectivos regímenes. En VIII la cota de la cuerda se apoya en la forma en direcciones interiores, con variables de tramos independientes. En IX se ensayan tres perfiles prolongados revelando el pasado de cada franja.

Aquí la cota sobre puentes de dos tramos se prueba con [226], se conservan las dos paridades para la cola y se itera la estimación de todos los óptimos de [233] con ventanas fijas. La pendiente nominal de estos tramos sigue siendo $1/\ell$, y en las barreras de [226] sólo cambia por factores entre $1/2$ y $3/2$, admisibles en [217, (1)](217_origen_corriente_y_varianza_en_ventanas.md) ampliando el grado polinómico fijo. No se transporta ninguna constante de un compacto de pendientes interiores al eje. La contracción, la cuenta espaciada y la unión final quedaron verificadas en las unidades locales. Ningún paso necesita como hipótesis la conclusión de tres ramas a razón variable.
