# El tercer coeficiente físico es estrictamente positivo

**13 de diciembre de 2026.** No necesitamos calcular las dos partes de la interacción para determinar el signo físico. La ganancia al permitir que se omitan simultáneamente las dos filas admite una fórmula regenerativa. El otro término entra con el signo favorable para esta cota.

## 1. La parte que se puede cobrar contra el máximo privado

Con la definición de [147, (1)] se tiene
$$
       J_*\le J_*^+\le\frac{1}{2+\sqrt3-G_4}
                         \le\frac{1}{3/2+\sqrt3}<0.310,
       \qquad c_{\rm fis}>0.425,                                  \tag{1}
$$
donde $G_4$ es la probabilidad ordinaria definida en §3. En particular el signo del desplazamiento en [148, §3] es estrictamente negativo si $r>0$.

En el funcional de [145] tomemos los tres máximos después del tope inferior $-b$. Para números reales $x,y,z$ se tiene la identidad
$$
 \begin{split}
  &\max(0,x,y,z)+z-\max(x,z)-\max(y,z)\\
  &\qquad=(-\max(x,y,z))_+-(\min(x,y)-z)_+.
 \end{split}                                                       \tag{2}
$$
Basta ordenar $x,y$ y distinguir si $z$ es menor que ambos. El primer sumando de la derecha, que llamaremos $U_b$, sólo es positivo si $G=0$, por lo que el indicador $G\le b$ no lo altera. El segundo sólo puede disminuir la suma. Para $1\le r\le b$ el evento $U_b\ge r$ equivale a que **toda** palabra que recoja alguna marca interior tenga ganancia $\le-r$, antes de truncar. La convención incluye el caso de ninguna palabra disponible.

En cada semieje definimos
$$
     J=P-T_2,\quad m(t)=\min_{\substack{u\le t\\
                          \Delta N_1(u)+\Delta N_2(u)=1}} J(u),
$$
con los órdenes de [147, §1], procesos desde cero y mínimo vacío infinito. Aquí $J$ no incluye ningún desplazamiento. En un salto de $N_2$ el máximo $T_2$ puede realizarse con una marca interior, pues aumenta en uno al leerlo. En un salto de $N_1$ puede usarse el máximo vía $T_1$ cuando éste alcanza al menos el valor anterior de $T_2$. Si el valor anterior es mayor, ya se alcanzaba con alguna letra interior, pues $T_1\ge Q$. En todos los casos el máximo vale para una palabra con alguna marca interior, posiblemente terminada antes del salto que se evalúa. Al acortar el prefijo hasta la última letra interior sólo puede disminuir $P$. A la inversa, toda palabra interior unilateral se estima por $T_2$ al terminar en su marca más lejana. Por [147, (3)] la máxima ganancia unilateral en las dos mitades es por tanto $-m^-(t)$ y $-1-m^+(t)$, respectivamente. Al partir una palabra transversal en cero la suma de ganancias no disminuye. Por consiguiente
$$
      \{U_b(t)\ge r\}=\{m^-(t)\ge r,\ m^+(t)\ge r-1\},
                  \qquad 1\le r\le b .                            \tag{3}
$$
No se exige ninguna condición de orden en esta identidad con nivel privado de comparación cero. Al agregar $\mathcal O(t)$ en la mitad correspondiente y $m(t)\ge0$, se tiene $J\ge0$ hasta $t$. En efecto un aumento de $T_2$ en letra $Q$ sólo ocurre cuando antes $Q=T_1=T_2$, con lo que $Q\le P$ basta en ese salto. Los otros dos aumentos están cubiertos por $m$. A la inversa $J\ge0$ implica $\mathcal O(t)$.

## 2. Retirar los desplazamientos

En la ley de cuatro letras críticas, sea $\mathbf d=(P-T_2,P-T_1,P-Q)$ y
$$
          p_r=\mathbb R_{1,0}\{m(\infty)\ge r\},\qquad p_0=1 .
$$
Para cada $l,r\ge0$ fijos, se tiene
$$
  \lim_{t\to\infty} H_1[l]\,
   \mathbb R_{1,l}\{\mathcal O(t),\ m(t)\ge r\}=p_r.               \tag{4}
$$
Por §1 en el evento de la izquierda la primera coordenada de $\mathbf d$ es no negativa hasta $t$, condición $E_0(t)$ de [146]. En la densidad, multiplicada por $H_1[l]$, queda entonces $H_1(\mathbf d(t)+l\mathbf 1)$. Al reemplazarla por $H_1(\mathbf d(t))$ se paga en la ley libre a lo sumo
$$
   C_l\mathbb E_1[{\bf1}_{E_0(t)}(1+P(t)-Q(t))^2]
                          \le C'_l t^{-1/2}
