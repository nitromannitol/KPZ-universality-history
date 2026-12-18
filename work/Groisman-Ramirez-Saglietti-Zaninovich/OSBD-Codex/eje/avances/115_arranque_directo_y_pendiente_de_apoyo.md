# Arranque directo de la iteración afín y pendiente de apoyo física

**13 de diciembre de 2026.** Se separan la comparación de leyes y la comparación en los mismos relojes. La segunda requiere insumos adicionales. Precisamos cuáles se usan de [01]–[24] para la pendiente y cómo se evitan las etapas intermedias de [15]–[17]. Para identificar la pendiente sólo se requieren estimaciones estrictamente por debajo de $\ell^6$.

## 1. Entrada y conclusión

Conservamos $v,\beta,\kappa,v_2$ de [114, §1]. Denotemos
$$
 B_h=1+\sqrt{h/\ell},\quad q_h=h/\ell,\quad s_h=\sqrt\ell\,h^{1/3},
 \qquad p(\lambda)=(1+\sqrt\lambda)^{-2},\quad d(\lambda)=\kappa p'(\lambda).
$$
Los grados polinómicos, los compactos de $\lambda/\ell$ en $(0,\infty)$ y las potencias de excepción en las estimaciones simultáneas son arbitrarios y fijos como en [08, §1]. $D_{\rm total}$ es el déficit al imponer todas las visitas respecto del libre de la misma caja, infinito en inviabilidad.

La entrada que basta tomar de la vía de los mismos relojes es la siguiente consecuencia de [24, (2), §5]. Para $3<Y<6$ existe una función determinista $v_0$ de la pendiente, que puede depender de $\ell,Y$, para la cual valen
$$
 \begin{split}
 &0\le v_0(\lambda)\le C/\ell,\qquad
 \ell |v_0(\mu)-v_0(\lambda)-d(\lambda)(\mu-\lambda)|
  \le C_\alpha\ell^\alpha(x^2+\ell^{-1/2}|x|+\ell^{-10}),
                   \qquad x=(\mu-\lambda)/\ell,\\
 &|D_{\rm total}-h v_0(\lambda)|
          \le C_\alpha\ell^\alpha B_h\quad(1\le h\le\ell^Y).
 \end{split}                                                       \tag{1}
$$
La última cota es simultánea con excepción $O_A(\ell^{-A})$ para cada $A>0$. Todas valen para cualquier $\alpha>0$. No se requiere una misma función para varios $Y$, ni siquiera una misma función para varias pérdidas $\alpha$ si se satisfacen ambas estimaciones conjuntamente.

De (1) y los resultados de la comparación de leyes se deduce para cada $\epsilon>0$, uniformemente en las pendientes comparables y en cualquier elección de apoyos,
$$
 \boxed{\qquad
    b_\lambda=1+\lambda^{-1/2}-\kappa p'(\lambda)
                      +O_\epsilon(\ell^{-5/2+\epsilon})
              =1+\lambda^{-1/2}+\kappa\lambda^{-2}
                      +O_\epsilon(\ell^{-5/2+\epsilon}).
 \qquad}                                                          \tag{2}
$$
Además (1) sigue valiendo para **el centro físico $v$** si se sustituye $\ell^{-10}$ por $\ell^{-5/2}$ en el módulo y se permite todo $h\le\ell^6$. El control más allá de esta altura se da en §4.

## 2. Acceso a (1) desde la estimación con dos términos

Se puede usar directamente [24, §5] con su arranque original. Damos una vía alternativa que utiliza de [06, (3)] sólo la estimación para las visitas completas. Para los demás ingredientes se necesitan [10], [12]–[14], [18], [20]–[22], incluidas las entradas señaladas allí. Del paso de [05, (N)] a $M\le C\ell^3$ en [18, §5] se usa el argumento de [revisión de 11, §4](revision_11.md). De [15] se conservan las definiciones de las reglas locales y de la media y la partición determinista, de [16] únicamente la definición de un árbol. Ninguna conclusión de comparación de [15]–[17] hace falta para esta variante.

Tomemos $P=8/3$, $R=2^{\lfloor P\log_2\ell\rfloor}$. Para $h\le R$,
$$
     \frac{h\ell^{-11/6}}{\sqrt{q_h}}
                        =\sqrt h\,\ell^{-4/3}\le1 .
$$
Así [06, (3)] da [23, (1)] con $v_0=v_2$. Éste satisface [22, (A)], pues $v_2'(\lambda)-d(\lambda)=O(\ell^{-5/2})$, $|v_2''(\lambda)|=O(\ell^{-3})$ y $0\le v_2(\lambda)\le C/\ell$. Para fijar la altura máxima $H_*$ en [22] se puede tomar allí $Y=3$ sin pedir (D) más allá de $R$. Se aplica el caso ordinario de [23], con los siguientes alcances de su demostración.

