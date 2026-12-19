# Ley de la corriente y respuesta espacial de la altura

Estamos bajo (CU), con constantes uniformes para $\rho\in K$ compacto interior, $v=v(\rho)$, $c=v'(\rho)$ y $\chi=\chi(\rho)$. Usamos el equilibrio ordinario de la recta con sus tiempos bilaterales. Las alturas se trasladan por una constante común de forma que $h_0(0)=0$. Este cambio de ancla se hace sólo para las diferencias y no para imponer independencia de los relojes de otros tiempos.

## 1. Campo en la escala de Euler

Con interpolación en la malla de espacio y tiempo $1/n$,
$$
 \boxed{\displaystyle
     \frac{h_{\lfloor nx\rfloor}(ns)-h_0(0)+\rho\lfloor nx\rfloor-vns}
          {\sqrt n}
       \ \Longrightarrow\ \sqrt\chi B(x-cs)}
 \tag{Euler}
$$
en compactos de $(x,s)\in\mathbb R^2$, con el mismo browniano bilateral en todas las posiciones y tiempos. La expresión define los valores en la malla. En distancia acotada Lipschitz en cada compacto fijo el error es $O_{K,p}((\log n)^{-p})$ para todo $p>0$ (la constante depende también del compacto).

En efecto fijemos $|x|,|s|\le A$, con $A$ entero positivo, y arranquemos en tiempo $-nA$. En todos los pares enteros de la caja, (Transporte) de [varianza](varianza.md) permite reemplazar la altura por la del perfil inicial en la fila trasladada en $-\lfloor c(ns+nA)\rfloor$, con su centrado de transporte. Hacemos lo mismo en $(0,0)$ y restamos. En norma $q$ del máximo el costo después de dividir por $\sqrt n$ es $O_{K,A,q}(n^{-1/6+2/q})$ por unión. El redondeo espacial adicional de una fila cuesta $O_{K,A,q}(n^{-1/2+2/q})$. Hasta estos errores el campo es el perfil $B_n$ del corte inicial evaluado en $x-c(s+A)$ menos su valor en $-cA$. Entre nodos basta interpolar o usar la norma de los gradientes locales. Tomamos $q>12$. La aplicación del perfil continuo al campo tiene constante Lipschitz dos en norma uniforme y se usa [tasa](tasa.md) en radio $3A+1$. La ley del límite es la anunciada por estacionariedad de los incrementos brownianos. Esto prueba también la convergencia conjunta con el perfil en tiempo cero para tiempos de ambos signos. El error entre la corriente real y su interpolación en tiempo, en unidades de $\sqrt n$, se anula por la monotonía de las alturas sin centrar y los mismos momentos de los aumentos en una unidad.

Para $J_0(t)=h_0(t)-h_0(0)$ resulta el principio de invariancia temporal bilateral con varianza $c\chi$. Para la tasa de la varianza basta [consecuencias §1](consecuencias.md) y (VarLim),
$$
      \frac{\operatorname{Var}J_0(t)}{t}
         = c\chi+O_{K,p}((\log t)^{-p}),\qquad c\chi>v .
$$
La última desigualdad es [Estricta](estricta.md). A lo largo de una dirección $d$ distinta de $c$ la varianza por tiempo de la altura anclada converge a $\chi|d-c|$ por (Euler) y los momentos anteriores. Sobre la característica el límite en esta escala es cero. El siguiente resultado mira allí la escala menor.

## 2. Orígenes y respuesta a un incremento de la entrada

Para $t$ grande ponemos $n=\lceil t^{2/3}\rceil$, $a=\lfloor ct\rfloor$, $L=\lceil\log n\rceil$ y
$$
 X_j=\frac{h_{a+j}(t)-h_j(0)+\rho a-tv}{\sqrt n},\quad
 Z(y)=B_n(y),\quad
 O_j=\frac{I_j-j}{n}.
$$
Aquí $I_j$ es el sitio al tiempo cero de un óptimo para el destino $a+j$ al tiempo $t$ desde el perfil estacionario. Por defecto se elige el óptimo inferior. Los pares $(X_j,O_j)$ tienen ley independiente de $j$ por traslación, sin afirmar independencia entre ellos. Sus momentos de todo orden están acotados por (Transporte) y [G](../../notas/G/OSBD_RepQ_mejora_polinomica.md) (OriM). Además $\mathbb E X_j=0$. Escribiremos $O_p(L^{-p})$ para un resto determinista acotado por $C_{K,p} L^{-p}$ para todo $p>0$, no como símbolo de acotación en probabilidad.

