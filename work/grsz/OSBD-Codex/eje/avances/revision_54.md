# Revisión adversarial de [54] · Cierre en compactos y orden de las sustituciones

**13 de diciembre de 2026. Dictamen favorable a (1)–(8)** de [54](54_cierre_en_compactos.md), versión SHA-256 097975b977805d6500816cb414cbde14f0122ed997944816fe45cf37afe376eb. La conclusión es condicional en las entradas de inducción de §1 de esa nota. No encontré una implicación inválida. En §2 explicito el control grueso del centro candidato que pide [45, §1](45_momentos_por_franjas.md). En §6 doy una consecuencia adicional de la holgura de la prueba para el centro por medias.

Reviso la composición lógica tomando [52, (2)–(3)](52_productos_separados.md) y [53, (1)–(3)](53_calibracion_interior.md) en los alcances de sus [dictámenes de productos](revision_52.md) y [calibración](revision_53.md). La prueba prescinde de las extensiones de [revisión de 52, §6](revision_52.md). La única ley real del cálculo es la franja de procesos de Poisson independientes con visitas a todas las filas, tiempos en intervalos cerrados y piso tras maximizar, según [44, §2](44_base_de_la_induccion.md). La referencia tiene movimientos brownianos independientes por fila, de varianza y deriva uno.

## 1. Qué se fija antes del paso de altura

Con $\nu\ge1$, $0<\xi<1/(1000\nu)$ y $p=10000$, son compatibles las exigencias sobre exponentes. Por ejemplo sirven $\alpha=1/(100p)$, $\eta=\sigma=\xi/(10^4p)$, $\rho=\eta/100$ y $\rho_0=\rho/2$, con $h$ mayor que todos los mínimos de [49, §1](49_propagacion_fuerte.md), [51, §1](51_ventanas_grandes.md), [52, §1] y [53, §1], y $H_*\ge2h+4$. El parámetro de contacto de [53, §1] se fija antes de $n$. Los órdenes auxiliares de momentos se toman suficientemente grandes en [44, §4], [45, (2)] y [46, (1)](46_tubos_y_cortes.md).

Para usar la implicación dentro de la inducción se puede fijar $A_0$ por [50, §4](50_cierre_centros.md) antes de $C_*$, éste por [49, §1] y luego $R_0\ge2$ por [51, §1]. En ese momento sólo se usan sus reglas para elegir constantes. En la altura $m$ se parte del **primer** punto de [49, §1] en todos los dominios anteriores, con constante $A_0 C_*$ para centros y con los centros de la base de [44, §3]. Se tiene $J_m\subseteq J_d$ para $m_0\le d\le m$. El ajuste de [53] usa una altura $u<m$ y un único sistema de leyes y duraciones auxiliares para todas las posiciones, sin mirar los perfiles ni los flancos. La variación del núcleo en sus unidades es $a+b(y-x)$ porque ambos coeficientes del centro crudo se modifican con signo negativo en [53, (2)].

Las aplicaciones en la altura actual van en el orden siguiente. Se obtienen [45]–[46] con el centro provisional y las variaciones autorizadas. Se combina [52] con [53] en [54]. Sólo después se aplican [50, (1)] a las dos medias nuevas y [43, §2](43_consistencia_de_centros.md) a las pendientes, [51, (1)] hasta $R_c$ y [49, §1] para las pruebas fuertes y la saturación. La subdivisión de [49] no determina la de [54]. No hace falta una entrada inductiva sobre todos los órdenes de momentos.

## 2. Redondeos, alturas y centros

Escribamos $D_n=n+(n-1)\omega$. Para $u=\lfloor m/D_n\rfloor$ se tiene $0\le m-D_nu<D_n$. Al repartir $m-nu$ resulta
$$
     |v_j-\omega u|\le 1+D_n/(n-1).
$$
Por $m>m_b$ y $\omega>0$ fijo, $u/m_0\to\infty$ y $\min_j v_j/m_0\to\infty$, uniformemente en $m$. Eventualmente $v_j\le u$. En el subproducto de $r$ piezas se cuentan $r-1$ separadores, de donde
$$
      ru\le t\le 2ru,\qquad t/u\longrightarrow r+(r-1)\omega .
