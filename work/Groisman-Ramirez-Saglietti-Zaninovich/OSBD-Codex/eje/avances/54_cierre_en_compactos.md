# El paso inductivo en un compacto fijo

**13 de diciembre de 2026.** Se combinan las sustituciones de [52]–[53] sobre los subproductos de una subdivisión. La recurrencia para los centros de los dos bloques extremos utiliza sólo dos medias de cada franja. Para los subproductos pequeños basta la comparación previa de centros en unidades de una pieza.

## 1. Proposición

Se usan las hipótesis de [52, §1] y [53, §1], en particular las cuatro pruebas de [39] y [43, (11)–(12)] en las alturas menores, con sus intervalos completos de pendientes. Fijemos $R_0\ge2$ y $m_b<m\le \ell^\nu$. Para cada $\lambda\in J_m$ se pueden elegir coeficientes deterministas $A_*,B_*$ tales que el núcleo $Q_m^*$ de [44, (3)] con estos coeficientes satisface
$$
      \sup_{f,g,z}
      \big|\mathbb E\Phi_z(f\star Q_m^*\star g)
                 -\mathbb E\Phi_z(f\star P_m\star g)\big|
                                                  \le e_m/2 ,    \tag{1}
$$
con soportes en $[-R_0,R_0]$ y las convenciones de [48, §1], para $\ell$ suficientemente grande. La afirmación es uniforme en $m,\lambda$ bajo las hipótesis. Da (B) para $1\le R\le R_0$, por traslación simultánea. No se usa (B) ni la comparación de centros en $m$.

Sean $0<\theta<1/8$, $n$ entero grande y $0<\omega<1/2$, fijados **en ese orden**, antes de hacer crecer $\ell$. Tomemos
$$
        u=\left\lfloor m/(n+(n-1)\omega)\right\rfloor .
$$
Dividamos $m$ en $n$ piezas principales de tamaño $u$, con un separador entre cada dos consecutivas. Los $n-1$ separadores reparten $m-nu$ con tamaños $v_j$ que difieren a lo sumo en uno, de modo que $v_j=\omega u+O(1)$ y $v_j/u\to\omega$ uniformemente cuando $\ell\to\infty$. Todas las alturas son $\ge m_0$ para $\ell$ suficientemente grande, por $m>m_b$. Se toman $A_*,B_*$ según [53, (2)] en $u$ con $\epsilon=n^{-\eta}$. Esta elección se usa en todas las franjas reales de la prueba, incluidos los separadores. En las de referencia se usa la tangente de [43, (1)]. En cada naturaleza la suma de los centros es aditiva.

Sea $I$ un intervalo de índices de las piezas principales. El subproducto de $I$ consta de sus $r=|I|$ piezas y sólo los separadores **entre** ellas. Denotamos por $t=t(I)$ su altura, $r u\le t\le 2r u$. Sea $D(I)$ el supremo de (1) para la franja completa de altura $t$ en sus unidades, siempre con $A_*,B_*$. Para $m_0\le d<m$ sea
$$
                   J(d)=\frac{d|A_d-A_*|+w_d|B_d-B_*|}{s_d}.
$$
Para todo subproducto propio, por (B) a la altura $t$ en su centro y las pruebas de $D(I)$ en los dos puntos $(0,0)$ y $(0,1)$ con umbral $-\infty$,
$$
                         J(t)\le 3(e_t+D(I)).                    \tag{2}
$$
En efecto el término constante y su suma con el lineal tienen módulo $\le e_t+D(I)$, lo que controla el lineal por el doble.
## 2. Cotas iniciales

Con constantes independientes de $n,\theta,\omega$, se tiene
$$
 \begin{split}
 J(d)&\le C (d/u)^{2/3}\epsilon^{-2p-1}e_u
                                  &&(u\le d<m),\\
 J(d)&\le C\epsilon^{-2p-1}e_d     &&(m_0\le d\le u).
 \end{split}                                                     \tag{3}