$$
para $t\ge1$, por el conteo de las tres caras perdidas en [146, §2] y [146, (4)] con $l=0$. El resto es $\mathbb R_{1,0}\{m(t)\ge r\}$ y converge por monotonía. El mismo cálculo da la probabilidad exacta, bajo la transformada crítica iniciada en $(r,r,r)$, de que la primera coordenada no baje nunca de $r$. Es $1/H_1[r]$, tomando $l=r$ y umbral cero para $m$ en (4).

Por (2)–(4), usando independencia entre los semiejes y tomando primero $t\to\infty$ para $b$ fijo,
$$
   H_1[b]H_1[b+1]\,\mathbb E_{1;b} F_b^+(\infty)
                \le\sum_{r=1}^b p_r p_{r-1}.                      \tag{5}
$$
El lado derecho es la contribución exacta de $U_b$ con ambos órdenes exteriores y la misma normalización.

## 3. Regeneración al volver a la diagonal

Bajo las letras libres de probabilidades $1/4$, desde $(0,0,0)$, definimos $G_4$ como la probabilidad de que el primer paso a primera coordenada negativa sea por una letra $Q$. Cuenta las palabras que sobreviven, terminan en $(0,0,0)$ y luego reciben $Q$. Esa letra sólo puede matar por el arrastre de las tres coordenadas empatadas. Como una primera letra $N_1$ o $N_2$ mata inmediatamente, $0\le G_4\le1/2$.

Ponemos $V_0=0,V_1=1,V_{n+1}=4V_n-V_{n-1}$. Entonces
$$
                p_r=(V_{r+1}-G_4 V_r)^{-1},\qquad r\ge0.          \tag{6}
$$
Para $r\ge1$, en el suceso $m(\infty)\ge r$ no se puede usar $N_1$ ni $N_2$ por debajo del nivel $r$ de $J$, porque en ambas letras $J$ no aumenta. La primera subida a $r$ es por tanto en la diagonal. Se produce casi seguramente en ese suceso por [146, (3)], que da además un tiempo finito a partir del cual $J$ permanece en $[r,\infty)$. Cada primera vuelta de $[r,\infty)$ a $r-1$ debe ser por $Q$ y desde $(r,r,r)$, pues las otras letras que podrían hacer bajar $J$ darían $m<r$. En consecuencia la nueva subida a $r$ se realiza otra vez en la diagonal.

En la ley libre, la probabilidad de subir a $r$ desde $(k,k,k)$ con $0\le k\le r$ sin morir ni usar letras interiores es $V_{k+1}/V_{r+1}$. En efecto satisface la ecuación de un paso $4f(k)=f(k+1)+f(k-1)$ con datos $f(-1)=0$ y $f(r)=1$, que determinan la solución. La probabilidad libre de una primera vuelta permitida hasta $r-1$ iniciada en $(r,r,r)$ es $G_4$, por traslación común hasta la salida.

Para cada prefijo legal hasta una subida designada, su probabilidad en la transformada de [146] desde cero es la libre multiplicada por $H_1[r]$. La continuación en $[r,\infty)$ tiene probabilidad $1/H_1[r]$ por §2 y garantiza la condición sobre las letras interiores posteriores. Al exigirla, los casos descompuestos por la última subida son disjuntos. La suma de los prefijos con sus continuaciones da
$$
        p_r=\frac1{V_{r+1}}\sum_{k\ge0}
                    \left(\frac{G_4 V_r}{V_{r+1}}\right)^k ,
$$
como se afirmó. Para $r=0$ la identidad es inmediata.

Si $D_r=V_{r+1}-G_4 V_r$, entonces $V_rD_{r-1}-V_{r-1}D_r=1$ por recurrencia. De aquí
$$
  \sum_{r=1}^b p_r p_{r-1}=\frac{V_b}{D_b}
                     \longrightarrow \frac{1}{2+\sqrt3-G_4}
$$
porque $2+\sqrt3$ es la mayor raíz de $x+x^{-1}=4$. Por (5) y [147, (2)] esto prueba las cotas sobre $J_*^+$.

Con las constantes de [143, §1] basta aritmética racional. Los encierros $1.732050<\sqrt3<1.732051$, $2.236067<\sqrt5<2.236068$, $3.141592<\pi<3.141593$ dan
$$
 \begin{split}
 &0.4562<\kappa<0.4563,\qquad 1.4113<A<1.4114,\qquad 0<B<1.1264,\\
 &c_{\rm ind}>
   3(0.4562)-2(0.4563)^2(1.4114)
         +(0.4562)^3(1.4113)^2-(0.4563)^2(1.1264)>0.735 .
 \end{split}
$$
El encierro de $\pi$ se obtiene, por ejemplo, por la identidad de Machin $\pi/4=4\arctan(1/5)-\arctan(1/239)$, comprobable por la tangente doble dos veces, y la serie alternada hasta grado once con su primera omisión. Por (1) de [148], $c_{\rm fis}>0.735-0.310$. Queda probada (1).
