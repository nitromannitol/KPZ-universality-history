# Invertir la duración por la otra cara del corte

**15 de diciembre de 2026. Objetivo A.** El último precio de [156, (1)] viene de la variación de duración de la canónica en el grupo derecho al cambiar el prefijo. Para estimar esa variación con signo usamos una segunda inversión, esta vez desde la derecha. El desplazamiento que aplicamos es un indicador de duración de un sufijo libre. La elección del último corte en presencia de empates será importante.

## 1. Resultado

Tomamos la ley de [152, §1] y [156, §1] con $f$ entre dos intervalos $A,J$ de tamaños entre $H/4$ y $H$. La raíz tiene $M$ filas de Poisson independientes a tasa uno y tiempo $M\lambda$, $\lambda\asymp\ell$. Ambos grupos distan de $f$ al menos $m$ filas libres y suponemos
$$
   \max J-f,\ f+1-\min A\le C_0 H .
$$
Es decir se tienen los márgenes de [152] también al invertir el orden de filas y el tiempo. Para los topes $b,B$ de [126, (1)–(2)] pedimos, con $\eta>0$ fijo y dos pasos de alturas $d,e$,
$$
            B\le\ell^{-\eta}\min(d,e),\qquad
                    \max(d,e)\le\ell^{-\eta}s_m .
$$
Usamos $s_l=\sqrt\ell\,l^{1/3}$, $w_l=s_l^2$, $q_H=H/\ell$ y ponemos
$$
                 T_d=b s_H/d^2,\qquad T_e'=s_H/e^2 .
$$
Los márgenes de [152] para $H\le\ell$ se pueden conservar en ambos pasos. En la izquierda sea $g(z)=[C(z)-C_A(z)-a]_b$ de [126, §2], con el cargo de $A$, y $S_1$ la suma de [156, §2] para $g$ en la malla de paso temporal $d^2$. Sea $\Theta(C)$ la duración de la canónica en $J$ centrada por $\lambda |J|$ y truncada a módulo $K_0 w_H$ como en [156, §5].

