# Pruebas de distancia con supresiones y grupos separados

**13 de diciembre de 2026.** Definimos las estimaciones auxiliares anunciadas en [37]. Probamos reglas algebraicas y de acoplamiento. No se afirma aquí que las franjas de OSBD cumplan esas estimaciones.

## 1. Unidades y pruebas

Sea $Q,P$ un par de leyes de núcleos $K$ sobre un compacto de la recta, en las condiciones de [29, §1]. Usaremos la restricción a todo intervalo cerrado $I$ en que se pida la cota. Se admiten dominios mayores recurriendo a las restricciones. Trabajamos en unidades propias de una franja, con referencia $p_0(x,y)=-(y-x)^2$. Para perfiles $f,g$ como en [29] sea $M=M_K(f,g)=f\star K\star g$ y $m=m(f,g)=f\star p_0\star g$. Escribimos $\Delta$ para la esperanza bajo $Q$ menos la de $P$. Los umbrales $b$ son reales y se permite $b=-\infty$ interpretando la prueba $(M-b)_+$ en ese caso como $M$, por paso al límite en las diferencias. Siempre que se usan varias copias en un ensayo se extraen **todas con la misma ley** e independientemente, y se restan las dos esperanzas al final.

Sean $R\ge 1$ una cota de la longitud del intervalo que contiene todos los soportes de la prueba, $0<D\le R^2$ una desventaja vertical, $p\ge 1$, $h>0$, $0<\rho<1/2$ exponentes. Se estudiarán las siguientes cuatro estimaciones, de tamaño $e$ y constante $C_*\ge 2$,
$$
            F(R)=e R^p,\qquad
            T(R,D)= C_* e R^p (1+D/R^\rho)^{-h}.                 \tag{1}
$$
Se pueden usar intervalos de longitud menor que uno. Para una desventaja mayor que $R^2$ se puede aumentar $R$ a su raíz cuadrada. Una lista vacía de alternativas se representa por el perfil idénticamente $-\infty$ con $m=-\infty$, pero los dos perfiles finales de una prueba ordinaria tienen máximos reales.

* **Básica (B).** $|\Delta(M-b)_+|\le F(R)$.
* **Colas (C).** Si $b\ge m+D$, pedir $|\Delta(M-b)_+|\le T(R,D)$. Si $b\le m-D$ finito, pedir $|\Delta(b-M)_+|\le T(R,D)$.
* **Supresión (U).** Si $f=f_1\vee f_0$, $g=g_1\vee g_0$, con $m(f_0,g)\vee m(f,g_0)\le m-D$, pedir
$$
          |\Delta\{(M-b)_+-(M_K(f_1,g_1)-b)_+\}|\le T(R,D).       \tag{2}
$$
Se admiten alternativas superpuestas. En particular se puede bajar un perfil en posiciones donde las opciones retiradas tenían la desventaja indicada, incluyendo una disminución debida a caminos externos suprimidos. Si se comparan dos aumentos de un perfil base se exige la desventaja sobre las opciones añadidas en cada uno.
* **Separación (S).** Para $f=f_1\vee f_2$, $g=g_1\vee g_2$ con ambos pares internos no vacíos, supongamos que los soportes de $f_1,f_2$ están ordenados de izquierda a derecha a distancia $\ge\sqrt D$ y los de $g_1,g_2$ también en ese orden a distancia $\ge\sqrt D$. Supongamos
$$
                         m(f_1,g_2)\vee m(f_2,g_1)\le m-D .
$$
Sean $K_1,K_2$ muestras independientes. Se pide
$$
  \left|\Delta(M-b)_+-
     \Delta\big(\max_{j=1,2} M_{K_j}(f_j,g_j)-b\big)_+\right|
                                                     \le T(R,D). \tag{3}
$$
No están permitidos los cruces en el segundo máximo.

