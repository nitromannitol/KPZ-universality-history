# Momentos del peso cuando hay pocos nodos activos

**13 de diciembre de 2026.** En [136], si el grupo de la izquierda tiene pocas filas y está cerca del corte, la mayoría de los desplazamientos son nulos. La prueba de momentos de [125] puede contar sus índices después de la cancelación. Esto evita una pérdida en la escala de $\ell^{3/4}$ filas.

## 1. Resultado

Trabajamos con [136, §§1 y 3], en particular $H\le\ell$, $A_0=B_0=\varnothing$, cargos cero y $b=B=\lceil\ell^\xi\rceil$. Pedimos además $H/M\le\ell^{-c}$ con $c>0$ fijo y que
$$
                      m\le f-i\le C_0 H\qquad(i\in A)
$$
con $C_0$ fijo. Sea $S_u=\sum_{j=1}^u W_j$ para el cambio de la cara izquierda, $g_j=[C(x_j)-C_A(x_j)]_b$, $C=C_f$ y la malla de [126, §2]. Escribimos $q_h=h/\ell$, $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$, y $K$ para potencias de logaritmo, en la ley de [119, §1]. Si $m> C_0H$ el grupo es vacío y no se requieren estimaciones. Para todo $\epsilon>0$, salvo fallo de potencia arbitraria,
$$
       \max_{u\le N}|S_u|
          \le C_\epsilon\ell^\epsilon
                \frac{b s_M}{d^2}\sqrt{q_H+w_H/w_M}.               \tag{1}
$$
En consecuencia, en [136, (1)] y en su versión con [136, (2)], se puede multiplicar **cada factor** $b s_M/d^2$ del lado derecho por
$$
                         \sqrt{q_H+w_H/w_M}.                       \tag{2}
$$
No se requiere una hipótesis de independencia de los déficits en la malla.

## 2. Número de desplazamientos no nulos

En el corredor de los nodos $|x_j-f\lambda|\le K w_M$ tenemos $x_j/f=\lambda(1+O(K M^{-1/3}))$ pues $f$ posee márgenes de proporción fija. Si $g_j\ne0$ la canónica inferior hasta $x_j$ omite alguna fila de $A$. Para localizarla agrupamos las filas por $h=2^a m$, $a\ge0$ entero, con $h\le C_0 H$, $h\le f-i<2h$. Se usa la banda $P_h$ entre las fronteras $f-3h$ y $f-\lfloor h/2\rfloor$, con todos los índices de ese grupo interiores a distancia $\gtrsim h$ de los dos bordes. Todo cabe para $\ell$ grande.

Dividimos el corredor en celdas deterministas de longitud $w_h$ con centros $x$. Para una de esas celdas las entradas y salidas de las canónicas de sus nodos en $P_h$, salvo excepción de potencia arbitraria simultánea, están en los intervalos
$$
        x-3h\lambda+[-K_1 w_h,K_1 w_h],\qquad
        x-\lfloor h/2\rfloor\lambda+[-K_1 w_h,K_1 w_h].            \tag{3}
$$
En efecto se aplica [08, (2)] en los sufijos de la cara y se usa $\ell h M^{-1/3}\le C w_h$. Por herencia entre ambos cortes se obtiene la canónica libre de la banda.

Expliquemos cómo efectuar el ensayo de omisión en (3) con datos disjuntos para centros suficientemente separados. En la fila $l$ de la banda retenemos sólo los relojes en
$$
        [x-(f-l)\lambda-K_2 w_h,\ x-(f-l)\lambda+K_2 w_h] .       \tag{4}
$$
Aquí $K_2$ es un polilogaritmo determinista que se fija después de $K_1$. Todas las cadenas libres óptimas de $P_h$ entre extremos cualesquiera de (3) sólo usan esas marcas, en la regularidad simultánea de [08, (2)]. En efecto la duración de la banda en (3) le da una pendiente que difiere de $\lambda$ en relativo $\le K h^{-1/3}$. Para cada frontera interior se aplica la cota de duración en el más largo de los dos tramos hasta los extremos de la banda. Abarca al menos media banda. Los dos tiempos extremos del tránsito en una fila quedan entonces en (4) aumentando $K_2$, pues $\lambda\lesssim w_h$. Esto incluye las convenciones laterales. Al borrar el resto de las marcas la colección de cadenas óptimas en marcas es idéntica. La regla de últimos cruces en tiempo físico también lo es, ya que se pueden conservar todos los cortes óptimos de esas cadenas y no aparecen nuevos.