Para $|j|\le 10 n L$ y $u\le v_0$ en la malla $n^{-1}\mathbb Z$ en $[-10L,10L]$ vale
$$
 \boxed{\displaystyle
 \mathbb E[X_j(Z(v_0)-Z(u))]
   =\chi\,\mathbb E\int_{j/n}^{j/n+O_j}\mathbf1_{[u,v_0]}(s)\,ds
                       +O_p(L^{-p}).}
 \tag{Respuesta}
$$
La integral es orientada. El error es uniforme para cualquier elección medible del óptimo.

**Comparación de medias.** Para una entrada $z$ en la escala de $Z$, el máximo para $X_j$ es
$$
 \max_i\left\{
    \frac{A_{0,t}(i,a+j)+\rho(a+j-i)-tv}{\sqrt n}
            +z(i/n)-z(j/n)\right\}.
$$
Lo restringimos al tubo físico $|k-j-cs|\le nL$ en $0\le s\le t$ y lo recortamos entre $-L,L$, con $-L$ sin acceso. Denotamos esta función por $F_j(z)$. Usa sólo incrementos del perfil en la base del tubo y sus relojes. Es 2-Lipschitz y acotada por $L$. Con la entrada ordinaria $Z$, para cada $j$ coinciden $F_j(Z)$ y $X_j$ salvo probabilidad $O_p(L^{-p})$ por (TubM) de [G] para todos los óptimos y los momentos de $X_j$. Podemos exigir en el éxito $|X_j|\le L/2$. El error en cualquier norma fija también es de todo orden en $L^{-1}$ por Hölder. Esto vale uniformemente en los $j$ indicados, sin requerir el éxito simultáneo para todos los $j$.

Sea $Z_B=\sqrt\chi B$ independiente de los relojes. Por (IBcuantitativo), las esperanzas de $F_j$, de productos de dos de estas funciones y de $F_j(z)(z(v_0)-z(u))$ para $z=Z$ y $z=Z_B$ difieren en $O_p(L^{-p})$. El mismo resultado vale al sustituir $F_j(z)$ por $F_j(z+h)$ con cualquier traslación determinista $h$, dejando sin trasladar el incremento en el producto mixto. En efecto usamos [tasa](tasa.md) a tamaño $nL$ y radio 12, mediante $z(s)=\sqrt L\,U(s/L)$ como en [curvatura §2](curvatura.md), condicionando en los relojes. En el producto con el incremento, se trunca sólo el incremento en $\pm L^2$, con el costo indicado por los momentos de ambos perfiles. Los supremos y las constantes de Lipschitz en el perfil a radio fijo crecen a lo sumo polinómicamente en $L$.

**Dos secantes.** Sean
$$
      H(s)=\chi\int_0^s\mathbf1_{[u,v_0]}(r)\,dr,\quad
      W=Z_B(v_0)-Z_B(u),\quad V=\chi(v_0-u).
$$
Tomamos $\epsilon=L^{-d}$ con $d>3$ fijo. En el éxito anterior las perturbaciones $\pm\epsilon H$ conservan la inactividad de ambos recortes verticales porque la oscilación añadida es $\le\epsilon V$. Evaluando en el mismo óptimo antes de perturbar,
$$
 \frac{F_j(Z)-F_j(Z-\epsilon H)}{\epsilon}
       \le H(I_j/n)-H(j/n)
       \le \frac{F_j(Z+\epsilon H)-F_j(Z)}{\epsilon}.
$$
Aun en el fallo los tres términos están acotados en módulo por $V$, por la forma del máximo y la contracción del recorte. En las esperanzas pasamos a $Z_B$ en las dos secantes con error de todo orden en $L^{-1}$ para cada $d$ fijo.

Por traslación de incrementos gaussianos,
$$
    \mathbb E F_j(Z_B+\alpha H)
       =\mathbb E F_j(Z_B)e^{\alpha W-\alpha^2 V/2}.
