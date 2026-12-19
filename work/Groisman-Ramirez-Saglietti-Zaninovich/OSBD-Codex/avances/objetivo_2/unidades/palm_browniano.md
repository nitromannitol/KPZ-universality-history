# El horizonte visto desde una unidad del aumento

## 1. Las dos mitades

Consideramos los procesos $L,U,Q,A$ de [reflejado](reflejado.md) con $l>0$. Sus incrementos satisfacen
$$
           dL=dB+dQ-dA,\qquad dU=dB+dQ+dA.
$$
Sea $\theta_t F(u)=F(t+u)-F(t)$ para $u$ de ambos signos. Para una función continua acotada $\psi$ de la pareja en $[-b,b]$, $b>0$, y un intervalo determinista $I$ de longitud finita positiva, tenemos
$$
 \frac{1}{2l|I|}
     \mathbb E\int_I \psi(\theta_t L,\theta_t U)\,d(U-L)(t)
                     =\mathbb E\psi(\mathcal P_l).
 \tag{PalmBrowniano}
$$
La pareja $\mathcal P_l$ está anclada en cero. A cada lado se usan dos brownianos $B_\pm,W_\pm$ estándar independientes, con independencia de los cuatro, y para $u\ge0$ se pone
$$
  C_\pm(u)=B_\pm(u)-W_\pm(u)-lu,\qquad
  M_\pm(u)=\sup_{0\le v\le u}(W_\pm(v)+lv).
$$
La ley explícita es
$$
 \begin{aligned}
    \mathcal P_l(u)&=(C_+(u), C_+(u)+2M_+(u)),\\
    \mathcal P_l(-u)&=(C_-(u)+2M_-(u), C_-(u)).
 \end{aligned}
 \tag{DosMitades}
$$
La fórmula de la derecha define también $\mathcal P_0$. Al bajar $l$ a cero, usando los mismos brownianos, el cambio uniforme de las dos funciones en ese intervalo es a lo sumo $3 b l$.

## 2. Reversibilidad a tiempos deterministas

Hacia adelante desde $t$, dado $Q(t)=x$, el proceso es la reflexión en cero de $x-W_+(u)-lu$, con regulador
$$
       A(t+u)-A(t)=(M_+(u)-x)^+ .
$$
Su densidad estacionaria es $2le^{-2lx}$. Verificamos balance detallado. Sea $p_s$ la densidad gaussiana centrada de varianza $s$. En tiempo $s$, para llegar a $y>0$ desde $x>0$, la parte sin reflexión tiene densidad
$$
    e^{-l(y-x)-l^2s/2}\big[p_s(y-x)-p_s(y+x)\big].
$$
La parte con regulador $a>0$, en $dy\,da$, tiene densidad
$$
       e^{-l(y-a-x)-l^2s/2}
                     \frac{2(x+y+a)}{s}p_s(x+y+a).
$$
En efecto, primero sin deriva se refleja en $-a$ y se deriva respecto de $a$ con posición final libre fija, sustituyendo después esa posición por $y-a$. A continuación se inclina por el desplazamiento libre para poner deriva $-l$. Ambas expresiones multiplicadas por $e^{-2lx}$ son simétricas en $x,y$. Las fórmulas no dejan átomos en la posición final, por la densidad del mínimo y el extremo y la probabilidad nula de terminar en el mínimo.

Por la propiedad de Markov y ese balance, dado $Q(t)=x$, la trayectoria pasada invertida y la futura de $Q$ son independientes con la misma transición desde $x$. Para recuperar en la parte pasada el regulador con signo de tiempo invertido verificamos que se lee en la trayectoria de $Q$.

## 3. Aproximar el aumento por tiempo de ocupación

Para $\epsilon>0$ tomamos $g_\epsilon(x)=(\epsilon-x)_+^2/(2\epsilon)$ en $x\ge0$. Tiene derivada continua y absolutamente continua en compactos, $g_\epsilon'(0)=-1$ y segunda derivada $\epsilon^{-1}\mathbf1_{\{x<\epsilon\}}$ casi en todas partes. Por Itô en $dQ=-dW-l\,dt+dA$, sobre un intervalo compacto de origen $t_0$,
$$
 \frac1{2\epsilon}\int_{t_0}^{t}\mathbf1_{\{Q(v)<\epsilon\}}\,dv
              \longrightarrow A(t)-A(t_0)
$$
uniformemente en $t$ en segunda norma. En efecto el término de borde es $\le\epsilon$, y la martingala y la deriva de $g_\epsilon'$ tienen segundos momentos de sus supremos acotados por $C_{l,I}\mathbb P(Q(0)<\epsilon)$ por Doob, isometría y Cauchy–Schwarz. La fórmula de Itô se puede aplicar por aproximación suave extendiendo la misma parábola a la izquierda de cero. En el punto $\epsilon$ el conjunto de tiempos de igualdad tiene medida nula por estacionariedad.

Esto identifica $A(t)-A(t-u)$ como el mismo funcional de ocupación de la parte pasada invertida que $A(t+u)-A(t)$ para la futura. Se puede, por ejemplo, tomar una subsucesión con convergencia uniforme casi segura en ambas mitades a cada $t$ fijo. La conclusión condicional del §2 vale para casi todo $x$ en la ley exponencial, con las dos copias del regulador también incluidas. Los incrementos de $B$ alrededor de $t$ son independientes de todo esto.

Para integrar una función acotada continua de las trayectorias trasladadas contra $dA(t)$ en $I$, podemos sustituir esta medida por $\mathbf1_{\{Q(t)<\epsilon\}}\,dt/(2\epsilon)$ y tomar límite de esperanzas. En efecto las primitivas convergen uniformemente en probabilidad y el integrando es casi seguramente continuo en $t$, con masas de las medidas acotadas en segunda norma. A cada $t$ determinista, condicionado en $Q(t)<\epsilon$, usamos la descripción con $x<\epsilon$ en las dos mitades. Acoplando con $x=0$ en ambas por los mismos brownianos, los reguladores cambian a lo sumo $\epsilon$ y los incrementos de $Q$ a lo sumo $\epsilon$. Cuando $x=0$ el incremento hacia adelante de $Q$ es $M_+-W_+-l\,\mathrm{id}$ y el de $A$ es $M_+$. Hacia el pasado se usa la otra copia para $Q$, con incremento de $A$ igual a $-M_-$. Se obtiene (DosMitades). Finalmente $\mathbb P(Q(t)<\epsilon)/(2\epsilon)\to l$ y $d(U-L)=2\,dA$. Esto prueba (PalmBrowniano).

