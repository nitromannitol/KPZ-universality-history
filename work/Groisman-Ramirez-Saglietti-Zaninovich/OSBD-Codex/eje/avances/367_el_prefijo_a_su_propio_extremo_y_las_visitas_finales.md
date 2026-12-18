# El prefijo a su propio extremo y las visitas finales

**15 de diciembre de 2026. Objetivo A.** Para dos exigencias que coinciden al principio, el desplazamiento de una malla con el mismo cargo y el mismo tope sólo cambia si alguna de las nuevas filas se omite. El déficit respecto de la raíz reducida es de orden $s_H$ en los nodos seleccionados. Al fijar el nodo, el déficit del prefijo respecto de su propio libre es mucho menor. Esta distinción permite reducir a una sola escala la cuenta de salidas de una banda privada.

## 1. Datos y resultado

Tomamos la ley ordinaria de la raíz de [350, §1], de $M=\lceil\ell^{120}\rceil$ filas independientes de Poisson a tasa uno, duración $M\lambda$, $\lambda\asymp\ell$. Todos los intervalos, cortes de filas y parámetros son deterministas. Usamos $s_a=\sqrt\ell\,a^{1/3}$, $w_a=s_a^2$, $q_a=a/\ell$, $K$ para polilogaritmos, y los lados y la canónica de últimos cruces de [08]. Sean
$$
    \ell^{9/10}\le H\le\ell^{23/20},\qquad
    \ell^{18/25}\le R\le\min(\ell,H),\qquad
    \ell^{3/5}\le m\le H/4.
$$
En [152, §1] usamos dos problemas $(A,J)$ y $(A^-,J)$ en la misma frontera $f$. Las longitudes están todas en $[H/4,H]$, las distancias a los extremos más lejanos desde $f$ son $\le C H$ y hay al menos $m$ filas libres a cada lado. Se mantienen los márgenes macroscópicos. El intervalo $A^-$ se obtiene de $A$ quitando sus $R$ últimas filas $I$, adyacentes a la derecha de $A^-$. Escribimos $l=\max A^-$. Imponemos inicialmente sólo las visitas en $A^-$ en el prefijo hasta $f$. Sean
$$
      C=C_f,\qquad C^-=C_{A^-},\qquad C^+=C_A
$$
los tres perfiles izquierdos de [126]. Usamos cualquier malla de nodos interiores $x_j$ de [126, §2] con los márgenes de [152, §1], y la selección de [156, §2] en una cantidad fija de particiones, común para los dos problemas. Retiramos $p_0=\max J-f+m$ filas como en [339, §2]. Basta la misma construcción con $p_0\asymp H$ de [152, §2] para cualquiera de los tamaños actuales. En particular la selección sólo lee hasta $f$ y desde $\max J+m+1$.

Para todo $\epsilon>0$ se tiene
$$
 \boxed{\displaystyle
    \Pr\{\exists j\text{ seleccionado con } C^-(x_j)>C^+(x_j)\}
          \le C_\epsilon\ell^\epsilon q_H (R/H)^{1/3}.}             \tag{1}
$$
Se acepta la unión sobre todas las particiones indicadas. Además salvo fallo de potencia arbitraria, para todo $\xi>0$ fijo y todos los nodos del corredor, seleccionados o no,
$$
                       0\le C^-(x_j)-C^+(x_j)\le\ell^\xi.          \tag{2}
$$
Inviabilidad de las visitas al extremo se incluye en las excepciones. La afirmación (1) sigue valiendo si éstas se cuentan como fallo en el lado izquierdo. No se presupone que la canónica libre omita alguna de las filas de $I$.

## 2. Dos presupuestos de déficit

Para todo nodo del corredor tenemos $x_j/f=\lambda(1+O(K M^{-1/3}))$. Por [138, (1)] en la cara del prefijo, con pérdida menor que $1/200$, y la cota $v_2=O(1/\ell)$ se tiene simultáneamente, salvo fallo arbitrario,
$$
                    0\le C(x_j)-C^-(x_j)\le b_*,
                  \qquad b_*=\lfloor\ell^{4/25}\rfloor.            \tag{3}
$$
En efecto $q_H\le\ell^{3/20}$ y la pérdida en (1) de aquella nota afecta sólo a $1+\sqrt{q_H}$. Elegimos en cada caso un óptimo hacia el nodo con visitas en $A^-$, y desde su corte tras $l$ usamos una canónica libre del sufijo para ese par de extremos. La elección es posible por la expresión como máximo en las particiones de tiempo. Al reemplazar el sufijo, el prefijo del camino mantiene todas sus visitas.

Sea una subfranja de $h\ge\ell^{1/30}$ filas en ese prefijo de $f$ filas, $h\le 10H$. Para su duración $v$ en la cadena anterior vale
$$
                         |v-h\lambda|\le K w_h .                   \tag{4}
$$
Se aplica [08, (2)] a la cadena con extremo $x_j$ por (3) y $b_*=o(s_h)$. Usar $\lambda$ en vez de $x_j/f$ cuesta a lo sumo $K w_h(h/M)^{1/3}$. Es una cota de reloj simultánea antes de elegir el nodo. Aplicada al intervalo $I$, da pendiente comparable. Entre sus cortes se imponen las visitas completas allí a costo $\le\ell^\xi$ por [138, (1)] con pérdida menor, $R\le\ell$. El resto de la cadena se conserva. Esto prueba (2).

Sólo ahora usamos la selección. Para un nodo seleccionado, en la raíz reducida de $M'=M-p_0$ filas con horizonte $M'\lambda$ se tiene por [152, §2, propiedades 1–2] y [250, §3]
$$
                 C(x_j)+F^{\rm ext}(x_j+p_0\lambda)
                                          \ge\bar L-K s_H ,