El soporte se puede tomar como la clausura de los argumentos de valor finito. Todas estas estimaciones se piden para perfiles deterministas. Se aplican también al condicionar en datos independientes del núcleo si se mantienen la ley, los márgenes y los soportes en el condicionamiento. Por (B) los lados izquierdos de (C), (U), (S) están acotados por $3F(R)$, mediante la identidad entre partes positivas y negativas, la desigualdad triangular y el telescopio de las dos copias independientes.
## 2. Hipótesis de probabilidad para una sola ley

Usaremos como hipótesis auxiliar, en los intervalos considerados, las cotas siguientes para **cada** una de las dos leyes, con un exponente $H$ que se podrá pedir grande y $\rho_0\in(0,\rho]$. Escribamos
$$
                      U(R,D)=C_H (1+D/R^{\rho_0})^{-H}.
$$
La primera pide
$$
               \Pr\{\|K-p_0\|_{I\times I}>D\}\le U(R,D).         \tag{4}
$$
La segunda pide, para dos pares de intervalos de extremos ordenados como en (S) y separados en los dos lados al menos por $\sqrt D$, un acoplamiento de las restricciones de un mismo $K$ a sus dos rectángulos con las de dos copias independientes, con probabilidad de diferencia $\le U(R,D)$. Los rectángulos son los productos del intervalo de entrada de un grupo por el de salida de ese grupo. **No** se requiere cubrir las combinaciones cruzadas con el acoplamiento. Para agrupaciones múltiples se usarán las envolventes convexas en cada lado.

De estas dos hipótesis se siguen versiones en probabilidad de los ensayos anteriores. Para colas, $|M-m|\le\|K-p_0\|$. En (U) el máximo coincide con el restringido cuando esa norma es menor que $D/2$. Para (S), bajo el acoplamiento, salvo fallo de probabilidad $\le U(R,D)+U(R,D/3)$ hay igualdad del máximo completo y el de las dos copias, pues los cruces no pueden ganar. En particular sus funciones de distribución difieren en variación a lo sumo en dos veces esa probabilidad y se puede usar la misma cota para el supremo de la diferencia. Si la norma disponible está truncada en el rango de $D$, basta el suceso de (4) al nivel menor efectivamente usado.

## 3. Copias independientes y otras alternativas

Dados $j$ pares internos de perfiles, $M_i=M_{K_i}(f_i,g_i)$ con muestras independientes, se tiene para $M^{\rm ind}=\max_i M_i$
$$
               |\Delta(M^{\rm ind}-b)_+|\le\sum_i F(R_i),        \tag{5}
$$
si se puede usar el diámetro $R_i$ para cada par por separado. En efecto se cambia un factor por vez, y dados los otros basta (B) con umbral el máximo de $b$ y sus valores. La igualdad de masas cancela las constantes.

Precisemos una regla útil. Si para un bloque de alternativas se compara un máximo $Z$ con $\widehat Z$, y para las dos leyes se pueden acoplar ambos con probabilidad de diferencia $\le\pi$, entonces al reunirlo con opciones independientes de máximo $V$ se cumple
$$
 \begin{split}
 &\left|\Delta(\max(Z,V)-b)_+
                  -\Delta(\max(\widehat Z,V)-b)_+\right|\\
 &\quad\le \sup_t\left|\Delta(Z-t)_+-\Delta(\widehat Z-t)_+\right|
                     +2\pi\sup_t|\Delta(V-t)_+|.                \tag{6}
 \end{split}
$$
Se cambia primero la ley del bloque, condicionado en las otras opciones idénticas. En el término que cambia la ley de $V$, con la ley del bloque fija, se acoplan los dos umbrales $\max(Z,b)$ y $\max(\widehat Z,b)$. Sólo en la discrepancia se paga dos veces la cota para $V$. Esto demuestra (6), también cuando el bloque usa copias independientes en una de sus dos versiones. Sin otras opciones basta el primer término.

