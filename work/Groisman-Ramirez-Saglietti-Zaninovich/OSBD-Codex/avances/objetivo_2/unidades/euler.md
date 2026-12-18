# Dos campos transportados bajo un condicionamiento de presencia

## 1. Una ley explícita para el par a tiempo cero

En [tiempo](tiempo.md) tomamos $E_n$ o $F_t$ con $\lfloor ct\rfloor=n$ y $0<l=\delta\sqrt{n/(2\chi)}\le A$. Recordemos que $E_n$ pide masa en $(0,n]$ al inicio y $F_t$ algún envío discrepante de la fila $n$ en $(0,t]$. Dado $B\ge2$ entero, en $[-B,B]$ tomamos el par de entrada interpolado
$$
               P_n(x)=(Y^+(nx,0),Y^-(nx,0))/s_n .
$$
Como referencia a $l>0$ usamos el par $(L,U)$ de [reflejado §1](reflejado.md) anclado en cero, condicionado en $U(1)-L(1)>0$. Denotemos por $\mathcal C_l$ esa ley. Entonces, en distancia acotada Lipschitz sobre los pares de perfiles con la norma uniforme,
$$
       d_{\rm BL}\big(\operatorname{Ley}(P_n\mid E_n),\mathcal C_l\big)
                                     \le C_{A,B}\Lambda_n^{-e}
 \tag{VisibleAmpliado}
$$
para algún $e>0$, con $\Lambda_n=\exp((\log(2+n))^{1/40})$. Esta referencia tiene extensión continua a $l=0$ sin invocar el máximo del browniano sin deriva en todo el pasado.

Para comprobarlo, sea $D_P=P_2-P_1$ para un par $P$. Consideremos en ambas leyes originales las medidas restringidas a $D_P(B)>D_P(-B)$ y divididas por $2l$, con reanclaje en cero. Sus masas son acotadas y su distancia acotada Lipschitz es $\le C_{A,B}\Lambda_n^{-e_0}$ por (PerfilRelativo) de [uniforme](uniforme.md) a tamaño $2Bn$ y traslación. El cambio de parámetro es $l\mapsto\sqrt{2B}\,l$ y se multiplican ambas medidas por $\sqrt{2B}$. Se restan las dos alturas en el punto medio de los perfiles reescalados a longitud uno y se multiplica la altura por $\sqrt{2B}$. En la referencia son exactamente los cambios de escala brownianos del máximo con exponencial independiente.

En esas medidas pedimos además $D_P(1)>0$. Podemos probar primero con el factor continuo $\min(1,(D_P(1))^+/\theta)$. El costo de cambiar el indicador por ese factor es $\le C\theta^b$ para $0<\theta<1$ y algún $0<b\le1$, por (PequenaPotencia) de [masas pequeñas](../saltos/pequena.md) y (MasaReferencia) de [visibles](../saltos/visibles.md) en la subventana. En efecto el indicador de la ventana grande es redundante si la pequeña tiene masa positiva y el numerador tiene costo $\le C l\theta^b$ antes de dividir. La comparación de los tests multiplicados por el factor cuesta $\le C\theta^{-1}\Lambda_n^{-e_0}$. Se toma $\theta=\Lambda_n^{-e_0/2}$ y se normaliza por las masas resultantes, separadas de cero por (Corto) y (Cola) uniformemente en $0<l\le A$.

La medida de referencia en la ventana grande antes del segundo indicador es la imagen de
$$
       \mathbb E\int_0^{M_l(2B)} e^{-2lq}\,
                          \mathbf1_{\{(L,L+2(M_l-q)^+)\in\cdot\}}\,dq
