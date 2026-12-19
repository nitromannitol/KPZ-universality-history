# Traslación vertical de una franja con una punta fija

**13 de diciembre de 2026.** Para pasar del ensayo con la parte positiva a la función de distribución usaremos una segunda franja independiente. El hecho útil es una cota de traslación de la ley de todo un perfil en variación total. El costo de la condición de orden se controla por la masa total después de la traslación.

## 1. Cota de traslación

Denotemos $\|\mu\|_{\rm var}=\sup_{|h|\le1}|\int h\,d\mu|$ para medidas con signo. Sean $d$ entero, $R\ge1$ con $R+1\le d^{1/3}/8$ y
$$
       H(v)=P_d(0,v),\qquad -R\le v\le R
$$
con la convención de [28, (1)]. Para todo $t\in\mathbb R$,
$$
   \|\operatorname{Ley}(H+t)-\operatorname{Ley}(H)\|_{\rm var}
                        \le C(1+R)|t| .                         \tag{1}
$$
Por inversión del tiempo y de las filas la misma cota vale para $P_d(v,0)$, ya que tiene la ley de $H(-v)$ en todo el intervalo. También vale para $d=\infty$ interpretando $P_\infty$ como la hoja. En efecto para $R,t$ fijos se puede pasar al límite por [28, §1] en cada ensayo continuo acotado, suficiente por regularidad de las leyes sobre $C([-R,R])$.

**Prueba finita.** Trabajamos primero en $[a,b]=[-R-1,R+1]$. Por la transformación a líneas ordenadas de [28, §1] desde el origen, el perfil se realiza como
$$
 A(v)=d^{1/6}\big(W_1(1+2v d^{-1/3})-2\sqrt d-2v d^{1/6}\big)
$$
en la primera línea. En efecto en las líneas ordenadas la mejor trayectoria desde tiempo cero puede subir de inmediato al primer nivel y permanecer allí. El valor inicial es común y todo salto demorado pierde una diferencia no negativa entre líneas. Condicionalmente al exterior y a las otras líneas, $A$ es un puente de varianza dos con puntas dadas, condicionado a superar estrictamente al segundo nivel en estas mismas coordenadas. La ventana queda separada del origen en tiempo browniano y la probabilidad de aceptación es positiva para casi todo dato exterior.

Sea $\psi$ la función continua igual a uno en $[-R,R]$, cero en $a,b$ y afín en los dos intervalos restantes. Para $t\ge0$ la transformación $T_t A=A+t\psi$ mantiene la condición de orden. Definamos
$$
 G(A)=\tfrac12\big(A(-R)-A(a)+A(R)-A(b)\big) .
$$
Bajo el puente libre $G$ tiene media cero y varianza uno. La densidad de la ley trasladada respecto de la ley original, para el puente **condicionado**, es
$$
  L(A)=\exp(tG(A)-t^2/2)\,
       \mathbf1\{A-t\psi\text{ supera al segundo nivel}\}.       \tag{2}
$$
Para el puente libre basta dividir las densidades de sus tres incrementos en la partición $a,-R,R,b$ con la suma fijada. La ley de los puentes internos se transporta por la interpolación afín entre las puntas. Al condicionar, el normalizador de la condición de orden se cancela y toda la masa de la imagen queda sobre trayectorias admisibles.

Denotemos por $\mathbb E_*$ la esperanza condicional original. Como $\mathbb E_* L=1$ y $G(T_t A)=G(A)+t$,
$$
 \begin{split}
 \mathbb E_*|L-1|&=2\mathbb E_*(L-1)_+
        =2\mathbb E_*\big(1-\exp(-tG(A)-t^2/2)\big)_+\\
        &\le 2t\mathbb E_*|G(A)|+t^2 .
 \end{split}
$$
En la segunda igualdad se integró $L(1-1/L)_+$ sobre $L>0$ por el cambio $T_t$. Así se evita toda cota sobre el inverso de la probabilidad de aceptación.

Falta integrar en los datos exteriores. Para $v\in[a,b]$ y $\theta=1+2v d^{-1/3}$, por escalamiento en un solo punto,
$$
  A(v)\ \stackrel{\rm ley}{=}\ \sqrt\theta\,P_d(0,0)-J(v),
           \qquad J(v)=\frac{4v^2}{(1+\sqrt\theta)^2}.
$$
La primera parte tiene momento absoluto de orden uno uniformemente acotado por [44, §4]. Se tiene $|J'(v)|\le C(1+R)$ en todo el intervalo. Luego $\mathbb E|G(A)|\le C(1+R)$. Restringiendo al intervalo central obtenemos (1) para $0\le t\le1$. Para $t>1$ basta la cota dos y para $t<0$ se usa la invariancia de la distancia por una traslación común.

## 2. Sustitución contra un umbral

Tomemos leyes $Q,P$ de núcleos en $I\times J$ como en [29, §1], con $\|Q-P\|_{\rm max}\le\delta$ en el sentido de [29, (1)]. Sea $F\in\mathcal U(I)$ y sea $H_0$ un perfil continuo aleatorio en $J$ independiente del núcleo, tal que
$$
 \|\operatorname{Ley}(H_0+t)-\operatorname{Ley}(H_0)\|_{\rm var}
                             \le D|t| .
$$
En tal caso, escribiendo $M_E=F\star E\star H_0$ para un núcleo de ley $E$,
$$
    \sup_{z\in\mathbb R}|\Pr(M_Q\le z)-\Pr(M_P\le z)|
                          \le D\delta .                         \tag{3}
$$
El enunciado permite condicionar primero en $F$ si para cada elección de ley las tres variables $F$, núcleo y $H_0$ son conjuntamente independientes. También se pueden agregar perfiles fijos a $H_0$ en la maximización, admitiendo $-\infty$ con máximo real.

En efecto para $h$ continuo sea $U(h)$ la diferencia de las esperanzas de $(F\star E\star h-z)_+$ sobre los dos núcleos. Se tiene $|U(h)|\le\delta$. Para $t>0$,
$$
     \left|\mathbb E\frac{U(H_0)-U(H_0-t)}t\right|\le D\delta .
$$
El cociente de la parte positiva antes de promediar toma valores en $[0,1]$ y tiende al indicador de exceder estrictamente $z$. Por convergencia dominada resulta (3), sin hipótesis de momentos del máximo de $H_0$. La misma prueba vale con el perfil adicional fijo al incorporarlo al argumento del ensayo.

Si $H_0(y)=c H(\phi(y))+h_0(y)$, para $c>0$, $\phi$ continua con imagen en $[-R,R]$ y $h_0$ continua determinista, sirve $D=C(1+R)/c$ por (1). Además, para cualquier funcional medible real $V$ con $V(h+t)=V(h)+t$, se tiene
$$
        \Pr\{V(H_0)\in [z,z+u]\}\le D u \qquad(u\ge0).           \tag{4}
$$
Basta tomar diferencias de funciones de distribución para intervalos semiabiertos y ampliar por la izquierda. El argumento permite fijar primero variables independientes adicionales. En (3) importa la regularidad de la ley del perfil completo porque $U$ no depende en general de un único valor de $h$.