$$
La primera usa [43, (12)] para $u,d$ junto a [53, (1)], y pasa de las unidades de $u$ a las de $d$ con factores $(d/u)^{2/3},(d/u)^{1/3}$. En la segunda se usa [43, (12)] para $d,u$ y para el ajuste de $u$ se aplica $(d/u)^{1/3}e_u\le e_d$ porque $\xi<1/3$. Esto evita una potencia negativa de $\omega$ al cambiar el centro en los separadores.

Por tanto [48] y [52] se pueden aplicar con una constante $A$ finita según $n$ a los factores y a cualquier subfranja reunida de altura menor que $m$. Al reunir toda la altura se compara $A_*,B_*$ al centro provisional de [45, (1)] por la primera cota de (3) con $d=\lfloor m/2\rfloor$, y el cambio de unidades de razón acotada. Esto da [48, (3)] en esa variante y permite las cotas [45]–[46] en $m$ con ese centro. Las probabilidades y momentos de una sola ley pueden usarse con constantes fijas haciendo crecer $\ell$ después de $n,\omega$.

Para $r<n^{10\eta}$, (3) basta para la recurrencia. En efecto, usando $e_u/e_m\le n^{-\xi}$,
$$
        \max_{I:\, r<n^{10\eta}} J(t(I))/e_m
           \le C n^{-\xi+(2p+1+20/3)\eta}.                      \tag{4}
$$
En particular es $\le1$ con $n$ grande. Este argumento evita aplicar en subproductos pequeños una estimación de borde que exigiría ambos bloques extremos no vacíos.

## 3. Separadores

Fijemos ahora $I$ con $r\ge n^{10\eta}$, incluidos los casos $r=n$. Sean $I_-,I_+$ los dos subintervalos extremos de $I$ de $r'=\lfloor\theta r\rfloor$ índices cada uno. Hacemos $n$ tan grande que $\theta r\ge2$. Dejamos en cada extremo un único factor, la franja completa de altura $t(I_\pm)$, y conservamos por separado las piezas principales centrales y los separadores que no son internos de esos dos bloques. Así cada dos factores principales sucesivos, incluidos los bloques extremos, tienen entre ellos un separador. Cada bloque extremo tiene fracción de altura en $[\theta/4,2\theta]$.

Para la diferencia de $D(I)$ a perfiles y umbral fijos podemos usar esos productos al tope $W$, con todas las leyes reales en el primero y todas de referencia en el segundo. Por [48, §2] el error es menor que cualquier potencia de $\ell^{-1}$ fijada. Se conservan los topes en las operaciones de este apartado.

En el primer producto cambiemos **sólo los separadores expuestos**, de izquierda a derecha, a franjas de referencia. En cada diferencia entre dos pasos, todo el tramo a la derecha del separador variado es real, de altura al menos $t(I_+)$ y menor que $m$. Se lo puede reunir en un solo factor con los centros comunes $A_*,B_*$ por [48, §2], en ambos términos de esa diferencia. Las leyes a la izquierda se conservan en sus posiciones, incluso si allí ya conviven las dos naturalezas.
Podemos aplicar [52, (3)] con $b_0=2n$ y $c_0=\theta/4$. En efecto el límite de la fracción de cada separador es $\omega/(r+(r-1)\omega)$ y ninguna fracción límite es menor. Se elige $\omega$ suficientemente pequeño según $\theta,n$. Por (3), $E_i=e_{v_j}+J(v_j)\le C\epsilon^{-2p-1}e_u$ en cada cambio. El costo total de esta etapa, en límite superior después de dividir por $e_m$, es a lo sumo
$$
                            C_{\theta,n}\omega^{1/4}.            \tag{5}
$$
Aquí y abajo se permite en las constantes la dependencia de $R_0$ y de los parámetros fijados antes de $\theta$. Ninguna otra dependencia de $\omega$ interviene en la constante de (5).

## 4. Expansión y dos clases de posiciones