Sean ahora $j$ grupos ordenados con huecos $\ge\sqrt D$ en ambos lados. Supongamos la condición cruzada de (S) con **máximo local** para cada bipartición de cualquier sublista consecutiva en dos sublistas consecutivas. Es decir, los máximos cruzados están por debajo del máximo de esa sublista por al menos $D$. Para $M$ con todas las entradas y salidas reunidas y $M^{\rm ind}$ como arriba se obtiene
$$
 \left|\Delta(M-b)_+-\Delta(M^{\rm ind}-b)_+\right|
     \le j T(R,D)+C j^2 F(R)\{U(R,D)+U(R,D/3)\}.                  \tag{7}
$$
En efecto se desprende el primer grupo, luego el siguiente en el resto y así sucesivamente usando (6) con (3), §2 y (5). Una condición suficiente para el requisito de las sublistas es que cada $m_i=m(f_i,g_i)$ esté a distancia $\le D$ de $m$ y todos los cruces tengan desventaja $\ge 2D$ respecto de $m$. Al descartar primero algunos grupos habrá que justificarlo con (U) u otra estimación.

Finalmente, para un máximo de dos grupos **ya independientes**, si dentro de cada grupo se aplica (U) con respecto a su propio $m_i$, con desventaja $D$, el efecto conjunto en la diferencia de leyes es a lo sumo $2T(R,D)+4F(R)U(R,D/3)$. Basta (6) dos veces. Esta regla permite trabajar con la prueba (S) incluso cuando uno de los dos grupos no está cerca de la competencia en el máximo global.
## 4. Cambio de centro

Supongamos (4) y el acoplamiento de §2 para una ley $Q$, con $H\ge h$. Sea $Q'$ la ley tras sumar al núcleo una función determinista $a+b_1(y-x)$ de norma uniforme $\le L$ en $I^2$. Para la pareja $Q',Q$ se tiene (B) con lado derecho $L$. Las otras tres pruebas cuestan
$$
                   C L(1+D/R^{\rho_0})^{-H}                     \tag{8}
$$
cuando $L\le D/8$. El costo siempre es $\le3L$. En efecto para colas y supresión las dos versiones se pueden formar con el mismo núcleo. En $\|K-p_0\|\le D/4$ ni una cola puede activarse ni una opción suprimida puede ganar. En el complemento cada máximo cambia a lo sumo en $L$. Para separación se hace el mismo cambio simultáneo en el acoplamiento de restricciones y copias. Cuando además se da la igualdad de restricciones, ningún cruce gana y los dos máximos cambian en idéntica cantidad. Se paga $2L$ en la unión de los fallos. Esto prueba (8). Si $L\le C R^{\rho_0}$ con una constante fija, la misma cota vale ajustando su constante en $D<8L$. Por suma triangular se incorpora a una comparación previa de $Q,P$, incluso en (3) por telescopado en la **pareja de leyes completas**.

## 5. Cuando la cota básica alcanza el tamaño de la variable

Supongamos ahora que para cada ley se cumple (4) para todo nivel positivo y el acoplamiento de §2 en los parámetros usados en (S). Si $H\ge 2h+4$ entonces, sin suponer (B),
$$
 \begin{split}
  |\Delta(M-b)_+|&\le C R^{\rho_0},\\
  \text{lados izquierdos de (C), (U), (S)}
            &\le C R^{\rho_0}(1+D/R^{\rho_0})^{-H/2}.            \tag{9}
 \end{split}
$$
En la primera línea se resta en ambas leyes la prueba evaluada en $m$ y se usa el primer momento de la norma del error. Para las colas y la supresión se usa además la coincidencia o anulación del §2 y Cauchy–Schwarz. En la supresión el valor determinista $m$ es el mismo después del cambio. En la separación, el mayor de los dos máximos deterministas internos es $m$ por la condición sobre los cruces. Se usa el acoplamiento y, en la discrepancia, el costo de los errores de las tres muestras respecto de la parábola. Cada segundo momento se acota por $C R^{2\rho_0}$ por integración de (4). Esto da (9).

En consecuencia, para $e R^p$ mayor que una constante por $R^{\rho_0}$ las cuatro pruebas resultan de estimaciones de una sola ley. Cuando $e R^p$ es pequeño las probabilidades de §2 por sí solas no dan el factor de cercanía en las diferencias.