$$
por la traslación de $[0,2B]$ a $[-B,B]$ y reanclaje. Aquí $M_l(u)=\sup_{0\le v\le u}(W(v)+lv)$ y $L=B_0-W-l\,\mathrm{id}$ con $B_0,W$ brownianos independientes. Esa medida converge en distancia acotada Lipschitz a la expresión con $l=0$, con error $O_B(l)$ por el mismo cálculo de [reflejado §1](reflejado.md). El costo de quitar el segundo indicador con tolerancia $\theta$ sigue acotado por $C\theta$ a $l=0$. En efecto para el intervalo abierto de masas $(0,2\theta)$ se puede pasar por la desigualdad de abiertos y el mayorante uniforme del intervalo. Así el mismo argumento da convergencia de $\mathcal C_l$ al condicionar la expresión de deriva cero, incluso con error $O_B(\sqrt l)$. Las restricciones a distintas ventanas son compatibles por límite, lo que define $\mathcal C_0$.

## 2. Transporte y corrientes

Definimos $P_n(x,u)$ por los valores
$$
       P_n(x,u)=\frac{1}{s_n}
         \left(Y^+(\lfloor nx\rfloor,nu/c),Y^-(\lfloor nx\rfloor,nu/c)\right).
$$
En $u=0$ su interpolación espacial coincide con el par de §1. Bajo cualquiera de los dos condicionamientos, para $|x|\le R$, $0\le u\le R$ con $R$ fijo, tenemos
$$
      d_{\rm BL}\big(\operatorname{Ley}\big(P_n(\cdot,\cdot)\mid E_n\big),
                       \operatorname{Ley}\big(P(x-u)\big)\big)
                              \le C_{A,R}\Lambda_n^{-e},
                          \qquad P\sim\mathcal C_l ,
 \tag{EulerVisible}
$$
y lo mismo con $F_t$ en lugar de $E_n$. Se interpola bilinealmente desde las mallas de filas y tiempos físicos enteros, con norma uniforme. La diferencia uniforme respecto de las lecturas crudas tiende a cero con la misma tasa en esperanza truncada en uno.

En efecto elegimos $B>2R+4$ entero en §1 y en (TransporteRaro). En el éxito el par crudo y la interpolación distan a lo sumo $C n^{-1/6+\epsilon}$ del valor $P_n(x-u)$ del perfil inicial interpolado, pues tanto las filas adyacentes a la evaluación del argumento como sus correspondientes tiempos enteros caben en el margen de la segunda cota. La probabilidad del fallo dado $E_n$ es $\le C_p n^{-p}$ para todo $p$ al usar (Corto). La aplicación $P\mapsto P(x-u)$ tiene constante Lipschitz uno en la caja. Por (MismaPresencia) y $\mathbb P(E_n)\ge c_A l$, las dos leyes condicionadas de todo el ambiente difieren a lo sumo en $C n^{-1/3+\epsilon}$ en variación total para $n$ grande. Esto termina (EulerVisible).

En particular bajo $F_{n/c}$ el par de corrientes de la fila $n$, centradas por $v(r)s$, dividido por $s_n$ y leído en tiempos $s=nu/c$, $0\le u\le1$, se aproxima con esa tasa por
$$
                         P(1-u)-P(1).
$$
Al restar la segunda corriente de la primera obtenemos la masa acumulada de envíos discrepantes en esas unidades. Su referencia es $D_P(1)-D_P(1-u)$, de ley dada por
$$
       2\big(M_l(1)-q-(M_l(1-u)-q)^+\big)
$$
bajo la probabilidad proporcional a $\mathbb P(dW)\,e^{-2lq}\,\mathbf1_{\{0\le q<M_l(1)\}}\,dq$. Si $n\to\infty$ y $l\to0$ la ley límite al tiempo uno tiene densidad en $z>0$ igual a
$$
           \frac{\mathbb P(2|Z|>z)}{2\mathbb E|Z|},\qquad Z\sim N(0,1).
$$
En efecto a deriva cero se integra en $q$ desde cero hasta el máximo de ley $|Z|$. Esto es muestreo por presencia, distinto del sesgo por una unidad de [unidad](unidad.md).

## 3. Emparejar los soportes dentro del intervalo

