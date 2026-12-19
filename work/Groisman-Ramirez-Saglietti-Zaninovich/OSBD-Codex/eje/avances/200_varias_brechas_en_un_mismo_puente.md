# Varias brechas en un mismo puente

**14 de diciembre de 2026.** Conservamos el precio de repulsión de todos los pares de partículas que se acercan a un mismo tiempo, incluyendo pares no consecutivos. Se admiten umbrales diferentes y una prueba adicional en el exterior de la ventana.

## 1. Resultado

En la notación de [199, §1] tomemos una de las ventanas de la lista, de centro $v$ y semilongitud $U=\rho^2 W/L^{2C_0}$. Sea $F$ un conjunto de índices de brechas en $\{1,\ldots,k-1\}$ con $k$ fijo, y sean $l_i\ge1$ deterministas para $i\in F$. Para un vector positivo $b=(b_i)_{i\in F}$ escribimos
$$
 \mathcal P_F(b)=
       \prod_{i\in F} b_i
         \prod_{\substack{p<q\\[p,q)\cap\mathbb Z\subseteq F\\
                                   p,q\in\{1,\ldots,k\}}}
                               \left(\max_{p\le i<q} b_i\right)^2 .
                                                                    \tag{1}
$$
Así $[p,q)$ en enteros comprende todos los índices de brechas entre las partículas $p$ y $q$. Los productos vacíos valen uno. Si $\mathcal F$ es un evento medible respecto del exterior de la ventana en el proceso de forma, se tiene
$$
  \Pr\left(\mathcal F\cap\bigcap_{i\in F}\{G_i(v)\le l_i\}\right)
      \le L^C\,\mathcal P_F\left(
                \left(\min(1,l_i/(\rho S))\right)_{i\in F}\right)
                \Pr(\mathcal F)+C\exp(-P L).                     \tag{2}
$$
Aquí $P,A$ son los parámetros de [199], $C$ puede depender de ellos y de $k$. Se pueden fijar de antemano tan grandes como se necesite los exponentes de las probabilidades de error en esa nota. En particular, si todas las brechas de $k$ partículas tienen un mismo umbral pequeño, la potencia del umbral es $k^2-1$.

## 2. Varios desplazamientos en [198]

Trabajamos primero con un bloque fijo bajo las hipótesis de [198, §1]. Permitimos también el techo de [199, §1]. Dentro del bloque marcamos un conjunto $D$ de a lo sumo $k$ brechas. En el centro, sea el suceso
$$
                      0<z_i-z_{i+1}\le l_i\quad(i\in D),
$$
donde $z$ es el vector de alturas ordenadas. Las letras $p,q$ de (1) pueden recorrerse ahora dentro del bloque completo. Se cumple
$$
       \mathbb P^*\{\text{suceso}\}
          \le L^{C}\,\mathcal P_D
                 \left(\left(\min(1,l_i/\sqrt U)\right)_{i\in D}\right)
                            +\exp(-L^9).                         \tag{3}
$$

Usamos [198, §5]. Si $B$ allí corresponde al parámetro de (1) de [198], tomamos $b_*=\lfloor\sqrt U\, L^{-B-6}\rfloor$. Primero se dejan de ensayar los índices con $l_i>b_*$. Cada factor de brecha retirado y todo par que se pierde al suprimirla tienen en el producto con truncamiento al uno valor al menos una potencia inversa fija de $L$. El número de factores afectados depende sólo de $k$, de modo que su costo se admite en $L^C$.

En los índices retenidos, todavía denotados $D$, se eligen enteros $b_i\in[b_*,2b_*]$ y se cambia el centro del puente a
$$
                        z'_a=z_a+\sum_{i\in D,\ i\ge a} b_i.
$$
Esto aumenta cada brecha de $D$ en su correspondiente $b_i$, conservando las demás. Los desplazamientos son a lo sumo $2k b_*$, así que se conservan la admisibilidad de las dos mitades y la comparación de las masas binomiales centrales de [198, §5], con constantes según $k$. Se sigue restringiendo el vector original a la misma ventana central que en esa sección.

En lugar de usar sólo un factor de Vandermonde en (7) de [198], en la prueba por la integral positiva (5) de esa nota conservamos todos los factores correspondientes a pares conectados por brechas de $D$. El cociente para cada uno es
$$
         \frac{z_p-z_q}{z'_p-z'_q}
                 \le \frac{k\max_{p\le i<q}l_i}{b_*}.