* En [23, §2] el $r$ diádico de orden $\ell^{1+\delta}$ divide $R$. Los incrementos completos se leen a alturas de $2r$ a $R$ y se estiman por [22, (6), (8)] a tope $H_*=R$. Las reglas de los bloques pequeños, sus estimaciones de media por [10, (11)] y la transferencia a celdas no usan un mínimo para $P$ aparte de $R\ge r$. En [23, (6)] sólo se usa $h\le\ell^6$ para $B_h/s_h$ a esas alturas.
* En la raíz de $\lceil\ell^{120}\rceil$ filas, [23, §3] compara por [12, (2)] las esperanzas de los bloques truncados de tamaño $R$ sin usar (D) en la madre. La comparación de $v_R$ con $v_0$ emplea (A) en cada bloque y [22, (3)] con $l=R$. El residuo por duración macroscópica, en promedio por bloque, es $\le K q_R\ell^{-40}$. El telescopado de la media y su variación usan [21, (3), (8)] y [12, (2)–(3)] sólo en tamaños $\le R$. Reducir $R$ mantiene todos los márgenes en la raíz auxiliar.
* En [23, §4] los tamaños en [13, (1)] cumplen $u\le\ell^6$, $h\le R$, también para una tira más larga que $R$. Se usa la cota de [21, (2)] hasta $u$ sin una hipótesis previa de visitas completas a esa altura. Las piezas de borde se calculan con [23, (1)] ya transferida a $v_R$ en alturas de $R/3$ a $R$. Resultan [23, (2)–(5)] sin recurrir a la excepción de arranque.

Ahora se puede aplicar la demostración de [24, §§1–4] con $Y=7/2$ y este $P$. Las modificaciones se reducen a los siguientes exámenes de tamaños.

* El margen $1+P/3-Y/2=5/36$ es positivo. En [24, §2] el árbol tiene padres de altura $H\gtrsim R$ y $q_H/s_H\gtrsim\ell^{5/18}$ en lugar de $\ell^{1/2}$. Basta que domine uno para absorber el término constante de [22, (7)]. La potencia al final de [24, (5)] es $3\eta-5/36<0$ con la elección de [24, §1]. En los vértices de [24, (6)] de altura $\le R$ se usa la cota del paso previo y en los mayores el árbol.
* En [24, §3] la altura inferior $L=cH\ell^{-5\delta}$ sigue siendo al menos $\ell^2$ por $H>R$ y $\delta<\eta/100$. En (7)–(8) sólo importa además $Y<6$. En [24, §4] los topes en los nodos se toman a alturas entre $L$ y $H_0$, donde $H_0$ es la altura ya alcanzada, comenzando en $R$. Los exponentes $\alpha+10\delta/3+\delta/2<\eta$ y $\delta/2>0$ no dependen de $P$. La ampliación de compactos y el número acotado de pasos se mantienen al fijar $\eta,\delta$.

Así se tiene (1) hasta $\ell^{7/2}$ con el centro de esta etapa. Desde ahí se puede usar la iteración de [24, §5] con $P_0=3$ y la **hipótesis ordinaria** en [23], pues ya están disponibles tanto (A) como (D). Esto da (1) para todo el rango indicado. Las derivaciones siguientes también se leen exclusivamente bajo (1).

## 3. Eliminación del centro auxiliar

Fijemos $0<\delta<1$ y tomemos $Y=6-\delta$, $m=\lfloor\ell^Y\rfloor$. Por (1) en una caja de $m$ filas y duración $m\lambda$ determinista, con piso cero en las visitas como en [67, §1],
$$
 \left|\mathcal D_m(m\lambda)/m-v_0(\lambda)\right|
                        \le C_{\alpha,\delta}\ell^{-7/2+\delta/2+\alpha}.
$$
En efecto $B_m/m\asymp\ell^{-7/2+\delta/2}$ y en las excepciones usamos Cauchy–Schwarz con el total de marcas y $m v_0$ como en [114, §1]. El centro puede usarse en la misma orientación de las filas por la invariancia en ley de la condición de visitas completas, con extremos deterministas. Por [67, (1)] y [72, (1)] la diferencia entre esa media por fila y $v(\lambda)$ es $O_{\alpha,\delta}(\ell^{-4+2\delta/3+\alpha})$ para $0<\alpha<1/2$. Puesto que $\delta<1$,
$$
               |v(\lambda)-v_0(\lambda)|
                       \le C_{\alpha,\delta}\ell^{-7/2+\delta/2+\alpha}.
                                                                    \tag{3}
$$
Es una cota determinista uniforme en $\lambda$ por uniformidad de las medias puntuales. Usando la primera parte de (1) y (3) en dos pendientes, eligiendo $\delta,\alpha$ pequeños según $\epsilon$,
$$
 \ell |v(\mu)-v(\lambda)-d(\lambda)(\mu-\lambda)|
 \le C_\epsilon\ell^\epsilon
             (x^2+\ell^{-1/2}|x|+\ell^{-5/2}).                   \tag{4}
