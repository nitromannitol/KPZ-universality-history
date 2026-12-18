# Revisión adversarial de [192] · Repulsión de bloques

**13 de diciembre de 2026. Dictamen favorable a (1) y (2).** Revisé [192](192_repulsion_conjunta_de_bloques_de_particulas.md), versión 5e08bab0ff3c, a partir de [113, (1)–(3) y §6](113_colas_de_charlier_por_el_semigrupo.md), versión 46a233703d17. La estimación es uniforme en $t\ge n\ge J$, índices del bloque y $d\ge1$, con $J$ fijo. Se trata de la ley a un tiempo determinista de la palabra de Poisson. Elegir la ventana con las marcas exigiría justificar de nuevo la ley usada en el cálculo.

## 1. La traslación y la masa que se marginaliza

Para evitar el doble uso de $b$, llamo $\beta$ al entero de traslación. Sean $E=\{(a,b):i\le a<j<b\le i+k-1\}$ y $Z_{n,t}=\prod_{h=0}^{n-1}t^h h!$. Se puede escribir sobre $z_j=0$ la función
$$
 F(z,\beta)=Z_{n,t}^{-1}\prod_{a=1}^n\pi_t(z_a-\beta)
  \prod_{a<b}\mathbf1_{\{z_a>z_b\}}
  \prod_{\substack{a<b\\(a,b)\notin E}}(z_a-z_b)^2 ,
$$
con $\pi_t(g)=0$ para $g<0$. En el soporte hay una biyección con las configuraciones ordenadas de [113, (3)]. Se recupera $X_a=z_a-\beta$ y, en el otro sentido, necesariamente $\beta=-X_j$, $z_a=X_a-X_j$. El orden estricto y la no negatividad equivalen a que $X_a-(n-a)$ formen una partición. La ley ya está ordenada, sin una multiplicidad de permutaciones. Cada cuadrado retirado es al menos uno, de modo que en este corte $\sum F\le1$. No hay una masa infinita por traslaciones.

Cada par ordenado aporta el factor de diferencia $g^2\mathbf1_{\{g\ge1\}}$ o $\mathbf1_{\{g\ge1\}}$ según se conserve o retire el cuadrado. Ambos son logcóncavos con soporte intervalo, al igual que $\pi_t$, de cocientes $t/(g+1)$. Aplicados a una diferencia dan factores MTP$_2$. Para dos entradas incomparables el mínimo y el máximo producen dos diferencias intermedias con la misma suma, por lo que el producto de los factores aumenta débilmente. Si una entrada tiene peso cero basta la no negatividad. Esto cubre también los pares $(z_a,\beta)$ y la restricción $z_j=0$.

Rehice la suma de una coordenada de [113, §6]. Con la notación $U,V,W,Z$ de ese argumento para dos índices distintos, la desigualdad cruzada da $U,V\le W$ y las dos desigualdades a índice fijo dan $UV\le WZ$. Para $W>0$, $(W-U)(W-V)\ge0$ implica $U+V\le W+UV/W\le W+Z$. Para $W=0$ ambos sumandos de la izquierda son nulos. Los índices iguales usan la desigualdad a índice fijo. Se puede sumar primero en $[-N,N]$ y pasar por monotonía a $\mathbb Z$ en cada coordenada. Todas las sumas parciales y finales son finitas por la cota de masa total. Los factores retirados sólo dependen de las coordenadas retenidas, de modo que la marginal es exactamente (2), con el orden habitual también en los enteros negativos.

## 2. Nivel de comparación

Para $y\ge1$, $\min(y^{3/2},yn^{1/3})\ge y$. Por las dos colas de [113, (1)] elegimos $y=y_J$ grande fijo con probabilidad de fallo conjunta $\le1/4$ de que todas las primeras $J$ partículas estén en $[e-ys,e+ys]$. Así todas las diferencias están acotadas en módulo por $2ys$ en el acierto. Tomemos después $0<c\le1$ pequeño según $J$. Si $cs\ge1$, por [113, (2)] la probabilidad de alguna brecha consecutiva menor que $cs$ es a lo sumo $(J-1)C_J c^3$, que se hace $\le1/4$. Para $cs<1$ es cero por integralidad. Por suma de brechas, toda diferencia positiva entre las primeras $J$ partículas es al menos $cs$ en el acierto. Resulta la probabilidad requerida $\ge1/2$ con límite superior $Cs$, $C=2y_J$. La elección sirve también en $t=n$ y para $n$ acotado.

## 3. Cruces, suma e inducción

Para $d<cs/2$ denoto por $A_d,B_d$ las clases de vectores positivos y negativos respectivamente con módulos $\le d$, y por $A_*,B_*$ las de módulos en $[cs,Cs]$. En el cruce entre $(u,v)\in A_d\times B_d$ y $(u',v')\in A_*\times B_*$, el mínimo es $(u,v')$ y el máximo $(u',v)$. Cada cociente antes del cuadrado en [192, §3] se acota por
$$
       \frac{(2d)(2Cs)}{(cs)^2}=\frac{4C}{c^2}\frac d s.
$$
Hay exactamente $pq$ pares retirados. La comparación cuesta $(d/s)^{2pq}$ por una constante acotada según $J$.

Escribiendo $P(A,B)=\Pr(U\in A,V\in B)$, la suma izquierda es $P(A_d,B_d)P(A_*,B_*)$. Es al menos la mitad de la probabilidad buscada. Aquí sólo se usa que el diámetro $\le d$ implica las dos condiciones de módulos, pues el recíproco podría dar diámetro $2d$. La suma derecha de productos cruzados antes del factor común es exactamente
$$
 P(A_d,B_*)P(A_*,B_d)
 \le \Pr(X_i-X_j\le d)\Pr(X_j-X_{i+k-1}\le d).
$$
Se reagrupan cuatro índices de suma libres y cada cuádrupla aparece una vez. En estas últimas marginales se usó el orden dentro de cada grupo. El producto procede de la doble suma y conserva toda la dependencia de los dos lados en la ley inicial.

Los dos subbloques tienen tamaños $p+1,q+1<k$. Con la base trivial $k=1$ y la de $k=2$ de [113, (2)] se obtiene para $k\ge3$
$$
  2pq+p^2+2p+q^2+2q=(p+q+1)^2-1=k^2-1 .
$$
Para $d\ge cs/2$ basta la constante $(2/c)^{J^2-1}$ en la cota trivial. Se pueden mayorar todas las constantes de inducción por una sola tras los $J$ tamaños. Si $d<k-1$ el evento estricto es vacío. Para las longitudes ordinarias se suma exactamente $k-1$ al umbral por la escalera, lo cual permite incluso el empate de las $k\ge2$ longitudes usando el umbral estricto $k-1$. No se requiere un resultado asintótico de repulsión.
