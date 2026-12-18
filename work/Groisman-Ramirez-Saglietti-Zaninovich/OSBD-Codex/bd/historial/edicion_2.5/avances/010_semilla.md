# 010 · Superconcentración de la semilla alrededor de la vertical

14 de diciembre de 2026, versión 2. BD bilateral lateral en la recta con relojes de Poisson ordinarios de tasa uno, dato cero sólo en $x\in\mathbb Z$ e inaccesibilidad $-\infty$. Se usa $F_{x,y}=H^+_{0,T}(x,y)=\max(0,H_{0,T}(x,y))$ para los momentos. Los extremos $x,y$ y el tiempo real $T$ son deterministas. El centro es la media exacta de $F_{x,y}$. Usamos 001 v2, 002 v2, 003b v2, 004 v1, 005 v2 y la no constancia de 009 v2. La inversión amplía la del plano de la nota del 25 de noviembre sobre el plano y la diagonal, §1.

Escribamos
$$
   r_*=\lim_{c\uparrow1}R(c)\in(0,+\infty],\qquad
   \mathcal I=\{c\in(-1,1): |R(c)|<r_*\},\qquad R=-g'.
$$
Por 003b y 009, $\mathcal I$ es un intervalo abierto que contiene $[-c_*,c_*]$ con $c_*$ de 008 v1 §3. No se excluyen aquí tramos afines terminales de pendiente finita. Demostraremos, para todo compacto $K\subset\mathcal I$, con constante uniforme en $(y-x)/T\in K$ y $T\ge2$,
$$
                 \operatorname{Var} F_{x,y}\le C_K T/\log(2+T).
 \tag{53}
$$

## 1. Inversión exacta

Sea $b$ la última marca de $y$ antes de $T$. Si no existe, $H_{0,T}(x,y)$ es cero si $x=y$ y $-\infty$ en otro caso. Si existe, se invierte el orden temporal de todas las marcas anteriores a $b$ sobre $(0,b)$, sin incluir la propia marca de $y$. Con el núcleo lateral en ese ambiente, denotado por $\widehat H$, se tiene
$$
     H_{0,T}(x,y)=\max_{|z-x|\le1}
                \big(\widehat H_{0,b}(y,z)+\mathbf1_{\{z=x\}}\big).
 \tag{54}
$$
En efecto toda ruta óptima accesible usa la última marca de $y$, pues si ya estaba allí ganaría uno al usarla y de otro modo no llega sin ella. Las demás marcas usadas, leídas al revés, forman una lista desde $y$ y cada pareja sucesiva cobra uno exactamente cuando coinciden sus columnas. Sólo falta el vínculo de la primera marca original con $x$, de costo uno al coincidir y cero a distancia uno. La lista vacía después de retirar la marca final se interpreta del mismo modo. La correspondencia de listas funciona en ambos sentidos.

La edad retrospectiva $T-b$ se obtiene con una exponencial de tasa uno interrumpida en $T$, y condicionalmente a $b$ el ambiente anterior invertido tiene la ley ordinaria hasta duración $b$. Esto se sigue explorando los relojes desde $T$ hacia atrás hasta la primera marca de $y$. También hay identidad camino por camino al cambiar las marcas de cualquier celda estrictamente anterior a $b$, con la misma $b$ y cambiando la celda reflejada. No se invierte una lista de visitas con relojes nuevos.

## 2. Comparación de gradientes en la parte accesible

