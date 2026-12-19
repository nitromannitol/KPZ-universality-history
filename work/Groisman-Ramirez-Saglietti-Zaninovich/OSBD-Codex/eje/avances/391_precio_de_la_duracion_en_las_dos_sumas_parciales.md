# Precio de la duración en las dos sumas parciales

**15 de diciembre de 2026. Objetivo A.** La identidad recíproca de [336] usa dos telescopados antes de pasar al indicador de duración. Aplicamos [346] en ambos y conservamos la activación de las visitas de la izquierda en el costo del nodo malo.

## 1. Enunciado

Usamos las hipótesis de [336, §1] y [349, §1], con
$$
    \ell^\eta\max(\sqrt\ell,B)\le\min(d,e)
                \le\max(d,e)\le s_m\ell^{-\eta},\qquad \eta>0.
$$
En particular, hay una raíz determinista de $M$ filas ordinarias de Poisson de tasa uno, duración $M\lambda$, $\lambda\asymp\ell$, y dos intervalos $A,J$ de tamaños en $[H/4,H]$ separados de $f$ por sendos márgenes de al menos $m$ filas, a distancias totales $O(H)$. Se mantienen los márgenes de [152, §1]. Para $H\le\ell$ se usan cargos nulos y $b=B=\lceil\ell^\xi\rceil$, $0<\xi<1/4$. Definimos
$$
 \begin{gathered}
       s_j=\sqrt\ell\,j^{1/3},\quad w_j=s_j^2,\qquad
         q_H=H/\ell,\quad Q_H=\min(1,q_H),\\
 T_d=b s_H/d^2,\qquad T'_e=s_H/e^2,\qquad
         U_d=T_d(d/s_m+T_d),\quad U'_e=T'_e(e/s_m+T'_e).
 \end{gathered}
$$
En el lado izquierdo de [349, (1)], $S_1$ es la suma simple de la malla izquierda y $\Theta(C)$ la duración en $J$ de la canónica de últimos cruces, centrada y truncada como en [336]. Para todo $\epsilon>0$ vale
$$
 \boxed{\begin{aligned}
 \frac{|\mathbb E[S_1\Theta(C)]|}{w_H}
 \le C_\epsilon\ell^\epsilon\bigg[
    &\frac{b}{s_m}\big\{Q_H(d/s_m)^4+(e/s_m)^4+U_d+U'_e\big\}\\
    &+T_e' q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\bigg].
 \end{aligned}}                                                     \tag{1}
$$
No modificamos aquí la segunda línea del costo de [349, (1)].

## 2. Las cotas de pesos

Fijamos $u\in[0,1]$ en la regla $h$ de [336, §2] que usa la duración en el sufijo libre desde cada corte $z$ y el paso temporal $e^2$ en la cara derecha reflejada. Escribimos $g$ para el desplazamiento por el costo centrado de las visitas en $A$, proyectado en $[-b,b]$, con paso temporal $d^2$ en la cara izquierda. Sean $\widehat S_g,\widehat S_h$ las sumas seleccionadas de [336, §4]. Para todo $\alpha>0$, con las excepciones de potencia arbitraria habituales, sus máximas sumas parciales están acotadas, respectivamente, por
$$
                   C_\alpha\ell^\alpha U_d,\qquad
                   C_\alpha\ell^\alpha U'_e .                      \tag{2}
$$
Las constantes y los órdenes de excepción son uniformes para cada $u$ fijo.

En efecto las dos reglas se definen en todo el corredor ampliado con independencia del paso, omitiendo al evaluar pesos los nodos auxiliares de los extremos. Para $g$ se tiene la invariancia en las fibras buenas y la constancia en cada intervalo de brecha $>B$ por [124, §5] y [126, §2]. Para $h$ basta la brecha $>1$ en la cara reflejada. Las dos propiedades, incluida la invariancia en todos los cortes de la regla entera, se verifican en [336, §2] preguntando qué entradas en la banda reflejada de las $m$ filas pueden ser óptimas. Es la misma pregunta en todas las mallas sucesivas de [338], con los datos de la cara hasta la entrada comunes al variar la fibra buena de cada paso. El desempate sigue por último cruce en el sentido físico y se conserva la lectura de $J$ incluso cuando su frontera inicial está en $f+m$. Así [346, (6)] con las condiciones de [338, §1] se aplica con amplitud $b$ y con amplitud uno, respectivamente. Los eventos de nodo bueno y los pesos con $h$ son los mismos que al usar amplitud uno, por [125, (2)–(3)], con los mismos polilogaritmos. Se pueden ampliar los corredores al iterar y usar las potencias de fallo necesarias con una sola elección de esos polilogaritmos. Las celdas seleccionadas son las de [336, §4]. Cada una sólo deja un tramo consecutivo al intersectar con una suma parcial de su malla y su cantidad es de orden $\le C_{\alpha'}\ell^{\alpha'}$ salvo fallo arbitrario para cada $\alpha'>0$. Con pérdidas menores se obtiene (2). No se estiman momentos condicionando en la selección.

## 3. El nodo izquierdo y la detección

Repetimos [336, (2)–(5)] con el cambio de amplitud de [349, §3]. Los máximos de la diferencia mixta se calculan primero para el funcional $\Phi_h$ con desplazamiento $g$ de la cara izquierda. Luego se usa $\Phi_g$ con desplazamiento $h$ de la derecha. En cada telescopado el reemplazo de las lecturas anteriores por la inicial usa el máximo de las sumas parciales seleccionadas multiplicado por la variación total de las lecturas, a constante fija. La variación total cuesta $C_\alpha\ell^\alpha$ y exige disjunción a déficit $20b$ en la banda de $m$ filas de la cara opuesta. En efecto son los argumentos de [336, §§3–4]. La variación de una lectura es $O(1)$ por [349, §3], ya que en la primera orientación $\Phi_h$ toma valores en $[0,1]$ y en la segunda el desplazamiento tiene módulo a lo sumo uno. Cada cambio exige corte relevante en su intervalo y se suman los intervalos posibles con [119, (3)]. Así (2) y [119, (2)] permiten el precio $C_\epsilon\ell^\epsilon(b/s_m)(U_d+U'_e)$.

Para el nodo malo de la malla de $e$ y para el de $d$ si $H>\ell$, se usa la misma intersección con disjunción de [336, §4] a precio $K(b/s_m)(e/s_m)^4$ o $K(b/s_m)(d/s_m)^4$, con $K$ polilogarítmico. Supongamos entonces $H\le\ell$ en la malla de $d$. Aquí $g=[C-C_A]_b$ es no negativo. La disjunción necesaria en las $m$ filas de la derecha es precisamente $\mathcal E$ de [136, §3], pues dos valores distintos de $h$ en cortes relevantes exigen duraciones distintas en $J$, por lo que los dos sufijos libres canónicos no comparten marca en esas filas. La presencia de una marca común determinaría la misma cola en ambas lecturas por la elección de últimos cruces.

Además para el descarte de un cambio en un nodo malo se exige $g$ positivo en ese nodo y un corte relevante en su intervalo $I_j$. Para el cotejo del desplazamiento por la malla final con el perfil $C-g$ se necesita un intervalo entre nodos consecutivos con corte relevante y una punta mala. Si $g$ se anula en todo el $I_j$ de esa punta, también se anula en el intervalo entre nodos y ambos perfiles allí coinciden. Esto exige por tanto $Z_1(20b)$ de [136, §3] en ambos errores. Por la segunda cota de [136, (4)] la intersección con $\mathcal E$ cuesta $C_\alpha\ell^\alpha (b/s_m)q_H(d/s_m)^4$. No se exige una omisión en $J$. Como antes los módulos de los cambios están acotados por una constante y basta la cuenta de intervalos de [119, (3)]. Las detecciones se usan en los errores, sin añadir indicadores a las identidades de la fibra.

## 4. Recuperar la duración

Con $D(h)$ y $z_*$ de [336, §§2–3] se puede pasar de $D(h)$ a $h(z_*)$ en el producto con $\widehat S_g$ al precio $C_\epsilon\ell^\epsilon (b/s_m)U_d$ por (2) y [336, (3)]. En la otra orientación mantenemos [349, (3)] para el producto con $D(g)$, incluido el mismo $T'_e$ y la lectura en el prefijo inicial. Se han acotado así las dos diferencias respecto de la misma media mixta de [336, (2)]. Las únicas modificaciones al argumento de [349] fueron en las sumas parciales y en un error por nodo malo. Las excepciones se pagan por momentos polinómicos como en [336]. Promediando en $u$ se recupera $\tfrac12+\Theta(C)/(2K_0w_H)$ por [336, §5]. Se retira el término constante por la media arbitrariamente pequeña y la selección por la identidad de cambio de un solo nodo de esa sección. Absorbiendo $K_0$ y las pérdidas intermedias se obtiene (1). $\square$