$$
Un subproducto propio y toda agrupación estrictamente parcial de él o del producto original tienen altura menor que $m$. Para cada lista usada abajo $\kappa=O(n/\omega)$, luego se cumple [48, (1)](48_ventanas_en_productos.md) con $R=R_0$ para $\ell$ suficientemente grande. Este umbral sí puede depender de $\omega$.

Para un par fijo de diferencias de coeficientes crudos, sus componentes normalizadas se multiplican por $(d/u)^{2/3}$ y $(d/u)^{1/3}$ al pasar de $u$ a $d$. Por [43, (12)] entre $u,d$ y [53, (1)], si $d\ge u$ se obtiene la primera línea de [54, (3)] usando la norma en $u$ antes del cambio de unidades. Para $d\le u$ la comparación anterior cuesta $A_0C_*e_d$ en $d$ y el nuevo ajuste cuesta a lo sumo
$$
        C\epsilon^{-2p-1} (d/u)^{1/3} e_u
        =C\epsilon^{-2p-1}(d/u)^{1/3-\xi}e_d .
$$
Esto verifica la segunda línea aun para el separador más corto. En particular $J(d)\le C_n e_d$ para todo $d<m$ del rango, con $C_n$ independiente de $\omega$ por $m/u=O(n)$. En el caso de toda la altura, se aplica (3) a $d=\lfloor m/2\rfloor\ge u$ y se vuelve a las unidades de $m$. La diferencia con el centro provisional es $\le C'_n e_m$ y su producto por $R_e$ tiende a cero.

También hay que comprobar [44, (7)] para usar la variante de [45, §1] en $m$. Denotando por $a(\lambda),b(\lambda)$ la tangente de [43, (1)], [43, (12)] entre $m_0$ y $u$ y [53, (1)–(2)] dan
$$
 \begin{split}
 \frac{|A_*-a(\lambda)|}{\sqrt\ell}
       +\sqrt\ell\,|B_*-b(\lambda)|
 &\le C A_0 C_* e_{m_0} m_0^{-1/3}
       +C\epsilon^{-2p-1}e_u u^{-1/3}\\
 &\le C_n\ell^{-1/1000-1/150}
   =o(\ell^{-1/200}).
 \end{split}
$$
Se usó $\lambda\asymp\ell$ y que el exponente para la parte constante de la norma es incluso $-2/3$. Así [48, §§1–2] queda habilitada también en la reunión total, sin invocar [43, (11)–(12)] en $m$.

## 3. Dos medias y subproductos pequeños

$D(I)$ es finito. En efecto, la diferencia de las pruebas se acota por la esperanza de la suma de las normas de los dos núcleos sobre el compacto, usando el carácter 1-Lipschitz del máximo y de $\Phi_z$. Sirve cualquier acoplamiento. Para $t<m$, pongamos $c=t(A_t-A_*)/s_t$ y $b'=w_t(B_t-B_*)/s_t$. El cambio de media a puntas $(0,0)$ y $(0,1)$ es $c$ y $c+b'$ respectivamente. Son pruebas con $R=1$, $z=-\infty$ de [39, §1](39_pruebas_de_distancia.md) para el centro anterior y pruebas permitidas en $D(I)$ para el nuevo, en ambos casos en unidades de $t$. De ahí $|c|\vee|c+b'|\le e_t+D(I)$ y (2) con el factor tres.

Si $r<n^{10\eta}$, se tiene $r<n$ y $t/u\le 2n^{10\eta}$. Por (3) y $u/m\le1/n$,
$$
      J(t)/e_m\le C n^{-\xi+(2p+1+20/3)\eta}.
$$
Es crucial dividir por $e_m$ también en los subproductos cortos. No se exige una mejora relativa a $e_t$ junto al corte $r=n^{10\eta}$.

## 4. Separadores, independencia y extremos

Para $r\ge n^{10\eta}$ elegimos $n$ de modo que $\theta n^{10\eta}\ge2$. Entonces $\theta r/2\le r'=\lfloor\theta r\rfloor\le\theta r$ y cada bloque de borde tiene fracción en $[\theta/4,2\theta]$. Quedan $r-2r'+2$ factores principales y $r-2r'+1$ separadores expuestos, en total a lo sumo $2n$. Las bandas ocupan filas disjuntas. En cada producto se muestrean independientemente, incluidos los factores con idéntica ley. La suma de los centros en cada grupo puro es aditiva porque usa los dos mismos coeficientes crudos y la misma pendiente. En particular, en unidades de $t$ la suma de las duraciones físicas de un grupo de altura $d$ es $d\lambda+w_t(y-x)$ para los cortes extremos $x,y$ del grupo.

