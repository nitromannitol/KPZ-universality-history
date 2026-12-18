# El indicador binario y la duración del prefijo

**15 de diciembre de 2026. Objetivo A.** En [336, (6)] se usó una cota en primera norma para la duración del prefijo. Al conservar el peso de la otra cara hasta probar esa duración se puede ganar un factor de potencia. El cambio se hará leyendo los últimos cruces en el tiempo original.

## 1. Un término de duración en cada sentido

Con la ley ordinaria, los dos pasos y las condiciones de [336, §1], se tiene para todo $\epsilon>0$
$$
 \boxed{\begin{aligned}
 \frac{|\mathbb E[S_1\Theta(C)]|}{w_H}
 \le C_\epsilon\ell^\epsilon\bigg[
    &\frac{b}{s_m}
         \left\{(d/s_m)^4+(e/s_m)^4+T_d+T_e'\right\}\\
    &+T_e' q_H(H^{-2/3}+1/s_H)
                  +q_H H^{-1/3}/s_H\bigg] .
 \end{aligned}}                                                     \tag{1}
$$
Recordamos que $S_1$ usa los desplazamientos del costo de $A$ en la cara $C$ de las primeras $f$ filas y malla de paso temporal $d^2$. La lectura $\Theta(C)$ da la duración en $J$ en la canónica de últimos cruces de la caja completa menos $\lambda |J|$, truncada a módulo $K_0 w_H$. Los grupos de tamaño comparable a $H$ están separados de la frontera $f$ por al menos $m$ filas libres a cada lado. Las escalas son
$$
  q_H=H/\ell,\qquad s_h=\sqrt\ell h^{1/3},\qquad w_h=s_h^2,
             \qquad T_d=b s_H/d^2,\qquad T_e'=s_H/e^2.
$$
La caja tiene $M$ filas de Poisson de tasa uno y horizonte $M\lambda$ con $\lambda\asymp\ell$, como en [152]. Denotamos por $F$ la cara posterior. En particular $B\le\ell^{-\eta}\min(d,e)$ y $\max(d,e)\le\ell^{-\eta}s_m$.

## 2. La lectura del prefijo original

Fijemos $u\in[0,1]$ y tomemos el indicador $h$ de [336, §2] y su suma seleccionada $\widehat S_h$ de [336, §4] en la cara de $F$, usando paso $e^2$ en tiempo reflejado. Los indicadores de selección son fijos, cada uno en la fibra del nodo respectivo. Sea $V_A$ la duración en $A$ de la canónica original. Probaremos
$$
       |\mathbb E[\widehat S_h(V_A-\mathbb E V_A)]|
              \le C_\epsilon\ell^\epsilon w_H/s_H.                \tag{2}
$$
El módulo del desplazamiento que ensayaremos es uno, incluso cuando $b$ tiende a infinito.

Para un perfil variable $Y$ en lugar de $F$ escogemos en el tiempo original el **último** corte que maximiza $C+Y$ e imponemos en el prefijo el libre de últimos cruces hasta ese corte. Leemos en él la duración en $A$ menos $\lambda |A|$, truncada a $K_0 w_H$ en valor absoluto. Es un funcional acotado de la cara que se modifica, con la misma convención de mesetas y lados que en [134, §2]. Sus demás datos usan sólo el prefijo independiente. Al reflejar tiempo y filas para [125] se transporta la regla entera, por lo que el corte en $f$ se vuelve el **primero** en el orden de lectura de la malla derecha. En $Y=F$ se obtiene por herencia la duración buscada con su centrado y recorte. Se retira dicho recorte a error de potencia arbitraria por [08, (2)] simultáneo y el tope polinómico, y se puede restar cualquier centrado determinista polinómico por la media de [336, §4].

Aplicamos [125, (4)] a cada peso de $\widehat S_h$ con el indicador de selección propio y con esa lectura normalizada, poniendo todos los demás desplazamientos en cero. Esto es válido por [336, §§2 y 4]. Acoplamos el perfil con el modificado en un solo nodo. En la regularidad el cambio es de módulo $\le1$ en su intervalo y cero fuera, por [125, §2]. Una variación no nula requiere en el intervalo un corte de $C+F$ de déficit $\le 2$. Por [119, (3)] hay $\le C_\alpha\ell^\alpha$ intervalos de este tipo salvo fallo de potencia arbitraria, tomando ancho $e^2$ y usando $1/e\le\ell^{-\eta}$.

Los dos prefijos canónicos elegidos, completados por los libres reales desde sus cortes, dan cadenas de la caja original a déficit $\le2$. **Una marca común determina todo el pasado hasta ella**, incluidos todos los cortes de frontera estrictamente anteriores a su fila. En efecto el pasado, cortado justo antes de la marca en su propia fila, tiene que ser óptimo y de últimos cruces por sustitución, con el mismo origen y esa marca final en ambos problemas. Si la marca cae en una fila $>\max A$, la lectura no cambia. La frontera después de $\max A$ queda determinada incluso si la marca está en la fila siguiente.

Sea $p=f+1-\min A$ y recorramos las últimas $p$ filas del prefijo hacia atrás desde $f$. Si hay una primera marca común en ese recorrido y la lectura cambia, su fila es $f+1-t$ con $k<t\le p$ y $k=f-\max A\ge m$. La frontera inmediatamente anterior a esa fila y la de entrada de $A$ tienen el mismo corte para ambas cadenas. Elegimos $l$ entre $m,2m,4m,\ldots$ con $l<t\le2l$. Hay disjunción en las últimas $l$ filas del prefijo. En cada cadena las duraciones hasta $f$ desde la frontera anterior a la fila de la marca y desde la salida de $A$ son
$$
                    t\lambda+O(K w_l),\qquad k\lambda+O(K w_l),
$$
por [08, (2)], ya que $m\le k<t\le2l$ y el presupuesto es acotado. Restando, el cambio de la salida de $A$ y por tanto de la lectura es de módulo $\le K' w_l$. El recorte preserva esta cota. Sin marca común en las $p$ filas se usa disjunción en ellas y precio $2K_0 w_H$.

Estas detecciones se dan en los relojes originales para cualquier modificación auxiliar dentro del tope. El costo de la disjunción en $l$ filas a presupuesto dos es $\le K/s_l+O_P(\ell^{-P})$ por [119, (2)] con test seguro. Usamos la cota simultánea del número de intervalos relevantes y el tope uno de los indicadores al sumar las diferencias de [125, (4)]. Como $p\asymp H$,
$$
               \sum_{l=m,2m,\ldots\le p} w_l/s_l+w_H/s_p
                       \le C w_H/s_H .
$$
Los recortes en las fibras son acotados, se eligen las pérdidas menores y las excepciones se absorben como en [156, §5]. Esto da (2) uniformemente en $u$.

## 3. Volver a la duración del sufijo

Repetimos [336, §5]. En el producto de $\widehat S_h$ con $D(g)$ se puede reemplazar este último por $D_A$ centrado, salvo un error arbitrario. Normalizamos el test truncado al precio $C_\alpha\ell^\alpha T'_e$ de [336, (4)] y aplicamos [155, (1)] a $A$ en la orientación original. Para el término de duración que queda, con el peso sin normalizar, usamos (2) y $|\kappa_{\sqrt\lambda}p'(\lambda)|\le C\ell^{-2}$. Resulta
$$
 |\mathbb E[\widehat S_h D(g)]|
    \le C_\epsilon\ell^\epsilon\big[
         T_e' q_H(H^{-2/3}+1/s_H)
                    +q_H H^{-1/3}/s_H\big].                       \tag{3}
$$
Se aplicó [155] con los exteriores hasta $\min A-1$ y desde $f+1$, sin exigir separación adicional.

En [336, (5)] se puede además sustituir $b^2$ por $b$. En la primera orientación la lectura $\Phi_h$ toma valores en $[0,1]$. En la segunda, toda perturbación de $F$ tiene módulo $\le1$, aun en una lista de varios cambios por [125, §2]. Cada máximo que compone $\Phi_g$ se mueve a lo sumo una unidad respecto del valor inicial. Así cada diferencia en el cotejo y en la variación total tiene módulo $\le4$ en la regularidad, y basta mantener el precio de detección $K b/s_m$ y el precio adicional de nodo malo cuando corresponde. Se preservan los topes polinómicos en las excepciones. Al pasar de $D(h)$ a $h(z_*)$ sigue bastando $C_\epsilon\ell^\epsilon T_d b/s_m$. Con (3) e integrando en $u$ como en [336, §5] obtenemos (1).

Por ejemplo en la caja de [336, §6], $H\asymp\ell$, $m\asymp\ell^{4/5}$, tomamos $d=e=\ell^{2/3}$. Entonces $s_m\asymp\ell^{23/30}$, $(d/s_m)^4\asymp\ell^{-2/5}$ y $T_e'\asymp\ell^{-1/2}$. Los tres sumandos principales del lado derecho de (1) tienen potencia $-7/6$ salvo pérdidas arbitrarias, eligiendo el exponente de $b$ suficientemente pequeño según $\epsilon$. La afirmación se refiere a la duración normalizada, antes de multiplicar por la derivada de la probabilidad de omisión y por $w_H$. $\square$
