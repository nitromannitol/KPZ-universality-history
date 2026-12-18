# Tomo II · Integración de las partes XIII y XIV

**Dictamen favorable a los teoremas A–C, la tabla de alcances y los balances de [154] y [157].** Revisé el [tomo II](manuscrito_forma.md) de SHA-256 d1f4e176be4301754dca39b9662f7b16af67900de8bc4cdb17e6b9b9b635eb26 frente al [tomo I](manuscrito_eje.md) b4c22c12b5aa0cb1, los capítulos sueltos y sus dictámenes. No encontré una hipótesis matemática pendiente en el paso entre los capítulos revisados. Conviene precisar una frase de la introducción sobre [160]. Los extremos $39/49$ y $6/7$ siguen abiertos en los resultados respectivos.

## 1. Versiones y supuestos cruzados

Los prefijos de las fuentes de [151] y [153]–[160] coinciden con los de sus dictámenes. En [152, §2] la forma actual 6b748df8f1d58faf incorpora los orígenes deterministas y el corredor ampliado. Revirtiendo en memoria sólo esas dos precisiones recuperé bf102c8bbec4ad4a de la [revisión](revision_152.md). En [161] d76daca9c3cc9f84 la primera frase ya distingue la pendiente de apoyo de la libre, como sugería la [revisión](revision_161.md).

Cotejé [151]–[161] con la edición generada. Además de retirar fechas y ajustar la presentación de [152, (1)] y [156, (1)], se precisó en [155, §4] el uso de [20, (6)]. En cada duplicación $h/2,h$ son enteros al menos $\ell$, incluso partiendo del tamaño redondeado de la hoja. En cada vértice determinista de (TRm) en la banda de $9h$ la fila conserva márgenes proporcionales mayores que $2h$. Se aplica (6) dos veces respecto del mismo $c_i$, con el mismo tope, y $s_{h/2}=2^{-1/3}s_h$. Así se obtiene [12, (G)] para el módulo de la diferencia. La restricción diádica del telescopado posterior en [20] no interviene.

Las entradas provisionales de los dictámenes se encadenan sin circularidad.

* [151, (1)] admite un único test de los dos exteriores. En [152] y [156] se retiran $p=\max J-f\asymp H$ filas, quedando una caja de pendiente $\lambda$ con márgenes macroscópicos. Los pesos seleccionados sólo leen hasta $f$ y desde $\max J+1$. Se recorta la suma por su módulo antes de dividir por el tope. Añadir el indicador de viabilidad o regularidad global al test podría revelar el interior de $J$. Las excepciones se pagan aparte.
* En [152] cada selector está fijo en su propia fibra. En [156, §§2–3] la partición común por producto garantiza esa propiedad simultánea para todos los selectores usados. La inclusión y exclusión sólo agrega filtros deterministas por índice. [125, (5)] se aplica antes de seleccionar las celdas y [125, (4)] conserva los multiplicadores a distancia al menos dos. En [156, (6)] el vecino se separa y cuesta $K b/d$. Las medias de los productos seleccionados de orden positivo son despreciables al ensayar la constante uno. Esto permite usar las medias verdaderas de $D_J,V_J$ de [155, (1)], aunque la media del ahorro permanezca desconocida.
* En [155, §§2–5] el error $p^4$ de los ceros anidados cabe en $p^2/n$ para $n\le\ell^{4/3}$. Para los costos centrados, a distancia de orden $jh$ del borde el factor $(1+j)^{-1/3}$ suma hasta $O((H/h)^{2/3})$. Multiplicado por $q_h/s_h$ da $O(q_H/s_H)$. El resultado es sobre la media ensayada en una raíz determinista. En [156, §5] basta una activación de [136, (5)] para la duración. La primera marca común determina las salidas posteriores y el costo se suma mediante $w_h/s_h=s_h$. Para las diferencias de lectura de [156, §4] sí se conservan las dos activaciones de [136, (4)] si $H\le\ell$. Se obtienen respectivamente $Q_H$ y $Q_H^2$ en (1).
* [157] reutiliza la identidad y el objetivo intermedio de [154] y los demuestra en los parámetros nuevos con [156, (1)] a orden fijo tres. La calibración [138, (4)] usa [115] ya establecido y conserva $\kappa_Dp$ para $\alpha>1/2$. La tasa de [160] sólo se necesita después de la reducción a una pareja.

## 2. Revisión del verificador y de las potencias

Ejecuté en memoria la comprobación de texto del primer tomo y el [verificador del segundo](verificar_forma.py) 10e6308e3384ce5e sin la opción de PDF. Los dos Markdown y TeX se reproducen. El control del segundo encontró 68 capítulos, 916 fórmulas separadas, 443 etiquetas y 1911 citas numéricas en prosa, 152 del primer tomo. La existencia de una sección o etiqueta no verifica el alcance de su contenido.

