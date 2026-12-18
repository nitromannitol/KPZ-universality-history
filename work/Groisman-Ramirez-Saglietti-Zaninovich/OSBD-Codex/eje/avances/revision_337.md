# Revisión independiente de [337] · Conteo de brechas pequeñas

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [337, §§1–3](337_contar_brechas_pequenas_en_tiempos_separados.md), SHA-256 `adc9cc1f1bbfd91ca078a51a250a5f503a2be9c94d7dd04604654a791072aabe`. Cotejé los dos cambios respecto de `f8b7926e4db36b9f`. La introducción precisa que el antecedente puntual es una cota superior y el enunciado de (1) fija $f,m,D$ de manera determinista. Considero demostradas las cotas (1)–(5) y la inclusión final para [125] en el rango de [337]. No encuentro objeciones pendientes.

## 1. Ley, dependencias y rango

Las probabilidades y momentos corresponden a la ley ordinaria de relojes de Poisson independientes de tasa uno. Las siguientes son las versiones cotejadas, identificadas por prefijos SHA-256.

* [119, §1](119_anticoncentracion_con_testigo_de_un_solo_lado.md), `7841aac02710d3de`, y [02, §1](02_induccion_cajas.md), `c96ff8c783388a64`, para la ventana, los cortes y la herencia del déficit.
* [124, §§1 y 3](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md), `1ad62b6c014b26ef`, y [130, §§1, 2 y 6](130_dos_cadenas_disjuntas_con_una_salida_comun.md), `89ff194cf1a01285`, para la duplicación y el máximo de dos cadenas.
* [08, (2) y §3](08_geometria_minima.md), `e290b22afb1755c4`, y [07, (MC3) y §2](07_tres_brazos.md), `8ccef29692a96d46`, para la duración simultánea, los incrementos y el bloque artificial.
* [69, §2](69_bordes_colas_superiores.md), `ebda35bf0b91e533`, y [113, (2)](113_colas_de_charlier_por_el_semigrupo.md), `46a233703d175e83`, para las longitudes y la repulsión a tiempo determinista.
* [125, (1)–(2)](125_desplazamientos_en_una_malla_y_momentos_del_peso.md), `6071775aa29ce05a`, para el criterio de nodo malo.

Las dos desigualdades de $D$ implican $m\ge\ell^{6\eta}$, $R\ge\ell^\eta$. Si $D\le s_r$, entonces $r\ge\ell^{3\eta}$. Para cada polilogaritmo fijo $K$,

$$
  \frac{K w_r}{r\lambda}\le C K r^{-1/3}=o(1),
  \qquad \frac{K w_M}{M\lambda}=o(1).
$$

Por los márgenes de $f-m$ y $f$, las ventanas de entradas, salidas y marcas, aun ampliadas en $K w_r$ y redondeadas, quedan dentro de los tiempos de la caja. Todos los grados son fijos. Las constantes de regularidad se pueden elegir antes de mirar cualquier cadena.

## 2. De la brecha a un ensayo que lee sólo la región

En el corte testigo $y$ de $A_i$, Greene en la palabra duplicada da dos cadenas disjuntas de peso conjunto $C_f(y)+B_f(y)=2C_f(y)-G_f(y)$. Una cadena débilmente creciente toma a lo sumo una letra de cada par duplicado por su orden decreciente. En consecuencia, hasta su entrada al resto, el número de letras de las copias que utilizó está acotado por el valor de $C_k$ en ese corte. Se puede sustituir su prefijo por uno óptimo real sin perder peso. Los prefijos pueden compartir marcas. Las últimas $m$ filas conservan la disjunción y cada cadena real tiene peso a lo sumo $C_f(y)$. Por tanto ambos déficits son a lo sumo $K_1D$. La sustitución de un tramo por su libre entre cortes demuestra la misma cota en las últimas $r$ filas para cada cadena, sin imponerle la disjunción al libre de comparación.

Escribo $b=K_1D$. Para $h\ge r/2$ en los usos de [08, (2)] se cumplen
$$
 h\gg\log^{12}(2+\ell),\qquad
 b/s_h\le 2^{1/3}K_1,\qquad
 h^{-1/3}\sqrt{\Lambda+b/s_h}=o(1).
$$
Esto incluye $D=s_r$. Primero aplico esa estimación al prefijo de $f$ filas con pendiente $y/f\asymp\ell$ y subfranja final de altura $r$. La desviación de la duración respecto de $ry/f$ es a lo sumo $K w_r$. Como $|y-y_i|\le K_0 D^2\le K_0 w_r$ y
$$
   r|y/f-\lambda|\le CK(r/M)w_M=CK(r/M)^{1/3}w_r ,
$$
vale (4) para ambas entradas con un $K_3$ uniforme.