**Reuniones.** Se aplican a esperanzas de productos de leyes de probabilidad en $W$, en los dos términos de cada diferencia por separado. En [48, §2] la viabilidad simultánea retira el piso, y las dos esquinas deterministas más el orden de trayectorias cubren incluso las puntas de un grupo que resulten de la optimización. La cota de fallo en esperanza es uniforme sobre perfiles y umbral. Al fijar los tres parámetros hay un número acotado de reuniones y $O_B(\ell^{-B})=o(e_m)$ para $B$ grande. No se compone directamente el núcleo con piso ni se reúnen franjas en un tope fijo menor.

**Cambio de separadores.** Antes de cada cambio de izquierda a derecha, todo lo que queda a la derecha del separador es real y llega hasta el extremo derecho. Se reúne en una franja completa de altura $<m$ que incluye el bloque de borde. El lado izquierdo, posiblemente mixto, tiene la misma ley en los dos sumandos. La fracción límite del separador es $\tau^0=\omega/[r+(r-1)\omega]$ y ninguna de las demás es menor. Son aplicables $b_0=2n$, $c_0=\theta/4$ de [52, (3)], con $\omega$ pequeño después de $n$. Por §2,
$$
           E_i=e_{v_j}+J(v_j)\le C\epsilon^{-2p-1}e_u .
$$
Sumar a lo sumo $n$ veces $C_{\theta,n}(\tau^0)^{1/4}E_i$ en límite superior da (5). La constante puede absorber $\epsilon^{-2p-1}$ y el número de posiciones. No absorbe ninguna potencia de $\omega^{-1}$.

**Expansión.** Ahora hay una referencia de proporción límite positiva inmediatamente después de cada posición variada salvo la última. Se cumplen las condiciones de [52, (2)] aun si $t=m$, pues todos los factores de la lista tienen altura $<m$. La estimación de varias sustituciones de [29, §2](29_varias_sustituciones.md) entra a tope fijo y sólo se pide variación total para la salida tras el separador. El paso a $W$ de [52, §2] deja $o(e_m)$ a proporciones fijas. En cada término individual todos los demás factores son referencias. Se vuelven a reunir en $W$ los flancos contiguos. Cada franja reunida conserva la independencia respecto de las filas exteriores. Las copias de una misma ley que intervienen en las hipótesis fuertes de [39, §1] llevan el mismo desplazamiento determinista. En esta expansión no se reemplaza el máximo de dos ensayos en un solo ambiente por el de dos copias.

**Interior.** Hay tres factores, ambos flancos de fracción al menos $\theta/4$. La ley central corregida es la de [53, (1)] para $u$, con el mismo $\epsilon=n^{-\eta}$ incluso al reducir $r$. Para $N=r^{1/3}$ se cumple $N^{-1/2}\le\epsilon\le N^{-\sigma}$ por $r\ge n^{10\eta}$, $r\le n$ y $\sigma=\eta$. Los perfiles y el umbral se fijan antes de muestrear. Se usa [53, (3)] para el módulo de la diferencia **después de promediar ambas caras**. Al sumar sobre a lo sumo $r$ posiciones se cancela $r^{-1}$ y resulta (6), porque $e_u/e_m\le n^{-\xi}$. Su constante depende de $\theta$ a través de $c_0$, y es uniforme en $n,\omega$.

**Bordes.** El otro flanco completo es una sola referencia de fracción $\ge1-2\theta>1/2$. Quedan exactamente dos factores. En ambos sentidos de lectura de [52, (3)] se pueden fijar $b_0=2,c_0=1/2$ y la fracción mínima es la del bloque variado. Así el costo en límite superior es $\le C(2\theta)^{1/4}$ en relación con $e_d+J(d)$, para $d=t(I_\pm)$. La constante es independiente también de la cota inicial $C_n$ de §2. Sin reunir el flanco aparecerían los separadores en la fracción mínima y esta aplicación con constantes absolutas en los tres parámetros perdería su justificación.

