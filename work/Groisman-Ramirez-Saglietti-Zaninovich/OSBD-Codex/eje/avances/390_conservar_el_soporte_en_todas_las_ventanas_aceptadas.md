# Conservar el soporte en todas las ventanas aceptadas

**15 de diciembre de 2026. Objetivo A.** Al exigir el rechazo de una ventana grande en [372] se soltaba el soporte del test. Por la positividad de la brecha en la ventana elegida se puede usar también el precio de [371, (3)].

## 1. Una fila

Con la ley de [371, §1] y los datos de [372, §1], incluidos los retardos $\ell^{c_1}\le r\le\ell$ a ambos lados, sea $Y$ un test exterior de módulo $\le1$, $P=\Pr(Y\ne0)$ y $X_i=c_i-\kappa_D{\bf1}_{O_i}$. Para $\epsilon,L>0$,
$$
 \boxed{\displaystyle
      |\mathbb E YX_i|\le
             \frac{C_{\epsilon,L}\ell^\epsilon}{\ell s_r}
                  \ell^{1/4}P^{3/4}+O_L(\ell^{-L}) .}              \tag{1}
$$
Se admite el mínimo con [372, (1)]. El nuevo precio se usa en particular para $P$ de orden $H/\ell$ y $H$ próximo a $\ell^{1/3}$.

En efecto ponemos $m=\lfloor r/4\rfloor$. En [372, §§1–3] tomamos para $0<\rho<1/40$ los mismos radios temporales deterministas con
$$
     \sqrt{H_{\min}}=\ell^\rho,\qquad
     \sqrt{H_{\max}}=s_m\ell^{-\rho},\qquad
     \sqrt{W/H}\le\ell^{2\rho}
$$
para radios $H,W$ consecutivos crecientes. La prueba se aplica también si $r\le\ell^{1/4}$. En efecto $m$ crece como potencia de $\ell$, $m/M$ pierde una potencia y cada raíz de radio está entre $\ell^\rho$ y $s_m\ell^{-\rho}$. Estos son los márgenes de [371] y de la inversión en [372, §2]. La regla elige el mayor radio aceptado.

Recordamos la lectura del representante en [372, §2]. En la ley restringida a $O_i$ se usa en cada ventana $H$ el indicador de elección multiplicado por la media de $Y$ en la parte regular de la fibra de $\mathcal D_H$, poniendo cero si esa parte tiene masa nula. En ella $Y$ es constante por inversión. Fuera de la regularidad se puede pagar fallo arbitrario para acotar su soporte en la ley original, aun en presencia de un retorno. Al integrar la estimación de puentes se utiliza toda la fibra.

Sea $H$ un radio elegido. Para cualquier $\alpha>0$ el precio de $O_i$ con el representante no nulo es $\le C_{\alpha,L}\ell^\alpha B_H$ más excepción de potencia arbitraria, donde podemos usar
$$
 B_H=
 \begin{cases}
 P/\ell,&H=H_{\max},\\
 \min\{P/\ell,(\sqrt W/s_m)^4\},&H<H_{\max}.
 \end{cases}                                                       \tag{2}
$$
Con el retorno $\mathcal R(a,v)$ de [371, §3] para $\ell^\rho\le a\le H$ el mismo precio se multiplica por $\min(1,(v+1)/\sqrt a)$, manteniendo la excepción aditiva. En efecto, en toda ventana aceptada se cumple $\mathcal G(\sqrt H)$ por [372, §2]. El soporte del representante en la parte regular implica $Y\ne0$. Por [371, (3)] se aplica el precio con $P/\ell$ tanto para la masa como para el retorno. Si $W$ existe, por su rechazo vale además $\mathcal B(\sqrt W)$ salvo fallos arbitrarios. [371, (1)–(2)] dan el otro precio pues $a\le W$. Se acota el mismo evento original dos veces. No necesitamos preservar el rechazo de $W$ en el reparto que conserva los exteriores.

El cálculo de los dos semipuentes de [372, §3] usa sólo esas dos cotas de masa y retorno. El error $K/\sqrt H$ usa la masa. El de estado $j$ con $1+j\le\sqrt H$ usa un retorno a distancia al menos $H/2$ y tolerancia $j+1$, con suma diádica. Las dos supresiones de [372, §3, punto 3] usan retorno a distancia al menos $H/K$ con tolerancia polilogarítmica. Aquí $K$ indica polilogaritmos variables y $H/K\ge\ell^\rho$ para $\ell$ grande. Resulta costo $C_{\alpha,L}K\ell^\alpha B_H/\sqrt H$ más error arbitrario. Para $H<H_{\max}$,
$$
 \frac{B_H}{\sqrt H}\le
       \frac{(P/\ell)^{3/4}}{\sqrt H}\frac{\sqrt W}{s_m}
       \le \frac{\ell^{2\rho}}{\ell s_m}\ell^{1/4}P^{3/4}.
$$
En el mayor radio basta $P\ell^\rho/(\ell s_m)$. Si no se aceptó ninguno usamos $O_i,Y\ne0$ y el rechazo del primero, sin pedir retorno. [371, (1) y (3)] dan (2) con $W=H_{\min}$ a pérdidas arbitrarias. El costo $c_i$ es polilogarítmico salvo excepción arbitraria, y $\min(P/\ell,(\ell^\rho/s_m)^4)\le(P/\ell)^{3/4}\ell^\rho/s_m$. El número de radios está acotado según $\rho$. Eligiendo $\alpha+2\rho<\epsilon$ y pagando las excepciones por momentos se obtiene (1).

## 2. En el grupo y en la suma simple

Desde ahora $H$ denota altura en filas. Para el grupo de [372, §4] con $H\le\ell$ se pueden usar (3) y (4) de esa nota sustituyendo $Z_H(P)$ por
$$
 \boxed{\displaystyle
       \widetilde Z_H(P)=\min\{Z_H(P),
                    \ell^{1/4}P^{3/4}+s_H/\ell+H/\ell\}.}           \tag{3}
$$
En efecto en cada pieza de $h$ filas de [348, §4] usamos $r=\lfloor h/8\rfloor$ y (1). Se suma el precio de las filas con $\sum_h h^{2/3}\le C H^{2/3}$. La alternativa para el costo de $\sum_{i\in J}X_i$ resulta $C_\epsilon\ell^\epsilon (q_H/s_H)\ell^{1/4}P^{3/4}$ más fallo arbitrario. Para centrar se aplica también (1) con test constante multiplicando por $|\mathbb E Y|\le P$. La aproximación del número de omisiones por la duración de [348, (6)] se conserva, y por [372, §4] el error de pasar de costos individuales a $D_J$ sigue cubierto por $C_\epsilon\ell^\epsilon(q_H/s_H)(s_H/\ell+H/\ell)$, que absorbe los fallos. Se toma el mínimo con la prueba anterior.

En la suma simple y las de orden superior de [372, (4)] se puede usar $P=q_H$ en (3) al precio de pérdidas arbitrarias por la misma selección exterior de [348, §5]. En potencias de $\ell$ para $H=\ell^{1+x}$, el nuevo segundo argumento del mínimo requiere sólo
$$
                      1/4+3x/4,\qquad -1/6+x/3,\qquad x .
$$
No hay cambio de los precios de duración y malla. $\square$