Ahora fijo ese $K_3$. Para toda pareja admitida $(a,y)$ la pendiente $\theta=(y-a)/r$ satisface $r|\theta-\lambda|\le (K_3+K_0)w_r$. En una cadena casi óptima entre esos cortes, para la frontera tras la fila $l$ sea $z_l$ su corte. Aplicar [08, (2)] al lado más largo y usar la suma exacta de duraciones da
$$
 |z_l-y+(f-l)\theta|\le K w_r,\qquad
 |z_l-y_i+(f-l)\lambda|\le K' w_r.
$$
Los extremos satisfacen la segunda cota directamente. Una marca de la fila $l$ cae entre $z_{l-1}$ y $z_l$. El desplazamiento entre centros vecinos es $\lambda=O(w_r)$, que se absorbe en $K_2$ elegido al final. La regularidad es simultánea en las cajas y en los lados de los saltos. Este orden de elección contiene en $\mathcal T_i(r)$ tanto las marcas de las cadenas testigo como las de los óptimos verdaderos para cualquier par admitido.

El ensayo $B_i(r)$ es medible en la restricción indicada. Se puede partir cada intervalo de cortes por los tiempos de las marcas locales y sus dos lados, y comprobar con listas finitas las condiciones de entrada, salida común, disjunción y déficit. Sólo se restringen las marcas cobradas. Para una región recortada, sus libres son a lo sumo los completos. En el evento regular anterior ambos valores coinciden simultáneamente. Así $A_i$ implica $B_i(r)$ allí, y $B_i(r)$ implica allí dos cadenas de déficit $\le b$ frente a los libres completos.

## 3. Precio del ensayo local y errores aditivos

Invierto el tiempo y las filas. Las entradas ordenadas $a\le a'$ pasan a ser dos salidas desde un origen común. Para el libre $V(x,y)$ de esas $r$ filas y su segunda longitud $V_2(x,y)$, el máximo de la suma de las dos cadenas disjuntas vale
$$
 V(a,y)+V(a',y)-\min_{a\le x\le a'}(V(x,y)-V_2(x,y)).
$$
En efecto, en la palabra invertida se añade tras la salida temprana un bloque de longitud superior a la de la palabra, de letra mayor que todas las reales. En un óptimo doble se usa el bloque y se lo puede adjudicar entero a una cadena, que se detiene allí en las letras reales. Recíprocamente se lo agrega a la cadena de salida temprana. Restando su longitud de la suma de las dos primeras filas queda la fórmula por el cálculo del primer bloque de [07, §2]. Vale también en la igualdad de salidas. La inversión conserva las longitudes por Greene. Por consiguiente hay un corte $x$ con brecha sin escalera $\le 2b$.

Se redondea $x$ en la ventana (4) y se mueve $y$ a $y_i$. El corredor de duraciones se mantiene en $r\lambda+[-K,K]w_r$. En [07, (MC3)] se tiene $W=\lambda r^{2/3}\asymp w_r$, y el módulo alcanza todos los incrementos hasta $2W$, incluso si $D^2/W$ es pequeño como potencia. Si un recorrido supera $2W$, se subdivide en $O(K)$ partes, cada una de longitud a lo sumo $K D^2$. En cada variación se cancela la deriva de las dos líneas, con el signo correspondiente a la punta movida. El costo total en la brecha es $\le KD$.

El anclaje aleatorio del extremo opuesto tampoco agrega una hipótesis. Cada longitud individual es monótona por inserción en un extremo y por inversión en el otro. Se encierra cualquier par real entre los pares enteros interior y exterior, que difieren en a lo sumo una unidad por extremo. La diferencia de sus longitudes cuesta $O(K)$ por (MC3) en anclas enteras de ambas orientaciones. Este encierro cubre ambos lados del salto. Las uniones para la regularidad se realizan antes de seleccionar las puntas.

Hay $\le K w_r/D^2$ pares deterministas porque $D^2\le w_r$ y la salida se redondea a un solo punto. Para cada duración $t$ resultante, $t\ge r$ y $\sqrt t\,r^{-1/6}\asymp s_r$. La brecha estricta añade una unidad. [113, (2)] para $J=2$ admite todo umbral $\ge1$ ajustando la constante. Se paga en total
$$
       K\frac{w_r}{D^2}\left(\frac{D}{s_r}\right)^3
                 =K\frac D{s_r}.
$$
Este paso usa cajas completas deterministas. Sea $E$ la regularidad simultánea de duraciones y módulos, y $U_i$ la unión de tales pruebas de brecha a extremos deterministas. Las inclusiones útiles son
$$
       A_i\cap E\subset B_i(r),\qquad
       B_i(r)\cap E\subset U_i .