$$
En los nodos basta cambiar la media de los incrementos en $[u,v_0]$. La derivada en cero es $\mathbb E F_j(Z_B)W$ y la segunda derivada en módulo está acotada por $2 L V$, usando que bajo el peso $W-\alpha V$ es normal centrada de varianza $V$. Así las dos secantes difieren de la derivada en $O(L^2\epsilon)$. Hacemos $d>p+3$ para el error deseado y volvemos al producto con la entrada original. Esto prueba (Respuesta). En particular, usando la ventana $[-10L,10L]$ y $j=0$ con los dos orígenes extremos, y (OriM) para truncar las colas, la esperanza del diámetro de los orígenes dividida por $n$ es $O_p(L^{-p})$.

## 3. Una identidad asintótica para la varianza característica

Se tiene, uniformemente para $|j|\le 8nL$,
$$
 \boxed{\displaystyle
 \frac1n\operatorname{Var}\big(h_{a+j}(t)-h_0(0)\big)
       =\chi\,\mathbb E |j/n+O_0| +O_p(L^{-p}).}
 \tag{OrigenVar}
$$
En particular en la característica, la varianza es $\chi$ por la distancia media absoluta del origen al sitio de anclaje, salvo error $O_{K,p}(n(\log n)^{-p})$. Esta fórmula no presupone que las leyes de los orígenes converjan.

En efecto para $k=8nL$, los tubos de $F_k$ y $F_0$ son disjuntos. Con la entrada browniana los resultados son independientes por los incrementos y los relojes disjuntos. Por las comparaciones de §2 resulta $\mathbb E X_k X_0=O_p(L^{-p})$. A la vez la diferencia espacial centrada en tiempo $t$ entre $a$ y $a+k$ en unidades de $\sqrt n$ es $Z(k/n)+X_k-X_0$. Su varianza es exactamente la de $Z(k/n)$ por estacionariedad. Al expandir,
$$
      \operatorname{Var} X_0
       =\mathbb E X_0 X_k+\mathbb E[Z(k/n)(X_0-X_k)].
$$
Por (Respuesta) los dos términos del último producto con sus signos dan $\chi\mathbb E(\min(8L,O_0^+)+\min(8L,O_k^-))$, salvo errores de todo orden en $L^{-1}$. Las colas se quitan por (OriM). Esto demuestra (OrigenVar) para $j=0$.

En general el valor centrado y normalizado es $X_j+Z(j/n)$. La varianza de $Z(j/n)$ es $\chi|j/n|+O_p(L^{-p})$ por (VarLim) para $|j|\ge\sqrt n$, aumentando el exponente antes de multiplicar por $|j|/n$, y por (EspP) si $|j|<\sqrt n$. Por (Respuesta), con el signo de $j$ al orientar la ventana desde cero, el término doble de covarianza vale
$$
     \chi\mathbb E\big[|j/n+O_j|-|j/n|-|O_j|\big]+O_p(L^{-p}),
$$
por intersección de los dos intervalos orientados. Esto da (OrigenVar).

**Centro de los orígenes.** Además $|\mathbb E O_0|\le C_{K,p}L^{-p}$ para todo $p$. Para verlo en las mismas secantes del §2 se usa ahora la perturbación $-\alpha s$ en lugar de $\alpha H(s)$. La derivada sobre el óptimo sin perturbar es $-O_0$ y en el fallo se paga por sus momentos y la oscilación del test en el tubo. Para $|\alpha|\le1$,
$$
        \mathbb E F_0(Z-\alpha\,\cdot)
     = \frac{t}{\sqrt n}
         [v(\rho+\alpha/\sqrt n)-v(\rho)-c\alpha/\sqrt n]
        +\frac{(ct-a)\alpha}{n}+O_p(L^{-p}).
$$
En efecto por §2 y (Continuidad) se puede sustituir en media el perfil centrado de $\rho$ por el centrado de $\rho+\alpha/\sqrt n$ a costo de todo orden en $L^{-1}$, acoplando los dos brownianos por el mismo $B$. Restar la deriva da el perfil de equilibrio de esta última pendiente en las coordenadas originales. Ahora se quita el recorte y el tubo en esa ley usando (Transporte), (EspP) y (TubM), pues el corrimiento de la característica es $O_K(n)$. Se usa la media exacta como en (Media) de [curvatura](curvatura.md). Por (CU) el primer término de la derecha es $O_K(\alpha^2)$. Tomar de nuevo las dos secantes con $\epsilon=L^{-d}$ prueba el control de la media.