Para controlar la traducción de las fórmulas a balances_malla rehice con fracciones los coeficientes afines desde [152, (1)] y [156, (1)]. Tomé $p=x_+/2$, $u=\min(x,0)$, $y=3(x-p-\Gamma)/5$. Los exponentes de $s_H,s_m,d,T_H,L_H$, sin las pérdidas, son
$$
 S=5/6+x/3,\quad S'=5/6+y/3,\quad
 D_0=5/6+p/4-\Gamma/2-\theta,\quad
 z=p+S-2D_0,\quad L=2p-S'+2u.
$$
Tras restar la potencia objetivo $x-5/6-\Gamma$, las pendientes de cada término en $x$ son las siguientes, en el orden del programa.

| Capítulo | Para $x<0$ | Para $x>0$ |
|---|---|---|
| [154] | $-1/3,\ 1/3,\ 0,\ 17/15,\ 7/15$ | $-1/12,\ 7/12,\ 0,\ 29/60,\ 1/15$ |
| [157] | $-1/3,\ 0,\ 0,\ 4/5,\ 9/5,\ 1/3$ | $-1/12,\ 1/4,\ 0,\ 11/40,\ 33/20,\ -1/6$ |

Así los puntos $-3\Gamma/2,0,3\Gamma$ dan los máximos en todo el rango de grupos separados. La elección de extremo no depende de $\Gamma,\theta$. Sustituirlos da exactamente las dos listas de cotas del programa, incluido $183\Gamma/20-5/2+6\theta$ en el término $L_H T_H^3$. Para cada extremo la dependencia restante es afín. La lista de vértices en $\Gamma,\theta$ incluye el quiebre del techo de $\theta$ cuando está dentro del intervalo. Los ceros de las cotas en la clausura sólo se permiten para $\theta=0$. En el interior hay margen estricto, también en $D_0-2p\ge5/6-25\Gamma/8-\theta$, que puede anularse en [157] al tomar $\Gamma=4/15,\theta=0$. Se fija $\theta$ en función de $\Gamma$ y después se absorben las pérdidas de los topes, a lo sumo $3\xi$ en [154] y $5\xi$ en [157]. No se necesita uniformidad cuando $\theta$ baja a cero.

También comprobé las condiciones que el cálculo de vértices no cubre por sí solo.

* Con $\alpha=3\Gamma$ y $\tau=\alpha+\theta$, $R/M\le\ell^{-\theta}$ y $0<\alpha<\tau<1$. Sirven $\zeta=1/4,1/6$ respectivamente en [138]. Para los grupos separados $1+y>2/3$ en [154] y $1+y>3/5$ en [157], con margen fijo una vez elegido $\Gamma$. El tope es $1+y<6/5$. Los pisos en $l,m$ preservan esas potencias, $l\le H/16$, las longitudes de los grupos y las dos bandas libres. Se tiene $d\gg\sqrt\ell$ con margen, $d/s_m\le\ell^{-\theta}$ y $T_H\le1$ eventualmente.
* La esquina de [129, (3)] deja exigencias anteriores en dos intervalos exteriores como pide [138, §2]. A distancia $h$ hay a lo sumo $\min(h,l)$ pares. Los dos precios son $\ell^{-2+2\delta}$ y $\ell^{p-5/2}l^{5/3}$ con pérdidas arbitrarias. El primero cabe por $3\delta$ menor que el exponente de hoja. En $x\le-3\Gamma/2$ el segundo da $2x/3\le-\Gamma$ respecto de $q_H\ell^{-5/6}$ y desaparecen los otros tres términos.
* En cada generación se suman los módulos de las medias y $\sum q_H=q_R$. Por fila queda la potencia $-11/6-\Gamma$ de [138, (4)]. Las hojas de [142, (1)] y las parejas partidas de [127, (1)] cuestan $H_0\ell^{-5/2}+H_0^{-1}\ell^{-2}$, de orden $\ell^{-9/4}$ y $\ell^{-13/6}$ en las dos elecciones. Para [154] se usa [153, (1)] a altura mayor que $\ell^{1.54}$. En [157] la sustitución por una pareja fija de otra raíz a la misma pendiente tiene ganancia $83/600>1/10$ por [144, (1)] a radio $\lceil\ell^{9/8}\rceil$. El factor $(R-1)/R$ cuesta $O_\epsilon(\ell^{-2+\epsilon}/R)$. El signo de la contribución en $v$ es negativo por [142, (2)].

## 3. De la pareja al coeficiente físico

La hipótesis [158, (1)] empleada en [159] es para la ley local libre. Lejos del origen se usa en una ventana que evita la caída distinguida. Cerca se usa después de Mecke, con el ensayo fijo sobre $[-3t/4,3t/4]$, la unicidad de la caída y un mayorante común que sólo lee fuera de $[-13d,14d]$. Se conserva el factor $1/(\mu d)$. El precio $K h^{-5}$ y el peso exterior de integral $\le K h^6$ dan $K'/h$. La condición adicional de retorno se cobra en el mismo mayorante. [159, (2)] admite calcular el ensayo a $t$ y el retorno hasta $T\ge t$.