$$
Así $\Pr(A_i\setminus B_i(r))\le\Pr(E^c)$ y $\Pr(B_i(r))\le\Pr(U_i)+\Pr(E^c)$. Esto da (3). No se usa una ley de Charlier para el libre recortado, ni se exige la hipótesis de separación por potencia entre $D$ y $s_r$ de otros pasos de [130].

## 4. Elección de los radios y momentos

Sea $q$ el número de índices distintos en una tupla del momento. Para $q=1$ se toma $r_1=m$ y el factor de (5) es $R^{-1}$. Para $q>1$ se decide cada radio sólo con la tupla ordenada y los datos deterministas. Si falla la existencia del radio, $a_j<K_4 w_1/D^2\le K_4$. Si existe pero $s_{r_j}<D$, entonces $r_j<m$ y
$$
     D^2 a_j/K_4<w_{r_j+1}\le 2^{2/3}w_{r_j}<2^{2/3}D^2.
$$
En ambos casos el costo uno lo cubre una constante por $\sqrt{K_4/a_j}$. Si se ensaya y $r_j<m$, la misma maximalidad da $D/s_{r_j}\le 2^{1/3}\sqrt{K_4/a_j}$, y si $r_j=m$ se tiene $D/s_m=1/R$.

Para dos índices ensayados, cada $a_j$ es a lo sumo la distancia entre sus índices. En toda fila común la suma de semianchuras es a lo sumo $2K_2/K_4$ veces la distancia temporal entre centros, luego a lo sumo su cuarta parte. Con $J$ el conjunto ensayado, en la ley original se obtiene
$$
 \Pr\Big(\bigcap_{j=1}^q A_{i_j}\Big)
 \le \Pr(E^c)+\prod_{j\in J}\Pr(B_{i_j}(r_j)).
$$
La independencia es de las restricciones de Poisson a regiones deterministas disjuntas. Al acotar cada probabilidad por el mínimo de uno y la primera línea de (3), el error aditivo agregado está acotado por la suma de los errores individuales. Como $a_j^{-1/2}\le l_{j-1}^{-1/2}+l_j^{-1/2}$, las cotas anteriores dan (5) con factores polilogarítmicos.

Para cada monomio no nulo, con $b'$ elecciones de $R^{-1}$, las distancias finitas tienen multiplicidades $v_j\in\{0,1,2\}$ y $\sum v_j=q-b'$. La multiplicidad dos da una suma armónica. Con $N\ge1$ el precio de primer índice y distancias es a lo sumo
$$
 K_p N^{1+\sum_{j<q}(1-v_j/2)}R^{-b'}
  =K_p(\sqrt N)^{q-b'}(N/R)^{b'}.
$$
El número de asignaciones de los $p$ lugares a los $q$ índices distintos está acotado en función de $p$. Los indicadores son idempotentes. La suma de excepciones cuesta a lo sumo $C_p N^p O_P(\ell^{-P})$, absorbible en (1) al fijar $P$ después de $p$ y del grado de la ventana. El caso vacío es inmediato.

## 5. Simultaneidad y uso en [125]

Con $u=s_H/D\ge R\ge1$, la condición $N\le C(1+u^2)$ implica $1+\sqrt N+N/R\le C' u^2/R$. Fijados $\epsilon>0$ y el exponente del fallo, Markov en (1) cuesta $K_p\ell^{-\epsilon p}$ por segmento con el umbral $\ell^\epsilon(1+\sqrt N+N/R)$. Se elige $p$ después del grado de la familia y de la potencia requerida. El número de nodos por malla es $\le 1+K w_M/D^2$, y el número de segmentos es a lo sumo cuadrático en él. La desigualdad para $u$ se usa después de esta unión, sin unión adicional sobre $H$. Traslaciones deterministas y reflexión simultánea de tiempo y filas preservan la ley requerida.

En la aplicación a [125] se toma $d=D$. Las dos mitades de $I_j$ tienen largo $D^2$. (MC3) para $C_f$ en el corredor da $n_j=2(1+\lambda^{-1/2})D^2+O(KD)$, desequilibrio $O(KD)$ y desviación de la cuerda $O(KD)$. Se puede elegir $Q$ de [125, (1)] para el fallo común requerido. Si el nodo es malo en esta regularidad, falla [125, (2)]. Con $H_{\rm tubo}=1000QD$ se obtiene un corte en $I_j$ con
$$
      G_f\le 4H_{\rm tubo}+QD+1\le 4002QD ,
$$
permitiendo una unidad al aproximar el ínfimo. Queda la inclusión con $K_0=1$ y $K_1=4002Q$. Se refiere al perfil original y no requiere un máximo relevante de dos caras. El alcance de (2) permite seleccionar después segmentos de las mallas cubiertas. La estimación de (1) es para parámetros deterministas, y la prueba no condiciona la ley a información obtenida de las propias brechas.