## 5. Absorción y uniformidad

Fijados $\theta,n,\omega$, [54, (3)] da $X<\infty$ para toda sucesión de datos. En los bordes se usa $e_d/e_m\le1$ y $\limsup J(d)/e_m\le X$. Es lícito multiplicar por esta razón acotada la estimación relativa a $E_i$ del §4. Así se obtiene (7), que en particular da $Y<\infty$. Para (8) basta $X\le\max(1,3+3Y)$ por los dos rangos del §3. La altura $m$ interviene en $Y$ pero jamás como argumento de $J$.

El umbral de pequeñez de [52, (3)] para dos factores y $C_0$ de (7) permiten fijar primero $\theta$. Ambos exponentes de $n$ en (4) y (6) son negativos y la potencia fija del logaritmo en (6) se absorbe. Una vez fijado $n$ se elige $\omega$ para los cambios de separadores. Sólo ahora se elevan los umbrales de $\ell$. Con las cifras de [54, §5],
$$
       (1-3/100)Y\le 1/8+5/100,\qquad
                   Y\le 35/194<1/4 .
$$
Para cada $n$ hay un número finito de intervalos de índices. En una sucesión que contradijera la uniformidad se elegirían ensayos deterministas a distancia $o(e_m)$ de los supremos y, si hiciera falta, un intervalo constante por subsucesión. Las estimaciones precedentes admiten todos esos cambios de ensayos, pendientes, alturas y centros anteriores bajo las hipótesis. La holgura excluye tal sucesión y da (1) con $1/2$. Por traslación simultánea se incluyen los soportes contenidos en cualquier intervalo de diámetro $\le R_0$. El resultado se refiere a diferencias de esperanzas por ensayo. No produce un acoplamiento uniforme del campo ni admite perfiles elegidos después de revelar la franja.

## 6. Consecuencia adicional para el centro por dos medias

En (1) se puede sustituir $1/2$ por cualquier $\beta\in(0,1)$ fijado de antemano. Basta exigir $C_0\theta^{1/4}\le\beta/40$ y que cada uno de los otros dos términos de (7) sea $\le\beta/8$. Entonces $(1-3\beta/40)Y\le3\beta/8$ y $Y<\beta/2$. El costo es un umbral de $\ell$ según $\beta$. El centro calibrado puede depender de $\beta$.

Tomemos los coeficientes $\bar A_m,\bar B_m$ de [55, (3)](55_comparacion_en_ley.md), usando para definirlos $K_m^0=\max(K_m^{\rm raw},0)$. Mantengamos el núcleo finito $K_m^f$ en los ensayos. Si $q_j$ es la diferencia de medias del núcleo con el centro calibrado y la referencia en $(0,j)$, $j=0,1$, entonces $|q_j|\le\beta e_m$. Al definir $q_j^0$ cambiando allí el piso por cero se tiene $|q_j^0-q_j|=o(e_m)$ uniformemente por [44, §2], pues el cambio es el tamaño del piso por la probabilidad de inviabilidad, dividido por $s_m$. Por la definición de los dos coeficientes,
$$
       \bar Q_m(x,y)=Q_m^*(x,y)-q_0^0-(q_1^0-q_0^0)(y-x).
$$
Por tanto el supremo de (1) con $\bar Q_m$, dividido por $e_m$, tiene límite superior $\le(2+4R_0)\beta$. Como esos coeficientes no dependen de $\beta$, se obtiene **$o(e_m)$ uniforme en cada compacto fijo** para el centro por medias, bajo las mismas hipótesis a alturas menores. Esto se puede aplicar a posteriori con los centros anteriores de la inducción. Para la base se obtiene lo mismo directamente por [44, (5)] y la misma comparación de dos medias, ya que $\ell^{-1/8}=o(e_m)$.

Esta observación permite también usar los coeficientes por medias en el propio paso inductivo **por encima de la base**. Se fija $\beta$ con $(2+4R_0)\beta<1/2$ antes de elegir $\theta,n,\omega$, se recupera (1) para esos coeficientes y se conservan los centros exactos de [44, §3] hasta $m_b$ como pide [50, §4]. La mejora a $o(e_m)$ se refiere a compactos fijos. No se tomó $R_0$ creciente con $\ell$.