$$
donde $\bar L$ es su máximo libre. En efecto todos los argumentos de [152, §2] para la lista sólo usan la duración de las $p_0\asymp H$ filas retiradas, el módulo del perfil libre y $b\ll s_H$, también para $H>\ell$. El prefijo desde el origen hasta $x_j$ es el mismo que en la raíz original. Completando la cadena de (3) por ese sufijo exterior obtenemos una cadena de déficit $\le K' s_H$ en la raíz reducida. Esta cota global es la que se usará para localizar la **entrada** de cada banda, manteniendo (4) para su duración.

## 3. Remuestreo con las duraciones del prefijo

Si $C^-(x_j)>C^+(x_j)$ la cadena elegida omite alguna fila $i\in I$. Fijemos $i$. Usaremos una banda privada de $9r$ filas centrada en ella con los redondeos de [136, §2]. Para los dos casos de §4 tendremos
$$
         \ell^{1/30}\le r\le H,\qquad
          \text{toda la banda está en las primeras }f\text{ filas}.
$$
Se admiten dos pruebas. En la primera la banda no toca $A^-$ y se requiere que la canónica libre de la banda entre sus cortes omita $i$. Esto sucede si la omite el sufijo canónico elegido en §2, por herencia de los últimos cruces. En la segunda, en que la banda puede tocar $A^-$, pedimos alguna cadena de déficit $\le b_*$ entre los cortes que omita $i$. Basta aquí (3), pues mejorar la restricción entre esos mismos cortes en más de $b_*$ superaría el libre del prefijo a $x_j$.

En las dos pruebas se trabaja sobre la existencia de una testigo en la raíz reducida con déficit $\le K' s_H$ y duración (4) en la banda. Por la construcción anterior basta probar que sus probabilidades están acotadas, respectivamente, por
$$
          C_\epsilon \ell^{-1+\epsilon} (H/r)^{2/3}
              \quad\text{y}\quad
          C_\epsilon \ell^{-1+\epsilon} (H/r)^{2/3}(1+b_*)^4 .     \tag{5}
$$
Sustituimos la banda de la raíz reducida por una copia independiente. Tanto a los cortes de la testigo original como a los de un óptimo nuevo, la duración está en $9r\lambda+[-K w_r,K w_r]$ por (4) para la primera y [08, (2)] a déficit cero para el segundo. Por [113, §1] el costo de cambiar los libres de la banda a iguales cortes en estas duraciones es $\le K s_r$, simultáneamente salvo fallo de potencia arbitraria, como en [136, §2]. Volviendo con el óptimo nuevo a la caja anterior, el libre nuevo supera al anterior en a lo sumo ese costo. Al llevar la testigo a la caja nueva y reoptimizar en la banda, conserva sus cortes y queda a déficit $\le K''s_H$. No se exige mantener la omisión en la caja nueva.

Listamos en la entrada de la banda las celdas de ancho $w_H\ell^\zeta$ que permiten algún corte a ese déficit en la raíz nueva. Para $\zeta>0$ pequeño fijo son $\le\ell^\zeta$ salvo fallo arbitrario por [119, (3)], pues $\sqrt{w_H\ell^\zeta}=s_H\ell^{\zeta/2}$ y $w_H\ell^\zeta\le w_{M'}$. Cada una necesita $\le C\ell^\zeta(H/r)^{2/3}$ subceldas de ancho $\le w_r$. Por (4) a cada subcelda le corresponden sólo $K$ celdas posibles en la salida de igual ancho, con diferencia de centros $9r\lambda+O(K w_r)$. Se recorta esta lista a $C K\ell^{2\zeta}(H/r)^{2/3}$ pares. Todo se lee en la caja nueva, y tras retirar las regularidades conjuntas la banda antigua es independiente de la lista. La primera prueba en un par cuesta $K/\ell$ por [08, (6)]. La segunda cuesta $C_{\zeta}\ell^{-1+\zeta}(1+b_*)^4$ por [341, (2)] ya que $b_*\le \ell^{1/4}$ y $i$ tiene margen de proporción fija en la banda. Ambas cubren todos los extremos en el par. Tomando $3\zeta<\epsilon$ y absorbiendo los polilogaritmos se obtiene (5). No se ha unido sobre los nodos de la malla.

## 4. El extremo junto a las visitas previas

Para $i-l>\ell^{1/20}$ tomamos
$$
                r=\left\lfloor\min(i-l,f-i)/20\right\rfloor .
$$
La banda queda en el sufijo libre y se cumplen los márgenes de §3 por $f-i\ge m$. Por la primera prueba el costo sumado se acota por $C_\epsilon\ell^{-1+\epsilon}H^{2/3}R^{1/3}$, pues cada una de las dos sumas de distancias a potencia $-2/3$ sobre $R$ filas es $\le C R^{1/3}$.

Para $1\le i-l\le\ell^{1/20}$ tomamos $r=\lfloor R/40\rfloor$, que permite la banda pues $f-i\ge R-\ell^{1/20}$ y el margen izquierdo es macroscópico. Usamos la segunda prueba y pagamos además de $C_\epsilon\ell^{-1+\epsilon}H^{2/3}R^{1/3}$ un factor a lo sumo
$$
                  C\ell^{1/20}(1+b_*)^4/R
                      \le C\ell^{1/20+16/25-18/25}
                      = C\ell^{-3/100}.
$$
El costo de ambos grupos y de las excepciones prueba (1). $\square$