Sea $E_x$ la existencia, en los datos de (4), de una canónica libre entre extremos de (3) con una omisión en el grupo. El ensayo se lee sólo en (4), con ambas listas de extremos sin fijar. Bajo la ley marginal de estos datos,
$$
                  \Pr(E_x)\le K q_h+O_{A_*}(\ell^{-A_*})           \tag{5}
$$
para cualquier potencia de excepción prefijada, ajustando $K_2$. Se completa (4) por relojes independientes y se usa la coincidencia recién probada. Para las bandas completas, basta subdividir cada uno de los intervalos de (3) en $K$ celdas de anchura $w_h$ y aplicar [08, (6)] al intervalo interior del grupo. Es importante que el costo de coincidencia se aplique en la ley incondicional, antes de contar éxitos en celdas distintas. Todos los sucesos se pueden decidir con palabras finitas y los lados en los extremos.

Los ensayos $E_x$ son independientes en cada clase de índices de celda módulo $\lceil 3K_2+4\rceil$, pues en cada fila las ventanas temporales son disjuntas. El corredor contiene $\le K w_M/w_h$ celdas. Por el momento exponencial de la suma de indicadores independientes, para un grupo de filas de escala $h$ el número de celdas con éxito es simultáneamente
$$
                     \le K\big(1+q_h w_M/w_h\big)                 \tag{6}
$$
salvo fallo de potencia arbitraria. En efecto para media total $v$ en una clase la probabilidad de superar $2v+t$ es $\le e^{-t}$ y se toma $t$ múltiplo suficientemente grande de $\log(2+\ell)$.

Cada celda contiene a lo sumo $1+w_h/d^2\le C w_h/d^2$ nodos por $d\le s_m\ell^{-\eta}$ y $h\ge m$. Todo nodo de desplazamiento no nulo fuerza uno de los ensayos, salvo la excepción común. Por (6), sumando las escalas,
$$
          N_{\rm act}:=\#\{j:g_j\ne0\}
               \le K\frac{w_H+q_H w_M}{d^2}                       \tag{7}
$$
con fallo de potencia arbitraria. El máximo determinista de $N_{\rm act}$ es polinómico. Para cada momento fijo se obtiene la correspondiente cota de momento a partir de (7), porque $(w_H+q_H w_M)/d^2$ está acotado por abajo por una constante positiva.

## 3. Potencias pares

Fijamos un entero $p\ge1$ y un segmento determinista de índices. Desarrollamos la potencia $2p$ de la suma de pesos de una paridad. **Antes** de usar (7), el argumento de [125, §3] elimina con error menor que cualquier potencia total los productos que contienen algún índice de multiplicidad uno. En efecto se usa el tubo del nodo de esa aparición, donde los demás pesos de la misma paridad son constantes al variar el reparto, y se aplica la identidad de media de un peso. No se fija en esa identidad la cuenta de (7).

Cada producto restante implica a lo sumo $p$ índices distintos. Como $W_j=0$ para $g_j=0$, en cada realización hay a lo sumo $C_p N_{\rm act}^p$ de estos productos con valor no nulo. Su módulo está acotado por $(K b/d)^{2p}$ por [125, (4)]. Así, sumando las dos paridades,
$$
             \mathbb E |S_u|^{2p}
                 \le K_p (b/d)^{2p}
                          \left(\frac{w_H+q_H w_M}{d^2}\right)^p .
$$
Por Markov con $p$ suficientemente grande y unión en los índices se concluye (1).

En [126, §3] y [136, §3] se utiliza el máximo de las sumas de pesos para reemplazar las lecturas desplazadas por la original, y se trunca la suma final al aplicar el test de los relojes de la izquierda. En ambos pasos basta ahora el tope de (1). También sirve en el producto de [134, §3] contra el residuo corregido por la duración, sin cambiar la estimación por separado de esa duración. Los errores por las excepciones siguen admitiendo cualquier potencia por los momentos polinómicos. Se obtiene así (2).