Trabajamos a $t=n/c$. Sean
$$
 \begin{aligned}
   K_n&=\{i/n:1\le i\le n,\ D_i(0)>D_{i-1}(0)\},\\
   L_n&=\{cs/n:0<s\le n/c,\ D_n(s)<D_n(s-)\},\\
   K&=\operatorname{supp}\big(dD_P|_{[0,1]}\big),
                                     \qquad P\sim\mathcal C_l .
 \end{aligned}
$$
Se usa la distancia de Hausdorff en $[0,1]$, con distancia uno entre el vacío y cualquier conjunto no vacío y cero entre dos vacíos. Para cada uno de los condicionamientos de §2 existe un acoplamiento de los campos con la misma referencia tal que, simultáneamente,
$$
     \left\|P_n(x,u)-P(x-u)\right\|_{\rm caja}
               +d_{\rm H}(K_n,K)+d_{\rm H}(L_n,1-K)
                                               \le C\Lambda_n^{-e}
 \tag{SoporteVisible}
$$
salvo probabilidad $\le C\Lambda_n^{-e}$ para algún $e>0$. La primera cota es para la caja de §2 y se admiten las mediciones crudas. El conjunto de la referencia es no vacío casi seguramente.

Basta el condicionamiento en $E_n$ por (MismaPresencia) y acoplamiento maximal de las leyes condicionadas de todo el ambiente. Usamos primero (VisibleAmpliado) en el espacio polaco de los pares continuos. Para algún $a>0$ hay un acoplamiento tal que el error uniforme de los perfiles es $\le h=\Lambda_n^{-a}$ salvo costo $\le h$. En efecto ensayar una función lineal de la distancia a un cerrado, de uno a cero en radio $h$, da la desigualdad de Prokhorov a ese radio al elegir $2a<e$ de (VisibleAmpliado), y basta el teorema de Strassen. Se completa el resto del modelo dado el perfil. El argumento de §2 con (TransporteRaro) da la afirmación de alturas, ajustando constantes.

Partimos $[0,1]$ en $\lceil h^{-b/4}\rceil$ intervalos aproximadamente iguales con puntas en la malla de paso $1/n$. Escribimos $v=h^{b/4}$ para la escala del paso y $b\le1$ como en §1. En cada celda, abierta por la izquierda, los aumentos espaciales de las dos leyes difieren en $\le4h$ en el éxito. Por (PequenaPotencia) y (MasaReferencia) la probabilidad de un aumento en $(0,5h]$ en las respectivas unidades es, bajo los condicionamientos, a lo sumo
$$
                  C\left(\sqrt v\,(h/\sqrt v)^b+h\right)
$$
por celda, dividiendo por las probabilidades de presencia $\ge c_A l$. Se suma sobre $O(v^{-1})$ celdas, con costo $\le C h^{b/2}$. Las celdas de aumento positivo coinciden entonces y la distancia de los soportes es $\le C v$, porque la referencia es continua y una celda de medida positiva contiene soporte en su clausura. La unión de las clausuras de las celdas de aumento positivo cubre el soporte.

Por (Corto) en la ley original, dado $E_n$ podemos excluir toda masa inicial en las dos ventanas de radio $3v n$ centradas en las filas $0,n$ con costo $\le C\sqrt v$. En el éxito y con la primera banda de (TransporteRaro), las lecturas $D_n(s)$ quedan entre las de la entrada en $n-cs\pm (w+1)$. Un evento en la fila $n$ requiere masa dentro de $w+3$ filas del centro correspondiente, aplicando la banda a los dos lados de la marca. Recíprocamente para cualquier aumento en $i$ contado en $K_n$, en los dos instantes con centro $i\pm(w+3)$ los valores temporales se diferencian al menos en ese aumento. Ambos instantes entran en el intervalo porque $w+3=o(vn)$ y se han excluido las puntas. Hay un evento temporal entre ellos. De aquí $d_{\rm H}(L_n,1-K_n)\le (w+4)/n$. Esto concluye (SoporteVisible), bajando $e$ si es necesario.