$$
Las demás diferencias no disminuyen. El costo exponencial de la integral y de su normalización sigue acotado puesto que se cambian a lo sumo $j\le L^3$ coordenadas en $O_k(b_*/\sqrt U)$ tras normalizar. Se aplica el argumento en ambas mitades, apareciendo así los cuadrados de (1).

Al promediar sobre los $b_i$ y sumar en $z$, un vector final $z'$ tiene a lo sumo $\prod_{i\in D}\lfloor l_i\rfloor$ preimágenes con sus desplazamientos. En efecto los valores originales de esas brechas determinan todos los $b_i$ y después $z$. Se obtienen los factores $\prod_{i\in D}(l_i/b_*)$, además del producto de cuadrados anterior. Los errores aditivos de las aproximaciones gaussianas se promedian con la masa binomial original y el costo de quitar el piso y el techo en el numerador se calcula como en [198, §§4–5]. Dividiendo por la aceptación y reemplazando $b_*$ por $\sqrt U$ con potencias de $L$ se obtiene (3).

## 3. Bloques que cubren las brechas solicitadas

Pasamos a [199]. De entrada se pueden dejar fuera las condiciones con $l_i\ge D_\rho=L^{-20}\rho S$, por el mismo argumento de supresión del §2 en el producto de (2). Sea ahora $F$ el conjunto restante. Si es vacío basta la cota trivial. Suponemos en adelante que $L$ es suficientemente grande para $k\le J/2$, donde $J=\lfloor L^3\rfloor$.

En $\mathcal R$ sobre el suceso considerado, desde el primer índice de $F$ armamos el bloque de [199, §5], extendiendo mientras las brechas sean menores que $D_\rho$. Puede abarcar también otras brechas de $F$. Para cada elección de índices del bloque, sea $D$ el conjunto de esas brechas de $F$ interiores al bloque. Ningún borde del bloque puede ser una brecha de $F$, pues el umbral de ésta es estrictamente menor que $D_\rho$. Por tanto las pruebas en $F\setminus D$ sólo involucran líneas exteriores y
$$
                        \mathcal P_F=\mathcal P_D\,\mathcal P_{F\setminus D}
$$
con los argumentos restringidos. Sólo se consideran bloques cuyos índices permiten esta separación. El conjunto $D$ no es vacío.

Hacemos unión sobre los índices posibles del bloque. A índices fijos se retienen las condiciones exteriores para aplicar [198] como en [199, §5], pero se descartan la regla de selección y la regularidad interior. La prueba $\mathcal F$ y las brechas de $F\setminus D$ en el centro permanecen exteriores a esas líneas y a la ventana de remuestreo conjunta en el sentido de que sus datos no se remuestrean. Aplicando (3), la probabilidad de las pruebas de $D$ dados los datos exteriores admisibles es a lo sumo
$$
                    L^C\mathcal P_D((l_i/(\rho S))_{i\in D})
                                                   +\exp(-L^9).
$$
Se usó $\sqrt U=\rho S/L^{C_0}$. Para pasar de la probabilidad con $\mathcal R$ a la estimación sin $\mathcal R$ se paga su fallo. En la prueba de [199, §§3–4] ese fallo se acotó de hecho por $C\exp(-2P L)$, al estimar los niveles diádicos con dicho margen y las brechas en las puntas con el exponente $5P$ antes de unir sobre la lista.

Una vez integrada la cota quedan, como factor del precio del bloque, las probabilidades **incondicionales** de $\mathcal F$ con los ensayos de $F\setminus D$. Se reitera el argumento sobre ellas, empezando por volver a imponer $\mathcal R$ con su error. Esto no supone que dos bloques adyacentes tengan leyes interiores independientes. En cada paso sólo se remuestrea un bloque. Hay a lo sumo $k$ pasos por rama de esta iteración y a lo sumo $J^2$ elecciones por paso. Las potencias polinómicas de $L$ en las ramas son absorbidas por $L^C$ y los errores aditivos totales por $C\exp(-P L)$. Resulta (2).

Este resultado da los factores completos de Vandermonde con umbrales de tamaños distintos. Usar sólo una brecha por vez, manteniendo sin más las líneas vecinas, no justificaría su separación de los bordes del puente.