En [160] la primera caída de $C$ tras la lista en $i$ es una llegada admisible para [141, (2)] al completar por un sufijo óptimo que usa esa marca. La caída añadida en cero entra en las cadenas y queda fuera de los contadores de las dos mitades. En [159] el orden de las letras interiores del pasado es $j,i$ y los niveles son $b,b+1$, como en [147]. La medida incluye ambas masas armónicas. El factor restante es $\sigma^2(1-q_\sigma)^4=q_\sigma^4$ para la variable de pendiente $\sigma=\lambda,2\lambda$ de [160].

Para $h>0$, $b_h/h$ es polilogarítmico y $t_h=128(b_h+1)^2\ge128h^2$. Al comparar $r,r'$ se usa $R=r/4\le\lambda$ para los dos ensayos con $T=r'$. Esto admite incluso el último salto de $W=\lambda^{1-\eta}$ a $U=\lambda^{20}$. El cambio de tasa sólo se cobra hasta $W$, con topes y escalas comunes a las dos pendientes. [153] proporciona el límite para sumar en las duplicaciones. El caso $h=0$ se cobra por masa y retorno, separadamente. Las partes positivas y negativas se toman en las clases disjuntas antes del cambio de medida. Por tanto se obtienen $J_*^\pm$ en la raíz de altura $N_\lambda$ y $J_*=J_*^+-J_*^-$ para la media con signo.

En [157, (1)] se admite $N_\ell=\lceil\ell^{120}\rceil$ con grado 121 y la pareja central de [160]. Se obtiene
$$
 v=\kappa_{\sqrt\ell}p(\ell)-\ell^{-2}j(\ell)
                      +O_\epsilon(\ell^{-21/10+\epsilon}).
$$
El error local tras [143, (1)] y [160, (1)] es $O_\epsilon(\ell^{-5/2+\epsilon})$. Queda $c_{\rm fis}=c_{\rm ind}-J_*>0.425$ por [149, (1)]. La pendiente del teorema A se toma de [115, (2)] independientemente de este desarrollo. La constante $\kappa$ coincide con la del teorema C del primer tomo.

## 4. Campo, ley puntual y portada

[75, (1)] y [63, (1)] con $m=\infty$ y perfiles puntuales admiten el traslado de [161, (2)] para todo grado fijo y cualquier selección medible. En el campo se conserva el centro nominal con $K(t-s)$ y ambas columnas incluidas. El traslado suma $K(g-g_3)(t-s)/\sigma+(b_\ell-\beta)\tau(y-x)/\sigma$. En el dominio creciente de radio $R$ cuesta a lo sumo
$$
 C_\epsilon R\big(K^{2/3}\ell^{-13/5+\epsilon}
                          +K^{1/3}\ell^{-3/2}\big).
$$
Para $1\le\nu<39/10$ se elige $\epsilon$ pequeño y $5\rho<\min((13/5-\epsilon)/\nu-2/3,3/(2\nu)-1/3)$, con $\rho$ menor que el exponente de [116, (3)]. En $R=K^\rho$ se preservan error $R^{-4}$ y fallo $O(R^{-100})$ con las escalas y perturbaciones de [87, §1]. Para equivalentes deterministas arbitrarios se usa convergencia en probabilidad sobre compactos. [116, (4)] es una comparación en los relojes originales y por eso sirve también en el acoplamiento cualitativo de [58]–[59]. Se mantienen los dos redondeos y todos los perfiles, el error infinito en falta de finitud y la convergencia en ley de las interpolaciones con el convenio de ceros de [59].

Las conversiones del verificador para los restos $201/100,37/18,21/10$ dan los pares $(\nu,a)=(753/200,753/953),(23/6,23/29),(39/10,39/49)$ por $2\nu/3=\text{exponente del resto}+1/2$ y $a=\nu/(1+\nu)$. Son bordes suficientes abiertos. Las traslaciones temporales de las tres primeras filas de la tabla tienen signos $-\kappa,+b_P,-c_{\rm fis}$ por [104], [114] y [150]. Con dos correcciones [150] prueba necesidad además de suficiencia. Con valor físico exacto y pendiente libre [116, (5)] da $+2\kappa r(y-x)$ en el borde $9/11$. Con valor y pendiente físicos [116] amplía de $\nu<3$ a $\nu<6$ la comparación conjunta de [110] con el libre. El límite de OSBD por sí solo sigue valiendo para todo $0<a<1$ fijo por [59].

**Precisión de alcance en la introducción, línea 154.** La frase «en una raíz de altura al menos $\ell^3$» deja sin especificar el límite superior y la elección de la pareja. Sugiero «[160] obtiene una tasa de raíz cuadrada con pérdida arbitraria para $\ell^2\mathbb E Z_i$ en raíces deterministas de $\ell^3\le M\le\ell^P$ filas, con $P$ fijo y pareja determinista de márgenes proporcionales». La extensión de [160, §1] a esas raíces se formula para la media con signo. Las dos partes por separado allí se afirman en la raíz central $N_\ell$. Para [161] basta esta última raíz. La precisión no modifica los teoremas.