Después de dichos cambios se usa [52, (2)] con los bloques extremos y las piezas principales interiores como posiciones variadas, separados por los factores libres. Resulta salvo $o(e_m)$ la suma de las sustituciones individuales, todas con los demás factores de referencia. En cada una se reúnen de nuevo los flancos completos al tope $W$, ahora ambos de referencia donde existen. Los errores de reunión son $o(e_m)$ por [48, §2]. Los $o(e_m)$ permiten dependencia de $\theta,n,\omega$ fijos.

Para cada pieza principal interior los dos flancos reunidos tienen alturas al menos $\theta t/4$. [53, (3)] con $c_0=\theta/4$ aplica al ensayo de esa posición con la misma elección (1) de [53]. La suma sobre a lo sumo $r$ posiciones tiene costo en límite superior relativo a $e_m$ a lo sumo
$$
                C_\theta\log^{C_\theta}(2+n)
                              n^{-\xi+(4p+3)\eta},               \tag{6}
$$
usando $\epsilon=n^{-\eta}$ y $e_u/e_m\le n^{-\xi}$. Al contrario de (5), en (6) la constante es independiente también de $n$.

Para cada extremo queda un producto de sólo dos factores, con la franja de referencia de fracción $\ge1/2$ junto al bloque variado, cuya fracción es $\le2\theta$. Se usa [52, (3)] con $b_0=2$, $c_0=1/2$, tomando $\theta$ suficientemente pequeño. Para cada extremo el costo en límite superior relativo a $e_{t(I_\pm)}+J(t(I_\pm))$ es a lo sumo $C\theta^{1/4}$, ahora con $C$ independiente de **los tres** parámetros $\theta,n,\omega$. En particular, la cota burda (3) sirvió para justificar la aplicación, pero no se la sustituye aún en el valor de ese costo. Las cotas de los tres tipos son uniformes en ambos perfiles y el umbral de la prueba.
## 5. Absorción

Consideremos cualquier sucesión de datos satisfaciendo las hipótesis, con $\ell\to\infty$ y elecciones fijas $\theta,n,\omega$ según lo anterior. Sean
$$
 \begin{split}
   X &=\limsup_{\ell\to\infty}
               \max_{I:\,r<n} J(t(I))/e_m,\\
   Y &=\limsup_{\ell\to\infty}
               \max_{I:\,r\ge n^{10\eta}} D(I)/e_m.
 \end{split}
$$
$X$ es finito por (3). Las elecciones de $I$ son finitas para $n$ fijo, y se pueden tomar perfiles y umbrales a distancia $o(e_m)$ del supremo para justificar los límites superiores. Por §§3–4 se tiene
$$
       Y\le C_{\theta,n}\omega^{1/4}
          + C_\theta\log^{C_\theta}(2+n)n^{-\xi+(4p+3)\eta}
          + C_0\theta^{1/4}(1+X).                               \tag{7}
$$
En particular $Y$ también es finito. Por (2) y (4),
$$
                         X\le 4+3Y .                            \tag{8}
$$
Elegimos $\theta$ suficientemente pequeño para §4 y $C_0\theta^{1/4}\le 1/100$. Se elige luego $n$ suficientemente grande para todas las exigencias anteriores y para que el segundo término de (7) sea $\le1/16$. Es posible pues $\xi>(4p+3)\eta$ y asimismo $\xi>(2p+1+20/3)\eta$. Por último se fija $\omega$ suficientemente pequeño para §3 y para que el primer término sea $\le1/16$. Los umbrales de $\ell$ se toman al final. Así $Y\le1/8+(5+3Y)/100$, que da $Y<1/4$.

La elección $r=n$ está incluida en $Y$ y no interviene en $X$. La cota estricta y el argumento de sucesiones dan (1) para todas las alturas y pendientes del enunciado, con $\ell$ suficientemente grande común. No se ha requerido ninguna estimación de la respuesta del bloque de altura $m$ respecto de los centros menores antes de este paso.