$$
En (4) tomemos $\mu=\lambda+\ell^{-1}$. Al dividir por el incremento de pendiente se acota la diferencia del cociente incremental de $v$ con $d(\lambda)$ por $C_\epsilon\ell^{-5/2+\epsilon}$. Por [64, (2)] con $H=3$ y [72, (1)] dicho cociente difiere de $1+\lambda^{-1/2}-b_\lambda$ en a lo sumo $C_\alpha\ell^{-3+\alpha}$. Concluimos (2) usando $p'(\lambda)=-\lambda^{-1/2}(1+\sqrt\lambda)^{-3}$. El uso de (4) es a un incremento determinado, sin derivar su resto.

Para uso posterior conviene registrar la consecuencia sin término constante. Por concavidad, $g$ es localmente absolutamente continua y diferenciable casi en todo punto del interior de su dominio, con derivada dada allí por el apoyo único. Así (2) se puede integrar a lo largo del intervalo de las dos pendientes. Con $v'_*(\lambda)=1+\lambda^{-1/2}-b_\lambda$, $|d'|\le C\ell^{-3}$, obtenemos
$$
 \left|v(\mu)-v(\lambda)-v'_*(\lambda)(\mu-\lambda)\right|
  \le C_\epsilon\ell^\epsilon
                 \big(\ell^{-3}|\mu-\lambda|^2+
                               \ell^{-5/2}|\mu-\lambda|\big).      \tag{5}
$$
Esto vale también para dos apoyos distintos en un mismo punto si se usa uno de ellos en la expresión. No concluye diferenciabilidad en todos los puntos.

## 4. Defecto exacto a cualquier altura polinómica

En las ventanas polinómicas y las pendientes comparables de §1, con probabilidad $\ge1-O_A(\ell^{-A})$ se tiene simultáneamente
$$
 \begin{split}
    |D_{\rm total}-h v(\lambda)|
      +\sup_{S\le G\le F}|L_h-B^{G,{\rm raw}}-h v(\lambda)|
      \le C_{\epsilon,A}\ell^\epsilon \min\{B_h,s_h\}.            \tag{6}
 \end{split}
$$
Aquí $L_h$ y el reinicio son de la misma caja y se usa la orientación original de [59, §1]. Incluimos cualquier lado de los extremos en el libre y las visitas, y los dos redondeos de [59, §2] y los desplazamientos de las puntas de tamaño $O(\log(2+\ell))$ en los crudos, manteniendo la duración de referencia $h\lambda$.

Primero usamos (1) y (3) hasta $h=m$. Allí $h\ell^{-7/2+\delta/2}\le\sqrt{q_h}$ y $B_h\le C s_h$. La orientación de lectura de los relojes de (1) se puede invertir en tiempo y filas en toda la ventana si hace falta, lo que preserva los máximos de las cadenas libres y con todas las visitas. Para $h>m$ en toda la ventana basta [74, (3)] con pérdida $\alpha$ para las dos leyes puras. Al restar, la cota es $C\ell^\alpha s_h$. Como $s_h/B_h\le\ell h^{-1/6}\le C\ell^{\delta/6}$, se obtiene (6) eligiendo $\alpha+\delta/2<\epsilon$. Esto completa también el control con el centro físico hasta $\ell^6$ sin una estimación de separación en la altura crítica.

En estas cotas se pueden tomar primero extremos cerrados. Para extremos modificados en el libre tomamos su propio par de tiempos y lo encerramos en caso de lado abierto por extremos interiores y exteriores sin marcas a distancia arbitrariamente pequeña, disponibles por finitud local. Tanto en el libre como en las visitas, si se desplazan simultáneamente las dos leyes al mismo intervalo con duración cambiada en $O(\log(2+\ell))$, aplicamos la cota simultánea de defecto a esa caja. Al cambiar de nuevo el centro por el original el costo es $O(\ell^{-2}\log(2+\ell))$ por (2). En el libre cambiar solamente los lados cuesta a lo sumo dos marcas. Las visitas completas y todas las alturas originales de OSBD en **cualquiera** de las versiones de esas puntas distan entre sí en $O_A(\log(2+\ell))$ por [59, (4)] y [61, (1)], usando el intervalo que las contiene y el interior común con puntas estrictas. Esto permite en particular desplazar el libre sin las visitas, y viceversa, por triangulación con la cota de defecto en la caja desplazada. Los términos logarítmicos se absorben con pérdidas inicialmente menores. No se ha supuesto que una cadena libre pueda recoger sólo un número logarítmico de marcas al darle una franja temporal adicional en un número grande de filas.

La cota con el mínimo en (6) extiende al defecto con centro físico la precisión difusiva por debajo de la escala crítica. Para $h\gtrsim\ell^6$ no afirma que el defecto centrado sea pequeño en unidades $s_h$.