Podemos agrandar $K$ a un compacto simétrico $K'$ en $\mathcal I$ que contenga una vecindad de $K\cup(-K)$. Sea $r_K=\max_{c\in K'}|R(c)|$. Por continuidad y monotonía existen $0<D<D'<1$ y $p>0$ tales que
$$
                r_K<R(D)\le R(D')<p<r_*.
$$
Los testigos de 004 v1 (24)–(25) valen uniformemente para las rectas de pendiente de módulo a lo sumo $p$. En efecto en el árbol de 004 §1 se puede tomar la raíz donde $R>p$ y con masa positiva, pues $R$ es continua y su límite es mayor que $p$. La cadena de §2 queda entonces por encima de $p$. En §4 se usa el orden de gradientes y la reflexión.

Consideremos una losa de largo $t$ y cualquier pareja de extremos de dirección en $K'$. Para enunciar los controles llamamos $x$ al sitio inicial e $y$ al final en esa losa. Con probabilidad $\ge1-Ce^{-bt}$, donde en esta sección $b>0$ denota una constante, hay acceso y todos los caminos óptimos cumplen
$$
           |X(s)-x|\le D s
           \quad\text{en los tiempos de sus marcas usadas con }s\ge t/3.
 \tag{55}
$$
Para probarlo sea $r=R((y-x)/t)$ y tomemos $p_0\in(r_K,R(D))$. La brecha
$$
   (p_0-r)D-v(p_0)+v(r)
$$
es estrictamente positiva uniformemente en $|r|\le r_K$. En efecto $v(z)-Dz$ es estrictamente decreciente hasta el único minimizador $R(D)$ por convexidad y 003b. Para un corte determinista $s$ y $i-x\ge Ds$, la primera parte de una ruta por $i$ tiene premio más $r(i-x)$ acotado por $W_s(p_0;i)-(p_0-r)Ds$. La segunda parte más $r(y-i)$ se acota con el premio afín de pendiente $r$ en la losa restante. Las cotas de exceso de 002 §3 dan una separación lineal respecto de $tv(r)$ salvo error exponencial si $s\ge t/3$, también si la duración restante es menor que uno, por el cono. La cota inferior de (10) rige para el premio total óptimo. Para $i-x\le-Ds$ se refleja. Se restringe $|i-x|\le C_0 t$ por el cono desde la semilla.

Para una marca real de $i$ en $s$ hay que justificar el corte. Por Mecke se la inserta sobre un ambiente ordinario. Si la ruta la usa, justo antes estaba en $i$ o en $i\pm1$ y cobra a lo sumo uno en la marca. Se usan las tres posibles cotas de la primera parte en esos sitios a tiempo $s-$, con un cambio acotado de los términos afines. La segunda parte se mantiene y para la cota inferior basta el óptimo antes de la inserción por monotonía. La unión integrada sobre sitios y tiempos cuesta $O(t^2)$ y conserva el error exponencial.

En la misma losa para cada marca real de $i$ a edad $s\ge t/3$ con $|i-x|\le D's$, las alturas de semilla en $i-1,i,i+1$ justo antes de la marca son finitas y sus dos gradientes $\eta_j$, $j=i,i+1$, quedan entre los de las dos rectas iniciales en los mismos relojes,
$$
        \eta_j^{-p}(s-)\le \eta_j^{\rm sem}(s-)
                              \le \eta_j^{p}(s-).
 \tag{56}
$$
Esto vale simultáneamente salvo fallo de probabilidad $\le Ce^{-bt}$, y también para cada punto determinista de ese recinto con esa cota. A tiempo fijo, los accesos se obtienen por Poisson, pues $D'<1$. En el destino $j$ la recta $p$ tiene todos sus orígenes óptimos a la izquierda de $x$ o en $x$ salvo fallo exponencial. Para un origen mayor que $x$ el desplazamiento es a lo sumo $D's+1$. Elegimos $p_1\in(R(D'),p)$ y comparamos con la recta $p_1$. Como
$$
 v(p)-v(p_1)-(p-p_1)D'>0 ,
$$
(9) implica la afirmación. Cruzando esa ruta con la de semilla desde $x$ hacia $j-1$ e intercambiando continuaciones obtenemos la segunda desigualdad de (56) como en 004 §3. La primera se obtiene reflejando la arista. Una unidad de holgura en el sitio no afecta las brechas. A las marcas se aplica Mecke porque se usan datos a izquierda del instante de prueba.

En particular para $q\ge1$ fijo y direcciones en $K$, con $T$ suficientemente grande,
$$
 \|F_{x,y+1}-F_{x,y}\|_q+\|F_{x+1,y}-F_{x,y}\|_q\le C_{K,q}.
 \tag{57}
$$
Para el destino se usa (56) a tiempo determinista, (24) y Cauchy con el cono en el fallo. Para el origen se usa (54) con $b\ge(1-\epsilon)T$ para $\epsilon$ suficientemente pequeño según $K,K'$, pues se comparan máximos sobre sitios vecinos con la misma bonificación relativa. Todos los sitios requeridos tienen velocidades en $K'$ respecto de $y$ y de la duración invertida. Por (56) y (24) las diferencias tienen la cota uniforme, condicionalmente en $b$ en este régimen. La probabilidad del complemento es exponencial y se usa otra vez el cono. El piso en cero no aumenta las diferencias cuando los términos son finitos.

## 3. Borrado de celdas sin perder el acceso

Sean $F=F_{x,y}$, las celdas $z=(i,k)$ y los pesos $K_z$ de 005 v2 §2. Escribimos $D_z=F-F^{[z]}\ge0$ para la pérdida al eliminar todas las marcas de la celda, sin cambiar las demás. Para $l,q\ge1$ fijos probaremos
$$
           \left\|\sum_z(1+K_z)D_z^l\right\|_q\le C_{K,l,q} T .
 \tag{58}
$$
Recordemos que la cota (26) de 005 para el supremo $A_l$ de la suma de los pesos elevados a $l$ se mantiene en norma $q$ a exponente $l$ fijo. En efecto $A_l^q\le (1+L_T)^{q-1} A_{lq}$ por la desigualdad de potencias. En $L_T\le C_0 T$ se usa (26), y en el resto la misma suma por recintos y Cauchy de 005 §1 a orden $lq$. Los pesos $U_z$ se pueden tomar de las dos rectas de (56) por (25). Se puede mover el origen de la malla temporal una fracción de unidad y reflejar los intervalos dentro de la ventana. Para precisar este uso bastará cubrir cada celda reflejada por dos celdas habituales de la nueva duración.

Elijamos una ruta óptima medible en el ambiente original si $F>0$. Si $F=0$ todas las pérdidas son nulas. Una celda con $D_z>0$ contiene alguna marca usada por esa ruta. En el buen evento de (55) y (56), para $k\ge T/2$ esa marca obliga a que todas las marcas de la celda hasta $T$ estén en el margen de (56), pues $D<D'$ y los tiempos distan a lo sumo uno. Así en el perfil original de semilla sus actualizaciones tienen amplitud acotada por uno más el máximo de los módulos de los gradientes de ambas rectas en esa celda. Al omitir esas marcas la pérdida total es a lo sumo la suma de las amplitudes originales. En efecto, si antes de un paso el perfil modificado domina al original menos una constante finita en todas las columnas, un paso común conserva esa desigualdad y uno omitido la conserva al añadir a la constante su amplitud previa original. El argumento sólo exige finitud en los sitios donde se omiten marcas. Es válido con $-\infty$ fuera del alcance. La comparación se hace primero en los conos finitos de los destinos, o por inducción en ellos incluyendo las marcas omitidas y sus ancestros. Resulta la cota de la pérdida incluso si se aplica el piso en cero.

Para $k<T/2$ exigimos que haya última marca en $y$ con $b\ge(1-\epsilon)T$ y $\epsilon<1/10$ como en (57). El fallo tiene probabilidad exponencial. Esas celdas son estrictamente anteriores a $b$ si $T$ es grande. Invertimos como en (54) y exigimos el buen evento de (55) y (56) en la losa invertida, condicionalmente en $b$, para los tres posibles destinos finales. El fallo sigue siendo exponencial. La ruta elegida se invierte en una óptima para uno de esos destinos con el término adicional de (54). Las marcas reflejadas de una celda anterior están a edad al menos $b-T/2-1\ge b/3$ para $T$ grande. La misma comparación se aplica en esta representación a las omisiones que afectan al máximo. Nuevamente la marca usada sitúa la celda entera dentro del margen de (56), y el término adicional de (54) se mantiene. No hay que controlar amplitudes de la semilla a edad muy pequeña.

En el buen evento se suma por la ruta. En cada término basta el producto de $1+K_z$, $N_z^l$ y una potencia $l$ del máximo de uno más los módulos de gradientes afines pertinentes, donde $N_z$ es el conteo completo original. Por la desigualdad entre media geométrica y aritmética, el producto se acota por la suma de los cubos de los tres factores. Los dos primeros se suman sobre la ruta original por (26) en norma $q$. En el tercero, para una celda invertida, el máximo de gradientes puede estar en una de las dos celdas usuales que cubren la imagen, aun si la marca usada está en la otra. Se aplica (26) a la ruta invertida con el peso agrandado por las dos celdas temporales vecinas de la misma columna. Se omite la vecina de índice negativo y se puede completar la última banda parcial con relojes independientes después de $b$, sólo para mayorar los pesos. Las rutas no usan esa continuación. La unión de tres testigos de (25) conserva su radio salvo una constante y su costo salvo un factor tres. Cada celda de la nueva malla contiene marcas de a lo sumo dos celdas invertidas, de modo que la multiplicidad es acotada. Condicionalmente en $b$ basta sumar las tres cotas para destinos fijos. No se usa independencia de los bits originales después de esa condición.

En el mal evento usamos $D_z\le F\le L_T$ para el cono retrospectivo desde $y$ y la cota en norma $2q$ para la suma de $1+K_z$ a lo largo de la ruta. Por Hölder con el momento $4lq$ de $L_T$ la contribución tiene norma $q$ a lo sumo $C T^{l+1}\mathbb P(\text{mal evento})^{1/(4q)}$. Esto prueba (58). Para los tiempos de un compacto acotado basta esta última cota sin ganancia en la probabilidad.

## 4. Energía y promedio de ambos extremos

Las inversiones de bits de 005 §2 sólo pueden disminuir $F$ en una celda $z$ a lo sumo en $D_z$. El conteo $K_z$ sigue siendo válido, pues depende sólo de la conmutación de actualizaciones a distancia dos y del corte final. Por (58),
$$
   \left\|\sum_e((\Delta_e F)^+)^l\right\|_q\le C_{K,l,q}T,\qquad
   \sum_e\mathbb E|\Delta_e F|^l\le C_{K,l}T .
 \tag{59}
$$
La segunda usa la simetría de invertir un bit.

Para una banda fija $k$ el número $M_k$ de sitios con $D_{(i,k)}>0$ es a lo sumo la cantidad de marcas de la ruta dentro de la banda. Se tiene $\mathbb E M_k\le C\log(2+T)$ uniformemente. En el cono $L_T\le C_0 T$, las listas de esa banda terminan en alguno de $O(T)$ sitios, y el conteo factorial de 001 §1 en duración a lo sumo uno y la unión dan la cota al sumar desde $C\log(2+T)$. El resto se integra con $L_T$. Por Hölder en sitio y ambiente, con $l=16$ en (58),
$$
      \sum_i\mathbb E D_{(i,k)}
        \le (C T)^{1/16}\big(C\log(2+T)\big)^{15/16}
        \le C_K T^{1/8}.
 \tag{60}
$$

Promediamos $F_{x+j,y+j}$ para $0\le j<L=\lfloor T^{1/4}\rfloor$ **en los mismos relojes**, y llamamos $\bar F$ al promedio. Por (57), $\|\bar F-F\|_q\le C_{K,q}L$ para cualquier $q\ge1$ fijo, pues las diferencias intermedias salen de $K$ a lo sumo en $1/T$ y se puede ampliar el compacto de partida. Las dos cotas de (59) pasan por convexidad al promedio. Para un bit en $z$, por simetría y borrado, $\mathbb E|\Delta_e F|\le2\mathbb E D_z$. Al devolver los dos extremos de cada sumando del promedio a los originales, aparecen $L$ celdas espaciales distintas de la misma banda. Por (60),
$$
             \sup_e\mathbb E|\Delta_e\bar F|\le C_K T^{-1/8}.
 \tag{61}
$$
En la integral de Walsh de 005 v2 §3, las sumas de cuadrados de normas uno y de normas dos de las semidiferencias son entonces a lo sumo $C_K T^{1-1/8}$ y $C_K T$ respectivamente. La interpolación integrada da $C_K T/\log(2+T)$ para la varianza del promedio. La pérdida $O_K(L^2)$ de la comparación en segunda media es absorbible. Esto prueba (53), incluida la dirección vertical. El resultado no estima por sí solo la distancia entre la media de la semilla y $Tg((y-x)/T)$ en la escala mejorada.