**Proposición.** Con las convenciones anteriores y a toda pérdida $\epsilon>0$,
$$
 \boxed{\begin{aligned}
 \frac{|\mathbb E[S_1\Theta(C)]|}{w_H}
 \le C_\epsilon\ell^\epsilon\bigg[
    &\frac{b^2}{s_m}
         \left\{(d/s_m)^4+(e/s_m)^4+T_d+T_e'\right\}\\
    &+T_e' q_H(H^{-1/3}+1/s_H)\bigg] .
 \end{aligned}}                                                     \tag{1}
$$
La elección de $e$ es independiente de $d$. No se comparan dos mallas dentro de un solo cambio de ley.

## 2. El indicador de un cruce óptimo

Sean $C,F$ las dos caras libres en $f$, y $L=\max(C+F)$ como en [119, §1]. Para cada corte $z$ sea $\theta(z)$ la duración centrada y truncada, con la misma regla que $\Theta$, en el sufijo canónico libre desde ese corte. La duración se lee por los últimos cruces en las dos fronteras de $J$. Sólo usa el sufijo. El último maximizador $z_*$ de $C+F$ da $\theta(z_*)=\Theta(C)$ por la herencia de [134, §2]. Para $u\in[0,1]$ determinista ponemos
$$
    h(z)=\mathbf 1\left\{u\le \frac12+
                          \frac{\theta(z)}{2K_0 w_H}\right\}.
$$
En esta nota se suprime su dependencia en $u$.

**Invariancia necesaria para [125].** En la cara derecha reflejada se entra en la banda de $m$ filas por la frontera que en la orientación original es $f+m$. Como función del corte $z$ de salida de esa banda en la orientación reflejada, el desplazamiento $h$ es constante en cada intervalo con brecha de [124] mayor que uno. Además permanece idéntico en todos los cortes en las fibras buenas de [125, §3] de esa cara, usando paso $e^2$.

En efecto, para cada corte $s$ en $f+m$ preguntemos si puede aparecer en un óptimo libre desde $z$. En la cara reflejada imponemos precisamente esa entrada a la banda pagando cero en $s$ e infinito en los demás cortes. El déficit truncado a uno es cero exactamente en el caso afirmativo. Por [124, §5] los datos de la cara antes de entrar en la banda reflejada y esas respuestas son comunes a las realizaciones de la fibra, y las respuestas son constantes como funciones de $z$ en un intervalo de brecha mayor que uno. La aplicación es determinista. Para dos palabras se pueden incluir en una misma lista ambos lados de todos sus tiempos y agregar cualquier instante consultado como símbolo vacío si hace falta. Así la igualdad vale para todos los cortes físicos. En particular coincide el último $s$ admisible en la orientación original. El sufijo posterior a ese $s$ se elige canónicamente en las filas estrictamente posteriores a $f+m$, comunes en la fibra. Determina las dos fronteras de $J$, incluyendo el caso en que la primera sea $f+m$. Esto prueba la invariancia, sin reemplazar una elección de último corte por una primera al reflejar. La medibilidad se obtiene explorando las listas finitas de marcas y sus huecos. En [125] basta esta invariancia de toda la lista de desplazamientos en cada fibra legal, además de su cota y de su lectura en la cara correspondiente.

## 3. Dos lecturas de la misma diferencia

Para una función $a_0$ acotada, constante en los huecos de una lista finita de cortes con ambos lados en sus saltos, sea
$$
  D(a_0)=L-\max(C+F-a_0),\qquad
  \Delta=D(g)+D(h)-D(g+h).
$$
Usamos los siguientes funcionales de **una sola** cara variable, manteniendo los desplazamientos de la otra fijos,
$$
 \begin{aligned}
   \Phi_h(Y)&=\max(Y+F)-\max(Y+F-h),\\
   \Phi_g(Y)&=\max(C+Y)-\max(C+Y-g).
 \end{aligned}
$$
Sus módulos respectivos son a lo sumo uno y $b$. Directamente,
$$
  \Delta=\Phi_h(C)-\Phi_h(C-g)
              =\Phi_g(F)-\Phi_g(F-h).                             \tag{2}
$$
Para $\Phi_h$ sólo pueden cambiar las lecturas con perturbaciones de $C$ de módulo $\le b$ si se tienen dos cadenas a déficit $\le20b$ disjuntas en las $m$ filas siguientes a $f$. Para verlo, los máximos de cada lectura tienen cortes con $C+F\ge L-4b$. Si $h$ es constante en todos esos cortes, la lectura es esa constante. Si toma los dos valores, tomamos en dos cortes respectivos los sufijos libres canónicos. Difieren en la duración en $J$. Una marca común antes de $J$ impondría la misma cola y las mismas fronteras de $J$ por [134, §2]. Por tanto los dos sufijos son disjuntos en las $m$ filas. Completar con los mejores prefijos da las cadenas buscadas en el libre original. Este argumento también prueba
$$
         D(h)=h(z_*)\quad\text{salvo probabilidad }K b/s_m
                               +O_P(\ell^{-P})                     \tag{3}
$$
por [119, (2)], para $P$ prefijado arbitrariamente grande. Para $\Phi_g$ con perturbaciones de $F$ de módulo $\le b$ se tiene la detección reflejada por [126, §2] aplicada a las visitas en $A$ con su cargo. La reoptimización más allá de la banda recupera el cargo a error $b$ por la hipótesis de [126] en la segunda frontera, válida aquí para la cara izquierda. Se usa así una propiedad de visitas sólo para esta última lectura.

## 4. Las dos inversiones

Sea $\widehat S_g$ la suma seleccionada de [152, §3] para $g$ y sea $\widehat S_h$ la análoga para $h$ en la derecha reflejada con paso temporal $e^2$. Para la primera lista se retiran las filas entre $f$ y $\max J$ como en [152, §2]. Para la segunda se retiran las filas desde $\min A$ hasta $f$ inclusive. La segunda suma sólo lee el exterior de $A$. Salvo fallo arbitrario, para cada $\rho>0$, las máximas sumas parciales respectivas se acotan por
$$
                 C_\rho\ell^\rho T_d,\qquad C_\rho\ell^\rho T_e'.
                                                                    \tag{4}
$$
La segunda usa módulo uno de los desplazamientos. En efecto el argumento de paridades de [125, (5)] sólo usa el módulo, la media condicional y la invariancia de los otros pesos a distancia al menos dos en la fibra. Para $h$ las tres propiedades siguen de §2 y de la fórmula binomial [125, (3)] con módulo uno. Los indicadores de [152] son constantes en su respectiva fibra aun después de la reflexión, y el número de celdas seleccionadas se controla sólo con el libre. Los promedios de ambas sumas son de orden $O_P(\ell^{-P})$ para cada $P$ por [125, (4)] con funcional constante.

En cualquiera de las dos lecturas de (2) escribamos $a_0=g,h$ para el desplazamiento, $b_0=h,g$ para el otro, $d_0=d,e$ para el parámetro de malla y $T_0=T_d,T_e'$ para la cota respectiva de (4). Afirmamos
$$
 \left|\mathbb E\Delta-\mathbb E[\widehat S_{a_0}D(b_0)]\right|
       \le C_\epsilon\ell^\epsilon\frac{b^2}{s_m}
                       \left\{(d_0/s_m)^4+T_0\right\}.             \tag{5}
$$
Explicamos la aplicación de [152, §3]. En un intervalo de malla con corte relevante $C+F\ge L-20b$, si los dos nodos son buenos el desplazamiento de altura en el intervalo es constante por [124, (6)] o §2. El cambio final de [125, §2] deja las marcas en su sitio y realiza ese desplazamiento exactamente, con el signo menos de (2). El error del cotejo final, así como el de descartar cambios en nodos malos, exige un nodo malo con corte relevante y además la disjunción de §3. El test de que el intervalo es de nodo malo lee sólo la cara modificada. La existencia de una testigo a déficit $20b$ con corte en él se evalúa en la raíz completa y cuesta $K(d_0/s_m)^4$ por [130, (1) y §6]. Para la intersección se usa [119, (2)] en la cara opuesta con ese test de intervalo malo. El precio conjunto es a lo sumo
$$
                   K(b/s_m)(d_0/s_m)^4+O_P(\ell^{-P}).
$$
La cuenta de intervalos relevantes por [119, (3)] es $\le\ell^\rho$ salvo fallo arbitrario. Cada diferencia es de módulo a lo sumo $2b$. Esto paga el primer término de (5).

En el telescopado sobre los nodos buenos se insertan los selectores, pues todo nodo con cambio no nulo tiene corte relevante en su intervalo y está seleccionado. La igualdad con los pesos multiplicados por el selector es [125, (4)] con [152, §2, propiedad 3]. Para $h$ se usa la invariancia de §2 de aquí, que preserva los desplazamientos aun en los nodos vecinos cuando se mueve el actual. El funcional sobre la otra cara permanece fijo como regla. Se sustituyen después las lecturas anteriores a cada paso por la inicial $D(b_0)$. Por la identidad de sumación de [152, §3] el error está dominado por el doble del máximo de sumas parciales de (4) por la variación total de las lecturas. Esta variación es a lo sumo $2b\ell^\rho$ y exige la misma disjunción, ahora a costo $K b/s_m$ sin el evento de nodo malo. Se han usado las mismas detecciones para las medias auxiliares, pues cada cambio se acopla idénticamente fuera de su intervalo y se mantiene el tope $b$ de las perturbaciones. Los fallos comunes cuestan menos que cualquier potencia al integrar por las cotas polinómicas de todos los términos. Esto prueba (5) sin independencia entre las dos caras después de seleccionar.

## 5. Prueba de (1)

En la regularidad, $D(g)=D_A-a$ por [126, (4)]. Como $\widehat S_h$ es legible en el exterior de $A$ y tiene media despreciable, podemos centrar $D_A$ por su media. Truncamos la suma al tope de (4) y la dividimos por él. Por [155, (1)] aplicado a $A$ en la orientación original y por [08, (2)] para la primera norma de la duración de $A$,
$$
           |\mathbb E[\widehat S_h D(g)]|
               \le C_\epsilon\ell^\epsilon T_e' q_H
                                      (H^{-1/3}+1/s_H).            \tag{6}
$$
En detalle, la duración centrada por su media cuesta a lo sumo $K w_H$ en primera norma. Se multiplica por $|\kappa_D p'(\lambda)|\le C\ell^{-2}$, de modo que su precio es $\le K q_H H^{-1/3}$. El término $H^{-2/3}$ de [155] se absorbe. Esto no relaciona la canónica de la izquierda con la de una raíz reflejada.

Por (3) y (4) se puede reemplazar $D(h)$ por $h(z_*)$ en la primera orientación de (5) a costo $C_\epsilon\ell^\epsilon T_d b/s_m$. Juntamos las dos instancias de (5) y (6), y promediamos en $u$ uniforme de $[0,1]$ independiente. El promedio de $h(z_*)$ es $1/2+\Theta(C)/(2K_0 w_H)$. La suma $\widehat S_g$ no depende de $u$, tiene media despreciable y en el producto con $\Theta(C)$ puede sustituirse por $S_1$ por [152, §4] o [156, (3)–(4)] para una sola lectura. En efecto un nodo no seleccionado no altera esa lectura, y el propio selector es fijo al desintegrar su fibra. Multiplicando por $2K_0$ y eligiendo las pérdidas anteriores suficientemente pequeñas se obtiene (1). $\square$

## 6. Tamaño del ahorro

Por ejemplo, sean $H\asymp\ell$, $m\asymp\ell^{4/5}$, $M\asymp\ell^{19/10}$, $d=\ell^{2/3}$ y $e=s_m\ell^{-2/45}$. Los cargos y topes de [152] tienen $B\le C\ell^\xi$ con $\xi$ tan pequeño como se precise. Las hipótesis se satisfacen con margen. Tenemos $s_m\asymp\ell^{23/30}$, $T_d\lesssim\ell^{-1/2+\xi}$, $T_e'\asymp\ell^{-11/18}$. En (1) los dos términos dominantes, salvo pérdidas, tienen potencias
$$
        -23/30-8/45=-17/18,\qquad
                   -11/18-1/3=-17/18 .
$$
Se obtiene así $O_\epsilon(\ell^{-17/18+\epsilon})$ para la duración normalizada, frente a $O_\epsilon(\ell^{-5/6+\epsilon})$ en [156, (7)]. En el término de duración de [156, §6] se gana $1/9$ también para la suma de órdenes de uno hasta $n$ fijo, ya que los términos desde dos tienen allí un factor adicional $T_d$. En esta comparación se elige $\xi$ suficientemente pequeño según la pérdida. El precio de los nodos malos y el de los restantes términos del test de [155] en la primera inversión aún deben pagarse. Esta mejora aislada no cambia el exponente de [253].
